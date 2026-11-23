; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%"struct.bucle_libm_rt::cpp::array" = type { [2 x i64] }
%"struct.bucle_libm_rt::BigInt.20" = type { %"struct.bucle_libm_rt::cpp::array.21" }
%"struct.bucle_libm_rt::cpp::array.21" = type { [4 x i64] }
%"struct.bucle_libm_rt::BigInt" = type { %"struct.bucle_libm_rt::cpp::array" }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.3.log = local_unnamed_addr global ptr null
@.str.lit.234 = private unnamed_addr constant [10 x i8] c"calibrate\00", align 1
@.str.lit.11 = private unnamed_addr constant [4 x i8] c"red\00", align 1
@.str.lit.15 = private unnamed_addr constant [6 x i8] c"amber\00", align 1
@.str.lit.19 = private unnamed_addr constant [6 x i8] c"green\00", align 1
@.str.lit.64 = private unnamed_addr constant [7 x i8] c"count \00", align 1
@.str.lit.81 = private unnamed_addr constant [7 x i8] c"level \00", align 1
@.str.lit.98 = private unnamed_addr constant [11 x i8] c"magnitude \00", align 1
@.str.lit.121 = private unnamed_addr constant [6 x i8] c"note \00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.17.63 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.3.97 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.101, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.101 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.102 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.23.117 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.132 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x = internal global float 0x3E70000000000000, align 4
@.str.165 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.168 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.171 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.176 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.177 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.178 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.180 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.189 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.190 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.191 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca [64 x i8], align 16
  %1 = alloca [64 x i8], align 16
  %2 = alloca [64 x i8], align 16
  store ptr null, ptr @__bucle.src.3.log, align 8
  %3 = alloca { i64, [2 x i64] }, align 8
  %4 = alloca { i64, [2 x i64] }, align 8
  %5 = alloca { i64, [2 x i64] }, align 8
  %6 = alloca { i64, [2 x i64] }, align 8
  %7 = tail call ptr @buchar_list_new(i64 8)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !44
  %10 = add i64 %9, 1
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %12 = load i64, ptr %11, align 8, !tbaa !48
  %13 = icmp slt i64 %12, %10
  br i1 %13, label %14, label %buchar_list_append_slot.exit

14:                                               ; preds = %entry
  tail call fastcc void @list_grow(ptr noundef nonnull %7, i64 noundef %10) #35
  %.pre = load i64, ptr %11, align 8, !tbaa !48
  br label %buchar_list_append_slot.exit

buchar_list_append_slot.exit:                     ; preds = %entry, %14
  %15 = phi i64 [ %12, %entry ], [ %.pre, %14 ]
  store i64 %10, ptr %8, align 8, !tbaa !44
  %16 = load ptr, ptr %7, align 8, !tbaa !49
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %18 = load i64, ptr %17, align 8, !tbaa !50
  %19 = mul i64 %18, %9
  %20 = getelementptr inbounds i8, ptr %16, i64 %19
  store i64 0, ptr %20, align 4, !tbaa !51
  %21 = add i64 %9, 2
  %22 = icmp slt i64 %15, %21
  br i1 %22, label %23, label %buchar_list_append_slot.exit7

23:                                               ; preds = %buchar_list_append_slot.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %7, i64 noundef %21) #35
  %.pre260 = load ptr, ptr %7, align 8, !tbaa !49
  %.pre261 = load i64, ptr %17, align 8, !tbaa !50
  %.pre262 = load i64, ptr %11, align 8, !tbaa !48
  br label %buchar_list_append_slot.exit7

buchar_list_append_slot.exit7:                    ; preds = %buchar_list_append_slot.exit, %23
  %24 = phi i64 [ %15, %buchar_list_append_slot.exit ], [ %.pre262, %23 ]
  %25 = phi i64 [ %18, %buchar_list_append_slot.exit ], [ %.pre261, %23 ]
  %26 = phi ptr [ %16, %buchar_list_append_slot.exit ], [ %.pre260, %23 ]
  store i64 %21, ptr %8, align 8, !tbaa !44
  %27 = mul i64 %25, %10
  %28 = getelementptr inbounds i8, ptr %26, i64 %27
  store i64 1, ptr %28, align 4, !tbaa !51
  %29 = add i64 %9, 3
  %30 = icmp slt i64 %24, %29
  br i1 %30, label %31, label %buchar_list_append_slot.exit8

31:                                               ; preds = %buchar_list_append_slot.exit7
  tail call fastcc void @list_grow(ptr noundef nonnull %7, i64 noundef %29) #35
  %.pre263 = load ptr, ptr %7, align 8, !tbaa !49
  %.pre264 = load i64, ptr %17, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit8

buchar_list_append_slot.exit8:                    ; preds = %buchar_list_append_slot.exit7, %31
  %32 = phi i64 [ %25, %buchar_list_append_slot.exit7 ], [ %.pre264, %31 ]
  %33 = phi ptr [ %26, %buchar_list_append_slot.exit7 ], [ %.pre263, %31 ]
  store i64 %29, ptr %8, align 8, !tbaa !44
  %34 = mul i64 %32, %21
  %35 = getelementptr inbounds i8, ptr %33, i64 %34
  store i64 2, ptr %35, align 4, !tbaa !51
  %36 = icmp sgt i64 %29, 0
  br i1 %36, label %foreach.element38, label %foreach.exit41

foreach.element38:                                ; preds = %buchar_list_append_slot.exit8, %bucle_arc_release.exit
  %.06191 = phi i64 [ %71, %bucle_arc_release.exit ], [ 0, %buchar_list_append_slot.exit8 ]
  %37 = load i64, ptr %8, align 8, !tbaa !44
  %38 = icmp slt i64 %.06191, %37
  br i1 %38, label %buchar_list_addr.exit, label %39

39:                                               ; preds = %foreach.element38
  tail call fastcc void @buchar_list_oob(i64 noundef %.06191, i64 noundef %37)
  unreachable

buchar_list_addr.exit:                            ; preds = %foreach.element38
  %40 = load ptr, ptr %7, align 8, !tbaa !49
  %41 = load i64, ptr %17, align 8, !tbaa !50
  %42 = mul i64 %41, %.06191
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  %44 = load i64, ptr %43, align 4
  switch i64 %44, label %do_release.i [
    i64 0, label %case.body1.i
    i64 1, label %case.body2.i
    i64 2, label %case.body3.i
  ]

case.body1.i:                                     ; preds = %buchar_list_addr.exit
  %45 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %47, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.11, i64 3, i1 false)
  %48 = load ptr, ptr %46, align 8, !tbaa !53
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 3
  store i8 0, ptr %49, align 1, !tbaa !56
  store i64 3, ptr %45, align 8, !tbaa !57
  br label %do_release.i

case.body2.i:                                     ; preds = %buchar_list_addr.exit
  %50 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %52, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.15, i64 5, i1 false)
  %53 = load ptr, ptr %51, align 8, !tbaa !53
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 5
  store i8 0, ptr %54, align 1, !tbaa !56
  store i64 5, ptr %50, align 8, !tbaa !57
  br label %do_release.i

case.body3.i:                                     ; preds = %buchar_list_addr.exit
  %55 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %57, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.19, i64 5, i1 false)
  %58 = load ptr, ptr %56, align 8, !tbaa !53
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 5
  store i8 0, ptr %59, align 1, !tbaa !56
  store i64 5, ptr %55, align 8, !tbaa !57
  br label %do_release.i

do_release.i:                                     ; preds = %case.body3.i, %case.body2.i, %case.body1.i, %buchar_list_addr.exit
  %common.ret.op.i = phi ptr [ %55, %case.body3.i ], [ %45, %case.body1.i ], [ %50, %case.body2.i ], [ undef, %buchar_list_addr.exit ]
  %60 = load i64, ptr %43, align 4
  %cond.i = icmp eq i64 %60, 2
  %61 = getelementptr inbounds nuw i8, ptr %common.ret.op.i, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !53
  %63 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %62) #36
  %putchar.i = tail call i32 @putchar(i32 32)
  %64 = select i1 %cond.i, ptr @.str.3, ptr @.str.4
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull %64) #36
  %putchar.i9 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %common.ret.op.i, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %66 = icmp eq i64 %rc1.i, 0
  br i1 %66, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %common.ret.op.i, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %67 = add i32 %tid.i, -1
  %68 = icmp ult i32 %67, 63
  br i1 %68, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %69 = icmp eq ptr %desc.i, null
  br i1 %69, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %70 = icmp eq ptr %dtor.i, null
  br i1 %70, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %common.ret.op.i)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %71 = add nuw nsw i64 %.06191, 1
  %exitcond.not = icmp eq i64 %71, %29
  br i1 %exitcond.not, label %foreach.exit41, label %foreach.element38

foreach.exit41:                                   ; preds = %bucle_arc_release.exit, %buchar_list_append_slot.exit8
  %hdr.i11 = getelementptr i8, ptr %7, i64 -16
  %rc.i12 = load i64, ptr %hdr.i11, align 4
  %rc1.i13 = add i64 %rc.i12, -1
  store i64 %rc1.i13, ptr %hdr.i11, align 4
  %72 = icmp eq i64 %rc1.i13, 0
  br i1 %72, label %do_free.i14, label %bucle_arc_release.exit26

do_free.i14:                                      ; preds = %foreach.exit41
  %tidp.i15 = getelementptr i8, ptr %7, i64 -8
  %tid.i16 = load i32, ptr %tidp.i15, align 4
  %73 = add i32 %tid.i16, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i18, label %skip_dtor.i17

lookup_desc.i18:                                  ; preds = %do_free.i14
  %idx.i19 = zext nneg i32 %tid.i16 to i64
  %slot.i20 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i19
  %desc.i21 = load ptr, ptr %slot.i20, align 8
  %75 = icmp eq ptr %desc.i21, null
  br i1 %75, label %skip_dtor.i17, label %read_dtor.i22

read_dtor.i22:                                    ; preds = %lookup_desc.i18
  %dtorp.i23 = getelementptr inbounds nuw i8, ptr %desc.i21, i64 16
  %dtor.i24 = load ptr, ptr %dtorp.i23, align 8
  %76 = icmp eq ptr %dtor.i24, null
  br i1 %76, label %skip_dtor.i17, label %call_dtor.i25

call_dtor.i25:                                    ; preds = %read_dtor.i22
  tail call void %dtor.i24(ptr nonnull %7)
  br label %skip_dtor.i17

skip_dtor.i17:                                    ; preds = %call_dtor.i25, %read_dtor.i22, %lookup_desc.i18, %do_free.i14
  tail call void @bucle_pool_free(ptr %hdr.i11)
  br label %bucle_arc_release.exit26

bucle_arc_release.exit26:                         ; preds = %foreach.exit41, %skip_dtor.i17
  %77 = tail call ptr @buchar_list_new(i64 24)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %78, align 8, !tbaa !58
  store ptr %77, ptr @__bucle.src.3.log, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false)
  %.8..8..8..sroa_idx473 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 41, ptr %.8..8..8..sroa_idx473, align 8
  %79 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %80 = load i64, ptr %79, align 8, !tbaa !44
  %81 = add i64 %80, 1
  %82 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %83 = load i64, ptr %82, align 8, !tbaa !48
  %84 = icmp slt i64 %83, %81
  br i1 %84, label %85, label %86

85:                                               ; preds = %bucle_arc_release.exit26
  tail call fastcc void @list_grow(ptr noundef nonnull %77, i64 noundef %81) #35
  br label %86

86:                                               ; preds = %85, %bucle_arc_release.exit26
  %87 = load ptr, ptr %77, align 8, !tbaa !49
  %88 = getelementptr inbounds nuw i8, ptr %77, i64 24
  %89 = load i64, ptr %88, align 8, !tbaa !50
  %90 = mul i64 %89, %80
  %91 = getelementptr inbounds i8, ptr %87, i64 %90
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %91, ptr nonnull readonly align 8 %3, i64 %89, i1 false)
  %92 = load ptr, ptr %78, align 8, !tbaa !58
  %.not.i.i = icmp eq ptr %92, null
  br i1 %.not.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit, label %do.i.i

do.i.i:                                           ; preds = %86
  tail call void %92(i64 0, ptr %91) #36
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %do.i.i, %86
  store i64 %81, ptr %79, align 8, !tbaa !44
  %93 = load ptr, ptr @__bucle.src.3.log, align 8
  %.16..sroa_idx472 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %.16..sroa_idx472, align 8
  store i64 1, ptr %4, align 8
  %.8..8..8..sroa_idx471 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store double 3.000000e+00, ptr %.8..8..8..sroa_idx471, align 8
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !44
  %96 = add i64 %95, 1
  %97 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %98 = load i64, ptr %97, align 8, !tbaa !48
  %99 = icmp slt i64 %98, %96
  br i1 %99, label %100, label %101

100:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %93, i64 noundef %96) #35
  br label %101

101:                                              ; preds = %100, %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  %102 = load ptr, ptr %93, align 8, !tbaa !49
  %103 = getelementptr inbounds nuw i8, ptr %93, i64 24
  %104 = load i64, ptr %103, align 8, !tbaa !50
  %105 = mul i64 %104, %95
  %106 = getelementptr inbounds i8, ptr %102, i64 %105
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %106, ptr nonnull readonly align 8 %4, i64 %104, i1 false)
  %107 = getelementptr inbounds nuw i8, ptr %93, i64 32
  %108 = load ptr, ptr %107, align 8, !tbaa !58
  %.not.i.i27 = icmp eq ptr %108, null
  br i1 %.not.i.i27, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit46, label %do.i.i28

do.i.i28:                                         ; preds = %101
  tail call void %108(i64 0, ptr %106) #36
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit46

__arc_elem_witness_tagged_union_int_float_complex_string.exit46: ; preds = %do.i.i28, %101
  store i64 %96, ptr %94, align 8, !tbaa !44
  %109 = load ptr, ptr @__bucle.src.3.log, align 8
  store i64 2, ptr %5, align 8
  %.8..8..8..sroa_idx470 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %.8..8..8..sroa_idx470, align 8
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load i64, ptr %110, align 8, !tbaa !44
  %112 = add i64 %111, 1
  %113 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !48
  %115 = icmp slt i64 %114, %112
  br i1 %115, label %116, label %117

116:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit46
  tail call fastcc void @list_grow(ptr noundef nonnull %109, i64 noundef %112) #35
  br label %117

117:                                              ; preds = %116, %__arc_elem_witness_tagged_union_int_float_complex_string.exit46
  %118 = load ptr, ptr %109, align 8, !tbaa !49
  %119 = getelementptr inbounds nuw i8, ptr %109, i64 24
  %120 = load i64, ptr %119, align 8, !tbaa !50
  %121 = mul i64 %120, %111
  %122 = getelementptr inbounds i8, ptr %118, i64 %121
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %122, ptr nonnull readonly align 8 %5, i64 %120, i1 false)
  %123 = getelementptr inbounds nuw i8, ptr %109, i64 32
  %124 = load ptr, ptr %123, align 8, !tbaa !58
  %.not.i.i47 = icmp eq ptr %124, null
  br i1 %.not.i.i47, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit66, label %do.i.i48

do.i.i48:                                         ; preds = %117
  tail call void %124(i64 0, ptr %122) #36
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit66

__arc_elem_witness_tagged_union_int_float_complex_string.exit66: ; preds = %do.i.i48, %117
  store i64 %112, ptr %110, align 8, !tbaa !44
  %125 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 9)
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(9) %127, ptr noundef nonnull align 1 dereferenceable(9) @.str.lit.234, i64 9, i1 false)
  %128 = load ptr, ptr %126, align 8, !tbaa !53
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 9
  store i8 0, ptr %129, align 1, !tbaa !56
  store i64 9, ptr %125, align 8, !tbaa !57
  %130 = load ptr, ptr @__bucle.src.3.log, align 8
  %.16..sroa_idx = getelementptr inbounds nuw i8, ptr %6, i64 16
  store i64 0, ptr %.16..sroa_idx, align 8
  store i64 3, ptr %6, align 8
  %.8..8..8..sroa_idx = getelementptr inbounds nuw i8, ptr %6, i64 8
  store ptr %125, ptr %.8..8..8..sroa_idx, align 8
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 8
  %132 = load i64, ptr %131, align 8, !tbaa !44
  %133 = add i64 %132, 1
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %135 = load i64, ptr %134, align 8, !tbaa !48
  %136 = icmp slt i64 %135, %133
  br i1 %136, label %137, label %138

137:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit66
  tail call fastcc void @list_grow(ptr noundef nonnull %130, i64 noundef %133) #35
  br label %138

138:                                              ; preds = %137, %__arc_elem_witness_tagged_union_int_float_complex_string.exit66
  %139 = load ptr, ptr %130, align 8, !tbaa !49
  %140 = getelementptr inbounds nuw i8, ptr %130, i64 24
  %141 = load i64, ptr %140, align 8, !tbaa !50
  %142 = mul i64 %141, %132
  %143 = getelementptr inbounds i8, ptr %139, i64 %142
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %143, ptr nonnull readonly align 8 %6, i64 %141, i1 false)
  %144 = getelementptr inbounds nuw i8, ptr %130, i64 32
  %145 = load ptr, ptr %144, align 8, !tbaa !58
  %.not.i.i67 = icmp eq ptr %145, null
  br i1 %.not.i.i67, label %do_release.i.i.i70, label %do.i.i68

do.i.i68:                                         ; preds = %138
  tail call void %145(i64 0, ptr %143) #36
  br label %do_release.i.i.i70

do_release.i.i.i70:                               ; preds = %138, %do.i.i68
  store i64 %133, ptr %131, align 8, !tbaa !44
  %hdr.i.i4.i71 = getelementptr i8, ptr %125, i64 -16
  %rc.i.i5.i72 = load i64, ptr %hdr.i.i4.i71, align 4
  %rc1.i.i.i73 = add i64 %rc.i.i5.i72, -1
  store i64 %rc1.i.i.i73, ptr %hdr.i.i4.i71, align 4
  %146 = icmp eq i64 %rc1.i.i.i73, 0
  br i1 %146, label %do_free.i.i.i74, label %bucle_arc_retain.exit

do_free.i.i.i74:                                  ; preds = %do_release.i.i.i70
  %tidp.i.i.i75 = getelementptr i8, ptr %125, i64 -8
  %tid.i.i.i76 = load i32, ptr %tidp.i.i.i75, align 4
  %147 = add i32 %tid.i.i.i76, -1
  %148 = icmp ult i32 %147, 63
  br i1 %148, label %lookup_desc.i.i.i78, label %skip_dtor.i.i.i77

lookup_desc.i.i.i78:                              ; preds = %do_free.i.i.i74
  %idx.i.i.i79 = zext nneg i32 %tid.i.i.i76 to i64
  %slot.i.i.i80 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i79
  %desc.i.i.i81 = load ptr, ptr %slot.i.i.i80, align 8
  %149 = icmp eq ptr %desc.i.i.i81, null
  br i1 %149, label %skip_dtor.i.i.i77, label %read_dtor.i.i.i82

read_dtor.i.i.i82:                                ; preds = %lookup_desc.i.i.i78
  %dtorp.i.i.i83 = getelementptr inbounds nuw i8, ptr %desc.i.i.i81, i64 16
  %dtor.i.i.i84 = load ptr, ptr %dtorp.i.i.i83, align 8
  %150 = icmp eq ptr %dtor.i.i.i84, null
  br i1 %150, label %skip_dtor.i.i.i77, label %call_dtor.i.i.i85

call_dtor.i.i.i85:                                ; preds = %read_dtor.i.i.i82
  tail call void %dtor.i.i.i84(ptr nonnull %125) #36
  br label %skip_dtor.i.i.i77

skip_dtor.i.i.i77:                                ; preds = %call_dtor.i.i.i85, %read_dtor.i.i.i82, %lookup_desc.i.i.i78, %do_free.i.i.i74
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i71)
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_release.i.i.i70, %skip_dtor.i.i.i77
  %151 = load ptr, ptr @__bucle.src.3.log, align 8
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %153 = load i64, ptr %152, align 8, !tbaa !44
  %hdr.i87 = getelementptr i8, ptr %151, i64 -16
  %rc.i88 = load i64, ptr %hdr.i87, align 8
  %154 = add i64 %rc.i88, 1
  store i64 %154, ptr %hdr.i87, align 8
  %155 = icmp sgt i64 %153, 0
  br i1 %155, label %foreach.element44.lr.ph, label %do_release.i109

foreach.element44.lr.ph:                          ; preds = %bucle_arc_retain.exit
  %156 = getelementptr inbounds nuw i8, ptr %151, i64 24
  br label %foreach.element44

foreach.element44:                                ; preds = %foreach.element44.lr.ph, %bucle_arc_release.exit108
  %.0192 = phi i64 [ 0, %foreach.element44.lr.ph ], [ %345, %bucle_arc_release.exit108 ]
  %157 = load i64, ptr %152, align 8, !tbaa !44
  %158 = icmp slt i64 %.0192, %157
  br i1 %158, label %buchar_list_addr.exit89, label %159

159:                                              ; preds = %foreach.element44
  tail call fastcc void @buchar_list_oob(i64 noundef %.0192, i64 noundef %157)
  unreachable

buchar_list_addr.exit89:                          ; preds = %foreach.element44
  %160 = load ptr, ptr %151, align 8, !tbaa !49
  %161 = load i64, ptr %156, align 8, !tbaa !50
  %162 = mul i64 %161, %.0192
  %163 = getelementptr inbounds i8, ptr %160, i64 %162
  %.sroa.0.0.copyload.i = load i64, ptr %163, align 1
  %.sroa.8.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %163, i64 8
  %.sroa.8.0.copyload.i = load i64, ptr %.sroa.8.0..sroa_idx.i, align 1
  switch i64 %.sroa.0.0.copyload.i, label %do_release.i92 [
    i64 3, label %164
    i64 0, label %variant.match.body.15.i
    i64 1, label %variant.match.body.17.i
    i64 2, label %variant.match.body.19.i
  ]

164:                                              ; preds = %buchar_list_addr.exit89
  %165 = icmp eq i64 %.sroa.8.0.copyload.i, 0
  br i1 %165, label %bucle_arc_retain.exit.i, label %do_retain.i.i1.i.i

do_retain.i.i1.i.i:                               ; preds = %164
  %166 = inttoptr i64 %.sroa.8.0.copyload.i to ptr
  %hdr.i.i2.i.i = getelementptr i8, ptr %166, i64 -16
  %rc.i.i3.i.i = load i64, ptr %hdr.i.i2.i.i, align 4
  %167 = add i64 %rc.i.i3.i.i, 2
  store i64 %167, ptr %hdr.i.i2.i.i, align 4
  br label %bucle_arc_retain.exit.i

common.ret.sink.split.i:                          ; preds = %call_dtor.i202.i, %read_dtor.i199.i, %lookup_desc.i195.i, %do_free.i191.i, %call_dtor.i133.i, %read_dtor.i130.i, %lookup_desc.i126.i, %do_free.i122.i, %call_dtor.i83.i, %read_dtor.i80.i, %lookup_desc.i76.i, %do_free.i72.i, %call_dtor.i33.i, %read_dtor.i30.i, %lookup_desc.i26.i, %do_free.i22.i
  %hdr.i188.sink.i = phi ptr [ %hdr.i119.i, %do_free.i122.i ], [ %hdr.i69.i, %do_free.i72.i ], [ %hdr.i19.i, %do_free.i22.i ], [ %hdr.i19.i, %call_dtor.i33.i ], [ %hdr.i19.i, %read_dtor.i30.i ], [ %hdr.i19.i, %lookup_desc.i26.i ], [ %hdr.i69.i, %call_dtor.i83.i ], [ %hdr.i69.i, %read_dtor.i80.i ], [ %hdr.i69.i, %lookup_desc.i76.i ], [ %hdr.i119.i, %call_dtor.i133.i ], [ %hdr.i119.i, %read_dtor.i130.i ], [ %hdr.i119.i, %lookup_desc.i126.i ], [ %hdr.i188.i, %call_dtor.i202.i ], [ %hdr.i188.i, %read_dtor.i199.i ], [ %hdr.i188.i, %lookup_desc.i195.i ], [ %hdr.i188.i, %do_free.i191.i ]
  %common.ret.op.ph.i = phi ptr [ %281, %do_free.i122.i ], [ %238, %do_free.i72.i ], [ %195, %do_free.i22.i ], [ %195, %call_dtor.i33.i ], [ %195, %read_dtor.i30.i ], [ %195, %lookup_desc.i26.i ], [ %238, %call_dtor.i83.i ], [ %238, %read_dtor.i80.i ], [ %238, %lookup_desc.i76.i ], [ %281, %call_dtor.i133.i ], [ %281, %read_dtor.i130.i ], [ %281, %lookup_desc.i126.i ], [ %317, %call_dtor.i202.i ], [ %317, %read_dtor.i199.i ], [ %317, %lookup_desc.i195.i ], [ %317, %do_free.i191.i ]
  tail call void @bucle_pool_free(ptr %hdr.i188.sink.i)
  br label %do_release.i92

variant.match.body.15.i:                          ; preds = %buchar_list_addr.exit89
  %168 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %170, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.64, i64 6, i1 false)
  %171 = load ptr, ptr %169, align 8, !tbaa !53
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 6
  store i8 0, ptr %172, align 1, !tbaa !56
  store i64 6, ptr %168, align 8, !tbaa !57
  %173 = add i64 %.sroa.8.0.copyload.i, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %174 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull dereferenceable(1) %2, i64 noundef 64, ptr noundef nonnull @.str.6.171, i64 noundef %173) #36
  %175 = sext i32 %174 to i64
  %176 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %175)
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 16
  %178 = load ptr, ptr %177, align 8, !tbaa !53
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %178, ptr nonnull readonly align 16 %2, i64 %175, i1 false)
  %179 = load ptr, ptr %177, align 8, !tbaa !53
  %180 = getelementptr inbounds i8, ptr %179, i64 %175
  store i8 0, ptr %180, align 1, !tbaa !56
  store i64 %175, ptr %176, align 8, !tbaa !57
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  %181 = load ptr, ptr %169, align 8, !tbaa !53
  %182 = load i64, ptr %168, align 8, !tbaa !57
  %183 = load ptr, ptr %177, align 8, !tbaa !53
  %184 = add i64 %182, %175
  %185 = add i64 %184, 1
  %186 = icmp slt i64 %185, 0
  br i1 %186, label %187, label %188

187:                                              ; preds = %variant.match.body.15.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.132, i64 noundef %185) #36
  unreachable

188:                                              ; preds = %variant.match.body.15.i
  %189 = tail call i64 @llvm.umax.i64(i64 %185, i64 1)
  %190 = tail call ptr @bucle_pool_malloc(i64 noundef %189) #37
  %191 = icmp eq ptr %190, null
  br i1 %191, label %192, label %bucle_string_view_concat.exit.i

192:                                              ; preds = %188
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.132) #36
  unreachable

bucle_string_view_concat.exit.i:                  ; preds = %188
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %190, ptr readonly align 1 %181, i64 %182, i1 false)
  %193 = getelementptr inbounds i8, ptr %190, i64 %182
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %193, ptr readonly align 1 %183, i64 %175, i1 false)
  %194 = getelementptr inbounds i8, ptr %190, i64 %184
  store i8 0, ptr %194, align 1, !tbaa !56
  %195 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %184)
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 16
  %197 = load ptr, ptr %196, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %197, ptr nonnull readonly align 1 %190, i64 %184, i1 false)
  %198 = load ptr, ptr %196, align 8, !tbaa !53
  %199 = getelementptr inbounds i8, ptr %198, i64 %184
  store i8 0, ptr %199, align 1, !tbaa !56
  store i64 %184, ptr %195, align 8, !tbaa !57
  tail call void @bucle_pool_free(ptr noundef nonnull %190)
  %hdr.i.i = getelementptr i8, ptr %176, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %200 = icmp eq i64 %rc1.i.i, 0
  br i1 %200, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %bucle_string_view_concat.exit.i
  %tidp.i.i = getelementptr i8, ptr %176, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %201 = add i32 %tid.i.i, -1
  %202 = icmp ult i32 %201, 63
  br i1 %202, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %203 = icmp eq ptr %desc.i.i, null
  br i1 %203, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %204 = icmp eq ptr %dtor.i.i, null
  br i1 %204, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %176)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %bucle_string_view_concat.exit.i
  %hdr.i19.i = getelementptr i8, ptr %168, i64 -16
  %rc.i20.i = load i64, ptr %hdr.i19.i, align 4
  %rc1.i21.i = add i64 %rc.i20.i, -1
  store i64 %rc1.i21.i, ptr %hdr.i19.i, align 4
  %205 = icmp eq i64 %rc1.i21.i, 0
  br i1 %205, label %do_free.i22.i, label %do_release.i92

do_free.i22.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i23.i = getelementptr i8, ptr %168, i64 -8
  %tid.i24.i = load i32, ptr %tidp.i23.i, align 4
  %206 = add i32 %tid.i24.i, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i26.i, label %common.ret.sink.split.i

lookup_desc.i26.i:                                ; preds = %do_free.i22.i
  %idx.i27.i = zext nneg i32 %tid.i24.i to i64
  %slot.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i27.i
  %desc.i29.i = load ptr, ptr %slot.i28.i, align 8
  %208 = icmp eq ptr %desc.i29.i, null
  br i1 %208, label %common.ret.sink.split.i, label %read_dtor.i30.i

read_dtor.i30.i:                                  ; preds = %lookup_desc.i26.i
  %dtorp.i31.i = getelementptr inbounds nuw i8, ptr %desc.i29.i, i64 16
  %dtor.i32.i = load ptr, ptr %dtorp.i31.i, align 8
  %209 = icmp eq ptr %dtor.i32.i, null
  br i1 %209, label %common.ret.sink.split.i, label %call_dtor.i33.i

call_dtor.i33.i:                                  ; preds = %read_dtor.i30.i
  tail call void %dtor.i32.i(ptr nonnull %168)
  br label %common.ret.sink.split.i

variant.match.body.17.i:                          ; preds = %buchar_list_addr.exit89
  %210 = bitcast i64 %.sroa.8.0.copyload.i to double
  %211 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 16
  %213 = load ptr, ptr %212, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %213, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.81, i64 6, i1 false)
  %214 = load ptr, ptr %212, align 8, !tbaa !53
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 6
  store i8 0, ptr %215, align 1, !tbaa !56
  store i64 6, ptr %211, align 8, !tbaa !57
  %216 = fmul double %210, 5.000000e-01
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #36
  %217 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull dereferenceable(1) %1, i64 noundef 64, ptr noundef nonnull @.str.17.63, double noundef %216) #36
  %218 = sext i32 %217 to i64
  %219 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %218)
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 16
  %221 = load ptr, ptr %220, align 8, !tbaa !53
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %221, ptr nonnull readonly align 16 %1, i64 %218, i1 false)
  %222 = load ptr, ptr %220, align 8, !tbaa !53
  %223 = getelementptr inbounds i8, ptr %222, i64 %218
  store i8 0, ptr %223, align 1, !tbaa !56
  store i64 %218, ptr %219, align 8, !tbaa !57
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #36
  %224 = load ptr, ptr %212, align 8, !tbaa !53
  %225 = load i64, ptr %211, align 8, !tbaa !57
  %226 = load ptr, ptr %220, align 8, !tbaa !53
  %227 = add i64 %225, %218
  %228 = add i64 %227, 1
  %229 = icmp slt i64 %228, 0
  br i1 %229, label %230, label %231

230:                                              ; preds = %variant.match.body.17.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.132, i64 noundef %228) #36
  unreachable

231:                                              ; preds = %variant.match.body.17.i
  %232 = tail call i64 @llvm.umax.i64(i64 %228, i64 1)
  %233 = tail call ptr @bucle_pool_malloc(i64 noundef %232) #37
  %234 = icmp eq ptr %233, null
  br i1 %234, label %235, label %bucle_string_view_concat.exit52.i

235:                                              ; preds = %231
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.132) #36
  unreachable

bucle_string_view_concat.exit52.i:                ; preds = %231
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %233, ptr readonly align 1 %224, i64 %225, i1 false)
  %236 = getelementptr inbounds i8, ptr %233, i64 %225
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %236, ptr readonly align 1 %226, i64 %218, i1 false)
  %237 = getelementptr inbounds i8, ptr %233, i64 %227
  store i8 0, ptr %237, align 1, !tbaa !56
  %238 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %227)
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 16
  %240 = load ptr, ptr %239, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %240, ptr nonnull readonly align 1 %233, i64 %227, i1 false)
  %241 = load ptr, ptr %239, align 8, !tbaa !53
  %242 = getelementptr inbounds i8, ptr %241, i64 %227
  store i8 0, ptr %242, align 1, !tbaa !56
  store i64 %227, ptr %238, align 8, !tbaa !57
  tail call void @bucle_pool_free(ptr noundef nonnull %233)
  %hdr.i53.i = getelementptr i8, ptr %219, i64 -16
  %rc.i54.i = load i64, ptr %hdr.i53.i, align 4
  %rc1.i55.i = add i64 %rc.i54.i, -1
  store i64 %rc1.i55.i, ptr %hdr.i53.i, align 4
  %243 = icmp eq i64 %rc1.i55.i, 0
  br i1 %243, label %do_free.i56.i, label %bucle_arc_release.exit68.i

do_free.i56.i:                                    ; preds = %bucle_string_view_concat.exit52.i
  %tidp.i57.i = getelementptr i8, ptr %219, i64 -8
  %tid.i58.i = load i32, ptr %tidp.i57.i, align 4
  %244 = add i32 %tid.i58.i, -1
  %245 = icmp ult i32 %244, 63
  br i1 %245, label %lookup_desc.i60.i, label %skip_dtor.i59.i

lookup_desc.i60.i:                                ; preds = %do_free.i56.i
  %idx.i61.i = zext nneg i32 %tid.i58.i to i64
  %slot.i62.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i61.i
  %desc.i63.i = load ptr, ptr %slot.i62.i, align 8
  %246 = icmp eq ptr %desc.i63.i, null
  br i1 %246, label %skip_dtor.i59.i, label %read_dtor.i64.i

read_dtor.i64.i:                                  ; preds = %lookup_desc.i60.i
  %dtorp.i65.i = getelementptr inbounds nuw i8, ptr %desc.i63.i, i64 16
  %dtor.i66.i = load ptr, ptr %dtorp.i65.i, align 8
  %247 = icmp eq ptr %dtor.i66.i, null
  br i1 %247, label %skip_dtor.i59.i, label %call_dtor.i67.i

call_dtor.i67.i:                                  ; preds = %read_dtor.i64.i
  tail call void %dtor.i66.i(ptr nonnull %219)
  br label %skip_dtor.i59.i

skip_dtor.i59.i:                                  ; preds = %call_dtor.i67.i, %read_dtor.i64.i, %lookup_desc.i60.i, %do_free.i56.i
  tail call void @bucle_pool_free(ptr %hdr.i53.i)
  br label %bucle_arc_release.exit68.i

bucle_arc_release.exit68.i:                       ; preds = %skip_dtor.i59.i, %bucle_string_view_concat.exit52.i
  %hdr.i69.i = getelementptr i8, ptr %211, i64 -16
  %rc.i70.i = load i64, ptr %hdr.i69.i, align 4
  %rc1.i71.i = add i64 %rc.i70.i, -1
  store i64 %rc1.i71.i, ptr %hdr.i69.i, align 4
  %248 = icmp eq i64 %rc1.i71.i, 0
  br i1 %248, label %do_free.i72.i, label %do_release.i92

do_free.i72.i:                                    ; preds = %bucle_arc_release.exit68.i
  %tidp.i73.i = getelementptr i8, ptr %211, i64 -8
  %tid.i74.i = load i32, ptr %tidp.i73.i, align 4
  %249 = add i32 %tid.i74.i, -1
  %250 = icmp ult i32 %249, 63
  br i1 %250, label %lookup_desc.i76.i, label %common.ret.sink.split.i

lookup_desc.i76.i:                                ; preds = %do_free.i72.i
  %idx.i77.i = zext nneg i32 %tid.i74.i to i64
  %slot.i78.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i77.i
  %desc.i79.i = load ptr, ptr %slot.i78.i, align 8
  %251 = icmp eq ptr %desc.i79.i, null
  br i1 %251, label %common.ret.sink.split.i, label %read_dtor.i80.i

read_dtor.i80.i:                                  ; preds = %lookup_desc.i76.i
  %dtorp.i81.i = getelementptr inbounds nuw i8, ptr %desc.i79.i, i64 16
  %dtor.i82.i = load ptr, ptr %dtorp.i81.i, align 8
  %252 = icmp eq ptr %dtor.i82.i, null
  br i1 %252, label %common.ret.sink.split.i, label %call_dtor.i83.i

call_dtor.i83.i:                                  ; preds = %read_dtor.i80.i
  tail call void %dtor.i82.i(ptr nonnull %211)
  br label %common.ret.sink.split.i

variant.match.body.19.i:                          ; preds = %buchar_list_addr.exit89
  %.sroa.18.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %163, i64 16
  %.sroa.18.0.copyload.i = load double, ptr %.sroa.18.0..sroa_idx.i, align 1
  %253 = bitcast i64 %.sroa.8.0.copyload.i to double
  %254 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 10)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %256, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.98, i64 10, i1 false)
  %257 = load ptr, ptr %255, align 8, !tbaa !53
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 10
  store i8 0, ptr %258, align 1, !tbaa !56
  store i64 10, ptr %254, align 8, !tbaa !57
  %259 = tail call noundef double @bucle_libm_hypot(double noundef %253, double noundef %.sroa.18.0.copyload.i) #38
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #36
  %260 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull dereferenceable(1) %0, i64 noundef 64, ptr noundef nonnull @.str.17.63, double noundef %259) #36
  %261 = sext i32 %260 to i64
  %262 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %261)
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 16
  %264 = load ptr, ptr %263, align 8, !tbaa !53
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %264, ptr nonnull readonly align 16 %0, i64 %261, i1 false)
  %265 = load ptr, ptr %263, align 8, !tbaa !53
  %266 = getelementptr inbounds i8, ptr %265, i64 %261
  store i8 0, ptr %266, align 1, !tbaa !56
  store i64 %261, ptr %262, align 8, !tbaa !57
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #36
  %267 = load ptr, ptr %255, align 8, !tbaa !53
  %268 = load i64, ptr %254, align 8, !tbaa !57
  %269 = load ptr, ptr %263, align 8, !tbaa !53
  %270 = add i64 %268, %261
  %271 = add i64 %270, 1
  %272 = icmp slt i64 %271, 0
  br i1 %272, label %273, label %274

273:                                              ; preds = %variant.match.body.19.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.132, i64 noundef %271) #36
  unreachable

274:                                              ; preds = %variant.match.body.19.i
  %275 = tail call i64 @llvm.umax.i64(i64 %271, i64 1)
  %276 = tail call ptr @bucle_pool_malloc(i64 noundef %275) #37
  %277 = icmp eq ptr %276, null
  br i1 %277, label %278, label %bucle_string_view_concat.exit102.i

278:                                              ; preds = %274
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.132) #36
  unreachable

bucle_string_view_concat.exit102.i:               ; preds = %274
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %276, ptr readonly align 1 %267, i64 %268, i1 false)
  %279 = getelementptr inbounds i8, ptr %276, i64 %268
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %279, ptr readonly align 1 %269, i64 %261, i1 false)
  %280 = getelementptr inbounds i8, ptr %276, i64 %270
  store i8 0, ptr %280, align 1, !tbaa !56
  %281 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %270)
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %283, ptr nonnull readonly align 1 %276, i64 %270, i1 false)
  %284 = load ptr, ptr %282, align 8, !tbaa !53
  %285 = getelementptr inbounds i8, ptr %284, i64 %270
  store i8 0, ptr %285, align 1, !tbaa !56
  store i64 %270, ptr %281, align 8, !tbaa !57
  tail call void @bucle_pool_free(ptr noundef nonnull %276)
  %hdr.i103.i = getelementptr i8, ptr %262, i64 -16
  %rc.i104.i = load i64, ptr %hdr.i103.i, align 4
  %rc1.i105.i = add i64 %rc.i104.i, -1
  store i64 %rc1.i105.i, ptr %hdr.i103.i, align 4
  %286 = icmp eq i64 %rc1.i105.i, 0
  br i1 %286, label %do_free.i106.i, label %bucle_arc_release.exit118.i

do_free.i106.i:                                   ; preds = %bucle_string_view_concat.exit102.i
  %tidp.i107.i = getelementptr i8, ptr %262, i64 -8
  %tid.i108.i = load i32, ptr %tidp.i107.i, align 4
  %287 = add i32 %tid.i108.i, -1
  %288 = icmp ult i32 %287, 63
  br i1 %288, label %lookup_desc.i110.i, label %skip_dtor.i109.i

lookup_desc.i110.i:                               ; preds = %do_free.i106.i
  %idx.i111.i = zext nneg i32 %tid.i108.i to i64
  %slot.i112.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111.i
  %desc.i113.i = load ptr, ptr %slot.i112.i, align 8
  %289 = icmp eq ptr %desc.i113.i, null
  br i1 %289, label %skip_dtor.i109.i, label %read_dtor.i114.i

read_dtor.i114.i:                                 ; preds = %lookup_desc.i110.i
  %dtorp.i115.i = getelementptr inbounds nuw i8, ptr %desc.i113.i, i64 16
  %dtor.i116.i = load ptr, ptr %dtorp.i115.i, align 8
  %290 = icmp eq ptr %dtor.i116.i, null
  br i1 %290, label %skip_dtor.i109.i, label %call_dtor.i117.i

call_dtor.i117.i:                                 ; preds = %read_dtor.i114.i
  tail call void %dtor.i116.i(ptr nonnull %262)
  br label %skip_dtor.i109.i

skip_dtor.i109.i:                                 ; preds = %call_dtor.i117.i, %read_dtor.i114.i, %lookup_desc.i110.i, %do_free.i106.i
  tail call void @bucle_pool_free(ptr %hdr.i103.i)
  br label %bucle_arc_release.exit118.i

bucle_arc_release.exit118.i:                      ; preds = %skip_dtor.i109.i, %bucle_string_view_concat.exit102.i
  %hdr.i119.i = getelementptr i8, ptr %254, i64 -16
  %rc.i120.i = load i64, ptr %hdr.i119.i, align 4
  %rc1.i121.i = add i64 %rc.i120.i, -1
  store i64 %rc1.i121.i, ptr %hdr.i119.i, align 4
  %291 = icmp eq i64 %rc1.i121.i, 0
  br i1 %291, label %do_free.i122.i, label %do_release.i92

do_free.i122.i:                                   ; preds = %bucle_arc_release.exit118.i
  %tidp.i123.i = getelementptr i8, ptr %254, i64 -8
  %tid.i124.i = load i32, ptr %tidp.i123.i, align 4
  %292 = add i32 %tid.i124.i, -1
  %293 = icmp ult i32 %292, 63
  br i1 %293, label %lookup_desc.i126.i, label %common.ret.sink.split.i

lookup_desc.i126.i:                               ; preds = %do_free.i122.i
  %idx.i127.i = zext nneg i32 %tid.i124.i to i64
  %slot.i128.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i127.i
  %desc.i129.i = load ptr, ptr %slot.i128.i, align 8
  %294 = icmp eq ptr %desc.i129.i, null
  br i1 %294, label %common.ret.sink.split.i, label %read_dtor.i130.i

read_dtor.i130.i:                                 ; preds = %lookup_desc.i126.i
  %dtorp.i131.i = getelementptr inbounds nuw i8, ptr %desc.i129.i, i64 16
  %dtor.i132.i = load ptr, ptr %dtorp.i131.i, align 8
  %295 = icmp eq ptr %dtor.i132.i, null
  br i1 %295, label %common.ret.sink.split.i, label %call_dtor.i133.i

call_dtor.i133.i:                                 ; preds = %read_dtor.i130.i
  tail call void %dtor.i132.i(ptr nonnull %254)
  br label %common.ret.sink.split.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i1.i.i, %164
  %296 = phi ptr [ %166, %do_retain.i.i1.i.i ], [ null, %164 ]
  %297 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 16
  %299 = load ptr, ptr %298, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %299, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.121, i64 5, i1 false)
  %300 = load ptr, ptr %298, align 8, !tbaa !53
  %301 = getelementptr inbounds nuw i8, ptr %300, i64 5
  store i8 0, ptr %301, align 1, !tbaa !56
  store i64 5, ptr %297, align 8, !tbaa !57
  %302 = load ptr, ptr %298, align 8, !tbaa !53
  %303 = getelementptr inbounds nuw i8, ptr %296, i64 16
  %304 = load ptr, ptr %303, align 8, !tbaa !53
  %305 = load i64, ptr %296, align 8, !tbaa !57
  %306 = add i64 %305, 5
  %307 = add i64 %305, 6
  %308 = icmp slt i64 %307, 0
  br i1 %308, label %309, label %310

309:                                              ; preds = %bucle_arc_retain.exit.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.132, i64 noundef %307) #36
  unreachable

310:                                              ; preds = %bucle_arc_retain.exit.i
  %311 = tail call i64 @llvm.umax.i64(i64 %307, i64 1)
  %312 = tail call ptr @bucle_pool_malloc(i64 noundef %311) #37
  %313 = icmp eq ptr %312, null
  br i1 %313, label %314, label %bucle_string_view_concat.exit154.i

314:                                              ; preds = %310
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.132) #36
  unreachable

bucle_string_view_concat.exit154.i:               ; preds = %310
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %312, ptr noundef nonnull readonly align 1 dereferenceable(5) %302, i64 5, i1 false)
  %315 = getelementptr inbounds nuw i8, ptr %312, i64 5
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %315, ptr readonly align 1 %304, i64 %305, i1 false)
  %316 = getelementptr inbounds i8, ptr %312, i64 %306
  store i8 0, ptr %316, align 1, !tbaa !56
  %317 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %306)
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %319, ptr nonnull readonly align 1 %312, i64 %306, i1 false)
  %320 = load ptr, ptr %318, align 8, !tbaa !53
  %321 = getelementptr inbounds i8, ptr %320, i64 %306
  store i8 0, ptr %321, align 1, !tbaa !56
  store i64 %306, ptr %317, align 8, !tbaa !57
  tail call void @bucle_pool_free(ptr noundef nonnull %312)
  %hdr.i155.i = getelementptr i8, ptr %297, i64 -16
  %rc.i156.i = load i64, ptr %hdr.i155.i, align 4
  %rc1.i157.i = add i64 %rc.i156.i, -1
  store i64 %rc1.i157.i, ptr %hdr.i155.i, align 4
  %322 = icmp eq i64 %rc1.i157.i, 0
  br i1 %322, label %do_free.i158.i, label %bucle_arc_release.exit170.i

do_free.i158.i:                                   ; preds = %bucle_string_view_concat.exit154.i
  %tidp.i159.i = getelementptr i8, ptr %297, i64 -8
  %tid.i160.i = load i32, ptr %tidp.i159.i, align 4
  %323 = add i32 %tid.i160.i, -1
  %324 = icmp ult i32 %323, 63
  br i1 %324, label %lookup_desc.i162.i, label %skip_dtor.i161.i

lookup_desc.i162.i:                               ; preds = %do_free.i158.i
  %idx.i163.i = zext nneg i32 %tid.i160.i to i64
  %slot.i164.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i163.i
  %desc.i165.i = load ptr, ptr %slot.i164.i, align 8
  %325 = icmp eq ptr %desc.i165.i, null
  br i1 %325, label %skip_dtor.i161.i, label %read_dtor.i166.i

read_dtor.i166.i:                                 ; preds = %lookup_desc.i162.i
  %dtorp.i167.i = getelementptr inbounds nuw i8, ptr %desc.i165.i, i64 16
  %dtor.i168.i = load ptr, ptr %dtorp.i167.i, align 8
  %326 = icmp eq ptr %dtor.i168.i, null
  br i1 %326, label %skip_dtor.i161.i, label %call_dtor.i169.i

call_dtor.i169.i:                                 ; preds = %read_dtor.i166.i
  tail call void %dtor.i168.i(ptr nonnull %297)
  br label %skip_dtor.i161.i

skip_dtor.i161.i:                                 ; preds = %call_dtor.i169.i, %read_dtor.i166.i, %lookup_desc.i162.i, %do_free.i158.i
  tail call void @bucle_pool_free(ptr %hdr.i155.i)
  br label %bucle_arc_release.exit170.i

bucle_arc_release.exit170.i:                      ; preds = %skip_dtor.i161.i, %bucle_string_view_concat.exit154.i
  br i1 %165, label %do_release.i.i, label %do_release.i.i.i171.i

do_release.i.i.i171.i:                            ; preds = %bucle_arc_release.exit170.i
  %hdr.i.i4.i172.i = getelementptr i8, ptr %296, i64 -16
  %rc.i.i5.i173.i = load i64, ptr %hdr.i.i4.i172.i, align 4
  %rc1.i.i.i174.i = add i64 %rc.i.i5.i173.i, -1
  store i64 %rc1.i.i.i174.i, ptr %hdr.i.i4.i172.i, align 4
  %327 = icmp eq i64 %rc1.i.i.i174.i, 0
  br i1 %327, label %do_free.i.i.i175.i, label %do_release.i.i

do_free.i.i.i175.i:                               ; preds = %do_release.i.i.i171.i
  %tidp.i.i.i176.i = getelementptr i8, ptr %296, i64 -8
  %tid.i.i.i177.i = load i32, ptr %tidp.i.i.i176.i, align 4
  %328 = add i32 %tid.i.i.i177.i, -1
  %329 = icmp ult i32 %328, 63
  br i1 %329, label %lookup_desc.i.i.i179.i, label %skip_dtor.i.i.i178.i

lookup_desc.i.i.i179.i:                           ; preds = %do_free.i.i.i175.i
  %idx.i.i.i180.i = zext nneg i32 %tid.i.i.i177.i to i64
  %slot.i.i.i181.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i180.i
  %desc.i.i.i182.i = load ptr, ptr %slot.i.i.i181.i, align 8
  %330 = icmp eq ptr %desc.i.i.i182.i, null
  br i1 %330, label %skip_dtor.i.i.i178.i, label %read_dtor.i.i.i183.i

read_dtor.i.i.i183.i:                             ; preds = %lookup_desc.i.i.i179.i
  %dtorp.i.i.i184.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i182.i, i64 16
  %dtor.i.i.i185.i = load ptr, ptr %dtorp.i.i.i184.i, align 8
  %331 = icmp eq ptr %dtor.i.i.i185.i, null
  br i1 %331, label %skip_dtor.i.i.i178.i, label %call_dtor.i.i.i186.i

call_dtor.i.i.i186.i:                             ; preds = %read_dtor.i.i.i183.i
  tail call void %dtor.i.i.i185.i(ptr nonnull %296) #36
  br label %skip_dtor.i.i.i178.i

skip_dtor.i.i.i178.i:                             ; preds = %call_dtor.i.i.i186.i, %read_dtor.i.i.i183.i, %lookup_desc.i.i.i179.i, %do_free.i.i.i175.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i172.i)
  br label %do_release.i.i

do_release.i.i:                                   ; preds = %skip_dtor.i.i.i178.i, %do_release.i.i.i171.i, %bucle_arc_release.exit170.i
  %hdr.i188.i = getelementptr i8, ptr %296, i64 -16
  %rc.i189.i = load i64, ptr %hdr.i188.i, align 4
  %rc1.i190.i = add i64 %rc.i189.i, -1
  store i64 %rc1.i190.i, ptr %hdr.i188.i, align 4
  %332 = icmp eq i64 %rc1.i190.i, 0
  br i1 %332, label %do_free.i191.i, label %do_release.i92

do_free.i191.i:                                   ; preds = %do_release.i.i
  %tidp.i192.i = getelementptr i8, ptr %296, i64 -8
  %tid.i193.i = load i32, ptr %tidp.i192.i, align 4
  %333 = add i32 %tid.i193.i, -1
  %334 = icmp ult i32 %333, 63
  br i1 %334, label %lookup_desc.i195.i, label %common.ret.sink.split.i

lookup_desc.i195.i:                               ; preds = %do_free.i191.i
  %idx.i196.i = zext nneg i32 %tid.i193.i to i64
  %slot.i197.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i196.i
  %desc.i198.i = load ptr, ptr %slot.i197.i, align 8
  %335 = icmp eq ptr %desc.i198.i, null
  br i1 %335, label %common.ret.sink.split.i, label %read_dtor.i199.i

read_dtor.i199.i:                                 ; preds = %lookup_desc.i195.i
  %dtorp.i200.i = getelementptr inbounds nuw i8, ptr %desc.i198.i, i64 16
  %dtor.i201.i = load ptr, ptr %dtorp.i200.i, align 8
  %336 = icmp eq ptr %dtor.i201.i, null
  br i1 %336, label %common.ret.sink.split.i, label %call_dtor.i202.i

call_dtor.i202.i:                                 ; preds = %read_dtor.i199.i
  tail call void %dtor.i201.i(ptr nonnull %296)
  br label %common.ret.sink.split.i

do_release.i92:                                   ; preds = %do_release.i.i, %bucle_arc_release.exit118.i, %bucle_arc_release.exit68.i, %bucle_arc_release.exit.i, %common.ret.sink.split.i, %buchar_list_addr.exit89
  %common.ret.op.i90 = phi ptr [ %281, %bucle_arc_release.exit118.i ], [ undef, %buchar_list_addr.exit89 ], [ %195, %bucle_arc_release.exit.i ], [ %238, %bucle_arc_release.exit68.i ], [ %317, %do_release.i.i ], [ %common.ret.op.ph.i, %common.ret.sink.split.i ]
  %337 = getelementptr inbounds nuw i8, ptr %common.ret.op.i90, i64 16
  %338 = load ptr, ptr %337, align 8, !tbaa !53
  %339 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %338) #36
  %putchar.i91 = tail call i32 @putchar(i32 10)
  %hdr.i93 = getelementptr i8, ptr %common.ret.op.i90, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 8
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 8
  %340 = icmp eq i64 %rc1.i95, 0
  br i1 %340, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %do_release.i92
  %tidp.i97 = getelementptr i8, ptr %common.ret.op.i90, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %341 = add i32 %tid.i98, -1
  %342 = icmp ult i32 %341, 63
  br i1 %342, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %343 = icmp eq ptr %desc.i103, null
  br i1 %343, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %344 = icmp eq ptr %dtor.i106, null
  br i1 %344, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  tail call void %dtor.i106(ptr nonnull %common.ret.op.i90)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  tail call void @bucle_pool_free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %do_release.i92, %skip_dtor.i99
  %345 = add nuw nsw i64 %.0192, 1
  %exitcond251.not = icmp eq i64 %345, %153
  br i1 %exitcond251.not, label %do_release.i109.loopexit, label %foreach.element44

do_release.i109.loopexit:                         ; preds = %bucle_arc_release.exit108
  %rc.i111.pre = load i64, ptr %hdr.i87, align 4
  %346 = add i64 %rc.i111.pre, -1
  br label %do_release.i109

do_release.i109:                                  ; preds = %do_release.i109.loopexit, %bucle_arc_retain.exit
  %rc.i111 = phi i64 [ %346, %do_release.i109.loopexit ], [ %rc.i88, %bucle_arc_retain.exit ]
  store i64 %rc.i111, ptr %hdr.i87, align 4
  %347 = icmp eq i64 %rc.i111, 0
  br i1 %347, label %do_free.i113, label %bucle_arc_release.exit125

do_free.i113:                                     ; preds = %do_release.i109
  %tidp.i114 = getelementptr i8, ptr %151, i64 -8
  %tid.i115 = load i32, ptr %tidp.i114, align 4
  %348 = add i32 %tid.i115, -1
  %349 = icmp ult i32 %348, 63
  br i1 %349, label %lookup_desc.i117, label %skip_dtor.i116

lookup_desc.i117:                                 ; preds = %do_free.i113
  %idx.i118 = zext nneg i32 %tid.i115 to i64
  %slot.i119 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118
  %desc.i120 = load ptr, ptr %slot.i119, align 8
  %350 = icmp eq ptr %desc.i120, null
  br i1 %350, label %skip_dtor.i116, label %read_dtor.i121

read_dtor.i121:                                   ; preds = %lookup_desc.i117
  %dtorp.i122 = getelementptr inbounds nuw i8, ptr %desc.i120, i64 16
  %dtor.i123 = load ptr, ptr %dtorp.i122, align 8
  %351 = icmp eq ptr %dtor.i123, null
  br i1 %351, label %skip_dtor.i116, label %call_dtor.i124

call_dtor.i124:                                   ; preds = %read_dtor.i121
  tail call void %dtor.i123(ptr nonnull %151)
  br label %skip_dtor.i116

skip_dtor.i116:                                   ; preds = %call_dtor.i124, %read_dtor.i121, %lookup_desc.i117, %do_free.i113
  tail call void @bucle_pool_free(ptr %hdr.i87)
  br label %bucle_arc_release.exit125

bucle_arc_release.exit125:                        ; preds = %do_release.i109, %skip_dtor.i116
  %352 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.4) #36
  %putchar.i128 = tail call i32 @putchar(i32 32)
  %353 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.3) #36
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %354 = load ptr, ptr @__bucle.src.3.log, align 8
  %355 = icmp eq ptr %354, null
  br i1 %355, label %bucle_arc_release.exit146, label %do_release.i130

do_release.i130:                                  ; preds = %bucle_arc_release.exit125
  %hdr.i131 = getelementptr i8, ptr %354, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %356 = icmp eq i64 %rc1.i133, 0
  br i1 %356, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %do_release.i130
  %tidp.i135 = getelementptr i8, ptr %354, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %357 = add i32 %tid.i136, -1
  %358 = icmp ult i32 %357, 63
  br i1 %358, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %359 = icmp eq ptr %desc.i141, null
  br i1 %359, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %360 = icmp eq ptr %dtor.i144, null
  br i1 %360, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %354)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @bucle_pool_free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %bucle_arc_release.exit125, %do_release.i130, %skip_dtor.i137
  ret i64 0
}

; Function Attrs: nounwind uwtable
define internal void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) #1 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !59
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
  tail call void %dtor.i.i(ptr nonnull %19) #36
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #7 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull %2) #36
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @buchar_complex_abs(double noundef %0, double noundef %1) local_unnamed_addr #10 {
  %3 = tail call double @bucle_libm_hypot(double noundef %0, double noundef %1) #38
  ret double %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #8

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !53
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #13 {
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
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #13 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !31
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4, !tbaa !31
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #36
  unreachable

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %0, 56
  %14 = and i64 %13, 9223372036854775792
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %15 = icmp eq i32 %9, 0
  %16 = icmp uge i32 %9, %count.i5
  %17 = or i1 %15, %16
  br i1 %17, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %9 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %14)
  %19 = icmp eq ptr %hdr.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %21, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %22 = icmp eq ptr %payload.i, null
  br i1 %22, label %bucle_arc_alloc_sized.exit.thread, label %23

bucle_arc_alloc_sized.exit.thread:                ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #36
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !57
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !61
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !53
  store i8 0, ptr %26, align 8, !tbaa !56
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #14 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !53
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !56
  store i64 %1, ptr %3, align 8, !tbaa !57
  ret ptr %3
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !53
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %3) #36
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #18

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_cast_i64_to_str(i64 noundef %0) local_unnamed_addr #7 {
  %2 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %3 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull dereferenceable(1) %2, i64 noundef 64, ptr noundef nonnull @.str.6.171, i64 noundef %0) #36
  %4 = sext i32 %3 to i64
  %5 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !53
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 16 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !53
  %9 = getelementptr inbounds i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !56
  store i64 %4, ptr %5, align 8, !tbaa !57
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  ret ptr %5
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @snprintf(ptr noalias noundef writeonly captures(none), i64 noundef, ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_cast_f64_to_str(double noundef %0) local_unnamed_addr #7 {
  %2 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %3 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull dereferenceable(1) %2, i64 noundef 64, ptr noundef nonnull @.str.17.63, double noundef %0) #36
  %4 = sext i32 %3 to i64
  %5 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !53
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 16 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !53
  %9 = getelementptr inbounds i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !56
  store i64 %4, ptr %5, align 8, !tbaa !57
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  ret ptr %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !53
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !57
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !53
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !56
  store i64 %1, ptr %3, align 8, !tbaa !57
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !59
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
  %2 = load i64, ptr %0, align 8, !tbaa !59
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
  %2 = load i64, ptr %0, align 8, !tbaa !59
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
  tail call void %dtor.i(ptr nonnull %7) #36
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !58
  %4 = load ptr, ptr %0, align 8, !tbaa !49
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !44
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !50
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #36
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !49
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #13 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.101) #36
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !50
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !58
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #14 {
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
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !44
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !48
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !62

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !49
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !50
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #36
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #36
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #39
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.117) #36
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !49
  store i64 %7, ptr %3, align 8, !tbaa !48
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #24 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.8.102) #36
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.171, i64 noundef %0) #36
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.3.97) #36
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.171, i64 noundef %1) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #40
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !49
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !50
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !44
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !48
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #35
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !49
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !50
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !58
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #36
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !44
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_append_slot(ptr noundef captures(none) %0) local_unnamed_addr #25 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !44
  %4 = add i64 %3, 1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !48
  %7 = icmp slt i64 %6, %4
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #35
  br label %9

9:                                                ; preds = %1, %8
  store i64 %4, ptr %2, align 8, !tbaa !44
  %10 = load ptr, ptr %0, align 8, !tbaa !49
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !50
  %13 = mul i64 %12, %3
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !58
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #25 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.132, i64 noundef %6) #36
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #37
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.132) #36
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !56
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !53
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !53
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !56
  store i64 %5, ptr %17, align 8, !tbaa !57
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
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
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #27

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #8

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_hypot(double noundef %0, double noundef %1) local_unnamed_addr #28 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
  br i1 %64, label %83, label %74

74:                                               ; preds = %63, %57
  %75 = phi i16 [ %62, %57 ], [ %73, %63 ]
  %76 = phi i64 [ %61, %57 ], [ %72, %63 ]
  %77 = phi i16 [ %38, %57 ], [ 1, %63 ]
  %78 = phi i64 [ %58, %57 ], [ %53, %63 ]
  %79 = phi i64 [ 9007199254740992, %57 ], [ %69, %63 ]
  %80 = phi i32 [ 53, %57 ], [ %67, %63 ]
  store i64 %78, ptr %8, align 8, !tbaa !67
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %81, align 8, !tbaa !67
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #36
  store i64 %78, ptr %9, align 8, !tbaa !67
  %82 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %82, align 8, !tbaa !67
  br label %84

83:                                               ; preds = %63
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #36
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  br label %84

84:                                               ; preds = %83, %74
  %85 = phi i32 [ %80, %74 ], [ 0, %83 ]
  %86 = phi i64 [ %79, %74 ], [ 1, %83 ]
  %87 = phi i16 [ %77, %74 ], [ 1, %83 ]
  %88 = phi i64 [ %76, %74 ], [ %72, %83 ]
  %89 = phi i16 [ %75, %74 ], [ %73, %83 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36, !noalias !69
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %7, i8 0, i64 32, i1 false), !noalias !69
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
  %100 = load i64, ptr %99, align 8, !tbaa !67, !noalias !69
  %101 = sub nsw i64 %91, %94
  %102 = getelementptr inbounds nuw i64, ptr %9, i64 %101
  %103 = load i64, ptr %102, align 8, !tbaa !67, !noalias !69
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
  store i64 %141, ptr %144, align 8, !tbaa !67, !noalias !69
  %145 = add nuw nsw i64 %91, 1
  %146 = icmp eq i64 %145, 4
  br i1 %146, label %147, label %90, !llvm.loop !74

147:                                              ; preds = %140
  %148 = load i64, ptr %7, align 8, !noalias !75
  %149 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %150 = load i64, ptr %149, align 8, !noalias !75
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36, !noalias !69
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36
  %151 = icmp eq i64 %88, 0
  br i1 %151, label %155, label %152

152:                                              ; preds = %147
  store i64 %88, ptr %10, align 8, !tbaa !67
  %153 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %153, align 8, !tbaa !67
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #36
  store i64 %88, ptr %11, align 8, !tbaa !67
  %154 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %154, align 8, !tbaa !67
  br label %156

155:                                              ; preds = %147
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #36
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, i8 0, i64 16, i1 false)
  br label %156

156:                                              ; preds = %155, %152
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36, !noalias !76
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, i8 0, i64 32, i1 false), !noalias !76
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
  %167 = load i64, ptr %166, align 8, !tbaa !67, !noalias !76
  %168 = sub nsw i64 %158, %161
  %169 = getelementptr inbounds nuw i64, ptr %11, i64 %168
  %170 = load i64, ptr %169, align 8, !tbaa !67, !noalias !76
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
  store i64 %208, ptr %211, align 8, !tbaa !67, !noalias !76
  %212 = add nuw nsw i64 %158, 1
  %213 = icmp eq i64 %212, 4
  br i1 %213, label %214, label %157, !llvm.loop !81

214:                                              ; preds = %207
  %215 = load i64, ptr %6, align 8, !noalias !82
  %216 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %217 = load i64, ptr %216, align 8, !noalias !82
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36, !noalias !76
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36
  %218 = sub nsw i16 %87, %89
  %219 = shl nsw i16 %218, 1
  %220 = zext i16 %219 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  store i64 1, ptr %5, align 8, !noalias !83
  %221 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %221, align 8, !tbaa !86, !noalias !83
  %222 = icmp eq i16 %87, %89
  br i1 %222, label %242, label %223

223:                                              ; preds = %214
  %224 = lshr i64 %220, 6
  %225 = and i64 %220, 62
  %226 = icmp ult i16 %219, 128
  tail call void @llvm.assume(i1 %226)
  %227 = xor i64 %224, 1
  %228 = getelementptr inbounds nuw i64, ptr %5, i64 %227
  %229 = load i64, ptr %228, align 8, !tbaa !67, !noalias !87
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
  store i64 %217, ptr %254, align 8, !tbaa !86
  br i1 %222, label %267, label %255

255:                                              ; preds = %242
  %256 = lshr i64 %220, 6
  %257 = and i64 %220, 62
  %258 = icmp eq i64 %257, 0
  %259 = getelementptr inbounds nuw i64, ptr %4, i64 %256
  %260 = load i64, ptr %259, align 8, !tbaa !67, !noalias !90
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
  store i64 1, ptr %3, align 8, !noalias !93
  %279 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 0, ptr %279, align 8, !tbaa !86, !noalias !93
  %280 = lshr i64 %278, 6
  %281 = and i64 %278, 62
  %282 = xor i64 %280, 1
  %283 = getelementptr inbounds nuw i64, ptr %3, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !67, !noalias !96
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
  br i1 %296, label %297, label %300, !llvm.loop !99

297:                                              ; preds = %293
  %298 = shl nuw nsw i64 %295, %281
  %299 = icmp eq i64 %272, %298
  br i1 %299, label %304, label %300, !llvm.loop !99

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
  %315 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !100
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
  %364 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !100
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
  br i1 %387, label %.loopexit.i.i, label %.preheader.i.i, !llvm.loop !102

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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #24 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.165) #36
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %0) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.189)
  tail call void @exit(i32 noundef 1) #40
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.2.178) #36
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %0) #36
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.3.168) #36
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.171, i64 noundef %1) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.190)
  tail call void @exit(i32 noundef 1) #40
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #29 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !103
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !105
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !108
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !109
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !103
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !110
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !111
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !111
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !112
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !103
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !110
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !103
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !111
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !103
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #37
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !108
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !113
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !112
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !105
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !109
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !114
  store ptr %58, ptr %9, align 8, !tbaa !103
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !113
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !105
  store ptr %27, ptr %9, align 8, !tbaa !103
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !109
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !115
  store ptr %75, ptr %74, align 8, !tbaa !105
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !109
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !114
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !114
  store ptr %82, ptr %83, align 8, !tbaa !117
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #37
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !117
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !119
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #30 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !119
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !120

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.176) #41
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !117
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !105
  store ptr %15, ptr %9, align 8, !tbaa !115
  store ptr %9, ptr %14, align 8, !tbaa !105
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !114
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !114
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !112
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !103
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !105
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !109
  store i32 0, ptr %16, align 8, !tbaa !114
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !113
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !110
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !111
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !111
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !103
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !110
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !113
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !103
  store ptr %53, ptr %10, align 8, !tbaa !111
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !103
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !103
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !110
  store ptr %58, ptr %10, align 8, !tbaa !111
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !110
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !103
  store i32 1, ptr %31, align 8, !tbaa !113
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #31 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef nonnull @.str.2.178) #36
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.180, ptr noundef %0) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #40
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #32 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #42
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !119
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #33 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !119
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !120

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.177) #41
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !117
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #39
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !112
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #34

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #28 = { mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { nofree nounwind }
attributes #35 = { cold }
attributes #36 = { nounwind }
attributes #37 = { allocsize(0) }
attributes #38 = { nounwind willreturn memory(none) }
attributes #39 = { allocsize(1) }
attributes #40 = { cold noreturn nounwind }
attributes #41 = { cold noreturn }
attributes #42 = { allocsize(0,1) }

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
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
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
!44 = !{!45, !47, i64 8}
!45 = !{!"BucharList", !46, i64 0, !47, i64 8, !47, i64 16, !47, i64 24, !46, i64 32}
!46 = !{!"any pointer", !33, i64 0}
!47 = !{!"_BitInt(64)", !33, i64 0}
!48 = !{!45, !47, i64 16}
!49 = !{!45, !46, i64 0}
!50 = !{!45, !47, i64 24}
!51 = !{!52, !52, i64 0}
!52 = !{!"long long", !33, i64 0}
!53 = !{!54, !55, i64 16}
!54 = !{!"BucleString", !52, i64 0, !52, i64 8, !55, i64 16}
!55 = !{!"p1 omnipotent char", !46, i64 0}
!56 = !{!33, !33, i64 0}
!57 = !{!54, !52, i64 0}
!58 = !{!45, !46, i64 32}
!59 = !{!60, !52, i64 0}
!60 = !{!"BucharVariant", !52, i64 0, !33, i64 8}
!61 = !{!54, !52, i64 8}
!62 = distinct !{!62, !63, !64, !65, !66}
!63 = !{!"llvm.loop.mustprogress"}
!64 = !{!"llvm.loop.vectorize.width", i32 1}
!65 = !{!"llvm.loop.interleave.count", i32 1}
!66 = !{!"llvm.loop.unroll.runtime.disable"}
!67 = !{!68, !68, i64 0}
!68 = !{!"long long", !37, i64 0}
!69 = !{!70, !72}
!70 = distinct !{!70, !71, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!71 = distinct !{!71, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!72 = distinct !{!72, !73, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!73 = distinct !{!73, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!74 = distinct !{!74, !63, !64, !65, !66}
!75 = !{!72}
!76 = !{!77, !79}
!77 = distinct !{!77, !78, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!78 = distinct !{!78, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!79 = distinct !{!79, !80, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!80 = distinct !{!80, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!81 = distinct !{!81, !63, !64, !65, !66}
!82 = !{!79}
!83 = !{!84}
!84 = distinct !{!84, !85, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!85 = distinct !{!85, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!86 = !{!37, !37, i64 0}
!87 = !{!88, !84}
!88 = distinct !{!88, !89, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!89 = distinct !{!89, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!90 = !{!91}
!91 = distinct !{!91, !92, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!92 = distinct !{!92, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!93 = !{!94}
!94 = distinct !{!94, !95, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!95 = distinct !{!95, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!96 = !{!97, !94}
!97 = distinct !{!97, !98, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!98 = distinct !{!98, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!99 = distinct !{!99, !63}
!100 = !{!101, !101, i64 0}
!101 = !{!"float", !37, i64 0}
!102 = distinct !{!102, !63, !64, !65, !66}
!103 = !{!104, !104, i64 0}
!104 = !{!"p1 _ZTS8PoolPage", !46, i64 0}
!105 = !{!106, !107, i64 16}
!106 = !{!"PoolPage", !104, i64 0, !104, i64 8, !107, i64 16, !55, i64 24, !55, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!107 = !{!"p1 _ZTS8PoolFree", !46, i64 0}
!108 = !{!106, !55, i64 32}
!109 = !{!106, !55, i64 24}
!110 = !{!106, !104, i64 8}
!111 = !{!106, !104, i64 0}
!112 = !{!106, !32, i64 44}
!113 = !{!106, !32, i64 48}
!114 = !{!106, !32, i64 40}
!115 = !{!116, !107, i64 0}
!116 = !{!"PoolFree", !107, i64 0}
!117 = !{!118, !104, i64 0}
!118 = !{!"PoolHeader", !104, i64 0, !52, i64 8}
!119 = !{!118, !52, i64 8}
!120 = !{!"branch_weights", !"expected", i32 2000, i32 1}
