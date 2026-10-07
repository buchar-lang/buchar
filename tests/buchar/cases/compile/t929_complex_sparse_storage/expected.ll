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
@.str.13.138 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.159 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.160 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.161 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.162 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %20 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %21 = alloca [2 x i64], align 8
  %22 = alloca i64, align 8
  %23 = alloca [2 x i64], align 8
  %24 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.13.from_integers, align 8
  %25 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  %26 = alloca [2 x i64], align 8
  %27 = alloca double, align 8
  store ptr null, ptr @__bucle.src.10.from_reals, align 8
  %28 = alloca { double, double }, align 8
  %29 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !24
  store i64 3, ptr %31, align 8, !tbaa !29
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store i64 3, ptr %32, align 8, !tbaa !29
  store ptr %29, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert56.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert56.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %29, ptr nonnull %0, ptr nonnull %1)
  %33 = load ptr, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  store double 2.000000e+00, ptr %3, align 8
  %.fca.1.insert52.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 3.000000e+00, ptr %.fca.1.insert52.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %33, ptr nonnull %2, ptr nonnull %3)
  %34 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 1, ptr %4, align 8
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 2, ptr %35, align 8
  store double 4.000000e+00, ptr %5, align 8
  %.fca.1.insert48.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert48.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %34, ptr nonnull %4, ptr nonnull %5)
  %36 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %6, align 8
  %37 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 1, ptr %37, align 8
  store double 5.000000e+00, ptr %7, align 8
  %.fca.1.insert44.fca.1.gep = getelementptr inbounds nuw i8, ptr %7, i64 8
  store double -2.000000e+00, ptr %.fca.1.insert44.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %36, ptr nonnull %6, ptr nonnull %7)
  %38 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %8, align 8
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %39, align 8
  store double -5.000000e+00, ptr %9, align 8
  %.fca.1.insert40.fca.1.gep = getelementptr inbounds nuw i8, ptr %9, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert40.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %38, ptr nonnull %8, ptr nonnull %9)
  %40 = load ptr, ptr @__bucle.src.5.build, align 8
  %41 = tail call ptr @buchar_sparsearray_clone(ptr %40)
  store ptr %41, ptr @__bucle.src.10.build_copy, align 8
  store i64 2, ptr %10, align 8
  %42 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 2, ptr %42, align 8
  store double 6.000000e+00, ptr %11, align 8
  %.fca.1.insert36.fca.1.gep = getelementptr inbounds nuw i8, ptr %11, i64 8
  store double 7.000000e+00, ptr %.fca.1.insert36.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %41, ptr nonnull %10, ptr nonnull %11)
  %43 = load ptr, ptr @__bucle.src.5.build, align 8
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 32
  %45 = load i64, ptr %44, align 8, !tbaa !30
  %46 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %45) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %47 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %49 = load i64, ptr %48, align 8, !tbaa !30
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %49) #27
  %putchar.i119 = tail call i32 @putchar(i32 10)
  %51 = load ptr, ptr @__bucle.src.5.build, align 8
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 32
  %53 = load i64, ptr %52, align 8, !tbaa !30
  %54 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 3, i64 noundef 3, i64 noundef 16)
  %55 = icmp eq i64 %53, 0
  br i1 %55, label %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, label %56

entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge: ; preds = %entry
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %54, i64 40
  %.pre = load i64, ptr %.phi.trans.insert, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

56:                                               ; preds = %entry
  %57 = load ptr, ptr %51, align 8, !tbaa !33
  %58 = load ptr, ptr %54, align 8, !tbaa !34
  %59 = icmp sgt i64 %53, 0
  br i1 %59, label %.preheader6.i, label %.loopexit7.i

.preheader6.i:                                    ; preds = %56, %72
  %60 = phi i64 [ %77, %72 ], [ 0, %56 ]
  %61 = shl i64 %60, 4
  %62 = getelementptr inbounds i8, ptr %57, i64 %61
  %63 = load i64, ptr %62, align 8, !tbaa !29
  %64 = icmp slt i64 %63, 0
  br i1 %64, label %71, label %65

65:                                               ; preds = %.preheader6.i
  %66 = getelementptr i8, ptr %62, i64 8
  %67 = load i64, ptr %66, align 8, !tbaa !29
  %68 = icmp samesign ult i64 %63, 3
  %69 = icmp ult i64 %67, 3
  %70 = select i1 %68, i1 %69, i1 false
  br i1 %70, label %72, label %71

71:                                               ; preds = %65, %.preheader6.i
  tail call void @buchar_sparse_coord_error() #27
  unreachable

72:                                               ; preds = %65
  %73 = getelementptr i64, ptr %58, i64 %63
  %74 = getelementptr i8, ptr %73, i64 8
  %75 = load i64, ptr %74, align 8, !tbaa !29
  %76 = add i64 %75, 1
  store i64 %76, ptr %74, align 8, !tbaa !29
  %77 = add nuw nsw i64 %60, 1
  %78 = icmp eq i64 %77, %53
  br i1 %78, label %.loopexit7.i, label %.preheader6.i, !llvm.loop !35

.loopexit7.i:                                     ; preds = %72, %56
  %79 = load i64, ptr %58, align 8, !tbaa !29
  br label %80

80:                                               ; preds = %80, %.loopexit7.i
  %81 = phi i64 [ %86, %80 ], [ %79, %.loopexit7.i ]
  %82 = phi i64 [ %83, %80 ], [ 0, %.loopexit7.i ]
  %83 = add nuw nsw i64 %82, 1
  %84 = getelementptr inbounds nuw i64, ptr %58, i64 %83
  %85 = load i64, ptr %84, align 8, !tbaa !29
  %86 = add i64 %85, %81
  store i64 %86, ptr %84, align 8, !tbaa !29
  %87 = icmp eq i64 %83, 3
  br i1 %87, label %88, label %80, !llvm.loop !37

88:                                               ; preds = %80
  %89 = icmp slt i64 %53, 0
  br i1 %89, label %90, label %91

90:                                               ; preds = %88
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %53) #27
  unreachable

91:                                               ; preds = %88
  %92 = icmp samesign ugt i64 %53, 2305843009213693951
  br i1 %92, label %93, label %94

93:                                               ; preds = %91
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %53) #27
  unreachable

94:                                               ; preds = %91
  %95 = tail call ptr @calloc(i64 noundef %53, i64 noundef 8) #28
  %96 = icmp eq ptr %95, null
  br i1 %96, label %97, label %98

97:                                               ; preds = %94
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

98:                                               ; preds = %94
  %99 = icmp samesign ugt i64 %53, 1152921504606846975
  br i1 %99, label %100, label %101

100:                                              ; preds = %98
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %53) #27
  unreachable

101:                                              ; preds = %98
  %102 = tail call ptr @calloc(i64 noundef %53, i64 noundef 16) #28
  %103 = icmp eq ptr %102, null
  br i1 %103, label %104, label %105

104:                                              ; preds = %101
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

105:                                              ; preds = %101
  %106 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %107 = icmp eq ptr %106, null
  br i1 %107, label %108, label %109

108:                                              ; preds = %105
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

109:                                              ; preds = %105
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %106, ptr noundef nonnull align 1 dereferenceable(32) %58, i64 32, i1 false)
  %110 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %111 = load ptr, ptr %110, align 8, !tbaa !39
  br label %116

112:                                              ; preds = %116
  %113 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %114 = icmp eq ptr %113, null
  br i1 %114, label %115, label %.preheader5.i

115:                                              ; preds = %112
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

116:                                              ; preds = %116, %109
  %117 = phi i64 [ 0, %109 ], [ %134, %116 ]
  %118 = shl i64 %117, 4
  %119 = getelementptr inbounds i8, ptr %57, i64 %118
  %120 = load i64, ptr %119, align 8, !tbaa !29
  %121 = getelementptr inbounds i64, ptr %106, i64 %120
  %122 = load i64, ptr %121, align 8, !tbaa !29
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !29
  %124 = getelementptr i8, ptr %119, i64 8
  %125 = load i64, ptr %124, align 8, !tbaa !29
  %126 = getelementptr inbounds i64, ptr %95, i64 %122
  store i64 %125, ptr %126, align 8, !tbaa !29
  %127 = getelementptr inbounds i8, ptr %111, i64 %118
  %128 = load double, ptr %127, align 1, !noalias !40
  %129 = getelementptr inbounds nuw i8, ptr %127, i64 8
  %130 = load double, ptr %129, align 1, !noalias !40
  %131 = shl i64 %122, 4
  %132 = getelementptr inbounds i8, ptr %102, i64 %131
  store double %128, ptr %132, align 1
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 8
  store double %130, ptr %133, align 1
  %134 = add nuw nsw i64 %117, 1
  %135 = icmp eq i64 %134, %53
  br i1 %135, label %112, label %116, !llvm.loop !43

.loopexit1.i:                                     ; preds = %232, %.loopexit3.i
  %136 = phi i64 [ %145, %.loopexit3.i ], [ %233, %232 ]
  %137 = icmp eq i64 %146, 3
  br i1 %137, label %138, label %.preheader5.i, !llvm.loop !44

138:                                              ; preds = %.loopexit1.i
  %139 = getelementptr inbounds nuw i8, ptr %113, i64 24
  store i64 %136, ptr %139, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %58, ptr noundef nonnull align 1 dereferenceable(32) %113, i64 32, i1 false)
  tail call void @free(ptr noundef %113)
  tail call void @free(ptr noundef %106)
  %140 = getelementptr inbounds nuw i8, ptr %54, i64 8
  store ptr %95, ptr %140, align 8, !tbaa !45
  %141 = getelementptr inbounds nuw i8, ptr %54, i64 16
  store ptr %102, ptr %141, align 8, !tbaa !46
  %142 = getelementptr inbounds nuw i8, ptr %54, i64 40
  store i64 %136, ptr %142, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %112, %.loopexit1.i
  %143 = phi i64 [ %148, %.loopexit1.i ], [ %79, %112 ]
  %144 = phi i64 [ %146, %.loopexit1.i ], [ 0, %112 ]
  %145 = phi i64 [ %136, %.loopexit1.i ], [ 0, %112 ]
  %146 = add nuw nsw i64 %144, 1
  %147 = getelementptr inbounds nuw i64, ptr %58, i64 %146
  %148 = load i64, ptr %147, align 8, !tbaa !29
  %149 = getelementptr inbounds nuw i64, ptr %113, i64 %144
  store i64 %145, ptr %149, align 8, !tbaa !29
  %150 = icmp slt i64 %143, %148
  br i1 %150, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %151 = phi i64 [ %174, %.loopexit.i ], [ %143, %.preheader5.i ]
  %152 = icmp sgt i64 %151, %143
  br i1 %152, label %153, label %.loopexit.i

153:                                              ; preds = %.preheader4.i
  %154 = getelementptr inbounds i64, ptr %95, i64 %151
  %155 = load i64, ptr %154, align 8, !tbaa !29
  br label %156

156:                                              ; preds = %162, %153
  %157 = phi i64 [ %158, %162 ], [ %151, %153 ]
  %158 = add nsw i64 %157, -1
  %159 = getelementptr inbounds i64, ptr %95, i64 %158
  %160 = load i64, ptr %159, align 8, !tbaa !29
  %161 = icmp slt i64 %155, %160
  br i1 %161, label %162, label %.loopexit.i

162:                                              ; preds = %156
  %163 = getelementptr inbounds i64, ptr %95, i64 %157
  store i64 %160, ptr %163, align 8, !tbaa !29
  store i64 %155, ptr %159, align 8, !tbaa !29
  %164 = shl i64 %157, 4
  %165 = getelementptr inbounds i8, ptr %102, i64 %164
  %166 = load i64, ptr %165, align 1, !noalias !47
  %167 = getelementptr inbounds nuw i8, ptr %165, i64 8
  %168 = load i64, ptr %167, align 1, !noalias !47
  %169 = shl i64 %158, 4
  %170 = getelementptr inbounds i8, ptr %102, i64 %169
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 8
  %172 = load <2 x i64>, ptr %170, align 1, !noalias !50
  store <2 x i64> %172, ptr %165, align 1
  store i64 %166, ptr %170, align 1
  store i64 %168, ptr %171, align 1
  %173 = icmp sgt i64 %158, %143
  br i1 %173, label %156, label %.loopexit.i, !llvm.loop !51

.loopexit.i:                                      ; preds = %162, %156, %.preheader4.i
  %174 = add nsw i64 %151, 1
  %175 = icmp eq i64 %174, %148
  br i1 %175, label %.preheader2.i, label %.preheader4.i, !llvm.loop !52

.loopexit3.i:                                     ; preds = %210, %.preheader5.i
  %176 = phi i64 [ %145, %.preheader5.i ], [ %211, %210 ]
  %177 = icmp slt i64 %145, %176
  br i1 %177, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %210
  %178 = phi i64 [ %212, %210 ], [ %143, %.loopexit.i ]
  %179 = phi i64 [ %211, %210 ], [ %145, %.loopexit.i ]
  %180 = getelementptr inbounds i64, ptr %95, i64 %178
  %181 = load i64, ptr %180, align 8, !tbaa !29
  %182 = shl i64 %178, 4
  %183 = getelementptr inbounds i8, ptr %102, i64 %182
  %184 = load double, ptr %183, align 1, !noalias !53
  %185 = getelementptr inbounds nuw i8, ptr %183, i64 8
  %186 = load double, ptr %185, align 1, !noalias !53
  %187 = icmp sgt i64 %179, %145
  br i1 %187, label %188, label %204

188:                                              ; preds = %.preheader2.i
  %189 = add nsw i64 %179, -1
  %190 = getelementptr inbounds i64, ptr %95, i64 %189
  %191 = load i64, ptr %190, align 8, !tbaa !29
  %192 = icmp eq i64 %191, %181
  br i1 %192, label %193, label %204

193:                                              ; preds = %188
  %194 = shl i64 %189, 4
  %195 = getelementptr inbounds i8, ptr %102, i64 %194
  %196 = load double, ptr %195, align 1, !noalias !56
  %197 = getelementptr inbounds nuw i8, ptr %195, i64 8
  %198 = load double, ptr %197, align 1, !noalias !56
  %199 = insertelement <2 x double> poison, double %184, i64 0
  %200 = insertelement <2 x double> %199, double %186, i64 1
  %201 = insertelement <2 x double> poison, double %196, i64 0
  %202 = insertelement <2 x double> %201, double %198, i64 1
  %203 = fadd <2 x double> %200, %202
  store <2 x double> %203, ptr %195, align 1
  br label %210

204:                                              ; preds = %188, %.preheader2.i
  %205 = getelementptr inbounds i64, ptr %95, i64 %179
  store i64 %181, ptr %205, align 8, !tbaa !29
  %206 = shl i64 %179, 4
  %207 = getelementptr inbounds i8, ptr %102, i64 %206
  store double %184, ptr %207, align 1
  %208 = getelementptr inbounds nuw i8, ptr %207, i64 8
  store double %186, ptr %208, align 1
  %209 = add i64 %179, 1
  br label %210

210:                                              ; preds = %204, %193
  %211 = phi i64 [ %209, %204 ], [ %179, %193 ]
  %212 = add nsw i64 %178, 1
  %213 = icmp eq i64 %212, %148
  br i1 %213, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !59

.preheader.i:                                     ; preds = %.loopexit3.i, %232
  %214 = phi i64 [ %234, %232 ], [ %145, %.loopexit3.i ]
  %215 = phi i64 [ %233, %232 ], [ %145, %.loopexit3.i ]
  %216 = shl i64 %214, 4
  %217 = getelementptr inbounds i8, ptr %102, i64 %216
  %218 = load double, ptr %217, align 1, !noalias !60
  %219 = getelementptr inbounds nuw i8, ptr %217, i64 8
  %220 = load double, ptr %219, align 1, !noalias !60
  %221 = fcmp oeq double %218, 0.000000e+00
  %222 = fcmp oeq double %220, 0.000000e+00
  %223 = select i1 %221, i1 %222, i1 false
  br i1 %223, label %232, label %224

224:                                              ; preds = %.preheader.i
  %225 = getelementptr inbounds i64, ptr %95, i64 %214
  %226 = load i64, ptr %225, align 8, !tbaa !29
  %227 = getelementptr inbounds i64, ptr %95, i64 %215
  store i64 %226, ptr %227, align 8, !tbaa !29
  %228 = shl i64 %215, 4
  %229 = getelementptr inbounds i8, ptr %102, i64 %228
  store double %218, ptr %229, align 1
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 8
  store double %220, ptr %230, align 1
  %231 = add i64 %215, 1
  br label %232

232:                                              ; preds = %224, %.preheader.i
  %233 = phi i64 [ %231, %224 ], [ %215, %.preheader.i ]
  %234 = add nsw i64 %214, 1
  %235 = icmp eq i64 %234, %176
  br i1 %235, label %.loopexit1.i, label %.preheader.i, !llvm.loop !63

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, %138
  %236 = phi i64 [ %.pre, %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge ], [ %136, %138 ]
  store ptr %54, ptr @__bucle.src.12.matrix_value, align 8
  %237 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %236) #27
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %238 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 48
  %240 = load i64, ptr %239, align 8, !tbaa !64
  %241 = getelementptr inbounds nuw i8, ptr %238, i64 24
  %242 = load i64, ptr %241, align 8, !tbaa !65
  %243 = icmp slt i64 %242, 1
  br i1 %243, label %248, label %244

244:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %245 = getelementptr inbounds nuw i8, ptr %238, i64 32
  %246 = load i64, ptr %245, align 8, !tbaa !66
  %247 = icmp sgt i64 %246, 0
  br i1 %247, label %249, label %248

248:                                              ; preds = %244, %buchar_sparsematrix_finalize.specialized.1.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

249:                                              ; preds = %244
  %250 = load ptr, ptr %238, align 8, !tbaa !34
  %251 = load i64, ptr %250, align 8, !tbaa !29
  %252 = getelementptr i8, ptr %250, i64 8
  %253 = load i64, ptr %252, align 8, !tbaa !29
  %254 = getelementptr inbounds nuw i8, ptr %238, i64 8
  br label %255

255:                                              ; preds = %259, %249
  %256 = phi i64 [ %253, %249 ], [ %269, %259 ]
  %257 = phi i64 [ %251, %249 ], [ %270, %259 ]
  %258 = icmp slt i64 %257, %256
  br i1 %258, label %259, label %.loopexit.i121

259:                                              ; preds = %255
  %260 = sub i64 %256, %257
  %261 = sdiv i64 %260, 2
  %262 = add i64 %261, %257
  %263 = load ptr, ptr %254, align 8, !tbaa !45
  %264 = getelementptr inbounds i64, ptr %263, i64 %262
  %265 = load i64, ptr %264, align 8, !tbaa !29
  %266 = icmp eq i64 %265, 0
  %267 = icmp slt i64 %265, 0
  %268 = add i64 %262, 1
  %269 = select i1 %267, i64 %256, i64 %262
  %270 = select i1 %267, i64 %268, i64 %257
  br i1 %266, label %271, label %255, !llvm.loop !67

271:                                              ; preds = %259
  %272 = icmp sgt i64 %262, -1
  br i1 %272, label %273, label %.loopexit.i121

273:                                              ; preds = %271
  %274 = getelementptr inbounds nuw i8, ptr %238, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !46
  %276 = mul i64 %262, %240
  %277 = getelementptr inbounds i8, ptr %275, i64 %276
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %277, i64 %240, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i121:                                   ; preds = %255, %271
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %240, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %273, %.loopexit.i121
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %278 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load106) #27
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load109) #27
  %putchar.i122 = tail call i32 @putchar(i32 105)
  %putchar.i123 = tail call i32 @putchar(i32 10)
  %280 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 48
  %282 = load i64, ptr %281, align 8, !tbaa !64
  %283 = getelementptr inbounds nuw i8, ptr %280, i64 24
  %284 = load i64, ptr %283, align 8, !tbaa !65
  %285 = icmp slt i64 %284, 2
  br i1 %285, label %290, label %286

286:                                              ; preds = %buchar_sparsematrix_get.exit
  %287 = getelementptr inbounds nuw i8, ptr %280, i64 32
  %288 = load i64, ptr %287, align 8, !tbaa !66
  %289 = icmp sgt i64 %288, 2
  br i1 %289, label %291, label %290

290:                                              ; preds = %286, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

291:                                              ; preds = %286
  %292 = load ptr, ptr %280, align 8, !tbaa !34
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 8
  %294 = load i64, ptr %293, align 8, !tbaa !29
  %295 = getelementptr i8, ptr %292, i64 16
  %296 = load i64, ptr %295, align 8, !tbaa !29
  %297 = getelementptr inbounds nuw i8, ptr %280, i64 8
  br label %298

298:                                              ; preds = %302, %291
  %299 = phi i64 [ %296, %291 ], [ %312, %302 ]
  %300 = phi i64 [ %294, %291 ], [ %313, %302 ]
  %301 = icmp slt i64 %300, %299
  br i1 %301, label %302, label %.loopexit.i124

302:                                              ; preds = %298
  %303 = sub i64 %299, %300
  %304 = sdiv i64 %303, 2
  %305 = add i64 %304, %300
  %306 = load ptr, ptr %297, align 8, !tbaa !45
  %307 = getelementptr inbounds i64, ptr %306, i64 %305
  %308 = load i64, ptr %307, align 8, !tbaa !29
  %309 = icmp eq i64 %308, 2
  %310 = icmp slt i64 %308, 2
  %311 = add i64 %305, 1
  %312 = select i1 %310, i64 %299, i64 %305
  %313 = select i1 %310, i64 %311, i64 %300
  br i1 %309, label %314, label %298, !llvm.loop !67

314:                                              ; preds = %302
  %315 = icmp sgt i64 %305, -1
  br i1 %315, label %316, label %.loopexit.i124

316:                                              ; preds = %314
  %317 = getelementptr inbounds nuw i8, ptr %280, i64 16
  %318 = load ptr, ptr %317, align 8, !tbaa !46
  %319 = mul i64 %305, %282
  %320 = getelementptr inbounds i8, ptr %318, i64 %319
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %320, i64 %282, i1 false)
  br label %buchar_sparsematrix_get.exit125

.loopexit.i124:                                   ; preds = %298, %314
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %282, i1 false)
  br label %buchar_sparsematrix_get.exit125

buchar_sparsematrix_get.exit125:                  ; preds = %316, %.loopexit.i124
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %321 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load100) #27
  %322 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load103) #27
  %putchar.i126 = tail call i32 @putchar(i32 105)
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %323 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 48
  %325 = load i64, ptr %324, align 8, !tbaa !64
  %326 = getelementptr inbounds nuw i8, ptr %323, i64 24
  %327 = load i64, ptr %326, align 8, !tbaa !65
  %328 = icmp slt i64 %327, 3
  br i1 %328, label %333, label %329

329:                                              ; preds = %buchar_sparsematrix_get.exit125
  %330 = getelementptr inbounds nuw i8, ptr %323, i64 32
  %331 = load i64, ptr %330, align 8, !tbaa !66
  %332 = icmp sgt i64 %331, 1
  br i1 %332, label %334, label %333

333:                                              ; preds = %329, %buchar_sparsematrix_get.exit125
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #27
  unreachable

334:                                              ; preds = %329
  %335 = load ptr, ptr %323, align 8, !tbaa !34
  %336 = getelementptr inbounds nuw i8, ptr %335, i64 16
  %337 = load i64, ptr %336, align 8, !tbaa !29
  %338 = getelementptr i8, ptr %335, i64 24
  %339 = load i64, ptr %338, align 8, !tbaa !29
  %340 = getelementptr inbounds nuw i8, ptr %323, i64 8
  br label %341

341:                                              ; preds = %345, %334
  %342 = phi i64 [ %339, %334 ], [ %355, %345 ]
  %343 = phi i64 [ %337, %334 ], [ %356, %345 ]
  %344 = icmp slt i64 %343, %342
  br i1 %344, label %345, label %.loopexit.i128

345:                                              ; preds = %341
  %346 = sub i64 %342, %343
  %347 = sdiv i64 %346, 2
  %348 = add i64 %347, %343
  %349 = load ptr, ptr %340, align 8, !tbaa !45
  %350 = getelementptr inbounds i64, ptr %349, i64 %348
  %351 = load i64, ptr %350, align 8, !tbaa !29
  %352 = icmp eq i64 %351, 1
  %353 = icmp slt i64 %351, 1
  %354 = add i64 %348, 1
  %355 = select i1 %353, i64 %342, i64 %348
  %356 = select i1 %353, i64 %354, i64 %343
  br i1 %352, label %357, label %341, !llvm.loop !67

357:                                              ; preds = %345
  %358 = icmp sgt i64 %348, -1
  br i1 %358, label %359, label %.loopexit.i128

359:                                              ; preds = %357
  %360 = getelementptr inbounds nuw i8, ptr %323, i64 16
  %361 = load ptr, ptr %360, align 8, !tbaa !46
  %362 = mul i64 %348, %325
  %363 = getelementptr inbounds i8, ptr %361, i64 %362
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %363, i64 %325, i1 false)
  br label %buchar_sparsematrix_get.exit129

.loopexit.i128:                                   ; preds = %341, %357
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %325, i1 false)
  br label %buchar_sparsematrix_get.exit129

buchar_sparsematrix_get.exit129:                  ; preds = %359, %.loopexit.i128
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %364 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load94) #27
  %365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load97) #27
  %putchar.i130 = tail call i32 @putchar(i32 105)
  %putchar.i131 = tail call i32 @putchar(i32 10)
  %366 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  store double 6.000000e+00, ptr %15, align 8
  %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  store double 0.000000e+00, ptr %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx, align 8
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 48
  %368 = load i64, ptr %367, align 8, !tbaa !64
  %369 = getelementptr inbounds nuw i8, ptr %366, i64 24
  %370 = load i64, ptr %369, align 8, !tbaa !65
  %371 = icmp slt i64 %370, 2
  br i1 %371, label %376, label %372

372:                                              ; preds = %buchar_sparsematrix_get.exit129
  %373 = getelementptr inbounds nuw i8, ptr %366, i64 32
  %374 = load i64, ptr %373, align 8, !tbaa !66
  %375 = icmp sgt i64 %374, 2
  br i1 %375, label %377, label %376

376:                                              ; preds = %372, %buchar_sparsematrix_get.exit129
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

377:                                              ; preds = %372
  %378 = load ptr, ptr %366, align 8, !tbaa !34
  %379 = getelementptr inbounds nuw i8, ptr %378, i64 8
  %380 = load i64, ptr %379, align 8, !tbaa !29
  %381 = getelementptr i8, ptr %378, i64 16
  %382 = load i64, ptr %381, align 8, !tbaa !29
  %383 = getelementptr inbounds nuw i8, ptr %366, i64 8
  br label %384

384:                                              ; preds = %388, %377
  %385 = phi i64 [ %382, %377 ], [ %398, %388 ]
  %386 = phi i64 [ %380, %377 ], [ %399, %388 ]
  %387 = icmp slt i64 %386, %385
  br i1 %387, label %388, label %.loopexit.i132

388:                                              ; preds = %384
  %389 = sub i64 %385, %386
  %390 = sdiv i64 %389, 2
  %391 = add i64 %390, %386
  %392 = load ptr, ptr %383, align 8, !tbaa !45
  %393 = getelementptr inbounds i64, ptr %392, i64 %391
  %394 = load i64, ptr %393, align 8, !tbaa !29
  %395 = icmp eq i64 %394, 2
  %396 = icmp slt i64 %394, 2
  %397 = add i64 %391, 1
  %398 = select i1 %396, i64 %385, i64 %391
  %399 = select i1 %396, i64 %397, i64 %386
  br i1 %395, label %400, label %384, !llvm.loop !67

400:                                              ; preds = %388
  %401 = icmp slt i64 %391, 0
  br i1 %401, label %.loopexit.i132, label %buchar_sparsematrix_update.exit

.loopexit.i132:                                   ; preds = %384, %400
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %400
  %402 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %403 = load ptr, ptr %402, align 8, !tbaa !46
  %404 = mul i64 %391, %368
  %405 = getelementptr inbounds i8, ptr %403, i64 %404
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %405, ptr nonnull readonly align 8 %15, i64 %368, i1 false)
  %406 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %407 = getelementptr inbounds nuw i8, ptr %406, i64 48
  %408 = load i64, ptr %407, align 8, !tbaa !64
  %409 = getelementptr inbounds nuw i8, ptr %406, i64 24
  %410 = load i64, ptr %409, align 8, !tbaa !65
  %411 = icmp slt i64 %410, 2
  br i1 %411, label %416, label %412

412:                                              ; preds = %buchar_sparsematrix_update.exit
  %413 = getelementptr inbounds nuw i8, ptr %406, i64 32
  %414 = load i64, ptr %413, align 8, !tbaa !66
  %415 = icmp sgt i64 %414, 2
  br i1 %415, label %417, label %416

416:                                              ; preds = %412, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

417:                                              ; preds = %412
  %418 = load ptr, ptr %406, align 8, !tbaa !34
  %419 = getelementptr inbounds nuw i8, ptr %418, i64 8
  %420 = load i64, ptr %419, align 8, !tbaa !29
  %421 = getelementptr i8, ptr %418, i64 16
  %422 = load i64, ptr %421, align 8, !tbaa !29
  %423 = getelementptr inbounds nuw i8, ptr %406, i64 8
  br label %424

424:                                              ; preds = %428, %417
  %425 = phi i64 [ %422, %417 ], [ %438, %428 ]
  %426 = phi i64 [ %420, %417 ], [ %439, %428 ]
  %427 = icmp slt i64 %426, %425
  br i1 %427, label %428, label %.loopexit.i133

428:                                              ; preds = %424
  %429 = sub i64 %425, %426
  %430 = sdiv i64 %429, 2
  %431 = add i64 %430, %426
  %432 = load ptr, ptr %423, align 8, !tbaa !45
  %433 = getelementptr inbounds i64, ptr %432, i64 %431
  %434 = load i64, ptr %433, align 8, !tbaa !29
  %435 = icmp eq i64 %434, 2
  %436 = icmp slt i64 %434, 2
  %437 = add i64 %431, 1
  %438 = select i1 %436, i64 %425, i64 %431
  %439 = select i1 %436, i64 %437, i64 %426
  br i1 %435, label %440, label %424, !llvm.loop !67

440:                                              ; preds = %428
  %441 = icmp sgt i64 %431, -1
  br i1 %441, label %442, label %.loopexit.i133

442:                                              ; preds = %440
  %443 = getelementptr inbounds nuw i8, ptr %406, i64 16
  %444 = load ptr, ptr %443, align 8, !tbaa !46
  %445 = mul i64 %431, %408
  %446 = getelementptr inbounds i8, ptr %444, i64 %445
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %446, i64 %408, i1 false)
  br label %buchar_sparsematrix_get.exit134

.loopexit.i133:                                   ; preds = %424, %440
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %408, i1 false)
  br label %buchar_sparsematrix_get.exit134

buchar_sparsematrix_get.exit134:                  ; preds = %442, %.loopexit.i133
  %.0..0..0..fca.0.load88 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %447 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load88) #27
  %448 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load91) #27
  %putchar.i135 = tail call i32 @putchar(i32 105)
  %putchar.i136 = tail call i32 @putchar(i32 10)
  %449 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %450 = tail call ptr @buchar_sparsematrix_clone(ptr %449)
  store ptr %450, ptr @__bucle.src.6.copied, align 8
  store double 7.000000e+00, ptr %17, align 8
  %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  store double 8.000000e+00, ptr %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx, align 8
  %451 = getelementptr inbounds nuw i8, ptr %450, i64 48
  %452 = load i64, ptr %451, align 8, !tbaa !64
  %453 = getelementptr inbounds nuw i8, ptr %450, i64 24
  %454 = load i64, ptr %453, align 8, !tbaa !65
  %455 = icmp slt i64 %454, 1
  br i1 %455, label %460, label %456

456:                                              ; preds = %buchar_sparsematrix_get.exit134
  %457 = getelementptr inbounds nuw i8, ptr %450, i64 32
  %458 = load i64, ptr %457, align 8, !tbaa !66
  %459 = icmp sgt i64 %458, 0
  br i1 %459, label %461, label %460

460:                                              ; preds = %456, %buchar_sparsematrix_get.exit134
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

461:                                              ; preds = %456
  %462 = load ptr, ptr %450, align 8, !tbaa !34
  %463 = load i64, ptr %462, align 8, !tbaa !29
  %464 = getelementptr i8, ptr %462, i64 8
  %465 = load i64, ptr %464, align 8, !tbaa !29
  %466 = getelementptr inbounds nuw i8, ptr %450, i64 8
  br label %467

467:                                              ; preds = %471, %461
  %468 = phi i64 [ %465, %461 ], [ %481, %471 ]
  %469 = phi i64 [ %463, %461 ], [ %482, %471 ]
  %470 = icmp slt i64 %469, %468
  br i1 %470, label %471, label %.loopexit.i137

471:                                              ; preds = %467
  %472 = sub i64 %468, %469
  %473 = sdiv i64 %472, 2
  %474 = add i64 %473, %469
  %475 = load ptr, ptr %466, align 8, !tbaa !45
  %476 = getelementptr inbounds i64, ptr %475, i64 %474
  %477 = load i64, ptr %476, align 8, !tbaa !29
  %478 = icmp eq i64 %477, 0
  %479 = icmp slt i64 %477, 0
  %480 = add i64 %474, 1
  %481 = select i1 %479, i64 %468, i64 %474
  %482 = select i1 %479, i64 %480, i64 %469
  br i1 %478, label %483, label %467, !llvm.loop !67

483:                                              ; preds = %471
  %484 = icmp slt i64 %474, 0
  br i1 %484, label %.loopexit.i137, label %buchar_sparsematrix_update.exit138

.loopexit.i137:                                   ; preds = %467, %483
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

buchar_sparsematrix_update.exit138:               ; preds = %483
  %485 = getelementptr inbounds nuw i8, ptr %450, i64 16
  %486 = load ptr, ptr %485, align 8, !tbaa !46
  %487 = mul i64 %474, %452
  %488 = getelementptr inbounds i8, ptr %486, i64 %487
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %488, ptr nonnull readonly align 8 %17, i64 %452, i1 false)
  %489 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %490 = getelementptr inbounds nuw i8, ptr %489, i64 48
  %491 = load i64, ptr %490, align 8, !tbaa !64
  %492 = getelementptr inbounds nuw i8, ptr %489, i64 24
  %493 = load i64, ptr %492, align 8, !tbaa !65
  %494 = icmp slt i64 %493, 1
  br i1 %494, label %499, label %495

495:                                              ; preds = %buchar_sparsematrix_update.exit138
  %496 = getelementptr inbounds nuw i8, ptr %489, i64 32
  %497 = load i64, ptr %496, align 8, !tbaa !66
  %498 = icmp sgt i64 %497, 0
  br i1 %498, label %500, label %499

499:                                              ; preds = %495, %buchar_sparsematrix_update.exit138
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

500:                                              ; preds = %495
  %501 = load ptr, ptr %489, align 8, !tbaa !34
  %502 = load i64, ptr %501, align 8, !tbaa !29
  %503 = getelementptr i8, ptr %501, i64 8
  %504 = load i64, ptr %503, align 8, !tbaa !29
  %505 = getelementptr inbounds nuw i8, ptr %489, i64 8
  br label %506

506:                                              ; preds = %510, %500
  %507 = phi i64 [ %504, %500 ], [ %520, %510 ]
  %508 = phi i64 [ %502, %500 ], [ %521, %510 ]
  %509 = icmp slt i64 %508, %507
  br i1 %509, label %510, label %.loopexit.i139

510:                                              ; preds = %506
  %511 = sub i64 %507, %508
  %512 = sdiv i64 %511, 2
  %513 = add i64 %512, %508
  %514 = load ptr, ptr %505, align 8, !tbaa !45
  %515 = getelementptr inbounds i64, ptr %514, i64 %513
  %516 = load i64, ptr %515, align 8, !tbaa !29
  %517 = icmp eq i64 %516, 0
  %518 = icmp slt i64 %516, 0
  %519 = add i64 %513, 1
  %520 = select i1 %518, i64 %507, i64 %513
  %521 = select i1 %518, i64 %519, i64 %508
  br i1 %517, label %522, label %506, !llvm.loop !67

522:                                              ; preds = %510
  %523 = icmp sgt i64 %513, -1
  br i1 %523, label %524, label %.loopexit.i139

524:                                              ; preds = %522
  %525 = getelementptr inbounds nuw i8, ptr %489, i64 16
  %526 = load ptr, ptr %525, align 8, !tbaa !46
  %527 = mul i64 %513, %491
  %528 = getelementptr inbounds i8, ptr %526, i64 %527
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %18, ptr align 1 %528, i64 %491, i1 false)
  br label %buchar_sparsematrix_get.exit140

.loopexit.i139:                                   ; preds = %506, %522
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %18, i8 0, i64 %491, i1 false)
  br label %buchar_sparsematrix_get.exit140

buchar_sparsematrix_get.exit140:                  ; preds = %524, %.loopexit.i139
  %.0..0..0..fca.0.load82 = load double, ptr %18, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %18, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %529 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load82) #27
  %530 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load85) #27
  %putchar.i141 = tail call i32 @putchar(i32 105)
  %putchar.i142 = tail call i32 @putchar(i32 10)
  %531 = load ptr, ptr @__bucle.src.6.copied, align 8
  %532 = getelementptr inbounds nuw i8, ptr %531, i64 48
  %533 = load i64, ptr %532, align 8, !tbaa !64
  %534 = getelementptr inbounds nuw i8, ptr %531, i64 24
  %535 = load i64, ptr %534, align 8, !tbaa !65
  %536 = icmp slt i64 %535, 1
  br i1 %536, label %541, label %537

537:                                              ; preds = %buchar_sparsematrix_get.exit140
  %538 = getelementptr inbounds nuw i8, ptr %531, i64 32
  %539 = load i64, ptr %538, align 8, !tbaa !66
  %540 = icmp sgt i64 %539, 0
  br i1 %540, label %542, label %541

541:                                              ; preds = %537, %buchar_sparsematrix_get.exit140
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

542:                                              ; preds = %537
  %543 = load ptr, ptr %531, align 8, !tbaa !34
  %544 = load i64, ptr %543, align 8, !tbaa !29
  %545 = getelementptr i8, ptr %543, i64 8
  %546 = load i64, ptr %545, align 8, !tbaa !29
  %547 = getelementptr inbounds nuw i8, ptr %531, i64 8
  br label %548

548:                                              ; preds = %552, %542
  %549 = phi i64 [ %546, %542 ], [ %562, %552 ]
  %550 = phi i64 [ %544, %542 ], [ %563, %552 ]
  %551 = icmp slt i64 %550, %549
  br i1 %551, label %552, label %.loopexit.i143

552:                                              ; preds = %548
  %553 = sub i64 %549, %550
  %554 = sdiv i64 %553, 2
  %555 = add i64 %554, %550
  %556 = load ptr, ptr %547, align 8, !tbaa !45
  %557 = getelementptr inbounds i64, ptr %556, i64 %555
  %558 = load i64, ptr %557, align 8, !tbaa !29
  %559 = icmp eq i64 %558, 0
  %560 = icmp slt i64 %558, 0
  %561 = add i64 %555, 1
  %562 = select i1 %560, i64 %549, i64 %555
  %563 = select i1 %560, i64 %561, i64 %550
  br i1 %559, label %564, label %548, !llvm.loop !67

564:                                              ; preds = %552
  %565 = icmp sgt i64 %555, -1
  br i1 %565, label %566, label %.loopexit.i143

566:                                              ; preds = %564
  %567 = getelementptr inbounds nuw i8, ptr %531, i64 16
  %568 = load ptr, ptr %567, align 8, !tbaa !46
  %569 = mul i64 %555, %533
  %570 = getelementptr inbounds i8, ptr %568, i64 %569
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %570, i64 %533, i1 false)
  br label %buchar_sparsematrix_get.exit144

.loopexit.i143:                                   ; preds = %548, %564
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %19, i8 0, i64 %533, i1 false)
  br label %buchar_sparsematrix_get.exit144

buchar_sparsematrix_get.exit144:                  ; preds = %566, %.loopexit.i143
  %.0..0..0..fca.0.load76 = load double, ptr %19, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %571 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load76) #27
  %572 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load79) #27
  %putchar.i145 = tail call i32 @putchar(i32 105)
  %putchar.i146 = tail call i32 @putchar(i32 10)
  %573 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %574 = getelementptr inbounds nuw i8, ptr %573, i64 8
  %575 = load ptr, ptr %574, align 8, !tbaa !68
  store i64 2, ptr %575, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %573)
  %576 = load ptr, ptr %573, align 8, !tbaa !70
  %577 = getelementptr inbounds nuw i8, ptr %573, i64 32
  store double 9.000000e+00, ptr %576, align 8
  %.repack111 = getelementptr inbounds nuw i8, ptr %576, i64 8
  store double 1.000000e+01, ptr %.repack111, align 8
  %578 = load ptr, ptr %573, align 8, !tbaa !70
  %579 = load i64, ptr %577, align 8, !tbaa !71
  %580 = getelementptr inbounds i8, ptr %578, i64 %579
  store double 1.100000e+01, ptr %580, align 8
  %.repack112 = getelementptr inbounds nuw i8, ptr %580, i64 8
  store double 0.000000e+00, ptr %.repack112, align 8
  store ptr %573, ptr @__bucle.src.12.replacements, align 8
  %581 = load ptr, ptr @__bucle.src.6.copied, align 8
  %582 = load ptr, ptr %573, align 8, !tbaa !70
  %583 = load ptr, ptr %574, align 8, !tbaa !68
  %584 = load i64, ptr %583, align 8, !tbaa !29
  %585 = getelementptr inbounds nuw i8, ptr %581, i64 40
  %586 = load i64, ptr %585, align 8, !tbaa !31
  %587 = icmp eq i64 %584, %586
  br i1 %587, label %589, label %588

588:                                              ; preds = %buchar_sparsematrix_get.exit144
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.87, ptr noundef nonnull @.str.6.88, i64 noundef %586, i64 noundef %584) #27
  unreachable

589:                                              ; preds = %buchar_sparsematrix_get.exit144
  %590 = getelementptr inbounds nuw i8, ptr %581, i64 48
  %591 = load i64, ptr %590, align 8, !tbaa !64
  %592 = icmp sgt i64 %584, 0
  br i1 %592, label %593, label %buchar_sparsematrix_replace_values.exit

593:                                              ; preds = %589
  %594 = getelementptr inbounds nuw i8, ptr %581, i64 16
  %595 = and i64 %584, 1
  %596 = icmp eq i64 %584, 1
  br i1 %596, label %601, label %597

597:                                              ; preds = %593
  %598 = and i64 %584, 9223372036854775806
  br label %607

599:                                              ; preds = %607
  %600 = icmp eq i64 %595, 0
  br i1 %600, label %buchar_sparsematrix_replace_values.exit, label %601

601:                                              ; preds = %599, %593
  %602 = phi i64 [ 0, %593 ], [ %598, %599 ]
  %603 = load ptr, ptr %594, align 8, !tbaa !46
  %604 = mul i64 %602, %591
  %605 = getelementptr inbounds i8, ptr %603, i64 %604
  %606 = getelementptr inbounds i8, ptr %582, i64 %604
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %605, ptr readonly align 1 %606, i64 %591, i1 false)
  br label %buchar_sparsematrix_replace_values.exit

607:                                              ; preds = %607, %597
  %608 = phi i64 [ 0, %597 ], [ %618, %607 ]
  %609 = load ptr, ptr %594, align 8, !tbaa !46
  %610 = mul i64 %608, %591
  %611 = getelementptr inbounds i8, ptr %609, i64 %610
  %612 = getelementptr inbounds i8, ptr %582, i64 %610
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %611, ptr readonly align 1 %612, i64 %591, i1 false)
  %613 = or disjoint i64 %608, 1
  %614 = load ptr, ptr %594, align 8, !tbaa !46
  %615 = mul i64 %613, %591
  %616 = getelementptr inbounds i8, ptr %614, i64 %615
  %617 = getelementptr inbounds i8, ptr %582, i64 %615
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %616, ptr readonly align 1 %617, i64 %591, i1 false)
  %618 = add nuw i64 %608, 2
  %619 = icmp eq i64 %618, %598
  br i1 %619, label %599, label %607, !llvm.loop !72

buchar_sparsematrix_replace_values.exit:          ; preds = %589, %599, %601
  %620 = load ptr, ptr @__bucle.src.6.copied, align 8
  %621 = getelementptr inbounds nuw i8, ptr %620, i64 40
  %622 = load i64, ptr %621, align 8, !tbaa !31
  %623 = icmp sgt i64 %622, 0
  br i1 %623, label %foreach.element2.lr.ph, label %foreach.exit5

foreach.element2.lr.ph:                           ; preds = %buchar_sparsematrix_replace_values.exit
  %624 = getelementptr inbounds nuw i8, ptr %620, i64 24
  %625 = getelementptr inbounds nuw i8, ptr %620, i64 16
  %626 = getelementptr inbounds nuw i8, ptr %620, i64 48
  %627 = getelementptr inbounds nuw i8, ptr %620, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %20, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.lr.ph, %buchar_sparsematrix_entry_at.exit
  %.0333 = phi i64 [ 0, %foreach.element2.lr.ph ], [ %657, %buchar_sparsematrix_entry_at.exit ]
  %628 = load i64, ptr %624, align 8, !tbaa !65
  %629 = icmp sgt i64 %628, 0
  br i1 %629, label %630, label %buchar_sparsematrix_entry_at.exit

630:                                              ; preds = %foreach.element2
  %631 = load ptr, ptr %620, align 8, !tbaa !34
  br label %632

632:                                              ; preds = %632, %630
  %633 = phi i64 [ 0, %630 ], [ %643, %632 ]
  %634 = phi i64 [ %628, %630 ], [ %642, %632 ]
  %635 = sub i64 %634, %633
  %636 = sdiv i64 %635, 2
  %637 = add i64 %636, %633
  %638 = add i64 %637, 1
  %639 = getelementptr inbounds i64, ptr %631, i64 %638
  %640 = load i64, ptr %639, align 8, !tbaa !29
  %641 = icmp sgt i64 %640, %.0333
  %642 = select i1 %641, i64 %637, i64 %634
  %643 = select i1 %641, i64 %633, i64 %638
  %644 = icmp slt i64 %643, %642
  br i1 %644, label %632, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !73

buchar_sparsematrix_entry_at.exit:                ; preds = %632, %foreach.element2
  %645 = phi i64 [ 0, %foreach.element2 ], [ %643, %632 ]
  %646 = load ptr, ptr %625, align 8, !tbaa !46
  %647 = load i64, ptr %626, align 8, !tbaa !64
  %648 = mul i64 %647, %.0333
  %649 = getelementptr inbounds i8, ptr %646, i64 %648
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %20, ptr align 1 %649, i64 %647, i1 false)
  %650 = load ptr, ptr %627, align 8, !tbaa !45
  %651 = getelementptr inbounds nuw i64, ptr %650, i64 %.0333
  %652 = load i64, ptr %651, align 8, !tbaa !29
  %653 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %645) #27
  %putchar.i148 = tail call i32 @putchar(i32 10)
  %654 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %652) #27
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %20, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %655 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #27
  %656 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #27
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %657 = add nuw nsw i64 %.0333, 1
  %exitcond.not = icmp eq i64 %657, %622
  br i1 %exitcond.not, label %foreach.exit5, label %foreach.element2

foreach.exit5:                                    ; preds = %buchar_sparsematrix_entry_at.exit, %buchar_sparsematrix_replace_values.exit
  %658 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %659 = getelementptr inbounds nuw i8, ptr %658, i64 16
  %660 = load ptr, ptr %659, align 8, !tbaa !24
  store i64 2, ptr %660, align 8, !tbaa !29
  %661 = getelementptr inbounds nuw i8, ptr %660, i64 8
  store i64 2, ptr %661, align 8, !tbaa !29
  store ptr %658, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %21, align 8
  %662 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store i64 1, ptr %662, align 8
  store i64 12, ptr %22, align 8
  call void @buchar_sparsearray_add(ptr nonnull %658, ptr nonnull %21, ptr nonnull %22)
  %663 = load ptr, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %23, align 8
  %664 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store i64 1, ptr %664, align 8
  store i64 13, ptr %24, align 8
  call void @buchar_sparsearray_add(ptr %663, ptr nonnull %23, ptr nonnull %24)
  %665 = load ptr, ptr @__bucle.src.8.integers, align 8
  %666 = getelementptr inbounds nuw i8, ptr %665, i64 32
  %667 = load i64, ptr %666, align 8, !tbaa !30
  %668 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %669 = icmp eq i64 %667, 0
  br i1 %669, label %buchar_sparsematrix_finalize.specialized.2.exit, label %670

670:                                              ; preds = %foreach.exit5
  %671 = load ptr, ptr %665, align 8, !tbaa !33
  %672 = load ptr, ptr %668, align 8, !tbaa !34
  %673 = icmp sgt i64 %667, 0
  br i1 %673, label %.preheader6.i160, label %.loopexit7.i152

.preheader6.i160:                                 ; preds = %670, %686
  %674 = phi i64 [ %691, %686 ], [ 0, %670 ]
  %675 = shl i64 %674, 4
  %676 = getelementptr inbounds i8, ptr %671, i64 %675
  %677 = load i64, ptr %676, align 8, !tbaa !29
  %678 = icmp slt i64 %677, 0
  br i1 %678, label %685, label %679

679:                                              ; preds = %.preheader6.i160
  %680 = getelementptr i8, ptr %676, i64 8
  %681 = load i64, ptr %680, align 8, !tbaa !29
  %682 = icmp samesign ult i64 %677, 2
  %683 = icmp ult i64 %681, 2
  %684 = select i1 %682, i1 %683, i1 false
  br i1 %684, label %686, label %685

685:                                              ; preds = %679, %.preheader6.i160
  tail call void @buchar_sparse_coord_error() #27
  unreachable

686:                                              ; preds = %679
  %687 = getelementptr i64, ptr %672, i64 %677
  %688 = getelementptr i8, ptr %687, i64 8
  %689 = load i64, ptr %688, align 8, !tbaa !29
  %690 = add i64 %689, 1
  store i64 %690, ptr %688, align 8, !tbaa !29
  %691 = add nuw nsw i64 %674, 1
  %692 = icmp eq i64 %691, %667
  br i1 %692, label %.loopexit7.i152, label %.preheader6.i160, !llvm.loop !74

.loopexit7.i152:                                  ; preds = %686, %670
  %693 = load i64, ptr %672, align 8, !tbaa !29
  br label %694

694:                                              ; preds = %694, %.loopexit7.i152
  %695 = phi i64 [ %700, %694 ], [ %693, %.loopexit7.i152 ]
  %696 = phi i64 [ %697, %694 ], [ 0, %.loopexit7.i152 ]
  %697 = add nuw nsw i64 %696, 1
  %698 = getelementptr inbounds nuw i64, ptr %672, i64 %697
  %699 = load i64, ptr %698, align 8, !tbaa !29
  %700 = add i64 %699, %695
  store i64 %700, ptr %698, align 8, !tbaa !29
  %701 = icmp eq i64 %697, 2
  br i1 %701, label %702, label %694, !llvm.loop !75

702:                                              ; preds = %694
  %703 = icmp slt i64 %667, 0
  br i1 %703, label %704, label %705

704:                                              ; preds = %702
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %667) #27
  unreachable

705:                                              ; preds = %702
  %706 = icmp samesign ugt i64 %667, 2305843009213693951
  br i1 %706, label %707, label %708

707:                                              ; preds = %705
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %667) #27
  unreachable

708:                                              ; preds = %705
  %709 = tail call ptr @calloc(i64 noundef %667, i64 noundef 8) #28
  %710 = icmp eq ptr %709, null
  br i1 %710, label %711, label %712

711:                                              ; preds = %708
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

712:                                              ; preds = %708
  %713 = icmp samesign ugt i64 %667, 1152921504606846975
  br i1 %713, label %714, label %715

714:                                              ; preds = %712
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %667) #27
  unreachable

715:                                              ; preds = %712
  %716 = tail call ptr @calloc(i64 noundef %667, i64 noundef 16) #28
  %717 = icmp eq ptr %716, null
  br i1 %717, label %718, label %719

718:                                              ; preds = %715
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

719:                                              ; preds = %715
  %720 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %721 = icmp eq ptr %720, null
  br i1 %721, label %722, label %723

722:                                              ; preds = %719
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

723:                                              ; preds = %719
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %720, ptr noundef nonnull align 1 dereferenceable(24) %672, i64 24, i1 false)
  %724 = getelementptr inbounds nuw i8, ptr %665, i64 8
  %725 = load ptr, ptr %724, align 8, !tbaa !39
  br label %730

726:                                              ; preds = %730
  %727 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %728 = icmp eq ptr %727, null
  br i1 %728, label %729, label %.preheader5.i153

729:                                              ; preds = %726
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

730:                                              ; preds = %730, %723
  %731 = phi i64 [ 0, %723 ], [ %748, %730 ]
  %732 = shl i64 %731, 4
  %733 = getelementptr inbounds i8, ptr %671, i64 %732
  %734 = load i64, ptr %733, align 8, !tbaa !29
  %735 = getelementptr inbounds i64, ptr %720, i64 %734
  %736 = load i64, ptr %735, align 8, !tbaa !29
  %737 = add i64 %736, 1
  store i64 %737, ptr %735, align 8, !tbaa !29
  %738 = getelementptr i8, ptr %733, i64 8
  %739 = load i64, ptr %738, align 8, !tbaa !29
  %740 = getelementptr inbounds i64, ptr %709, i64 %736
  store i64 %739, ptr %740, align 8, !tbaa !29
  %741 = shl i64 %731, 3
  %742 = getelementptr inbounds i8, ptr %725, i64 %741
  %743 = load i64, ptr %742, align 1, !noalias !76
  %744 = sitofp i64 %743 to double
  %745 = shl i64 %736, 4
  %746 = getelementptr inbounds i8, ptr %716, i64 %745
  store double %744, ptr %746, align 1
  %747 = getelementptr inbounds nuw i8, ptr %746, i64 8
  store double 0.000000e+00, ptr %747, align 1
  %748 = add nuw nsw i64 %731, 1
  %749 = icmp eq i64 %748, %667
  br i1 %749, label %726, label %730, !llvm.loop !79

.loopexit1.i155:                                  ; preds = %846, %.loopexit3.i154
  %750 = phi i64 [ %759, %.loopexit3.i154 ], [ %847, %846 ]
  %751 = icmp eq i64 %760, 2
  br i1 %751, label %752, label %.preheader5.i153, !llvm.loop !80

752:                                              ; preds = %.loopexit1.i155
  %753 = getelementptr inbounds nuw i8, ptr %727, i64 16
  store i64 %750, ptr %753, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %672, ptr noundef nonnull align 1 dereferenceable(24) %727, i64 24, i1 false)
  tail call void @free(ptr noundef %727)
  tail call void @free(ptr noundef %720)
  %754 = getelementptr inbounds nuw i8, ptr %668, i64 8
  store ptr %709, ptr %754, align 8, !tbaa !45
  %755 = getelementptr inbounds nuw i8, ptr %668, i64 16
  store ptr %716, ptr %755, align 8, !tbaa !46
  %756 = getelementptr inbounds nuw i8, ptr %668, i64 40
  store i64 %750, ptr %756, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i153:                                 ; preds = %726, %.loopexit1.i155
  %757 = phi i64 [ %762, %.loopexit1.i155 ], [ %693, %726 ]
  %758 = phi i64 [ 1, %.loopexit1.i155 ], [ 0, %726 ]
  %759 = phi i64 [ %750, %.loopexit1.i155 ], [ 0, %726 ]
  %760 = add nuw nsw i64 %758, 1
  %761 = getelementptr inbounds nuw i64, ptr %672, i64 %760
  %762 = load i64, ptr %761, align 8, !tbaa !29
  %763 = getelementptr inbounds nuw i64, ptr %727, i64 %758
  store i64 %759, ptr %763, align 8, !tbaa !29
  %764 = icmp slt i64 %757, %762
  br i1 %764, label %.preheader4.i157, label %.loopexit3.i154

.preheader4.i157:                                 ; preds = %.preheader5.i153, %.loopexit.i158
  %765 = phi i64 [ %788, %.loopexit.i158 ], [ %757, %.preheader5.i153 ]
  %766 = icmp sgt i64 %765, %757
  br i1 %766, label %767, label %.loopexit.i158

767:                                              ; preds = %.preheader4.i157
  %768 = getelementptr inbounds i64, ptr %709, i64 %765
  %769 = load i64, ptr %768, align 8, !tbaa !29
  br label %770

770:                                              ; preds = %776, %767
  %771 = phi i64 [ %772, %776 ], [ %765, %767 ]
  %772 = add nsw i64 %771, -1
  %773 = getelementptr inbounds i64, ptr %709, i64 %772
  %774 = load i64, ptr %773, align 8, !tbaa !29
  %775 = icmp slt i64 %769, %774
  br i1 %775, label %776, label %.loopexit.i158

776:                                              ; preds = %770
  %777 = getelementptr inbounds i64, ptr %709, i64 %771
  store i64 %774, ptr %777, align 8, !tbaa !29
  store i64 %769, ptr %773, align 8, !tbaa !29
  %778 = shl i64 %771, 4
  %779 = getelementptr inbounds i8, ptr %716, i64 %778
  %780 = load i64, ptr %779, align 1, !noalias !81
  %781 = getelementptr inbounds nuw i8, ptr %779, i64 8
  %782 = load i64, ptr %781, align 1, !noalias !81
  %783 = shl i64 %772, 4
  %784 = getelementptr inbounds i8, ptr %716, i64 %783
  %785 = getelementptr inbounds nuw i8, ptr %784, i64 8
  %786 = load <2 x i64>, ptr %784, align 1, !noalias !50
  store <2 x i64> %786, ptr %779, align 1
  store i64 %780, ptr %784, align 1
  store i64 %782, ptr %785, align 1
  %787 = icmp sgt i64 %772, %757
  br i1 %787, label %770, label %.loopexit.i158, !llvm.loop !84

.loopexit.i158:                                   ; preds = %776, %770, %.preheader4.i157
  %788 = add nsw i64 %765, 1
  %789 = icmp eq i64 %788, %762
  br i1 %789, label %.preheader2.i159, label %.preheader4.i157, !llvm.loop !85

.loopexit3.i154:                                  ; preds = %824, %.preheader5.i153
  %790 = phi i64 [ %759, %.preheader5.i153 ], [ %825, %824 ]
  %791 = icmp slt i64 %759, %790
  br i1 %791, label %.preheader.i156, label %.loopexit1.i155

.preheader2.i159:                                 ; preds = %.loopexit.i158, %824
  %792 = phi i64 [ %826, %824 ], [ %757, %.loopexit.i158 ]
  %793 = phi i64 [ %825, %824 ], [ %759, %.loopexit.i158 ]
  %794 = getelementptr inbounds i64, ptr %709, i64 %792
  %795 = load i64, ptr %794, align 8, !tbaa !29
  %796 = shl i64 %792, 4
  %797 = getelementptr inbounds i8, ptr %716, i64 %796
  %798 = load double, ptr %797, align 1, !noalias !86
  %799 = getelementptr inbounds nuw i8, ptr %797, i64 8
  %800 = load double, ptr %799, align 1, !noalias !86
  %801 = icmp sgt i64 %793, %759
  br i1 %801, label %802, label %818

802:                                              ; preds = %.preheader2.i159
  %803 = add nsw i64 %793, -1
  %804 = getelementptr inbounds i64, ptr %709, i64 %803
  %805 = load i64, ptr %804, align 8, !tbaa !29
  %806 = icmp eq i64 %805, %795
  br i1 %806, label %807, label %818

807:                                              ; preds = %802
  %808 = shl i64 %803, 4
  %809 = getelementptr inbounds i8, ptr %716, i64 %808
  %810 = load double, ptr %809, align 1, !noalias !89
  %811 = getelementptr inbounds nuw i8, ptr %809, i64 8
  %812 = load double, ptr %811, align 1, !noalias !89
  %813 = insertelement <2 x double> poison, double %798, i64 0
  %814 = insertelement <2 x double> %813, double %800, i64 1
  %815 = insertelement <2 x double> poison, double %810, i64 0
  %816 = insertelement <2 x double> %815, double %812, i64 1
  %817 = fadd <2 x double> %814, %816
  store <2 x double> %817, ptr %809, align 1
  br label %824

818:                                              ; preds = %802, %.preheader2.i159
  %819 = getelementptr inbounds i64, ptr %709, i64 %793
  store i64 %795, ptr %819, align 8, !tbaa !29
  %820 = shl i64 %793, 4
  %821 = getelementptr inbounds i8, ptr %716, i64 %820
  store double %798, ptr %821, align 1
  %822 = getelementptr inbounds nuw i8, ptr %821, i64 8
  store double %800, ptr %822, align 1
  %823 = add i64 %793, 1
  br label %824

824:                                              ; preds = %818, %807
  %825 = phi i64 [ %823, %818 ], [ %793, %807 ]
  %826 = add nsw i64 %792, 1
  %827 = icmp eq i64 %826, %762
  br i1 %827, label %.loopexit3.i154, label %.preheader2.i159, !llvm.loop !92

.preheader.i156:                                  ; preds = %.loopexit3.i154, %846
  %828 = phi i64 [ %848, %846 ], [ %759, %.loopexit3.i154 ]
  %829 = phi i64 [ %847, %846 ], [ %759, %.loopexit3.i154 ]
  %830 = shl i64 %828, 4
  %831 = getelementptr inbounds i8, ptr %716, i64 %830
  %832 = load double, ptr %831, align 1, !noalias !93
  %833 = getelementptr inbounds nuw i8, ptr %831, i64 8
  %834 = load double, ptr %833, align 1, !noalias !93
  %835 = fcmp oeq double %832, 0.000000e+00
  %836 = fcmp oeq double %834, 0.000000e+00
  %837 = select i1 %835, i1 %836, i1 false
  br i1 %837, label %846, label %838

838:                                              ; preds = %.preheader.i156
  %839 = getelementptr inbounds i64, ptr %709, i64 %828
  %840 = load i64, ptr %839, align 8, !tbaa !29
  %841 = getelementptr inbounds i64, ptr %709, i64 %829
  store i64 %840, ptr %841, align 8, !tbaa !29
  %842 = shl i64 %829, 4
  %843 = getelementptr inbounds i8, ptr %716, i64 %842
  store double %832, ptr %843, align 1
  %844 = getelementptr inbounds nuw i8, ptr %843, i64 8
  store double %834, ptr %844, align 1
  %845 = add i64 %829, 1
  br label %846

846:                                              ; preds = %838, %.preheader.i156
  %847 = phi i64 [ %845, %838 ], [ %829, %.preheader.i156 ]
  %848 = add nsw i64 %828, 1
  %849 = icmp eq i64 %848, %790
  br i1 %849, label %.loopexit1.i155, label %.preheader.i156, !llvm.loop !96

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %foreach.exit5, %752
  store ptr %668, ptr @__bucle.src.13.from_integers, align 8
  %850 = getelementptr inbounds nuw i8, ptr %668, i64 48
  %851 = load i64, ptr %850, align 8, !tbaa !64
  %852 = getelementptr inbounds nuw i8, ptr %668, i64 24
  %853 = load i64, ptr %852, align 8, !tbaa !65
  %854 = icmp slt i64 %853, 1
  br i1 %854, label %859, label %855

855:                                              ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %856 = getelementptr inbounds nuw i8, ptr %668, i64 32
  %857 = load i64, ptr %856, align 8, !tbaa !66
  %858 = icmp sgt i64 %857, 1
  br i1 %858, label %860, label %859

859:                                              ; preds = %855, %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #27
  unreachable

860:                                              ; preds = %855
  %861 = load ptr, ptr %668, align 8, !tbaa !34
  %862 = load i64, ptr %861, align 8, !tbaa !29
  %863 = getelementptr i8, ptr %861, i64 8
  %864 = load i64, ptr %863, align 8, !tbaa !29
  %865 = getelementptr inbounds nuw i8, ptr %668, i64 8
  br label %866

866:                                              ; preds = %870, %860
  %867 = phi i64 [ %864, %860 ], [ %880, %870 ]
  %868 = phi i64 [ %862, %860 ], [ %881, %870 ]
  %869 = icmp slt i64 %868, %867
  br i1 %869, label %870, label %.loopexit.i161

870:                                              ; preds = %866
  %871 = sub i64 %867, %868
  %872 = sdiv i64 %871, 2
  %873 = add i64 %872, %868
  %874 = load ptr, ptr %865, align 8, !tbaa !45
  %875 = getelementptr inbounds i64, ptr %874, i64 %873
  %876 = load i64, ptr %875, align 8, !tbaa !29
  %877 = icmp eq i64 %876, 1
  %878 = icmp slt i64 %876, 1
  %879 = add i64 %873, 1
  %880 = select i1 %878, i64 %867, i64 %873
  %881 = select i1 %878, i64 %879, i64 %868
  br i1 %877, label %882, label %866, !llvm.loop !67

882:                                              ; preds = %870
  %883 = icmp sgt i64 %873, -1
  br i1 %883, label %884, label %.loopexit.i161

884:                                              ; preds = %882
  %885 = getelementptr inbounds nuw i8, ptr %668, i64 16
  %886 = load ptr, ptr %885, align 8, !tbaa !46
  %887 = mul i64 %873, %851
  %888 = getelementptr inbounds i8, ptr %886, i64 %887
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %25, ptr align 1 %888, i64 %851, i1 false)
  br label %buchar_sparsematrix_get.exit162

.loopexit.i161:                                   ; preds = %866, %882
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %25, i8 0, i64 %851, i1 false)
  br label %buchar_sparsematrix_get.exit162

buchar_sparsematrix_get.exit162:                  ; preds = %884, %.loopexit.i161
  %.0..0..0..fca.0.load62 = load double, ptr %25, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %25, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %889 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #27
  %890 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #27
  %putchar.i163 = tail call i32 @putchar(i32 105)
  %putchar.i164 = tail call i32 @putchar(i32 10)
  %891 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %892 = getelementptr inbounds nuw i8, ptr %891, i64 16
  %893 = load ptr, ptr %892, align 8, !tbaa !24
  store i64 2, ptr %893, align 8, !tbaa !29
  %894 = getelementptr inbounds nuw i8, ptr %893, i64 8
  store i64 2, ptr %894, align 8, !tbaa !29
  store ptr %891, ptr @__bucle.src.5.reals, align 8
  store i64 1, ptr %26, align 8
  %895 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 0, ptr %895, align 8
  store double 1.450000e+01, ptr %27, align 8
  call void @buchar_sparsearray_add(ptr nonnull %891, ptr nonnull %26, ptr nonnull %27)
  %896 = load ptr, ptr @__bucle.src.5.reals, align 8
  %897 = getelementptr inbounds nuw i8, ptr %896, i64 32
  %898 = load i64, ptr %897, align 8, !tbaa !30
  %899 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %900 = icmp eq i64 %898, 0
  br i1 %900, label %buchar_sparsematrix_finalize.specialized.3.exit, label %901

901:                                              ; preds = %buchar_sparsematrix_get.exit162
  %902 = load ptr, ptr %896, align 8, !tbaa !33
  %903 = load ptr, ptr %899, align 8, !tbaa !34
  %904 = icmp sgt i64 %898, 0
  br i1 %904, label %.preheader6.i173, label %.loopexit7.i165

.preheader6.i173:                                 ; preds = %901, %917
  %905 = phi i64 [ %922, %917 ], [ 0, %901 ]
  %906 = shl i64 %905, 4
  %907 = getelementptr inbounds i8, ptr %902, i64 %906
  %908 = load i64, ptr %907, align 8, !tbaa !29
  %909 = icmp slt i64 %908, 0
  br i1 %909, label %916, label %910

910:                                              ; preds = %.preheader6.i173
  %911 = getelementptr i8, ptr %907, i64 8
  %912 = load i64, ptr %911, align 8, !tbaa !29
  %913 = icmp samesign ult i64 %908, 2
  %914 = icmp ult i64 %912, 2
  %915 = select i1 %913, i1 %914, i1 false
  br i1 %915, label %917, label %916

916:                                              ; preds = %910, %.preheader6.i173
  tail call void @buchar_sparse_coord_error() #27
  unreachable

917:                                              ; preds = %910
  %918 = getelementptr i64, ptr %903, i64 %908
  %919 = getelementptr i8, ptr %918, i64 8
  %920 = load i64, ptr %919, align 8, !tbaa !29
  %921 = add i64 %920, 1
  store i64 %921, ptr %919, align 8, !tbaa !29
  %922 = add nuw nsw i64 %905, 1
  %923 = icmp eq i64 %922, %898
  br i1 %923, label %.loopexit7.i165, label %.preheader6.i173, !llvm.loop !97

.loopexit7.i165:                                  ; preds = %917, %901
  %924 = load i64, ptr %903, align 8, !tbaa !29
  br label %925

925:                                              ; preds = %925, %.loopexit7.i165
  %926 = phi i64 [ %931, %925 ], [ %924, %.loopexit7.i165 ]
  %927 = phi i64 [ %928, %925 ], [ 0, %.loopexit7.i165 ]
  %928 = add nuw nsw i64 %927, 1
  %929 = getelementptr inbounds nuw i64, ptr %903, i64 %928
  %930 = load i64, ptr %929, align 8, !tbaa !29
  %931 = add i64 %930, %926
  store i64 %931, ptr %929, align 8, !tbaa !29
  %932 = icmp eq i64 %928, 2
  br i1 %932, label %933, label %925, !llvm.loop !98

933:                                              ; preds = %925
  %934 = icmp slt i64 %898, 0
  br i1 %934, label %935, label %936

935:                                              ; preds = %933
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %898) #27
  unreachable

936:                                              ; preds = %933
  %937 = icmp samesign ugt i64 %898, 2305843009213693951
  br i1 %937, label %938, label %939

938:                                              ; preds = %936
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %898) #27
  unreachable

939:                                              ; preds = %936
  %940 = tail call ptr @calloc(i64 noundef %898, i64 noundef 8) #28
  %941 = icmp eq ptr %940, null
  br i1 %941, label %942, label %943

942:                                              ; preds = %939
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

943:                                              ; preds = %939
  %944 = icmp samesign ugt i64 %898, 1152921504606846975
  br i1 %944, label %945, label %946

945:                                              ; preds = %943
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %898) #27
  unreachable

946:                                              ; preds = %943
  %947 = tail call ptr @calloc(i64 noundef %898, i64 noundef 16) #28
  %948 = icmp eq ptr %947, null
  br i1 %948, label %949, label %950

949:                                              ; preds = %946
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

950:                                              ; preds = %946
  %951 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %952 = icmp eq ptr %951, null
  br i1 %952, label %953, label %954

953:                                              ; preds = %950
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

954:                                              ; preds = %950
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %951, ptr noundef nonnull align 1 dereferenceable(24) %903, i64 24, i1 false)
  %955 = getelementptr inbounds nuw i8, ptr %896, i64 8
  %956 = load ptr, ptr %955, align 8, !tbaa !39
  br label %961

957:                                              ; preds = %961
  %958 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %959 = icmp eq ptr %958, null
  br i1 %959, label %960, label %.preheader5.i166

960:                                              ; preds = %957
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

961:                                              ; preds = %961, %954
  %962 = phi i64 [ 0, %954 ], [ %978, %961 ]
  %963 = shl i64 %962, 4
  %964 = getelementptr inbounds i8, ptr %902, i64 %963
  %965 = load i64, ptr %964, align 8, !tbaa !29
  %966 = getelementptr inbounds i64, ptr %951, i64 %965
  %967 = load i64, ptr %966, align 8, !tbaa !29
  %968 = add i64 %967, 1
  store i64 %968, ptr %966, align 8, !tbaa !29
  %969 = getelementptr i8, ptr %964, i64 8
  %970 = load i64, ptr %969, align 8, !tbaa !29
  %971 = getelementptr inbounds i64, ptr %940, i64 %967
  store i64 %970, ptr %971, align 8, !tbaa !29
  %972 = shl i64 %962, 3
  %973 = getelementptr inbounds i8, ptr %956, i64 %972
  %974 = load double, ptr %973, align 1, !noalias !99
  %975 = shl i64 %967, 4
  %976 = getelementptr inbounds i8, ptr %947, i64 %975
  store double %974, ptr %976, align 1
  %977 = getelementptr inbounds nuw i8, ptr %976, i64 8
  store double 0.000000e+00, ptr %977, align 1
  %978 = add nuw nsw i64 %962, 1
  %979 = icmp eq i64 %978, %898
  br i1 %979, label %957, label %961, !llvm.loop !102

.loopexit1.i168:                                  ; preds = %1076, %.loopexit3.i167
  %980 = phi i64 [ %989, %.loopexit3.i167 ], [ %1077, %1076 ]
  %981 = icmp eq i64 %990, 2
  br i1 %981, label %982, label %.preheader5.i166, !llvm.loop !103

982:                                              ; preds = %.loopexit1.i168
  %983 = getelementptr inbounds nuw i8, ptr %958, i64 16
  store i64 %980, ptr %983, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %903, ptr noundef nonnull align 1 dereferenceable(24) %958, i64 24, i1 false)
  tail call void @free(ptr noundef %958)
  tail call void @free(ptr noundef %951)
  %984 = getelementptr inbounds nuw i8, ptr %899, i64 8
  store ptr %940, ptr %984, align 8, !tbaa !45
  %985 = getelementptr inbounds nuw i8, ptr %899, i64 16
  store ptr %947, ptr %985, align 8, !tbaa !46
  %986 = getelementptr inbounds nuw i8, ptr %899, i64 40
  store i64 %980, ptr %986, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.3.exit

.preheader5.i166:                                 ; preds = %957, %.loopexit1.i168
  %987 = phi i64 [ %992, %.loopexit1.i168 ], [ %924, %957 ]
  %988 = phi i64 [ 1, %.loopexit1.i168 ], [ 0, %957 ]
  %989 = phi i64 [ %980, %.loopexit1.i168 ], [ 0, %957 ]
  %990 = add nuw nsw i64 %988, 1
  %991 = getelementptr inbounds nuw i64, ptr %903, i64 %990
  %992 = load i64, ptr %991, align 8, !tbaa !29
  %993 = getelementptr inbounds nuw i64, ptr %958, i64 %988
  store i64 %989, ptr %993, align 8, !tbaa !29
  %994 = icmp slt i64 %987, %992
  br i1 %994, label %.preheader4.i170, label %.loopexit3.i167

.preheader4.i170:                                 ; preds = %.preheader5.i166, %.loopexit.i171
  %995 = phi i64 [ %1018, %.loopexit.i171 ], [ %987, %.preheader5.i166 ]
  %996 = icmp sgt i64 %995, %987
  br i1 %996, label %997, label %.loopexit.i171

997:                                              ; preds = %.preheader4.i170
  %998 = getelementptr inbounds i64, ptr %940, i64 %995
  %999 = load i64, ptr %998, align 8, !tbaa !29
  br label %1000

1000:                                             ; preds = %1006, %997
  %1001 = phi i64 [ %1002, %1006 ], [ %995, %997 ]
  %1002 = add nsw i64 %1001, -1
  %1003 = getelementptr inbounds i64, ptr %940, i64 %1002
  %1004 = load i64, ptr %1003, align 8, !tbaa !29
  %1005 = icmp slt i64 %999, %1004
  br i1 %1005, label %1006, label %.loopexit.i171

1006:                                             ; preds = %1000
  %1007 = getelementptr inbounds i64, ptr %940, i64 %1001
  store i64 %1004, ptr %1007, align 8, !tbaa !29
  store i64 %999, ptr %1003, align 8, !tbaa !29
  %1008 = shl i64 %1001, 4
  %1009 = getelementptr inbounds i8, ptr %947, i64 %1008
  %1010 = load i64, ptr %1009, align 1, !noalias !104
  %1011 = getelementptr inbounds nuw i8, ptr %1009, i64 8
  %1012 = load i64, ptr %1011, align 1, !noalias !104
  %1013 = shl i64 %1002, 4
  %1014 = getelementptr inbounds i8, ptr %947, i64 %1013
  %1015 = getelementptr inbounds nuw i8, ptr %1014, i64 8
  %1016 = load <2 x i64>, ptr %1014, align 1, !noalias !50
  store <2 x i64> %1016, ptr %1009, align 1
  store i64 %1010, ptr %1014, align 1
  store i64 %1012, ptr %1015, align 1
  %1017 = icmp sgt i64 %1002, %987
  br i1 %1017, label %1000, label %.loopexit.i171, !llvm.loop !107

.loopexit.i171:                                   ; preds = %1006, %1000, %.preheader4.i170
  %1018 = add nsw i64 %995, 1
  %1019 = icmp eq i64 %1018, %992
  br i1 %1019, label %.preheader2.i172, label %.preheader4.i170, !llvm.loop !108

.loopexit3.i167:                                  ; preds = %1054, %.preheader5.i166
  %1020 = phi i64 [ %989, %.preheader5.i166 ], [ %1055, %1054 ]
  %1021 = icmp slt i64 %989, %1020
  br i1 %1021, label %.preheader.i169, label %.loopexit1.i168

.preheader2.i172:                                 ; preds = %.loopexit.i171, %1054
  %1022 = phi i64 [ %1056, %1054 ], [ %987, %.loopexit.i171 ]
  %1023 = phi i64 [ %1055, %1054 ], [ %989, %.loopexit.i171 ]
  %1024 = getelementptr inbounds i64, ptr %940, i64 %1022
  %1025 = load i64, ptr %1024, align 8, !tbaa !29
  %1026 = shl i64 %1022, 4
  %1027 = getelementptr inbounds i8, ptr %947, i64 %1026
  %1028 = load double, ptr %1027, align 1, !noalias !109
  %1029 = getelementptr inbounds nuw i8, ptr %1027, i64 8
  %1030 = load double, ptr %1029, align 1, !noalias !109
  %1031 = icmp sgt i64 %1023, %989
  br i1 %1031, label %1032, label %1048

1032:                                             ; preds = %.preheader2.i172
  %1033 = add nsw i64 %1023, -1
  %1034 = getelementptr inbounds i64, ptr %940, i64 %1033
  %1035 = load i64, ptr %1034, align 8, !tbaa !29
  %1036 = icmp eq i64 %1035, %1025
  br i1 %1036, label %1037, label %1048

1037:                                             ; preds = %1032
  %1038 = shl i64 %1033, 4
  %1039 = getelementptr inbounds i8, ptr %947, i64 %1038
  %1040 = load double, ptr %1039, align 1, !noalias !112
  %1041 = getelementptr inbounds nuw i8, ptr %1039, i64 8
  %1042 = load double, ptr %1041, align 1, !noalias !112
  %1043 = insertelement <2 x double> poison, double %1028, i64 0
  %1044 = insertelement <2 x double> %1043, double %1030, i64 1
  %1045 = insertelement <2 x double> poison, double %1040, i64 0
  %1046 = insertelement <2 x double> %1045, double %1042, i64 1
  %1047 = fadd <2 x double> %1044, %1046
  store <2 x double> %1047, ptr %1039, align 1
  br label %1054

1048:                                             ; preds = %1032, %.preheader2.i172
  %1049 = getelementptr inbounds i64, ptr %940, i64 %1023
  store i64 %1025, ptr %1049, align 8, !tbaa !29
  %1050 = shl i64 %1023, 4
  %1051 = getelementptr inbounds i8, ptr %947, i64 %1050
  store double %1028, ptr %1051, align 1
  %1052 = getelementptr inbounds nuw i8, ptr %1051, i64 8
  store double %1030, ptr %1052, align 1
  %1053 = add i64 %1023, 1
  br label %1054

1054:                                             ; preds = %1048, %1037
  %1055 = phi i64 [ %1053, %1048 ], [ %1023, %1037 ]
  %1056 = add nsw i64 %1022, 1
  %1057 = icmp eq i64 %1056, %992
  br i1 %1057, label %.loopexit3.i167, label %.preheader2.i172, !llvm.loop !115

.preheader.i169:                                  ; preds = %.loopexit3.i167, %1076
  %1058 = phi i64 [ %1078, %1076 ], [ %989, %.loopexit3.i167 ]
  %1059 = phi i64 [ %1077, %1076 ], [ %989, %.loopexit3.i167 ]
  %1060 = shl i64 %1058, 4
  %1061 = getelementptr inbounds i8, ptr %947, i64 %1060
  %1062 = load double, ptr %1061, align 1, !noalias !116
  %1063 = getelementptr inbounds nuw i8, ptr %1061, i64 8
  %1064 = load double, ptr %1063, align 1, !noalias !116
  %1065 = fcmp oeq double %1062, 0.000000e+00
  %1066 = fcmp oeq double %1064, 0.000000e+00
  %1067 = select i1 %1065, i1 %1066, i1 false
  br i1 %1067, label %1076, label %1068

1068:                                             ; preds = %.preheader.i169
  %1069 = getelementptr inbounds i64, ptr %940, i64 %1058
  %1070 = load i64, ptr %1069, align 8, !tbaa !29
  %1071 = getelementptr inbounds i64, ptr %940, i64 %1059
  store i64 %1070, ptr %1071, align 8, !tbaa !29
  %1072 = shl i64 %1059, 4
  %1073 = getelementptr inbounds i8, ptr %947, i64 %1072
  store double %1062, ptr %1073, align 1
  %1074 = getelementptr inbounds nuw i8, ptr %1073, i64 8
  store double %1064, ptr %1074, align 1
  %1075 = add i64 %1059, 1
  br label %1076

1076:                                             ; preds = %1068, %.preheader.i169
  %1077 = phi i64 [ %1075, %1068 ], [ %1059, %.preheader.i169 ]
  %1078 = add nsw i64 %1058, 1
  %1079 = icmp eq i64 %1078, %1020
  br i1 %1079, label %.loopexit1.i168, label %.preheader.i169, !llvm.loop !119

buchar_sparsematrix_finalize.specialized.3.exit:  ; preds = %buchar_sparsematrix_get.exit162, %982
  store ptr %899, ptr @__bucle.src.10.from_reals, align 8
  %1080 = getelementptr inbounds nuw i8, ptr %899, i64 48
  %1081 = load i64, ptr %1080, align 8, !tbaa !64
  %1082 = getelementptr inbounds nuw i8, ptr %899, i64 24
  %1083 = load i64, ptr %1082, align 8, !tbaa !65
  %1084 = icmp slt i64 %1083, 2
  br i1 %1084, label %1089, label %1085

1085:                                             ; preds = %buchar_sparsematrix_finalize.specialized.3.exit
  %1086 = getelementptr inbounds nuw i8, ptr %899, i64 32
  %1087 = load i64, ptr %1086, align 8, !tbaa !66
  %1088 = icmp sgt i64 %1087, 0
  br i1 %1088, label %1090, label %1089

1089:                                             ; preds = %1085, %buchar_sparsematrix_finalize.specialized.3.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #27
  unreachable

1090:                                             ; preds = %1085
  %1091 = load ptr, ptr %899, align 8, !tbaa !34
  %1092 = getelementptr inbounds nuw i8, ptr %1091, i64 8
  %1093 = load i64, ptr %1092, align 8, !tbaa !29
  %1094 = getelementptr i8, ptr %1091, i64 16
  %1095 = load i64, ptr %1094, align 8, !tbaa !29
  %1096 = getelementptr inbounds nuw i8, ptr %899, i64 8
  br label %1097

1097:                                             ; preds = %1101, %1090
  %1098 = phi i64 [ %1095, %1090 ], [ %1111, %1101 ]
  %1099 = phi i64 [ %1093, %1090 ], [ %1112, %1101 ]
  %1100 = icmp slt i64 %1099, %1098
  br i1 %1100, label %1101, label %.loopexit.i174

1101:                                             ; preds = %1097
  %1102 = sub i64 %1098, %1099
  %1103 = sdiv i64 %1102, 2
  %1104 = add i64 %1103, %1099
  %1105 = load ptr, ptr %1096, align 8, !tbaa !45
  %1106 = getelementptr inbounds i64, ptr %1105, i64 %1104
  %1107 = load i64, ptr %1106, align 8, !tbaa !29
  %1108 = icmp eq i64 %1107, 0
  %1109 = icmp slt i64 %1107, 0
  %1110 = add i64 %1104, 1
  %1111 = select i1 %1109, i64 %1098, i64 %1104
  %1112 = select i1 %1109, i64 %1110, i64 %1099
  br i1 %1108, label %1113, label %1097, !llvm.loop !67

1113:                                             ; preds = %1101
  %1114 = icmp sgt i64 %1104, -1
  br i1 %1114, label %1115, label %.loopexit.i174

1115:                                             ; preds = %1113
  %1116 = getelementptr inbounds nuw i8, ptr %899, i64 16
  %1117 = load ptr, ptr %1116, align 8, !tbaa !46
  %1118 = mul i64 %1104, %1081
  %1119 = getelementptr inbounds i8, ptr %1117, i64 %1118
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %28, ptr align 1 %1119, i64 %1081, i1 false)
  br label %buchar_sparsematrix_get.exit175

.loopexit.i174:                                   ; preds = %1097, %1113
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %28, i8 0, i64 %1081, i1 false)
  br label %buchar_sparsematrix_get.exit175

buchar_sparsematrix_get.exit175:                  ; preds = %1115, %.loopexit.i174
  %.0..0..0..fca.0.load = load double, ptr %28, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %28, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #27
  %1121 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #27
  %putchar.i176 = tail call i32 @putchar(i32 105)
  %putchar.i177 = tail call i32 @putchar(i32 10)
  %1122 = load ptr, ptr @__bucle.src.5.build, align 8
  %1123 = icmp eq ptr %1122, null
  br i1 %1123, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_sparsematrix_get.exit175
  %hdr.i = getelementptr i8, ptr %1122, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1124 = icmp eq i64 %rc1.i, 0
  br i1 %1124, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1122, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1125 = add i32 %tid.i, -1
  %1126 = icmp ult i32 %1125, 63
  br i1 %1126, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1127 = icmp eq ptr %desc.i, null
  br i1 %1127, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1128 = icmp eq ptr %dtor.i, null
  br i1 %1128, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1122)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_sparsematrix_get.exit175, %do_release.i, %skip_dtor.i
  %1129 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %1130 = icmp eq ptr %1129, null
  br i1 %1130, label %bucle_arc_release.exit194, label %do_release.i178

do_release.i178:                                  ; preds = %bucle_arc_release.exit
  %hdr.i179 = getelementptr i8, ptr %1129, i64 -16
  %rc.i180 = load i64, ptr %hdr.i179, align 4
  %rc1.i181 = add i64 %rc.i180, -1
  store i64 %rc1.i181, ptr %hdr.i179, align 4
  %1131 = icmp eq i64 %rc1.i181, 0
  br i1 %1131, label %do_free.i182, label %bucle_arc_release.exit194

do_free.i182:                                     ; preds = %do_release.i178
  %tidp.i183 = getelementptr i8, ptr %1129, i64 -8
  %tid.i184 = load i32, ptr %tidp.i183, align 4
  %1132 = add i32 %tid.i184, -1
  %1133 = icmp ult i32 %1132, 63
  br i1 %1133, label %lookup_desc.i186, label %skip_dtor.i185

lookup_desc.i186:                                 ; preds = %do_free.i182
  %idx.i187 = zext nneg i32 %tid.i184 to i64
  %slot.i188 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i187
  %desc.i189 = load ptr, ptr %slot.i188, align 8
  %1134 = icmp eq ptr %desc.i189, null
  br i1 %1134, label %skip_dtor.i185, label %read_dtor.i190

read_dtor.i190:                                   ; preds = %lookup_desc.i186
  %dtorp.i191 = getelementptr inbounds nuw i8, ptr %desc.i189, i64 16
  %dtor.i192 = load ptr, ptr %dtorp.i191, align 8
  %1135 = icmp eq ptr %dtor.i192, null
  br i1 %1135, label %skip_dtor.i185, label %call_dtor.i193

call_dtor.i193:                                   ; preds = %read_dtor.i190
  tail call void %dtor.i192(ptr nonnull %1129)
  br label %skip_dtor.i185

skip_dtor.i185:                                   ; preds = %call_dtor.i193, %read_dtor.i190, %lookup_desc.i186, %do_free.i182
  tail call void @free(ptr %hdr.i179)
  br label %bucle_arc_release.exit194

bucle_arc_release.exit194:                        ; preds = %bucle_arc_release.exit, %do_release.i178, %skip_dtor.i185
  %1136 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1137 = icmp eq ptr %1136, null
  br i1 %1137, label %bucle_arc_release.exit211, label %do_release.i195

do_release.i195:                                  ; preds = %bucle_arc_release.exit194
  %hdr.i196 = getelementptr i8, ptr %1136, i64 -16
  %rc.i197 = load i64, ptr %hdr.i196, align 4
  %rc1.i198 = add i64 %rc.i197, -1
  store i64 %rc1.i198, ptr %hdr.i196, align 4
  %1138 = icmp eq i64 %rc1.i198, 0
  br i1 %1138, label %do_free.i199, label %bucle_arc_release.exit211

do_free.i199:                                     ; preds = %do_release.i195
  %tidp.i200 = getelementptr i8, ptr %1136, i64 -8
  %tid.i201 = load i32, ptr %tidp.i200, align 4
  %1139 = add i32 %tid.i201, -1
  %1140 = icmp ult i32 %1139, 63
  br i1 %1140, label %lookup_desc.i203, label %skip_dtor.i202

lookup_desc.i203:                                 ; preds = %do_free.i199
  %idx.i204 = zext nneg i32 %tid.i201 to i64
  %slot.i205 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i204
  %desc.i206 = load ptr, ptr %slot.i205, align 8
  %1141 = icmp eq ptr %desc.i206, null
  br i1 %1141, label %skip_dtor.i202, label %read_dtor.i207

read_dtor.i207:                                   ; preds = %lookup_desc.i203
  %dtorp.i208 = getelementptr inbounds nuw i8, ptr %desc.i206, i64 16
  %dtor.i209 = load ptr, ptr %dtorp.i208, align 8
  %1142 = icmp eq ptr %dtor.i209, null
  br i1 %1142, label %skip_dtor.i202, label %call_dtor.i210

call_dtor.i210:                                   ; preds = %read_dtor.i207
  tail call void %dtor.i209(ptr nonnull %1136)
  br label %skip_dtor.i202

skip_dtor.i202:                                   ; preds = %call_dtor.i210, %read_dtor.i207, %lookup_desc.i203, %do_free.i199
  tail call void @free(ptr %hdr.i196)
  br label %bucle_arc_release.exit211

bucle_arc_release.exit211:                        ; preds = %bucle_arc_release.exit194, %do_release.i195, %skip_dtor.i202
  %1143 = load ptr, ptr @__bucle.src.6.copied, align 8
  %1144 = icmp eq ptr %1143, null
  br i1 %1144, label %bucle_arc_release.exit228, label %do_release.i212

do_release.i212:                                  ; preds = %bucle_arc_release.exit211
  %hdr.i213 = getelementptr i8, ptr %1143, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %rc1.i215 = add i64 %rc.i214, -1
  store i64 %rc1.i215, ptr %hdr.i213, align 4
  %1145 = icmp eq i64 %rc1.i215, 0
  br i1 %1145, label %do_free.i216, label %bucle_arc_release.exit228

do_free.i216:                                     ; preds = %do_release.i212
  %tidp.i217 = getelementptr i8, ptr %1143, i64 -8
  %tid.i218 = load i32, ptr %tidp.i217, align 4
  %1146 = add i32 %tid.i218, -1
  %1147 = icmp ult i32 %1146, 63
  br i1 %1147, label %lookup_desc.i220, label %skip_dtor.i219

lookup_desc.i220:                                 ; preds = %do_free.i216
  %idx.i221 = zext nneg i32 %tid.i218 to i64
  %slot.i222 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i221
  %desc.i223 = load ptr, ptr %slot.i222, align 8
  %1148 = icmp eq ptr %desc.i223, null
  br i1 %1148, label %skip_dtor.i219, label %read_dtor.i224

read_dtor.i224:                                   ; preds = %lookup_desc.i220
  %dtorp.i225 = getelementptr inbounds nuw i8, ptr %desc.i223, i64 16
  %dtor.i226 = load ptr, ptr %dtorp.i225, align 8
  %1149 = icmp eq ptr %dtor.i226, null
  br i1 %1149, label %skip_dtor.i219, label %call_dtor.i227

call_dtor.i227:                                   ; preds = %read_dtor.i224
  tail call void %dtor.i226(ptr nonnull %1143)
  br label %skip_dtor.i219

skip_dtor.i219:                                   ; preds = %call_dtor.i227, %read_dtor.i224, %lookup_desc.i220, %do_free.i216
  tail call void @free(ptr %hdr.i213)
  br label %bucle_arc_release.exit228

bucle_arc_release.exit228:                        ; preds = %bucle_arc_release.exit211, %do_release.i212, %skip_dtor.i219
  %1150 = load ptr, ptr @__bucle.src.12.replacements, align 8
  %1151 = icmp eq ptr %1150, null
  br i1 %1151, label %bucle_arc_release.exit245, label %do_release.i229

do_release.i229:                                  ; preds = %bucle_arc_release.exit228
  %hdr.i230 = getelementptr i8, ptr %1150, i64 -16
  %rc.i231 = load i64, ptr %hdr.i230, align 4
  %rc1.i232 = add i64 %rc.i231, -1
  store i64 %rc1.i232, ptr %hdr.i230, align 4
  %1152 = icmp eq i64 %rc1.i232, 0
  br i1 %1152, label %do_free.i233, label %bucle_arc_release.exit245

do_free.i233:                                     ; preds = %do_release.i229
  %tidp.i234 = getelementptr i8, ptr %1150, i64 -8
  %tid.i235 = load i32, ptr %tidp.i234, align 4
  %1153 = add i32 %tid.i235, -1
  %1154 = icmp ult i32 %1153, 63
  br i1 %1154, label %lookup_desc.i237, label %skip_dtor.i236

lookup_desc.i237:                                 ; preds = %do_free.i233
  %idx.i238 = zext nneg i32 %tid.i235 to i64
  %slot.i239 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i238
  %desc.i240 = load ptr, ptr %slot.i239, align 8
  %1155 = icmp eq ptr %desc.i240, null
  br i1 %1155, label %skip_dtor.i236, label %read_dtor.i241

read_dtor.i241:                                   ; preds = %lookup_desc.i237
  %dtorp.i242 = getelementptr inbounds nuw i8, ptr %desc.i240, i64 16
  %dtor.i243 = load ptr, ptr %dtorp.i242, align 8
  %1156 = icmp eq ptr %dtor.i243, null
  br i1 %1156, label %skip_dtor.i236, label %call_dtor.i244

call_dtor.i244:                                   ; preds = %read_dtor.i241
  tail call void %dtor.i243(ptr nonnull %1150)
  br label %skip_dtor.i236

skip_dtor.i236:                                   ; preds = %call_dtor.i244, %read_dtor.i241, %lookup_desc.i237, %do_free.i233
  tail call void @free(ptr %hdr.i230)
  br label %bucle_arc_release.exit245

bucle_arc_release.exit245:                        ; preds = %bucle_arc_release.exit228, %do_release.i229, %skip_dtor.i236
  %1157 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1158 = icmp eq ptr %1157, null
  br i1 %1158, label %bucle_arc_release.exit262, label %do_release.i246

do_release.i246:                                  ; preds = %bucle_arc_release.exit245
  %hdr.i247 = getelementptr i8, ptr %1157, i64 -16
  %rc.i248 = load i64, ptr %hdr.i247, align 4
  %rc1.i249 = add i64 %rc.i248, -1
  store i64 %rc1.i249, ptr %hdr.i247, align 4
  %1159 = icmp eq i64 %rc1.i249, 0
  br i1 %1159, label %do_free.i250, label %bucle_arc_release.exit262

do_free.i250:                                     ; preds = %do_release.i246
  %tidp.i251 = getelementptr i8, ptr %1157, i64 -8
  %tid.i252 = load i32, ptr %tidp.i251, align 4
  %1160 = add i32 %tid.i252, -1
  %1161 = icmp ult i32 %1160, 63
  br i1 %1161, label %lookup_desc.i254, label %skip_dtor.i253

lookup_desc.i254:                                 ; preds = %do_free.i250
  %idx.i255 = zext nneg i32 %tid.i252 to i64
  %slot.i256 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i255
  %desc.i257 = load ptr, ptr %slot.i256, align 8
  %1162 = icmp eq ptr %desc.i257, null
  br i1 %1162, label %skip_dtor.i253, label %read_dtor.i258

read_dtor.i258:                                   ; preds = %lookup_desc.i254
  %dtorp.i259 = getelementptr inbounds nuw i8, ptr %desc.i257, i64 16
  %dtor.i260 = load ptr, ptr %dtorp.i259, align 8
  %1163 = icmp eq ptr %dtor.i260, null
  br i1 %1163, label %skip_dtor.i253, label %call_dtor.i261

call_dtor.i261:                                   ; preds = %read_dtor.i258
  tail call void %dtor.i260(ptr nonnull %1157)
  br label %skip_dtor.i253

skip_dtor.i253:                                   ; preds = %call_dtor.i261, %read_dtor.i258, %lookup_desc.i254, %do_free.i250
  tail call void @free(ptr %hdr.i247)
  br label %bucle_arc_release.exit262

bucle_arc_release.exit262:                        ; preds = %bucle_arc_release.exit245, %do_release.i246, %skip_dtor.i253
  %1164 = load ptr, ptr @__bucle.src.13.from_integers, align 8
  %1165 = icmp eq ptr %1164, null
  br i1 %1165, label %bucle_arc_release.exit279, label %do_release.i263

do_release.i263:                                  ; preds = %bucle_arc_release.exit262
  %hdr.i264 = getelementptr i8, ptr %1164, i64 -16
  %rc.i265 = load i64, ptr %hdr.i264, align 4
  %rc1.i266 = add i64 %rc.i265, -1
  store i64 %rc1.i266, ptr %hdr.i264, align 4
  %1166 = icmp eq i64 %rc1.i266, 0
  br i1 %1166, label %do_free.i267, label %bucle_arc_release.exit279

do_free.i267:                                     ; preds = %do_release.i263
  %tidp.i268 = getelementptr i8, ptr %1164, i64 -8
  %tid.i269 = load i32, ptr %tidp.i268, align 4
  %1167 = add i32 %tid.i269, -1
  %1168 = icmp ult i32 %1167, 63
  br i1 %1168, label %lookup_desc.i271, label %skip_dtor.i270

lookup_desc.i271:                                 ; preds = %do_free.i267
  %idx.i272 = zext nneg i32 %tid.i269 to i64
  %slot.i273 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i272
  %desc.i274 = load ptr, ptr %slot.i273, align 8
  %1169 = icmp eq ptr %desc.i274, null
  br i1 %1169, label %skip_dtor.i270, label %read_dtor.i275

read_dtor.i275:                                   ; preds = %lookup_desc.i271
  %dtorp.i276 = getelementptr inbounds nuw i8, ptr %desc.i274, i64 16
  %dtor.i277 = load ptr, ptr %dtorp.i276, align 8
  %1170 = icmp eq ptr %dtor.i277, null
  br i1 %1170, label %skip_dtor.i270, label %call_dtor.i278

call_dtor.i278:                                   ; preds = %read_dtor.i275
  tail call void %dtor.i277(ptr nonnull %1164)
  br label %skip_dtor.i270

skip_dtor.i270:                                   ; preds = %call_dtor.i278, %read_dtor.i275, %lookup_desc.i271, %do_free.i267
  tail call void @free(ptr %hdr.i264)
  br label %bucle_arc_release.exit279

bucle_arc_release.exit279:                        ; preds = %bucle_arc_release.exit262, %do_release.i263, %skip_dtor.i270
  %1171 = load ptr, ptr @__bucle.src.5.reals, align 8
  %1172 = icmp eq ptr %1171, null
  br i1 %1172, label %bucle_arc_release.exit296, label %do_release.i280

do_release.i280:                                  ; preds = %bucle_arc_release.exit279
  %hdr.i281 = getelementptr i8, ptr %1171, i64 -16
  %rc.i282 = load i64, ptr %hdr.i281, align 4
  %rc1.i283 = add i64 %rc.i282, -1
  store i64 %rc1.i283, ptr %hdr.i281, align 4
  %1173 = icmp eq i64 %rc1.i283, 0
  br i1 %1173, label %do_free.i284, label %bucle_arc_release.exit296

do_free.i284:                                     ; preds = %do_release.i280
  %tidp.i285 = getelementptr i8, ptr %1171, i64 -8
  %tid.i286 = load i32, ptr %tidp.i285, align 4
  %1174 = add i32 %tid.i286, -1
  %1175 = icmp ult i32 %1174, 63
  br i1 %1175, label %lookup_desc.i288, label %skip_dtor.i287

lookup_desc.i288:                                 ; preds = %do_free.i284
  %idx.i289 = zext nneg i32 %tid.i286 to i64
  %slot.i290 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i289
  %desc.i291 = load ptr, ptr %slot.i290, align 8
  %1176 = icmp eq ptr %desc.i291, null
  br i1 %1176, label %skip_dtor.i287, label %read_dtor.i292

read_dtor.i292:                                   ; preds = %lookup_desc.i288
  %dtorp.i293 = getelementptr inbounds nuw i8, ptr %desc.i291, i64 16
  %dtor.i294 = load ptr, ptr %dtorp.i293, align 8
  %1177 = icmp eq ptr %dtor.i294, null
  br i1 %1177, label %skip_dtor.i287, label %call_dtor.i295

call_dtor.i295:                                   ; preds = %read_dtor.i292
  tail call void %dtor.i294(ptr nonnull %1171)
  br label %skip_dtor.i287

skip_dtor.i287:                                   ; preds = %call_dtor.i295, %read_dtor.i292, %lookup_desc.i288, %do_free.i284
  tail call void @free(ptr %hdr.i281)
  br label %bucle_arc_release.exit296

bucle_arc_release.exit296:                        ; preds = %bucle_arc_release.exit279, %do_release.i280, %skip_dtor.i287
  %1178 = load ptr, ptr @__bucle.src.10.from_reals, align 8
  %1179 = icmp eq ptr %1178, null
  br i1 %1179, label %bucle_arc_release.exit313, label %do_release.i297

do_release.i297:                                  ; preds = %bucle_arc_release.exit296
  %hdr.i298 = getelementptr i8, ptr %1178, i64 -16
  %rc.i299 = load i64, ptr %hdr.i298, align 4
  %rc1.i300 = add i64 %rc.i299, -1
  store i64 %rc1.i300, ptr %hdr.i298, align 4
  %1180 = icmp eq i64 %rc1.i300, 0
  br i1 %1180, label %do_free.i301, label %bucle_arc_release.exit313

do_free.i301:                                     ; preds = %do_release.i297
  %tidp.i302 = getelementptr i8, ptr %1178, i64 -8
  %tid.i303 = load i32, ptr %tidp.i302, align 4
  %1181 = add i32 %tid.i303, -1
  %1182 = icmp ult i32 %1181, 63
  br i1 %1182, label %lookup_desc.i305, label %skip_dtor.i304

lookup_desc.i305:                                 ; preds = %do_free.i301
  %idx.i306 = zext nneg i32 %tid.i303 to i64
  %slot.i307 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i306
  %desc.i308 = load ptr, ptr %slot.i307, align 8
  %1183 = icmp eq ptr %desc.i308, null
  br i1 %1183, label %skip_dtor.i304, label %read_dtor.i309

read_dtor.i309:                                   ; preds = %lookup_desc.i305
  %dtorp.i310 = getelementptr inbounds nuw i8, ptr %desc.i308, i64 16
  %dtor.i311 = load ptr, ptr %dtorp.i310, align 8
  %1184 = icmp eq ptr %dtor.i311, null
  br i1 %1184, label %skip_dtor.i304, label %call_dtor.i312

call_dtor.i312:                                   ; preds = %read_dtor.i309
  tail call void %dtor.i311(ptr nonnull %1178)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #27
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
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #27
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.17) #27
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %1) #27
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.18) #27
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %3) #27
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.19) #27
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #27
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.30) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.31) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.33) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.31) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.159)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #5 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.160)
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
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !120
  %4 = load ptr, ptr %0, align 8, !tbaa !70
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !121
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !71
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !70
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !68
  tail call void @free(ptr noundef %14)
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #8 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !70
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #27
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #27
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !68
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !122
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !121
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !71
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !120
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #9 {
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
declare i64 @llvm.umax.i64(i64, i64) #10

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_dynarray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !68
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_commit(ptr noundef captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !122
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !68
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
  br i1 %40, label %41, label %12, !llvm.loop !123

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
  br i1 %56, label %.loopexit, label %47, !llvm.loop !124

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !70
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !71
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #27
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #27
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #28
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !70
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !121
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !68
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !29
  ret i64 %6
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #18

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #19

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = load ptr, ptr %0, align 8, !tbaa !70
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !71
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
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
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #27
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #27
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #27
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !125
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !126
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !30
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #13 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !125
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !30
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !126
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !127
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #27
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #27
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #30
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #27
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !39
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #27
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #27
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #30
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #27
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !39
  store i64 %16, ptr %10, align 8, !tbaa !127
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
  %3 = load i64, ptr %2, align 8, !tbaa !125
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !30
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !126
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %15) #27
  unreachable

20:                                               ; preds = %17
  %21 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %15) #31
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %29) #27
  unreachable

34:                                               ; preds = %31
  %35 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %29) #31
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #27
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
  store i64 %5, ptr %43, align 8, !tbaa !127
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %21) #27
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #28
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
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
define dso_local i64 @buchar_sparsematrix_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %17) #27
  unreachable

22:                                               ; preds = %19
  %23 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %17) #31
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %32) #27
  unreachable

37:                                               ; preds = %34
  %38 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %32) #31
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #27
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
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #13 {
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
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !128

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
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !129

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #27
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #27
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #28
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #27
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #28
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %84) #27
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %84) #27
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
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
  br i1 %123, label %48, label %106, !llvm.loop !130

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #27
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
  %146 = load i8, ptr %143, align 1, !noalias !131
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !131
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !131
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !131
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
  %165 = load double, ptr %143, align 1, !noalias !131
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !131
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
  br i1 %205, label %124, label %131, !llvm.loop !134

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !135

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
  %239 = load i8, ptr %236, align 1, !noalias !136
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !136
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !136
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !136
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
  %258 = load i64, ptr %236, align 1, !noalias !136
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
  %264 = load i8, ptr %262, align 1, !noalias !139
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !139
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !139
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !139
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
  %297 = load i64, ptr %296, align 1, !noalias !139
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !136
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
  br i1 %306, label %227, label %.loopexit, !llvm.loop !142

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !143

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
  %319 = load i8, ptr %316, align 1, !noalias !144
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !144
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !144
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !144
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
  %338 = load double, ptr %316, align 1, !noalias !144
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !144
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
  %357 = load i8, ptr %354, align 1, !noalias !147
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !147
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !147
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !147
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
  %376 = load double, ptr %354, align 1, !noalias !147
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
  %402 = load double, ptr %401, align 1, !noalias !147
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
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !150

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
  %435 = load i8, ptr %432, align 1, !noalias !151
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !151
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !151
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !151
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
  %454 = load double, ptr %432, align 1, !noalias !151
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !151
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
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !154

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
  br i1 %22, label %10, label %.loopexit, !llvm.loop !73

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
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.87, ptr noundef nonnull @.str.6.88, i64 noundef %6, i64 noundef %3) #27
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
  br i1 %44, label %20, label %30, !llvm.loop !72
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.114) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.161)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.3.117) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !155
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !158
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.125, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #31
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #27
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !155
  store i8 0, ptr %26, align 1, !tbaa !159
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !159
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !160
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !160
  %4 = load i64, ptr %1, align 8, !tbaa !160
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !155
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !155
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
  %3 = load ptr, ptr %2, align 8, !tbaa !155
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !161
  %4 = load i64, ptr %1, align 8, !tbaa !161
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
  %38 = load i64, ptr %34, align 8, !tbaa !160
  %39 = load i64, ptr %37, align 8, !tbaa !160
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !155
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !155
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
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!68 = !{!69, !26, i64 8}
!69 = !{!"BucharDynArray", !27, i64 0, !26, i64 8, !28, i64 16, !28, i64 24, !28, i64 32, !27, i64 40}
!70 = !{!69, !27, i64 0}
!71 = !{!69, !28, i64 32}
!72 = distinct !{!72, !36}
!73 = distinct !{!73, !36}
!74 = distinct !{!74, !36}
!75 = distinct !{!75, !38}
!76 = !{!77}
!77 = distinct !{!77, !78, !"value_at: argument 0"}
!78 = distinct !{!78, !"value_at"}
!79 = distinct !{!79, !36}
!80 = distinct !{!80, !36}
!81 = !{!82}
!82 = distinct !{!82, !83, !"value_at: argument 0"}
!83 = distinct !{!83, !"value_at"}
!84 = distinct !{!84, !36}
!85 = distinct !{!85, !36}
!86 = !{!87}
!87 = distinct !{!87, !88, !"value_at: argument 0"}
!88 = distinct !{!88, !"value_at"}
!89 = !{!90}
!90 = distinct !{!90, !91, !"value_at: argument 0"}
!91 = distinct !{!91, !"value_at"}
!92 = distinct !{!92, !36}
!93 = !{!94}
!94 = distinct !{!94, !95, !"value_at: argument 0"}
!95 = distinct !{!95, !"value_at"}
!96 = distinct !{!96, !36}
!97 = distinct !{!97, !36}
!98 = distinct !{!98, !38}
!99 = !{!100}
!100 = distinct !{!100, !101, !"value_at: argument 0"}
!101 = distinct !{!101, !"value_at"}
!102 = distinct !{!102, !36}
!103 = distinct !{!103, !36}
!104 = !{!105}
!105 = distinct !{!105, !106, !"value_at: argument 0"}
!106 = distinct !{!106, !"value_at"}
!107 = distinct !{!107, !36}
!108 = distinct !{!108, !36}
!109 = !{!110}
!110 = distinct !{!110, !111, !"value_at: argument 0"}
!111 = distinct !{!111, !"value_at"}
!112 = !{!113}
!113 = distinct !{!113, !114, !"value_at: argument 0"}
!114 = distinct !{!114, !"value_at"}
!115 = distinct !{!115, !36}
!116 = !{!117}
!117 = distinct !{!117, !118, !"value_at: argument 0"}
!118 = distinct !{!118, !"value_at"}
!119 = distinct !{!119, !36}
!120 = !{!69, !27, i64 40}
!121 = !{!69, !28, i64 24}
!122 = !{!69, !28, i64 16}
!123 = distinct !{!123, !36}
!124 = distinct !{!124, !38}
!125 = !{!25, !28, i64 24}
!126 = !{!25, !28, i64 48}
!127 = !{!25, !28, i64 40}
!128 = distinct !{!128, !36}
!129 = distinct !{!129, !38}
!130 = distinct !{!130, !36}
!131 = !{!132}
!132 = distinct !{!132, !133, !"value_at: argument 0"}
!133 = distinct !{!133, !"value_at"}
!134 = distinct !{!134, !36}
!135 = distinct !{!135, !36}
!136 = !{!137}
!137 = distinct !{!137, !138, !"value_at: argument 0"}
!138 = distinct !{!138, !"value_at"}
!139 = !{!140}
!140 = distinct !{!140, !141, !"value_at: argument 0"}
!141 = distinct !{!141, !"value_at"}
!142 = distinct !{!142, !36}
!143 = distinct !{!143, !36}
!144 = !{!145}
!145 = distinct !{!145, !146, !"value_at: argument 0"}
!146 = distinct !{!146, !"value_at"}
!147 = !{!148}
!148 = distinct !{!148, !149, !"value_at: argument 0"}
!149 = distinct !{!149, !"value_at"}
!150 = distinct !{!150, !36}
!151 = !{!152}
!152 = distinct !{!152, !153, !"value_at: argument 0"}
!153 = distinct !{!153, !"value_at"}
!154 = distinct !{!154, !36}
!155 = !{!156, !157, i64 16}
!156 = !{!"BucleString", !28, i64 0, !28, i64 8, !157, i64 16}
!157 = !{!"p1 omnipotent char", !27, i64 0}
!158 = !{!156, !28, i64 8}
!159 = !{!17, !17, i64 0}
!160 = !{!156, !28, i64 0}
!161 = !{!162, !28, i64 0}
!162 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
