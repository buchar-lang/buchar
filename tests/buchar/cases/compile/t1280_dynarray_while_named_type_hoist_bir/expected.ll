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
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.42 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.43 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.78 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.81 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.84 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.148 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.149 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.150 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.152 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.161 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.162 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.163 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.4.code, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.3.arg, align 8
  %1 = alloca i64, align 8
  store i64 14, ptr %0, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 0, ptr %3, align 4
  %5 = load ptr, ptr %2, align 8, !tbaa !42
  %6 = load i64, ptr %4, align 8, !tbaa !44
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store i64 2, ptr %7, align 4
  %8 = load ptr, ptr %2, align 8, !tbaa !42
  %9 = load i64, ptr %4, align 8, !tbaa !44
  %10 = shl i64 %9, 1
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i64 1, ptr %11, align 4
  %12 = load ptr, ptr %2, align 8, !tbaa !42
  %13 = load i64, ptr %4, align 8, !tbaa !44
  %14 = mul i64 %13, 3
  %15 = getelementptr inbounds i8, ptr %12, i64 %14
  store i64 6, ptr %15, align 4
  %16 = load ptr, ptr %2, align 8, !tbaa !42
  %17 = load i64, ptr %4, align 8, !tbaa !44
  %18 = shl i64 %17, 2
  %19 = getelementptr inbounds i8, ptr %16, i64 %18
  store i64 1, ptr %19, align 4
  %20 = load ptr, ptr %2, align 8, !tbaa !42
  %21 = load i64, ptr %4, align 8, !tbaa !44
  %22 = mul i64 %21, 5
  %23 = getelementptr inbounds i8, ptr %20, i64 %22
  store i64 1, ptr %23, align 4
  %24 = load ptr, ptr %2, align 8, !tbaa !42
  %25 = load i64, ptr %4, align 8, !tbaa !44
  %26 = mul i64 %25, 6
  %27 = getelementptr inbounds i8, ptr %24, i64 %26
  store i64 3, ptr %27, align 4
  %28 = load ptr, ptr %2, align 8, !tbaa !42
  %29 = load i64, ptr %4, align 8, !tbaa !44
  %30 = mul i64 %29, 7
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  store i64 2, ptr %31, align 4
  %32 = load ptr, ptr %2, align 8, !tbaa !42
  %33 = load i64, ptr %4, align 8, !tbaa !44
  %34 = shl i64 %33, 3
  %35 = getelementptr inbounds i8, ptr %32, i64 %34
  store i64 1, ptr %35, align 4
  %36 = load ptr, ptr %2, align 8, !tbaa !42
  %37 = load i64, ptr %4, align 8, !tbaa !44
  %38 = mul i64 %37, 9
  %39 = getelementptr inbounds i8, ptr %36, i64 %38
  store i64 0, ptr %39, align 4
  %40 = load ptr, ptr %2, align 8, !tbaa !42
  %41 = load i64, ptr %4, align 8, !tbaa !44
  %42 = mul i64 %41, 10
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  store i64 4, ptr %43, align 4
  %44 = load ptr, ptr %2, align 8, !tbaa !42
  %45 = load i64, ptr %4, align 8, !tbaa !44
  %46 = mul i64 %45, 11
  %47 = getelementptr inbounds i8, ptr %44, i64 %46
  store i64 2, ptr %47, align 4
  %48 = load ptr, ptr %2, align 8, !tbaa !42
  %49 = load i64, ptr %4, align 8, !tbaa !44
  %50 = mul i64 %49, 12
  %51 = getelementptr inbounds i8, ptr %48, i64 %50
  store i64 5, ptr %51, align 4
  %52 = load ptr, ptr %2, align 8, !tbaa !42
  %53 = load i64, ptr %4, align 8, !tbaa !44
  %54 = mul i64 %53, 13
  %55 = getelementptr inbounds i8, ptr %52, i64 %54
  store i64 7, ptr %55, align 4
  store ptr %2, ptr @__bucle.src.4.code, align 8
  store i64 14, ptr %1, align 8
  %56 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %57 = load ptr, ptr %56, align 8, !tbaa !42
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 24
  store i64 0, ptr %57, align 4
  %59 = load ptr, ptr %56, align 8, !tbaa !42
  %60 = load i64, ptr %58, align 8, !tbaa !44
  %61 = getelementptr inbounds i8, ptr %59, i64 %60
  store i64 1, ptr %61, align 4
  %62 = load ptr, ptr %56, align 8, !tbaa !42
  %63 = load i64, ptr %58, align 8, !tbaa !44
  %64 = shl i64 %63, 1
  %65 = getelementptr inbounds i8, ptr %62, i64 %64
  store i64 0, ptr %65, align 4
  %66 = load ptr, ptr %56, align 8, !tbaa !42
  %67 = load i64, ptr %58, align 8, !tbaa !44
  %68 = mul i64 %67, 3
  %69 = getelementptr inbounds i8, ptr %66, i64 %68
  store i64 13, ptr %69, align 4
  %70 = load ptr, ptr %56, align 8, !tbaa !42
  %71 = load i64, ptr %58, align 8, !tbaa !44
  %72 = shl i64 %71, 2
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  store i64 1, ptr %73, align 4
  %74 = load ptr, ptr %56, align 8, !tbaa !42
  %75 = load i64, ptr %58, align 8, !tbaa !44
  %76 = mul i64 %75, 5
  %77 = getelementptr inbounds i8, ptr %74, i64 %76
  store i64 0, ptr %77, align 4
  %78 = load ptr, ptr %56, align 8, !tbaa !42
  %79 = load i64, ptr %58, align 8, !tbaa !44
  %80 = mul i64 %79, 6
  %81 = getelementptr inbounds i8, ptr %78, i64 %80
  store i64 0, ptr %81, align 4
  %82 = load ptr, ptr %56, align 8, !tbaa !42
  %83 = load i64, ptr %58, align 8, !tbaa !44
  %84 = mul i64 %83, 7
  %85 = getelementptr inbounds i8, ptr %82, i64 %84
  store i64 1, ptr %85, align 4
  %86 = load ptr, ptr %56, align 8, !tbaa !42
  %87 = load i64, ptr %58, align 8, !tbaa !44
  %88 = shl i64 %87, 3
  %89 = getelementptr inbounds i8, ptr %86, i64 %88
  store i64 0, ptr %89, align 4
  %90 = load ptr, ptr %56, align 8, !tbaa !42
  %91 = load i64, ptr %58, align 8, !tbaa !44
  %92 = mul i64 %91, 9
  %93 = getelementptr inbounds i8, ptr %90, i64 %92
  store i64 1, ptr %93, align 4
  %94 = load ptr, ptr %56, align 8, !tbaa !42
  %95 = load i64, ptr %58, align 8, !tbaa !44
  %96 = mul i64 %95, 10
  %97 = getelementptr inbounds i8, ptr %94, i64 %96
  store i64 0, ptr %97, align 4
  %98 = load ptr, ptr %56, align 8, !tbaa !42
  %99 = load i64, ptr %58, align 8, !tbaa !44
  %100 = mul i64 %99, 11
  %101 = getelementptr inbounds i8, ptr %98, i64 %100
  store i64 0, ptr %101, align 4
  %102 = load ptr, ptr %56, align 8, !tbaa !42
  %103 = load i64, ptr %58, align 8, !tbaa !44
  %104 = mul i64 %103, 12
  %105 = getelementptr inbounds i8, ptr %102, i64 %104
  store i64 2, ptr %105, align 4
  %106 = load ptr, ptr %56, align 8, !tbaa !42
  %107 = load i64, ptr %58, align 8, !tbaa !44
  %108 = mul i64 %107, 13
  %109 = getelementptr inbounds i8, ptr %106, i64 %108
  store i64 0, ptr %109, align 4
  store ptr %56, ptr @__bucle.src.3.arg, align 8
  %110 = load ptr, ptr @__bucle.src.4.code, align 8
  %111 = tail call fastcc i64 @__bucle.src.7.execute(ptr %110, ptr %56, i64 10)
  %112 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %111) #25
  %putchar.i = tail call i32 @putchar(i32 10)
  %113 = load ptr, ptr @__bucle.src.4.code, align 8
  %114 = load ptr, ptr @__bucle.src.3.arg, align 8
  %115 = tail call fastcc i64 @__bucle.src.7.execute(ptr %113, ptr %114, i64 0)
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %115) #25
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
  tail call void @bucle_pool_free(ptr %hdr.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i3)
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
  %10 = load i64, ptr %9, align 8, !tbaa !44
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %buchar_dynarray_addr1.exit, label %12

12:                                               ; preds = %entry
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %10)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %entry
  %13 = load ptr, ptr %8, align 8, !tbaa !42
  store i64 %2, ptr %13, align 4, !tbaa !46
  %14 = load ptr, ptr %0, align 8, !tbaa !42
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !44
  %17 = load ptr, ptr %1, align 8, !tbaa !42
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %19 = load i64, ptr %18, align 8, !tbaa !44
  %20 = load ptr, ptr %7, align 8, !tbaa !42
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
  %26 = load i64, ptr %25, align 4, !tbaa !46
  %27 = getelementptr inbounds i8, ptr %17, i64 %24
  %28 = load i64, ptr %27, align 4, !tbaa !46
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
  store i64 %28, ptr %34, align 4, !tbaa !46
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
  %42 = load i64, ptr %41, align 4, !tbaa !46
  %43 = shl nuw nsw i64 %.053165, 3
  %44 = getelementptr inbounds nuw i8, ptr %20, i64 %43
  store i64 %42, ptr %44, align 4, !tbaa !46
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
  %53 = load i64, ptr %52, align 4, !tbaa !46
  %54 = shl nuw nsw i64 %28, 3
  %55 = getelementptr inbounds nuw i8, ptr %13, i64 %54
  store i64 %53, ptr %55, align 4, !tbaa !46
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
  %64 = load i64, ptr %63, align 4, !tbaa !46
  %65 = shl nuw nsw i64 %56, 3
  %66 = getelementptr inbounds nuw i8, ptr %20, i64 %65
  %67 = load i64, ptr %66, align 4, !tbaa !46
  %68 = add i64 %67, %64
  store i64 %68, ptr %63, align 4, !tbaa !46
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
  %77 = load i64, ptr %76, align 4, !tbaa !46
  %78 = shl nuw nsw i64 %69, 3
  %79 = getelementptr inbounds nuw i8, ptr %20, i64 %78
  %80 = load i64, ptr %79, align 4, !tbaa !46
  %81 = sub i64 %77, %80
  store i64 %81, ptr %76, align 4, !tbaa !46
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
  %87 = load i64, ptr %86, align 4, !tbaa !46
  %88 = icmp eq i64 %87, 0
  %spec.select = select i1 %88, i64 %28, i64 %29
  br label %case.merge3

case.body11:                                      ; preds = %buchar_dynarray_at1.exit57
  %89 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %90 = load i64, ptr %89, align 4, !tbaa !46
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
  tail call void @bucle_pool_free(ptr %hdr.i55)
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
  tail call void @bucle_pool_free(ptr %hdr.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i88)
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
  tail call void @bucle_pool_free(ptr %hdr.i104)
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
  tail call void @bucle_pool_free(ptr %hdr)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %0) #25
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = load ptr, ptr %0, align 8, !tbaa !42
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !44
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
  %18 = load i64, ptr %17, align 8, !tbaa !44
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !44
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !44
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !44
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !44
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !44
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !44
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !44
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !48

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
  %54 = load i64, ptr %53, align 8, !tbaa !44
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !53

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !44
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #25
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !42
  %.pre8 = load i64, ptr %5, align 8, !tbaa !44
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
  tail call void @bucle_pool_free(ptr noundef %66)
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #26
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !55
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
  %9 = load i64, ptr %8, align 8, !tbaa !46
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %11) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #25
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !58

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !46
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !59

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #25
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #25
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #25
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !29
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !29
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %47) #25
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %65) #25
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
  %75 = icmp samesign ult i64 %65, 241
  br i1 %75, label %76, label %80

76:                                               ; preds = %alloc.i.i
  %77 = tail call ptr @bucle_pool_malloc(i64 noundef %total.i.i)
  %78 = icmp eq ptr %77, null
  br i1 %78, label %bucle_arc_alloc_zeroed.exit.thread.i, label %79

79:                                               ; preds = %76
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %77, i8 0, i64 range(i64 0, 257) %total.i.i, i1 false)
  br label %bucle_arc_alloc_zeroed.exit.i

80:                                               ; preds = %alloc.i.i
  %81 = add nuw i64 %65, 32
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #26
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !55
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  br label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %84, %79
  %87 = phi ptr [ %77, %79 ], [ %86, %84 ]
  store i64 1, ptr %87, align 4
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i32 %60, ptr %88, align 4
  %payload.i.i = getelementptr i8, ptr %87, i64 16
  %89 = icmp eq ptr %payload.i.i, null
  br i1 %89, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %80, %76, %lookup.i.i, %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #25
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %90 = getelementptr i8, ptr %87, i64 24
  store i64 %0, ptr %90, align 8, !tbaa !44
  %91 = getelementptr i8, ptr %87, i64 40
  store i64 %1, ptr %91, align 8, !tbaa !44
  br i1 %4, label %92, label %.loopexit

92:                                               ; preds = %dynarray_alloc.exit
  %93 = getelementptr i8, ptr %87, i64 56
  %94 = icmp samesign ult i64 %0, 4
  br i1 %94, label %.loopexit.loopexit, label %95

95:                                               ; preds = %92
  %96 = and i64 %0, 9223372036854775804
  br label %97

97:                                               ; preds = %97, %95
  %98 = phi i64 [ 0, %95 ], [ %105, %97 ]
  %99 = getelementptr inbounds nuw i64, ptr %2, i64 %98
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 16
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !46
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !46
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !44
  store <2 x i64> %102, ptr %104, align 8, !tbaa !44
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !61

107:                                              ; preds = %97
  %108 = icmp eq i64 %0, %96
  br i1 %108, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %92, %107
  %109 = phi i64 [ 0, %92 ], [ %96, %107 ]
  %110 = shl i64 %109, 3
  %111 = getelementptr i8, ptr %87, i64 %110
  %scevgep = getelementptr i8, ptr %111, i64 56
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %110
  %112 = sub i64 %48, %110
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !63
  %.pre = load i64, ptr %90, align 8, !tbaa !44
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %107, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %107 ], [ %48, %dynarray_alloc.exit ]
  %113 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %114 = getelementptr i8, ptr %113, i64 71
  %115 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %114, i64 -32)
  store ptr %115, ptr %payload.i.i, align 8, !tbaa !42
  %116 = getelementptr i8, ptr %87, i64 32
  store i64 %39, ptr %116, align 8, !tbaa !44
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
  %8 = load i64, ptr %7, align 8, !tbaa !44
  br label %9

9:                                                ; preds = %3, %5
  %10 = phi i64 [ %8, %5 ], [ %2, %3 ]
  ret i64 %10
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

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.2.42) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.3.43) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !44
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !42
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !44
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !42
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !42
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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.78) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.161)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.2.150) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.3.81) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.84, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #19 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !64
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !65
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !69
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !70
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !64
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !71
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !72
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !72
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !73
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !64
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !71
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !64
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !72
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !64
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !69
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !74
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !73
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !65
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !70
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !75
  store ptr %58, ptr %9, align 8, !tbaa !64
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !74
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !65
  store ptr %27, ptr %9, align 8, !tbaa !64
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !70
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !76
  store ptr %75, ptr %74, align 8, !tbaa !65
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !70
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !75
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !75
  store ptr %82, ptr %83, align 8, !tbaa !78
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #28
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !78
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !55
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #20 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !55
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !79

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.148) #29
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !78
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !65
  store ptr %15, ptr %9, align 8, !tbaa !76
  store ptr %9, ptr %14, align 8, !tbaa !65
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !75
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !75
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !73
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !64
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !65
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !70
  store i32 0, ptr %16, align 8, !tbaa !75
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !74
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !71
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !72
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !72
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !64
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !71
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !74
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !64
  store ptr %53, ptr %10, align 8, !tbaa !72
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !64
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !64
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !71
  store ptr %58, ptr %10, align 8, !tbaa !72
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !71
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !64
  store i32 1, ptr %31, align 8, !tbaa !74
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef nonnull @.str.2.150) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.152, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.163)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #22 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #26
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !55
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !55
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !79

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.149) #29
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !78
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #30
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !73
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #24

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #24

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
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
attributes #25 = { nounwind }
attributes #26 = { allocsize(0,1) }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { cold noreturn }
attributes #30 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26}
!llvm.ident = !{!28}
!llvm.errno.tbaa = !{!29, !33}
!llvm.module.flags = !{!37, !38, !39, !40, !41}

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
!27 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!28 = !{!"clang version 22.1.8"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C/C++ TBAA"}
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 2}
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"uwtable", i32 2}
!41 = !{i32 1, !"MaxTLSAlign", i32 65536}
!42 = !{!43, !43, i64 0}
!43 = !{!"any pointer", !31, i64 0}
!44 = !{!45, !45, i64 0}
!45 = !{!"_BitInt(64)", !31, i64 0}
!46 = !{!47, !47, i64 0}
!47 = !{!"long long", !31, i64 0}
!48 = distinct !{!48, !49, !50, !51, !52}
!49 = !{!"llvm.loop.mustprogress"}
!50 = !{!"llvm.loop.vectorize.width", i32 1}
!51 = !{!"llvm.loop.interleave.count", i32 1}
!52 = !{!"llvm.loop.unroll.runtime.disable"}
!53 = distinct !{!53, !54, !50, !51}
!54 = !{!"llvm.loop.unroll.disable"}
!55 = !{!56, !47, i64 8}
!56 = !{!"PoolHeader", !57, i64 0, !47, i64 8}
!57 = !{!"p1 _ZTS8PoolPage", !43, i64 0}
!58 = distinct !{!58, !49, !50, !51, !52}
!59 = distinct !{!59, !49, !60, !50, !51, !52}
!60 = !{!"llvm.loop.peeled.count", i32 1}
!61 = distinct !{!61, !49, !62, !52}
!62 = !{!"llvm.loop.isvectorized", i32 1}
!63 = !{!31, !31, i64 0}
!64 = !{!57, !57, i64 0}
!65 = !{!66, !67, i64 16}
!66 = !{!"PoolPage", !57, i64 0, !57, i64 8, !67, i64 16, !68, i64 24, !68, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!67 = !{!"p1 _ZTS8PoolFree", !43, i64 0}
!68 = !{!"p1 omnipotent char", !43, i64 0}
!69 = !{!66, !68, i64 32}
!70 = !{!66, !68, i64 24}
!71 = !{!66, !57, i64 8}
!72 = !{!66, !57, i64 0}
!73 = !{!66, !30, i64 44}
!74 = !{!66, !30, i64 48}
!75 = !{!66, !30, i64 40}
!76 = !{!77, !67, i64 0}
!77 = !{!"PoolFree", !67, i64 0}
!78 = !{!56, !57, i64 0}
!79 = !{!"branch_weights", !"expected", i32 2000, i32 1}
