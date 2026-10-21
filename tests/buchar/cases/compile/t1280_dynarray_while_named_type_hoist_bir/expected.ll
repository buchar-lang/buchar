; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.4.code = local_unnamed_addr global ptr null
@__bucle.src.3.arg = local_unnamed_addr global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.42, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.42 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.44 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.45 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.80 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.82 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.83 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.86 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.91, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.91 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.106 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.128 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.129 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.133 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.134 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.4.code, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.3.arg, align 8
  %1 = alloca i64, align 8
  store i64 14, ptr %0, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 0, ptr %3, align 4
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = load i64, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store i64 2, ptr %7, align 4
  %8 = load ptr, ptr %2, align 8, !tbaa !22
  %9 = load i64, ptr %4, align 8, !tbaa !24
  %10 = shl i64 %9, 1
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i64 1, ptr %11, align 4
  %12 = load ptr, ptr %2, align 8, !tbaa !22
  %13 = load i64, ptr %4, align 8, !tbaa !24
  %14 = mul i64 %13, 3
  %15 = getelementptr inbounds i8, ptr %12, i64 %14
  store i64 6, ptr %15, align 4
  %16 = load ptr, ptr %2, align 8, !tbaa !22
  %17 = load i64, ptr %4, align 8, !tbaa !24
  %18 = shl i64 %17, 2
  %19 = getelementptr inbounds i8, ptr %16, i64 %18
  store i64 1, ptr %19, align 4
  %20 = load ptr, ptr %2, align 8, !tbaa !22
  %21 = load i64, ptr %4, align 8, !tbaa !24
  %22 = mul i64 %21, 5
  %23 = getelementptr inbounds i8, ptr %20, i64 %22
  store i64 1, ptr %23, align 4
  %24 = load ptr, ptr %2, align 8, !tbaa !22
  %25 = load i64, ptr %4, align 8, !tbaa !24
  %26 = mul i64 %25, 6
  %27 = getelementptr inbounds i8, ptr %24, i64 %26
  store i64 3, ptr %27, align 4
  %28 = load ptr, ptr %2, align 8, !tbaa !22
  %29 = load i64, ptr %4, align 8, !tbaa !24
  %30 = mul i64 %29, 7
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  store i64 2, ptr %31, align 4
  %32 = load ptr, ptr %2, align 8, !tbaa !22
  %33 = load i64, ptr %4, align 8, !tbaa !24
  %34 = shl i64 %33, 3
  %35 = getelementptr inbounds i8, ptr %32, i64 %34
  store i64 1, ptr %35, align 4
  %36 = load ptr, ptr %2, align 8, !tbaa !22
  %37 = load i64, ptr %4, align 8, !tbaa !24
  %38 = mul i64 %37, 9
  %39 = getelementptr inbounds i8, ptr %36, i64 %38
  store i64 0, ptr %39, align 4
  %40 = load ptr, ptr %2, align 8, !tbaa !22
  %41 = load i64, ptr %4, align 8, !tbaa !24
  %42 = mul i64 %41, 10
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  store i64 4, ptr %43, align 4
  %44 = load ptr, ptr %2, align 8, !tbaa !22
  %45 = load i64, ptr %4, align 8, !tbaa !24
  %46 = mul i64 %45, 11
  %47 = getelementptr inbounds i8, ptr %44, i64 %46
  store i64 2, ptr %47, align 4
  %48 = load ptr, ptr %2, align 8, !tbaa !22
  %49 = load i64, ptr %4, align 8, !tbaa !24
  %50 = mul i64 %49, 12
  %51 = getelementptr inbounds i8, ptr %48, i64 %50
  store i64 5, ptr %51, align 4
  %52 = load ptr, ptr %2, align 8, !tbaa !22
  %53 = load i64, ptr %4, align 8, !tbaa !24
  %54 = mul i64 %53, 13
  %55 = getelementptr inbounds i8, ptr %52, i64 %54
  store i64 7, ptr %55, align 4
  store ptr %2, ptr @__bucle.src.4.code, align 8
  store i64 14, ptr %1, align 8
  %56 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %57 = load ptr, ptr %56, align 8, !tbaa !22
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 24
  store i64 0, ptr %57, align 4
  %59 = load ptr, ptr %56, align 8, !tbaa !22
  %60 = load i64, ptr %58, align 8, !tbaa !24
  %61 = getelementptr inbounds i8, ptr %59, i64 %60
  store i64 1, ptr %61, align 4
  %62 = load ptr, ptr %56, align 8, !tbaa !22
  %63 = load i64, ptr %58, align 8, !tbaa !24
  %64 = shl i64 %63, 1
  %65 = getelementptr inbounds i8, ptr %62, i64 %64
  store i64 0, ptr %65, align 4
  %66 = load ptr, ptr %56, align 8, !tbaa !22
  %67 = load i64, ptr %58, align 8, !tbaa !24
  %68 = mul i64 %67, 3
  %69 = getelementptr inbounds i8, ptr %66, i64 %68
  store i64 13, ptr %69, align 4
  %70 = load ptr, ptr %56, align 8, !tbaa !22
  %71 = load i64, ptr %58, align 8, !tbaa !24
  %72 = shl i64 %71, 2
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  store i64 1, ptr %73, align 4
  %74 = load ptr, ptr %56, align 8, !tbaa !22
  %75 = load i64, ptr %58, align 8, !tbaa !24
  %76 = mul i64 %75, 5
  %77 = getelementptr inbounds i8, ptr %74, i64 %76
  store i64 0, ptr %77, align 4
  %78 = load ptr, ptr %56, align 8, !tbaa !22
  %79 = load i64, ptr %58, align 8, !tbaa !24
  %80 = mul i64 %79, 6
  %81 = getelementptr inbounds i8, ptr %78, i64 %80
  store i64 0, ptr %81, align 4
  %82 = load ptr, ptr %56, align 8, !tbaa !22
  %83 = load i64, ptr %58, align 8, !tbaa !24
  %84 = mul i64 %83, 7
  %85 = getelementptr inbounds i8, ptr %82, i64 %84
  store i64 1, ptr %85, align 4
  %86 = load ptr, ptr %56, align 8, !tbaa !22
  %87 = load i64, ptr %58, align 8, !tbaa !24
  %88 = shl i64 %87, 3
  %89 = getelementptr inbounds i8, ptr %86, i64 %88
  store i64 0, ptr %89, align 4
  %90 = load ptr, ptr %56, align 8, !tbaa !22
  %91 = load i64, ptr %58, align 8, !tbaa !24
  %92 = mul i64 %91, 9
  %93 = getelementptr inbounds i8, ptr %90, i64 %92
  store i64 1, ptr %93, align 4
  %94 = load ptr, ptr %56, align 8, !tbaa !22
  %95 = load i64, ptr %58, align 8, !tbaa !24
  %96 = mul i64 %95, 10
  %97 = getelementptr inbounds i8, ptr %94, i64 %96
  store i64 0, ptr %97, align 4
  %98 = load ptr, ptr %56, align 8, !tbaa !22
  %99 = load i64, ptr %58, align 8, !tbaa !24
  %100 = mul i64 %99, 11
  %101 = getelementptr inbounds i8, ptr %98, i64 %100
  store i64 0, ptr %101, align 4
  %102 = load ptr, ptr %56, align 8, !tbaa !22
  %103 = load i64, ptr %58, align 8, !tbaa !24
  %104 = mul i64 %103, 12
  %105 = getelementptr inbounds i8, ptr %102, i64 %104
  store i64 2, ptr %105, align 4
  %106 = load ptr, ptr %56, align 8, !tbaa !22
  %107 = load i64, ptr %58, align 8, !tbaa !24
  %108 = mul i64 %107, 13
  %109 = getelementptr inbounds i8, ptr %106, i64 %108
  store i64 0, ptr %109, align 4
  store ptr %56, ptr @__bucle.src.3.arg, align 8
  %110 = load ptr, ptr @__bucle.src.4.code, align 8
  %111 = tail call fastcc i64 @__bucle.src.7.execute(ptr %110, ptr %56, i64 10)
  %112 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %111) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %113 = load ptr, ptr @__bucle.src.4.code, align 8
  %114 = load ptr, ptr @__bucle.src.3.arg, align 8
  %115 = tail call fastcc i64 @__bucle.src.7.execute(ptr %113, ptr %114, i64 0)
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %115) #23
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %117 = load ptr, ptr @__bucle.src.4.code, align 8
  %118 = icmp eq ptr %117, null
  br i1 %118, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i = getelementptr i8, ptr %117, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %119 = icmp eq i64 %rc1.i, 0
  br i1 %119, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %117, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %120 = add i32 %tid.i, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %122 = icmp eq ptr %desc.i, null
  br i1 %122, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %123 = icmp eq ptr %dtor.i, null
  br i1 %123, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %117)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  %124 = load ptr, ptr @__bucle.src.3.arg, align 8
  %125 = icmp eq ptr %124, null
  br i1 %125, label %bucle_arc_release.exit18, label %do_release.i2

do_release.i2:                                    ; preds = %bucle_arc_release.exit
  %hdr.i3 = getelementptr i8, ptr %124, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i5 = add i64 %rc.i4, -1
  store i64 %rc1.i5, ptr %hdr.i3, align 4
  %126 = icmp eq i64 %rc1.i5, 0
  br i1 %126, label %do_free.i6, label %bucle_arc_release.exit18

do_free.i6:                                       ; preds = %do_release.i2
  %tidp.i7 = getelementptr i8, ptr %124, i64 -8
  %tid.i8 = load i32, ptr %tidp.i7, align 4
  %127 = add i32 %tid.i8, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i10, label %skip_dtor.i9

lookup_desc.i10:                                  ; preds = %do_free.i6
  %idx.i11 = zext nneg i32 %tid.i8 to i64
  %slot.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i11
  %desc.i13 = load ptr, ptr %slot.i12, align 8
  %129 = icmp eq ptr %desc.i13, null
  br i1 %129, label %skip_dtor.i9, label %read_dtor.i14

read_dtor.i14:                                    ; preds = %lookup_desc.i10
  %dtorp.i15 = getelementptr inbounds nuw i8, ptr %desc.i13, i64 16
  %dtor.i16 = load ptr, ptr %dtorp.i15, align 8
  %130 = icmp eq ptr %dtor.i16, null
  br i1 %130, label %skip_dtor.i9, label %call_dtor.i17

call_dtor.i17:                                    ; preds = %read_dtor.i14
  tail call void %dtor.i16(ptr nonnull %124)
  br label %skip_dtor.i9

skip_dtor.i9:                                     ; preds = %call_dtor.i17, %read_dtor.i14, %lookup_desc.i10, %do_free.i6
  tail call void @free(ptr %hdr.i3)
  br label %bucle_arc_release.exit18

bucle_arc_release.exit18:                         ; preds = %bucle_arc_release.exit, %do_release.i2, %skip_dtor.i9
  ret i64 0
}

; Function Attrs: uwtable
define internal fastcc i64 @__bucle.src.7.execute(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr noundef nonnull align 8 dereferenceable(48) %1, i64 range(i64 0, 11) %2) unnamed_addr #0 {
entry:
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %5 = add i64 %rc.i, 1
  store i64 %5, ptr %hdr.i, align 8
  %hdr.i55 = getelementptr i8, ptr %1, i64 -16
  %rc.i56 = load i64, ptr %hdr.i55, align 8
  %6 = add i64 %rc.i56, 1
  store i64 %6, ptr %hdr.i55, align 8
  store i64 16, ptr %3, align 8
  %7 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %3)
  store i64 8, ptr %4, align 8
  %8 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %4)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %10 = load i64, ptr %9, align 8, !tbaa !24
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %buchar_dynarray_addr1.exit, label %12

12:                                               ; preds = %entry
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %10)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %entry
  %13 = load ptr, ptr %8, align 8, !tbaa !22
  store i64 %2, ptr %13, align 4, !tbaa !26
  %14 = load ptr, ptr %0, align 8, !tbaa !22
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = load ptr, ptr %1, align 8, !tbaa !22
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %19 = load i64, ptr %18, align 8, !tbaa !24
  %20 = load ptr, ptr %7, align 8, !tbaa !22
  %21 = icmp sgt i64 %16, 0
  br i1 %21, label %buchar_dynarray_at1.exit, label %while.header0._crit_edge

while.header0._crit_edge:                         ; preds = %case.merge3, %buchar_dynarray_addr1.exit
  %.0.lcssa = phi i64 [ 0, %buchar_dynarray_addr1.exit ], [ %.1, %case.merge3 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.0.lcssa, i64 noundef %16)
  unreachable

buchar_dynarray_at1.exit:                         ; preds = %buchar_dynarray_addr1.exit, %case.merge3
  %.0166 = phi i64 [ %.1, %case.merge3 ], [ 0, %buchar_dynarray_addr1.exit ]
  %.053165 = phi i64 [ %.154, %case.merge3 ], [ 0, %buchar_dynarray_addr1.exit ]
  %22 = icmp slt i64 %.0166, %19
  br i1 %22, label %buchar_dynarray_at1.exit57, label %23

23:                                               ; preds = %buchar_dynarray_at1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.0166, i64 noundef %19)
  unreachable

buchar_dynarray_at1.exit57:                       ; preds = %buchar_dynarray_at1.exit
  %24 = shl i64 %.0166, 3
  %25 = getelementptr inbounds i8, ptr %14, i64 %24
  %26 = load i64, ptr %25, align 4, !tbaa !26
  %27 = getelementptr inbounds i8, ptr %17, i64 %24
  %28 = load i64, ptr %27, align 4, !tbaa !26
  %29 = add nuw nsw i64 %.0166, 1
  switch i64 %26, label %case.merge3 [
    i64 0, label %case.body4
    i64 1, label %case.body5
    i64 2, label %case.body6
    i64 3, label %case.body7
    i64 4, label %case.body8
    i64 5, label %case.body9
    i64 6, label %case.body10
    i64 7, label %case.body11
  ]

case.merge3:                                      ; preds = %buchar_dynarray_at1.exit69, %buchar_dynarray_at1.exit57, %case.body9, %buchar_dynarray_at1.exit68, %buchar_dynarray_at1.exit65, %buchar_dynarray_at1.exit62, %buchar_dynarray_at1.exit60, %buchar_dynarray_at1.exit58
  %.154 = phi i64 [ %.053165, %buchar_dynarray_at1.exit57 ], [ %35, %buchar_dynarray_at1.exit58 ], [ %45, %buchar_dynarray_at1.exit60 ], [ %46, %buchar_dynarray_at1.exit62 ], [ %56, %buchar_dynarray_at1.exit65 ], [ %69, %buchar_dynarray_at1.exit68 ], [ %.053165, %case.body9 ], [ %82, %buchar_dynarray_at1.exit69 ]
  %.1 = phi i64 [ %29, %buchar_dynarray_at1.exit57 ], [ %29, %buchar_dynarray_at1.exit58 ], [ %29, %buchar_dynarray_at1.exit60 ], [ %29, %buchar_dynarray_at1.exit62 ], [ %29, %buchar_dynarray_at1.exit65 ], [ %29, %buchar_dynarray_at1.exit68 ], [ %28, %case.body9 ], [ %spec.select, %buchar_dynarray_at1.exit69 ]
  %30 = icmp ult i64 %.1, %16
  br i1 %30, label %buchar_dynarray_at1.exit, label %while.header0._crit_edge

case.body4:                                       ; preds = %buchar_dynarray_at1.exit57
  %31 = icmp ult i64 %.053165, 16
  br i1 %31, label %buchar_dynarray_at1.exit58, label %32

32:                                               ; preds = %case.body4
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.053165, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit58:                       ; preds = %case.body4
  %33 = shl nuw nsw i64 %.053165, 3
  %34 = getelementptr inbounds nuw i8, ptr %20, i64 %33
  store i64 %28, ptr %34, align 4, !tbaa !26
  %35 = add nuw nsw i64 %.053165, 1
  br label %case.merge3

case.body5:                                       ; preds = %buchar_dynarray_at1.exit57
  %36 = icmp ult i64 %28, 8
  br i1 %36, label %buchar_dynarray_at1.exit59, label %37

37:                                               ; preds = %case.body5
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %28, i64 noundef 8)
  unreachable

buchar_dynarray_at1.exit59:                       ; preds = %case.body5
  %38 = icmp ult i64 %.053165, 16
  br i1 %38, label %buchar_dynarray_at1.exit60, label %39

39:                                               ; preds = %buchar_dynarray_at1.exit59
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.053165, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit60:                       ; preds = %buchar_dynarray_at1.exit59
  %40 = shl nuw nsw i64 %28, 3
  %41 = getelementptr inbounds nuw i8, ptr %13, i64 %40
  %42 = load i64, ptr %41, align 4, !tbaa !26
  %43 = shl nuw nsw i64 %.053165, 3
  %44 = getelementptr inbounds nuw i8, ptr %20, i64 %43
  store i64 %42, ptr %44, align 4, !tbaa !26
  %45 = add nuw nsw i64 %.053165, 1
  br label %case.merge3

case.body6:                                       ; preds = %buchar_dynarray_at1.exit57
  %46 = add i64 %.053165, -1
  %47 = icmp ult i64 %46, 16
  br i1 %47, label %buchar_dynarray_at1.exit61, label %48

48:                                               ; preds = %case.body6
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %46, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit61:                       ; preds = %case.body6
  %49 = icmp ult i64 %28, 8
  br i1 %49, label %buchar_dynarray_at1.exit62, label %50

50:                                               ; preds = %buchar_dynarray_at1.exit61
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %28, i64 noundef 8)
  unreachable

buchar_dynarray_at1.exit62:                       ; preds = %buchar_dynarray_at1.exit61
  %51 = shl nuw nsw i64 %46, 3
  %52 = getelementptr inbounds nuw i8, ptr %20, i64 %51
  %53 = load i64, ptr %52, align 4, !tbaa !26
  %54 = shl nuw nsw i64 %28, 3
  %55 = getelementptr inbounds nuw i8, ptr %13, i64 %54
  store i64 %53, ptr %55, align 4, !tbaa !26
  br label %case.merge3

case.body7:                                       ; preds = %buchar_dynarray_at1.exit57
  %56 = add i64 %.053165, -1
  %57 = add i64 %.053165, -2
  %58 = icmp ult i64 %57, 16
  br i1 %58, label %buchar_dynarray_at1.exit63, label %59

59:                                               ; preds = %case.body7
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %57, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit63:                       ; preds = %case.body7
  %60 = icmp ult i64 %56, 16
  br i1 %60, label %buchar_dynarray_at1.exit65, label %61

61:                                               ; preds = %buchar_dynarray_at1.exit63
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %56, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit65:                       ; preds = %buchar_dynarray_at1.exit63
  %62 = shl nuw nsw i64 %57, 3
  %63 = getelementptr inbounds nuw i8, ptr %20, i64 %62
  %64 = load i64, ptr %63, align 4, !tbaa !26
  %65 = shl nuw nsw i64 %56, 3
  %66 = getelementptr inbounds nuw i8, ptr %20, i64 %65
  %67 = load i64, ptr %66, align 4, !tbaa !26
  %68 = add i64 %67, %64
  store i64 %68, ptr %63, align 4, !tbaa !26
  br label %case.merge3

case.body8:                                       ; preds = %buchar_dynarray_at1.exit57
  %69 = add i64 %.053165, -1
  %70 = add i64 %.053165, -2
  %71 = icmp ult i64 %70, 16
  br i1 %71, label %buchar_dynarray_at1.exit66, label %72

72:                                               ; preds = %case.body8
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %70, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit66:                       ; preds = %case.body8
  %73 = icmp ult i64 %69, 16
  br i1 %73, label %buchar_dynarray_at1.exit68, label %74

74:                                               ; preds = %buchar_dynarray_at1.exit66
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %69, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit68:                       ; preds = %buchar_dynarray_at1.exit66
  %75 = shl nuw nsw i64 %70, 3
  %76 = getelementptr inbounds nuw i8, ptr %20, i64 %75
  %77 = load i64, ptr %76, align 4, !tbaa !26
  %78 = shl nuw nsw i64 %69, 3
  %79 = getelementptr inbounds nuw i8, ptr %20, i64 %78
  %80 = load i64, ptr %79, align 4, !tbaa !26
  %81 = sub i64 %77, %80
  store i64 %81, ptr %76, align 4, !tbaa !26
  br label %case.merge3

case.body9:                                       ; preds = %buchar_dynarray_at1.exit57
  br label %case.merge3

case.body10:                                      ; preds = %buchar_dynarray_at1.exit57
  %82 = add i64 %.053165, -1
  %83 = icmp ult i64 %82, 16
  br i1 %83, label %buchar_dynarray_at1.exit69, label %84

84:                                               ; preds = %case.body10
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %82, i64 noundef 16)
  unreachable

buchar_dynarray_at1.exit69:                       ; preds = %case.body10
  %85 = shl nuw nsw i64 %82, 3
  %86 = getelementptr inbounds nuw i8, ptr %20, i64 %85
  %87 = load i64, ptr %86, align 4, !tbaa !26
  %88 = icmp eq i64 %87, 0
  %spec.select = select i1 %88, i64 %28, i64 %29
  br label %case.merge3

case.body11:                                      ; preds = %buchar_dynarray_at1.exit57
  %89 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %90 = load i64, ptr %89, align 4, !tbaa !26
  %rc.i71 = load i64, ptr %hdr.i55, align 8
  %rc1.i = add i64 %rc.i71, -1
  store i64 %rc1.i, ptr %hdr.i55, align 8
  %91 = icmp eq i64 %rc1.i, 0
  br i1 %91, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %case.body11
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %92 = add i32 %tid.i, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %94 = icmp eq ptr %desc.i, null
  br i1 %94, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %95 = icmp eq ptr %dtor.i, null
  br i1 %95, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i55)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %case.body11, %skip_dtor.i
  %rc.i73 = load i64, ptr %hdr.i, align 8
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i, align 8
  %96 = icmp eq i64 %rc1.i74, 0
  br i1 %96, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %bucle_arc_release.exit
  %tidp.i76 = getelementptr i8, ptr %0, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 8
  %97 = add i32 %tid.i77, -1
  %98 = icmp ult i32 %97, 63
  br i1 %98, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %99 = icmp eq ptr %desc.i82, null
  br i1 %99, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %100 = icmp eq ptr %dtor.i85, null
  br i1 %100, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %0)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i78
  %hdr.i88 = getelementptr i8, ptr %7, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 8
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 8
  %101 = icmp eq i64 %rc1.i90, 0
  br i1 %101, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit87
  %tidp.i92 = getelementptr i8, ptr %7, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 8
  %102 = add i32 %tid.i93, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %104 = icmp eq ptr %desc.i98, null
  br i1 %104, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %105 = icmp eq ptr %dtor.i101, null
  br i1 %105, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  tail call void %dtor.i101(ptr nonnull %7)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  tail call void @free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit87, %skip_dtor.i94
  %hdr.i104 = getelementptr i8, ptr %8, i64 -16
  %rc.i105 = load i64, ptr %hdr.i104, align 8
  %rc1.i106 = add i64 %rc.i105, -1
  store i64 %rc1.i106, ptr %hdr.i104, align 8
  %106 = icmp eq i64 %rc1.i106, 0
  br i1 %106, label %do_free.i107, label %bucle_arc_release.exit119

do_free.i107:                                     ; preds = %bucle_arc_release.exit103
  %tidp.i108 = getelementptr i8, ptr %8, i64 -8
  %tid.i109 = load i32, ptr %tidp.i108, align 8
  %107 = add i32 %tid.i109, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i111, label %skip_dtor.i110

lookup_desc.i111:                                 ; preds = %do_free.i107
  %idx.i112 = zext nneg i32 %tid.i109 to i64
  %slot.i113 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i112
  %desc.i114 = load ptr, ptr %slot.i113, align 8
  %109 = icmp eq ptr %desc.i114, null
  br i1 %109, label %skip_dtor.i110, label %read_dtor.i115

read_dtor.i115:                                   ; preds = %lookup_desc.i111
  %dtorp.i116 = getelementptr inbounds nuw i8, ptr %desc.i114, i64 16
  %dtor.i117 = load ptr, ptr %dtorp.i116, align 8
  %110 = icmp eq ptr %dtor.i117, null
  br i1 %110, label %skip_dtor.i110, label %call_dtor.i118

call_dtor.i118:                                   ; preds = %read_dtor.i115
  tail call void %dtor.i117(ptr nonnull %8)
  br label %skip_dtor.i110

skip_dtor.i110:                                   ; preds = %call_dtor.i118, %read_dtor.i115, %lookup_desc.i111, %do_free.i107
  tail call void @free(ptr %hdr.i104)
  br label %bucle_arc_release.exit119

bucle_arc_release.exit119:                        ; preds = %bucle_arc_release.exit103, %skip_dtor.i110
  ret i64 %90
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #2 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %0) #23
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.128, double noundef %0) #23
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %10 = and i64 %6, 7
  %11 = icmp samesign ult i64 %6, 8
  br i1 %11, label %45, label %12

12:                                               ; preds = %8
  %13 = and i64 %6, 9223372036854775800
  br label %14

14:                                               ; preds = %14, %12
  %15 = phi i64 [ 0, %12 ], [ %41, %14 ]
  %16 = phi i64 [ 1, %12 ], [ %40, %14 ]
  %17 = getelementptr inbounds nuw i64, ptr %9, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !24
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !24
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !24
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !24
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !24
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !24
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !28

43:                                               ; preds = %14
  %44 = icmp eq i64 %10, 0
  br i1 %44, label %.loopexit, label %45

45:                                               ; preds = %43, %8
  %46 = phi i64 [ 0, %8 ], [ %13, %43 ]
  %47 = phi i64 [ 1, %8 ], [ %40, %43 ]
  %48 = icmp ne i64 %10, 0
  tail call void @llvm.assume(i1 %48)
  br label %49

49:                                               ; preds = %49, %45
  %50 = phi i64 [ %46, %45 ], [ %56, %49 ]
  %51 = phi i64 [ %47, %45 ], [ %55, %49 ]
  %52 = phi i64 [ 0, %45 ], [ %57, %49 ]
  %53 = getelementptr inbounds nuw i64, ptr %9, i64 %50
  %54 = load i64, ptr %53, align 8, !tbaa !24
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !33

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !24
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #23
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  %.pre8 = load i64, ptr %5, align 8, !tbaa !24
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %.loopexit
  %65 = phi i64 [ %.pre8, %buchar_arc_elems_release_n.exit.loopexit ], [ %6, %.loopexit ]
  %66 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %.loopexit ]
  %67 = shl i64 %65, 3
  %68 = getelementptr i8, ptr %0, i64 %67
  %69 = getelementptr i8, ptr %68, i64 71
  %70 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %69, i64 -32)
  %71 = icmp eq ptr %66, %70
  br i1 %71, label %73, label %72

72:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %66)
  br label %73

73:                                               ; preds = %buchar_arc_elems_release_n.exit, %72
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #8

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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #10 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %11) #23
  unreachable

12:                                               ; preds = %.preheader
  %13 = icmp eq i64 %9, 0
  br i1 %13, label %34, label %.loopexit13

.loopexit13:                                      ; preds = %12, %30
  %14 = phi i64 [ %25, %30 ], [ %7, %12 ]
  %15 = phi i32 [ %26, %30 ], [ 1, %12 ]
  %16 = phi i64 [ %28, %30 ], [ %9, %12 ]
  %17 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %24, i64 %16)
  %18 = extractvalue { i64, i1 } %17, 1
  br i1 %18, label %19, label %20

19:                                               ; preds = %.loopexit13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #23
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !35

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !26
  %29 = icmp sgt i64 %28, -1
  br i1 %29, label %30, label %.loopexit12

30:                                               ; preds = %.preheader15
  %31 = icmp eq i64 %28, 0
  br i1 %31, label %32, label %.loopexit13

32:                                               ; preds = %30
  %33 = add nuw nsw i64 %25, 1
  %.not61.not.not = icmp eq i64 %33, %0
  br i1 %.not61.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !36

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %21) #23
  unreachable

.loopexit14:                                      ; preds = %32, %34, %5, %3, %36
  %39 = phi i64 [ %21, %36 ], [ 0, %34 ], [ 0, %5 ], [ 1, %3 ], [ 0, %32 ]
  %40 = icmp eq i64 %1, 0
  br i1 %40, label %45, label %41

41:                                               ; preds = %.loopexit14
  %42 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %39)
  %43 = extractvalue { i64, i1 } %42, 1
  br i1 %43, label %44, label %45

44:                                               ; preds = %41
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #23
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #23
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %59

55:                                               ; preds = %52
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %56 = icmp ugt i32 %count.i.i, 63
  br i1 %56, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %55
  %57 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %57)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %55
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i, align 8
  %58 = add nuw nsw i32 %count.i.i, 1
  store i32 %58, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef range(i64 1, 0) %47) #23
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %65) #23
  unreachable

68:                                               ; preds = %63
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %69 = icmp eq i32 %60, 0
  %70 = icmp uge i32 %60, %count.i5.i
  %71 = or i1 %69, %70
  %72 = icmp samesign ugt i64 %65, 9223372036854775791
  %73 = or i1 %72, %71
  br i1 %73, label %bucle_arc_alloc_zeroed.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %68
  %idx.i6.i = sext i32 %60 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %74 = icmp eq ptr %desc.i.i, null
  br i1 %74, label %bucle_arc_alloc_zeroed.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %total.i.i = add nuw nsw i64 %65, 16
  %hdr.i.i = tail call ptr @calloc(i64 1, i64 %total.i.i)
  %75 = icmp eq ptr %hdr.i.i, null
  br i1 %75, label %bucle_arc_alloc_zeroed.exit.thread.i, label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %76 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %60, ptr %76, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %77 = icmp eq ptr %payload.i.i, null
  br i1 %77, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %alloc.i.i, %lookup.i.i, %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #23
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !24
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !24
  br i1 %4, label %80, label %.loopexit

80:                                               ; preds = %dynarray_alloc.exit
  %81 = getelementptr i8, ptr %hdr.i.i, i64 56
  %82 = icmp samesign ult i64 %0, 4
  br i1 %82, label %.loopexit.loopexit, label %83

83:                                               ; preds = %80
  %84 = and i64 %0, 9223372036854775804
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 0, %83 ], [ %93, %85 ]
  %87 = getelementptr inbounds nuw i64, ptr %2, i64 %86
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !26
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !26
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !24
  store <2 x i64> %90, ptr %92, align 8, !tbaa !24
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !38

95:                                               ; preds = %85
  %96 = icmp eq i64 %0, %84
  br i1 %96, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %80, %95
  %97 = phi i64 [ 0, %80 ], [ %84, %95 ]
  %98 = shl i64 %97, 3
  %99 = getelementptr i8, ptr %hdr.i.i, i64 %98
  %scevgep = getelementptr i8, ptr %99, i64 56
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !40
  %.pre = load i64, ptr %78, align 8, !tbaa !24
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !22
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !24
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = getelementptr inbounds i64, ptr %6, i64 %1
  %8 = load i64, ptr %7, align 8, !tbaa !24
  br label %9

9:                                                ; preds = %3, %5
  %10 = phi i64 [ %8, %5 ], [ %2, %3 ]
  ret i64 %10
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef nonnull @.str.2.44) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef nonnull @.str.3.45) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !24
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ]
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i64 %1, -1
  %6 = icmp slt i64 %1, %2
  %7 = and i1 %5, %6
  br i1 %7, label %8, label %11

8:                                                ; preds = %4
  %9 = mul i64 %3, %1
  %10 = getelementptr inbounds i8, ptr %0, i64 %9
  ret ptr %10

11:                                               ; preds = %4
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %2)
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #17 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #19 {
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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef nonnull @.str.80) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.133)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef nonnull @.str.2.82) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef nonnull @.str.3.83) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.134)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !41
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.91) #23
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !44
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.91, i64 noundef %21) #23
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #25
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.91) #23
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !41
  store i8 0, ptr %26, align 1, !tbaa !40
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !40
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !45
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !45
  %4 = load i64, ptr %1, align 8, !tbaa !45
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !41
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !41
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !41
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.106, ptr noundef %3) #23
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !46
  %4 = load i64, ptr %1, align 8, !tbaa !46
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
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !26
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
  %33 = load i64, ptr %32, align 8, !tbaa !26
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !26
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !45
  %39 = load i64, ptr %37, align 8, !tbaa !45
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !41
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !41
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.128, double noundef %0) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.129, double noundef %1) #23
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nounwind }
attributes #24 = { cold noreturn nounwind }
attributes #25 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!12 = !{!"clang version 22.1.8"}
!13 = !{!14, !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C/C++ TBAA"}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{!23, !23, i64 0}
!23 = !{!"any pointer", !15, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"_BitInt(64)", !15, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"long long", !15, i64 0}
!28 = distinct !{!28, !29, !30, !31, !32}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!"llvm.loop.vectorize.width", i32 1}
!31 = !{!"llvm.loop.interleave.count", i32 1}
!32 = !{!"llvm.loop.unroll.runtime.disable"}
!33 = distinct !{!33, !34, !30, !31}
!34 = !{!"llvm.loop.unroll.disable"}
!35 = distinct !{!35, !29, !30, !31, !32}
!36 = distinct !{!36, !29, !37, !30, !31, !32}
!37 = !{!"llvm.loop.peeled.count", i32 1}
!38 = distinct !{!38, !29, !39, !32}
!39 = !{!"llvm.loop.isvectorized", i32 1}
!40 = !{!15, !15, i64 0}
!41 = !{!42, !43, i64 16}
!42 = !{!"BucleString", !27, i64 0, !27, i64 8, !43, i64 16}
!43 = !{!"p1 omnipotent char", !23, i64 0}
!44 = !{!42, !27, i64 8}
!45 = !{!42, !27, i64 0}
!46 = !{!47, !27, i64 0}
!47 = !{!"BucharVariant", !27, i64 0, !15, i64 8}
