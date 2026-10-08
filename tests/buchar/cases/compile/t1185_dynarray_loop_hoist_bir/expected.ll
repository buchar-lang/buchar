; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.r = global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.42 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.43 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.23.63 = private unnamed_addr constant [16 x i8] c"dynarray.resize\00", align 1
@.str.82 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.84 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.85 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.88 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.93, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.93 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.106 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.125 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.126 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.130 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.131 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
buchar_dynarray_dimension_or.exit.i:
  store ptr null, ptr @__bucle.src.1.a, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.r, align 8
  %1 = alloca i64, align 8
  store i64 2, ptr %0, align 8
  %2 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 4, ptr %3, align 4
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = load i64, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store i64 5, ptr %7, align 4
  store ptr %2, ptr @__bucle.src.1.a, align 8
  store i64 3, ptr %1, align 8
  %8 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  store ptr %8, ptr @__bucle.src.1.r, align 8
  %9 = load ptr, ptr @__bucle.src.1.a, align 8
  %10 = load ptr, ptr %8, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = icmp eq ptr %9, null
  br i1 %13, label %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i, label %14

buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i: ; preds = %buchar_dynarray_dimension_or.exit.i
  %.pre.i = load i64, ptr inttoptr (i64 40 to ptr), align 8, !tbaa !24
  br label %buchar_dynarray_dimension_or.exit10.i

14:                                               ; preds = %buchar_dynarray_dimension_or.exit.i
  %15 = load ptr, ptr %9, align 8, !tbaa !22
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 40
  %17 = load i64, ptr %16, align 8, !tbaa !24
  br label %buchar_dynarray_dimension_or.exit10.i

buchar_dynarray_dimension_or.exit10.i:            ; preds = %14, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i
  %18 = phi i64 [ %17, %14 ], [ %.pre.i, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i ]
  %19 = phi ptr [ %15, %14 ], [ null, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i ]
  %20 = phi i64 [ %17, %14 ], [ 0, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge.i ]
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 40
  %22 = icmp sgt i64 %18, 0
  br i1 %22, label %while.body1.preheader.i, label %__bucle.src.12.copy_shifted.exit

while.body1.preheader.i:                          ; preds = %buchar_dynarray_dimension_or.exit10.i
  %smax.i = tail call i64 @llvm.smax.i64(i64 %20, i64 0)
  %smax18.i = tail call i64 @llvm.smax.i64(i64 %12, i64 1)
  %23 = add nsw i64 %smax18.i, -1
  br label %while.body1.i

while.body1.i:                                    ; preds = %buchar_dynarray_at1.exit11.i, %while.body1.preheader.i
  %.014.i = phi i64 [ %25, %buchar_dynarray_at1.exit11.i ], [ 0, %while.body1.preheader.i ]
  %exitcond.not.i = icmp eq i64 %.014.i, %smax.i
  br i1 %exitcond.not.i, label %24, label %buchar_dynarray_at1.exit.i

24:                                               ; preds = %while.body1.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %smax.i, i64 noundef %20)
  unreachable

buchar_dynarray_at1.exit.i:                       ; preds = %while.body1.i
  %25 = add nuw nsw i64 %.014.i, 1
  %exitcond19.not.i = icmp eq i64 %.014.i, %23
  br i1 %exitcond19.not.i, label %26, label %buchar_dynarray_at1.exit11.i

26:                                               ; preds = %buchar_dynarray_at1.exit.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %25, i64 noundef %12)
  unreachable

buchar_dynarray_at1.exit11.i:                     ; preds = %buchar_dynarray_at1.exit.i
  %27 = shl i64 %.014.i, 3
  %28 = getelementptr inbounds i8, ptr %19, i64 %27
  %29 = load i64, ptr %28, align 4
  %30 = shl i64 %25, 3
  %31 = getelementptr inbounds i8, ptr %10, i64 %30
  store i64 %29, ptr %31, align 4
  %32 = load i64, ptr %21, align 8, !tbaa !24
  %33 = icmp slt i64 %25, %32
  br i1 %33, label %while.body1.i, label %__bucle.src.12.copy_shifted.exit

__bucle.src.12.copy_shifted.exit:                 ; preds = %buchar_dynarray_at1.exit11.i, %buchar_dynarray_dimension_or.exit10.i
  tail call void @__bucle.src.4.grow(ptr nonnull @__bucle.src.1.r)
  %34 = load ptr, ptr @__bucle.src.1.r, align 8
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 40
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = icmp sgt i64 %36, 0
  br i1 %37, label %buchar_dynarray_addr1.exit, label %38

38:                                               ; preds = %__bucle.src.12.copy_shifted.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %36)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.12.copy_shifted.exit
  %39 = load ptr, ptr %34, align 8, !tbaa !22
  %40 = load i64, ptr %39, align 4
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %40) #26
  %putchar.i = tail call i32 @putchar(i32 10)
  %42 = load ptr, ptr @__bucle.src.1.r, align 8
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 40
  %44 = load i64, ptr %43, align 8, !tbaa !24
  %45 = icmp sgt i64 %44, 1
  br i1 %45, label %buchar_dynarray_addr1.exit1, label %46

46:                                               ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %44)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %47 = load ptr, ptr %42, align 8, !tbaa !22
  %48 = getelementptr inbounds nuw i8, ptr %42, i64 24
  %49 = load i64, ptr %48, align 8, !tbaa !24
  %50 = getelementptr inbounds i8, ptr %47, i64 %49
  %51 = load i64, ptr %50, align 4
  %52 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %51) #26
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %53 = load ptr, ptr @__bucle.src.1.r, align 8
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 40
  %55 = load i64, ptr %54, align 8, !tbaa !24
  %56 = icmp sgt i64 %55, 2
  br i1 %56, label %buchar_dynarray_addr1.exit3, label %57

57:                                               ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %55)
  unreachable

buchar_dynarray_addr1.exit3:                      ; preds = %buchar_dynarray_addr1.exit1
  %58 = load ptr, ptr %53, align 8, !tbaa !22
  %59 = getelementptr inbounds nuw i8, ptr %53, i64 24
  %60 = load i64, ptr %59, align 8, !tbaa !24
  %61 = shl i64 %60, 1
  %62 = getelementptr inbounds i8, ptr %58, i64 %61
  %63 = load i64, ptr %62, align 4
  %64 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %63) #26
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %65 = load ptr, ptr @__bucle.src.1.r, align 8
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 40
  %67 = load i64, ptr %66, align 8, !tbaa !24
  %68 = icmp sgt i64 %67, 4
  br i1 %68, label %buchar_dynarray_addr1.exit5, label %69

69:                                               ; preds = %buchar_dynarray_addr1.exit3
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 4, i64 noundef %67)
  unreachable

buchar_dynarray_addr1.exit5:                      ; preds = %buchar_dynarray_addr1.exit3
  %70 = load ptr, ptr %65, align 8, !tbaa !22
  %71 = getelementptr inbounds nuw i8, ptr %65, i64 24
  %72 = load i64, ptr %71, align 8, !tbaa !24
  %73 = shl i64 %72, 2
  %74 = getelementptr inbounds i8, ptr %70, i64 %73
  %75 = load i64, ptr %74, align 4
  %76 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %75) #26
  %putchar.i6 = tail call i32 @putchar(i32 10)
  %77 = load ptr, ptr @__bucle.src.1.a, align 8
  %78 = icmp eq ptr %77, null
  br i1 %78, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit5
  %hdr.i = getelementptr i8, ptr %77, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %79 = icmp eq i64 %rc1.i, 0
  br i1 %79, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %77, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %80 = add i32 %tid.i, -1
  %81 = icmp ult i32 %80, 63
  br i1 %81, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %82 = icmp eq ptr %desc.i, null
  br i1 %82, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %83 = icmp eq ptr %dtor.i, null
  br i1 %83, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %77)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit5, %do_release.i, %skip_dtor.i
  %84 = load ptr, ptr @__bucle.src.1.r, align 8
  %85 = icmp eq ptr %84, null
  br i1 %85, label %bucle_arc_release.exit23, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %84, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %86 = icmp eq i64 %rc1.i10, 0
  br i1 %86, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %84, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %87 = add i32 %tid.i13, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %89 = icmp eq ptr %desc.i18, null
  br i1 %89, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %90 = icmp eq ptr %dtor.i21, null
  br i1 %90, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %84)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @free(ptr %hdr.i8)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %do_release.i7, %skip_dtor.i14
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @__bucle.src.12.copy_shifted(ptr readonly captures(address_is_null) %0, ptr readonly captures(none) %1) local_unnamed_addr #1 {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  br i1 %3, label %buchar_dynarray_dimension_or.exit, label %4

4:                                                ; preds = %entry
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %7 = load i64, ptr %6, align 8, !tbaa !24
  br label %buchar_dynarray_dimension_or.exit

buchar_dynarray_dimension_or.exit:                ; preds = %entry, %4
  %8 = phi ptr [ %5, %4 ], [ null, %entry ]
  %9 = phi i64 [ %7, %4 ], [ 0, %entry ]
  %10 = icmp eq ptr %0, null
  br i1 %10, label %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge, label %11

buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge: ; preds = %buchar_dynarray_dimension_or.exit
  %.pre = load i64, ptr inttoptr (i64 40 to ptr), align 8, !tbaa !24
  br label %buchar_dynarray_dimension_or.exit10

11:                                               ; preds = %buchar_dynarray_dimension_or.exit
  %12 = load ptr, ptr %0, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %14 = load i64, ptr %13, align 8, !tbaa !24
  br label %buchar_dynarray_dimension_or.exit10

buchar_dynarray_dimension_or.exit10:              ; preds = %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge, %11
  %15 = phi i64 [ %14, %11 ], [ %.pre, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge ]
  %16 = phi ptr [ %12, %11 ], [ null, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge ]
  %17 = phi i64 [ %14, %11 ], [ 0, %buchar_dynarray_dimension_or.exit.buchar_dynarray_dimension_or.exit10_crit_edge ]
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %19 = icmp sgt i64 %15, 0
  br i1 %19, label %while.body1.preheader, label %while.exit2

while.body1.preheader:                            ; preds = %buchar_dynarray_dimension_or.exit10
  %smax = tail call i64 @llvm.smax.i64(i64 %17, i64 0)
  %smax18 = tail call i64 @llvm.smax.i64(i64 %9, i64 1)
  %20 = add nsw i64 %smax18, -1
  br label %while.body1

while.body1:                                      ; preds = %while.body1.preheader, %buchar_dynarray_at1.exit11
  %.014 = phi i64 [ %22, %buchar_dynarray_at1.exit11 ], [ 0, %while.body1.preheader ]
  %exitcond.not = icmp eq i64 %.014, %smax
  br i1 %exitcond.not, label %21, label %buchar_dynarray_at1.exit

21:                                               ; preds = %while.body1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %smax, i64 noundef %17)
  unreachable

buchar_dynarray_at1.exit:                         ; preds = %while.body1
  %22 = add nuw nsw i64 %.014, 1
  %exitcond19.not = icmp eq i64 %.014, %20
  br i1 %exitcond19.not, label %23, label %buchar_dynarray_at1.exit11

23:                                               ; preds = %buchar_dynarray_at1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %22, i64 noundef %9)
  unreachable

buchar_dynarray_at1.exit11:                       ; preds = %buchar_dynarray_at1.exit
  %24 = shl i64 %.014, 3
  %25 = getelementptr inbounds i8, ptr %16, i64 %24
  %26 = load i64, ptr %25, align 4
  %27 = shl i64 %22, 3
  %28 = getelementptr inbounds i8, ptr %8, i64 %27
  store i64 %26, ptr %28, align 4
  %29 = load i64, ptr %18, align 8, !tbaa !24
  %30 = icmp slt i64 %22, %29
  br i1 %30, label %while.body1, label %while.exit2

while.exit2:                                      ; preds = %buchar_dynarray_at1.exit11, %buchar_dynarray_dimension_or.exit10
  ret void
}

; Function Attrs: nounwind uwtable
define void @__bucle.src.4.grow(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = alloca i64, align 8
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %4 = load i64, ptr %3, align 8, !tbaa !24
  %5 = add i64 %4, 1
  store i64 %5, ptr %1, align 8
  call void @buchar_dynarray_resize_nd(ptr %2, ptr nonnull %1, ptr null)
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %8 = load i64, ptr %7, align 8, !tbaa !24
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %buchar_dynarray_addr1.exit11, label %10

10:                                               ; preds = %buchar_dynarray_addr1.exit11, %entry
  %.013.lcssa = phi i64 [ 0, %entry ], [ 1, %buchar_dynarray_addr1.exit11 ]
  %.lcssa = phi i64 [ %8, %entry ], [ %20, %buchar_dynarray_addr1.exit11 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.lcssa, i64 noundef %.lcssa)
  unreachable

buchar_dynarray_addr1.exit11:                     ; preds = %entry
  %11 = load ptr, ptr %6, align 8, !tbaa !22
  %12 = load i64, ptr %11, align 4
  %13 = add i64 %12, 1
  store i64 %13, ptr %11, align 4
  %14 = load ptr, ptr %0, align 8
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = add i64 %16, 1
  store i64 %17, ptr %1, align 8
  call void @buchar_dynarray_resize_nd(ptr %14, ptr nonnull %1, ptr null)
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 40
  %20 = load i64, ptr %19, align 8, !tbaa !24
  %21 = icmp sgt i64 %20, 1
  br i1 %21, label %buchar_dynarray_addr1.exit11.1, label %10

buchar_dynarray_addr1.exit11.1:                   ; preds = %buchar_dynarray_addr1.exit11
  %22 = load ptr, ptr %18, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = getelementptr inbounds i8, ptr %22, i64 %24
  %26 = load i64, ptr %25, align 4
  %27 = add i64 %26, 1
  store i64 %27, ptr %25, align 4
  ret void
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #26
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #5

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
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
  br i1 %42, label %43, label %14, !llvm.loop !26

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !28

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
  tail call void %3(i64 2, ptr %slot.i) #26
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  %.pre6 = load i64, ptr %5, align 8, !tbaa !24
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %.loopexit
  %65 = phi i64 [ %.pre6, %buchar_arc_elems_release_n.exit.loopexit ], [ %6, %.loopexit ]
  %66 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %.loopexit ]
  %67 = shl i64 %65, 3
  %68 = add i64 %67, 55
  %69 = and i64 %68, -16
  %70 = getelementptr inbounds i8, ptr %0, i64 %69
  %71 = icmp eq ptr %66, %70
  br i1 %71, label %73, label %72

72:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %66)
  br label %73

73:                                               ; preds = %buchar_arc_elems_release_n.exit, %72
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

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
  %22 = load i64, ptr %21, align 8, !tbaa !24
  %23 = mul i64 %22, %18
  %24 = add nuw nsw i64 %19, 1
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !30

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %27) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %31) #26
  unreachable

37:                                               ; preds = %30, %33
  %38 = mul i64 %31, %1
  %39 = tail call i64 @llvm.umax.i64(i64 %38, i64 1)
  %40 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %39) #26
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %55) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %68 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %68, align 8, !tbaa !24
  %69 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %69, align 8, !tbaa !24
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
  %83 = load <2 x i64>, ptr %81, align 8, !tbaa !24
  %84 = load <2 x i64>, ptr %82, align 8, !tbaa !24
  %85 = getelementptr inbounds nuw i64, ptr %72, i64 %80
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  store <2 x i64> %83, ptr %85, align 8, !tbaa !24
  store <2 x i64> %84, ptr %86, align 8, !tbaa !24
  %87 = add nuw nsw i64 %80, 4
  %88 = icmp eq i64 %87, %78
  br i1 %88, label %89, label %79, !llvm.loop !31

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep13, i64 %97, i1 false), !tbaa !24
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
  %106 = load i64, ptr %105, align 8, !tbaa !24
  %107 = mul i64 %106, %103
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 8
  %109 = load i64, ptr %108, align 8, !tbaa !24
  %110 = mul i64 %107, %109
  %111 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %112 = load i64, ptr %111, align 8, !tbaa !24
  %113 = mul i64 %110, %112
  %114 = getelementptr inbounds nuw i8, ptr %105, i64 24
  %115 = load i64, ptr %114, align 8, !tbaa !24
  %116 = mul i64 %113, %115
  %117 = getelementptr inbounds nuw i8, ptr %105, i64 32
  %118 = load i64, ptr %117, align 8, !tbaa !24
  %119 = mul i64 %116, %118
  %120 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %121 = load i64, ptr %120, align 8, !tbaa !24
  %122 = mul i64 %119, %121
  %123 = getelementptr inbounds nuw i8, ptr %105, i64 48
  %124 = load i64, ptr %123, align 8, !tbaa !24
  %125 = mul i64 %122, %124
  %126 = getelementptr inbounds nuw i8, ptr %105, i64 56
  %127 = load i64, ptr %126, align 8, !tbaa !24
  %128 = mul i64 %125, %127
  %129 = add nuw nsw i64 %104, 8
  %130 = icmp eq i64 %129, %10
  br i1 %130, label %11, label %102, !llvm.loop !34

.loopexit:                                        ; preds = %.preheader, %.loopexit5, %89, %dynarray_alloc.exit
  %131 = load i64, ptr %68, align 8, !tbaa !24
  %132 = shl i64 %131, 3
  %133 = add i64 %132, 55
  %134 = and i64 %133, -16
  %135 = getelementptr inbounds i8, ptr %payload.i.i, i64 %134
  store ptr %135, ptr %payload.i.i, align 8, !tbaa !22
  %136 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %31, ptr %136, align 8, !tbaa !24
  ret ptr %payload.i.i

.preheader:                                       ; preds = %.loopexit5, %.preheader
  %137 = phi i64 [ %153, %.preheader ], [ %99, %.loopexit5 ]
  %138 = getelementptr inbounds nuw i64, ptr %2, i64 %137
  %139 = load i64, ptr %138, align 8, !tbaa !24
  %140 = getelementptr inbounds nuw i64, ptr %72, i64 %137
  store i64 %139, ptr %140, align 8, !tbaa !24
  %141 = add nuw nsw i64 %137, 1
  %142 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !24
  %144 = getelementptr inbounds nuw i64, ptr %72, i64 %141
  store i64 %143, ptr %144, align 8, !tbaa !24
  %145 = add nuw nsw i64 %137, 2
  %146 = getelementptr inbounds nuw i64, ptr %2, i64 %145
  %147 = load i64, ptr %146, align 8, !tbaa !24
  %148 = getelementptr inbounds nuw i64, ptr %72, i64 %145
  store i64 %147, ptr %148, align 8, !tbaa !24
  %149 = add nuw nsw i64 %137, 3
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %149
  %151 = load i64, ptr %150, align 8, !tbaa !24
  %152 = getelementptr inbounds nuw i64, ptr %72, i64 %149
  store i64 %151, ptr %152, align 8, !tbaa !24
  %153 = add nuw nsw i64 %137, 4
  %154 = icmp eq i64 %153, %0
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !35
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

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

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #17

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_resize_nd(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #7 {
  %4 = ptrtoint ptr %1 to i64
  %5 = ptrtoint ptr %0 to i64
  %6 = alloca [8 x i64], align 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !24
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %.preheader72, label %.loopexit60

.preheader72:                                     ; preds = %3, %16
  %10 = phi i64 [ %18, %16 ], [ 0, %3 ]
  %11 = phi i64 [ %17, %16 ], [ 1, %3 ]
  %12 = getelementptr inbounds nuw i64, ptr %1, i64 %10
  %13 = load i64, ptr %12, align 8, !tbaa !24
  %14 = icmp slt i64 %13, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %.preheader72
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %13) #26
  unreachable

16:                                               ; preds = %.preheader72
  %17 = mul i64 %13, %11
  %18 = add nuw nsw i64 %10, 1
  %19 = icmp eq i64 %18, %8
  br i1 %19, label %20, label %.preheader72, !llvm.loop !36

20:                                               ; preds = %16
  %21 = icmp eq i64 %8, 1
  br i1 %21, label %.thread55, label %22

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %27

24:                                               ; preds = %27
  %25 = add nuw nsw i64 %28, 1
  %26 = icmp eq i64 %25, %8
  br i1 %26, label %314, label %27, !llvm.loop !37

27:                                               ; preds = %22, %24
  %28 = phi i64 [ 1, %22 ], [ %25, %24 ]
  %29 = getelementptr inbounds nuw i64, ptr %23, i64 %28
  %30 = load i64, ptr %29, align 8, !tbaa !24
  %31 = getelementptr inbounds nuw i64, ptr %1, i64 %28
  %32 = load i64, ptr %31, align 8, !tbaa !24
  %33 = icmp eq i64 %30, %32
  br i1 %33, label %24, label %34

34:                                               ; preds = %27
  %35 = add nsw i64 %8, -1
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %37 = load i64, ptr %36, align 8, !tbaa !24
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %39 = load ptr, ptr %38, align 8, !tbaa !22
  %40 = and i64 %8, 7
  %41 = icmp samesign ult i64 %8, 8
  br i1 %41, label %75, label %42

42:                                               ; preds = %34
  %43 = and i64 %8, 9223372036854775800
  br label %44

44:                                               ; preds = %44, %42
  %45 = phi i64 [ 0, %42 ], [ %71, %44 ]
  %46 = phi i64 [ 1, %42 ], [ %70, %44 ]
  %47 = getelementptr inbounds nuw i64, ptr %23, i64 %45
  %48 = load i64, ptr %47, align 8, !tbaa !24
  %49 = mul i64 %48, %46
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !24
  %52 = mul i64 %49, %51
  %53 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %54 = load i64, ptr %53, align 8, !tbaa !24
  %55 = mul i64 %52, %54
  %56 = getelementptr inbounds nuw i8, ptr %47, i64 24
  %57 = load i64, ptr %56, align 8, !tbaa !24
  %58 = mul i64 %55, %57
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !24
  %61 = mul i64 %58, %60
  %62 = getelementptr inbounds nuw i8, ptr %47, i64 40
  %63 = load i64, ptr %62, align 8, !tbaa !24
  %64 = mul i64 %61, %63
  %65 = getelementptr inbounds nuw i8, ptr %47, i64 48
  %66 = load i64, ptr %65, align 8, !tbaa !24
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds nuw i8, ptr %47, i64 56
  %69 = load i64, ptr %68, align 8, !tbaa !24
  %70 = mul i64 %67, %69
  %71 = add nuw nsw i64 %45, 8
  %72 = icmp eq i64 %71, %43
  br i1 %72, label %73, label %44, !llvm.loop !26

73:                                               ; preds = %44
  %74 = icmp eq i64 %40, 0
  br i1 %74, label %.loopexit71, label %75

75:                                               ; preds = %73, %34
  %76 = phi i64 [ 0, %34 ], [ %43, %73 ]
  %77 = phi i64 [ 1, %34 ], [ %70, %73 ]
  %78 = icmp ne i64 %40, 0
  tail call void @llvm.assume(i1 %78)
  br label %79

79:                                               ; preds = %79, %75
  %80 = phi i64 [ %86, %79 ], [ %76, %75 ]
  %81 = phi i64 [ %85, %79 ], [ %77, %75 ]
  %82 = phi i64 [ %87, %79 ], [ 0, %75 ]
  %83 = getelementptr inbounds nuw i64, ptr %23, i64 %80
  %84 = load i64, ptr %83, align 8, !tbaa !24
  %85 = mul i64 %84, %81
  %86 = add nuw nsw i64 %80, 1
  %87 = add nuw nsw i64 %82, 1
  %88 = icmp eq i64 %87, %40
  br i1 %88, label %.loopexit71, label %79, !llvm.loop !38

.loopexit71:                                      ; preds = %79, %73
  %89 = phi i64 [ %70, %73 ], [ %85, %79 ]
  %90 = load ptr, ptr %0, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #26
  %91 = icmp slt i64 %8, 10
  br i1 %91, label %100, label %92

92:                                               ; preds = %.loopexit71
  %93 = icmp samesign ugt i64 %8, 2305843009213693952
  br i1 %93, label %94, label %95

94:                                               ; preds = %92
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %35) #26
  unreachable

95:                                               ; preds = %92
  %96 = shl nuw i64 %35, 3
  %97 = tail call ptr @malloc(i64 noundef %96) #27
  %98 = icmp eq ptr %97, null
  br i1 %98, label %99, label %.thread

99:                                               ; preds = %95
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.63) #26
  unreachable

100:                                              ; preds = %.loopexit71
  %101 = icmp eq i64 %8, 2
  br i1 %101, label %107, label %.thread

.thread:                                          ; preds = %95, %100
  %102 = phi ptr [ %6, %100 ], [ %97, %95 ]
  %103 = and i64 %35, -2
  br label %153

104:                                              ; preds = %153
  %105 = and i64 %35, 1
  %106 = icmp eq i64 %105, 0
  br i1 %106, label %120, label %107

107:                                              ; preds = %104, %100
  %108 = phi ptr [ %6, %100 ], [ %102, %104 ]
  %109 = phi i64 [ 1, %100 ], [ %172, %104 ]
  %110 = phi i64 [ 1, %100 ], [ %173, %104 ]
  %111 = phi i64 [ 0, %100 ], [ %103, %104 ]
  %112 = getelementptr inbounds nuw i64, ptr %23, i64 %111
  %113 = load i64, ptr %112, align 8, !tbaa !24
  %114 = getelementptr inbounds nuw i64, ptr %1, i64 %111
  %115 = load i64, ptr %114, align 8, !tbaa !24
  %116 = tail call i64 @llvm.smin.i64(i64 %113, i64 %115)
  %117 = getelementptr inbounds nuw i64, ptr %108, i64 %111
  store i64 %116, ptr %117, align 8, !tbaa !24
  %118 = mul i64 %116, %109
  %119 = mul i64 %115, %110
  br label %120

120:                                              ; preds = %107, %104
  %121 = phi ptr [ %108, %107 ], [ %102, %104 ]
  %122 = phi i64 [ %119, %107 ], [ %173, %104 ]
  %123 = phi i64 [ %118, %107 ], [ %172, %104 ]
  %124 = getelementptr inbounds nuw i64, ptr %23, i64 %35
  %125 = load i64, ptr %124, align 8, !tbaa !24
  %126 = getelementptr inbounds nuw i64, ptr %1, i64 %35
  %127 = load i64, ptr %126, align 8, !tbaa !24
  %128 = tail call i64 @llvm.smin.i64(i64 %125, i64 %127)
  %129 = icmp slt i64 %17, 0
  br i1 %129, label %130, label %131

130:                                              ; preds = %120
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %17) #26
  unreachable

131:                                              ; preds = %120
  %132 = icmp eq i64 %37, 0
  br i1 %132, label %137, label %133

133:                                              ; preds = %131
  %134 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %37, i64 %17)
  %135 = extractvalue { i64, i1 } %134, 1
  br i1 %135, label %136, label %137

136:                                              ; preds = %133
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %17) #26
  unreachable

137:                                              ; preds = %133, %131
  %138 = tail call i64 @llvm.umax.i64(i64 %17, i64 1)
  %139 = tail call i64 @llvm.umax.i64(i64 %37, i64 1)
  %140 = tail call ptr @calloc(i64 noundef %138, i64 noundef %139) #28
  %141 = icmp eq ptr %140, null
  br i1 %141, label %142, label %143

142:                                              ; preds = %137
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.63) #26
  unreachable

143:                                              ; preds = %137
  %144 = icmp sgt i64 %128, 0
  %145 = select i1 %144, i64 %123, i64 0
  %146 = icmp sgt i64 %145, 0
  br i1 %146, label %147, label %.loopexit70

147:                                              ; preds = %143
  %148 = add nsw i64 %8, -2
  %149 = mul i64 %128, %37
  %150 = icmp eq ptr %39, null
  %151 = icmp slt i64 %128, 1
  %152 = select i1 %150, i1 true, i1 %151
  br label %178

153:                                              ; preds = %153, %.thread
  %154 = phi i64 [ 1, %.thread ], [ %172, %153 ]
  %155 = phi i64 [ 1, %.thread ], [ %173, %153 ]
  %156 = phi i64 [ 0, %.thread ], [ %174, %153 ]
  %157 = getelementptr inbounds nuw i64, ptr %23, i64 %156
  %158 = load i64, ptr %157, align 8, !tbaa !24
  %159 = getelementptr inbounds nuw i64, ptr %1, i64 %156
  %160 = load i64, ptr %159, align 8, !tbaa !24
  %161 = tail call i64 @llvm.smin.i64(i64 %158, i64 %160)
  %162 = getelementptr inbounds nuw i64, ptr %102, i64 %156
  store i64 %161, ptr %162, align 8, !tbaa !24
  %163 = mul i64 %161, %154
  %164 = mul i64 %160, %155
  %165 = or disjoint i64 %156, 1
  %166 = getelementptr inbounds nuw i64, ptr %23, i64 %165
  %167 = load i64, ptr %166, align 8, !tbaa !24
  %168 = getelementptr inbounds nuw i64, ptr %1, i64 %165
  %169 = load i64, ptr %168, align 8, !tbaa !24
  %170 = tail call i64 @llvm.smin.i64(i64 %167, i64 %169)
  %171 = getelementptr inbounds nuw i64, ptr %102, i64 %165
  store i64 %170, ptr %171, align 8, !tbaa !24
  %172 = mul i64 %163, %170
  %173 = mul i64 %164, %169
  %174 = add nuw i64 %156, 2
  %175 = icmp eq i64 %174, %103
  br i1 %175, label %104, label %153, !llvm.loop !39

.loopexit70:                                      ; preds = %.loopexit69, %143
  %176 = icmp ne ptr %39, null
  %177 = icmp sgt i64 %89, 0
  %or.cond = select i1 %176, i1 %177, i1 false
  br i1 %or.cond, label %body.i, label %buchar_arc_elems_release_n.exit

178:                                              ; preds = %.loopexit69, %147
  %179 = phi i64 [ 0, %147 ], [ %213, %.loopexit69 ]
  br label %185

180:                                              ; preds = %185
  %181 = mul i64 %199, %37
  %182 = mul i64 %197, %37
  %183 = getelementptr inbounds i8, ptr %140, i64 %181
  %184 = getelementptr inbounds i8, ptr %90, i64 %182
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %183, ptr align 1 %184, i64 %149, i1 false)
  br i1 %152, label %.loopexit69, label %do.i

185:                                              ; preds = %178, %185
  %186 = phi i64 [ %206, %185 ], [ %148, %178 ]
  %187 = phi i64 [ %205, %185 ], [ %127, %178 ]
  %188 = phi i64 [ %202, %185 ], [ %125, %178 ]
  %189 = phi i64 [ %199, %185 ], [ 0, %178 ]
  %190 = phi i64 [ %197, %185 ], [ 0, %178 ]
  %191 = phi i64 [ %194, %185 ], [ %179, %178 ]
  %192 = getelementptr inbounds nuw i64, ptr %121, i64 %186
  %193 = load i64, ptr %192, align 8, !tbaa !24
  %.frozen = freeze i64 %191
  %.frozen207 = freeze i64 %193
  %194 = sdiv i64 %.frozen, %.frozen207
  %195 = mul i64 %194, %.frozen207
  %.decomposed = sub i64 %.frozen, %195
  %196 = mul i64 %.decomposed, %188
  %197 = add i64 %196, %190
  %198 = mul i64 %.decomposed, %187
  %199 = add i64 %198, %189
  %200 = getelementptr inbounds nuw i64, ptr %23, i64 %186
  %201 = load i64, ptr %200, align 8, !tbaa !24
  %202 = mul i64 %201, %188
  %203 = getelementptr inbounds nuw i64, ptr %1, i64 %186
  %204 = load i64, ptr %203, align 8, !tbaa !24
  %205 = mul i64 %204, %187
  %206 = add nsw i64 %186, -1
  %207 = icmp eq i64 %186, 0
  br i1 %207, label %180, label %185, !llvm.loop !40

do.i:                                             ; preds = %180, %do.i
  %208 = phi i64 [ %211, %do.i ], [ 0, %180 ]
  %209 = mul i64 %208, %37
  %210 = getelementptr inbounds i8, ptr %183, i64 %209
  tail call void %39(i64 1, ptr nonnull %210) #26
  %211 = add nuw nsw i64 %208, 1
  %212 = icmp eq i64 %211, %128
  br i1 %212, label %.loopexit69, label %do.i, !llvm.loop !41

.loopexit69:                                      ; preds = %do.i, %180
  %213 = add nuw nsw i64 %179, 1
  %214 = icmp eq i64 %213, %145
  br i1 %214, label %.loopexit70, label %178, !llvm.loop !42

body.i:                                           ; preds = %.loopexit70, %body.i
  %j1.i = phi i64 [ %216, %body.i ], [ 0, %.loopexit70 ]
  %215 = mul i64 %j1.i, %37
  %slot.i = getelementptr i8, ptr %90, i64 %215
  tail call void %39(i64 2, ptr %slot.i) #26
  %216 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %216, %89
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %.loopexit70
  %217 = load ptr, ptr %0, align 8, !tbaa !22
  %218 = load i64, ptr %7, align 8, !tbaa !24
  %219 = shl i64 %218, 3
  %220 = add i64 %219, 55
  %221 = and i64 %220, -16
  %222 = getelementptr inbounds i8, ptr %0, i64 %221
  %223 = icmp eq ptr %217, %222
  br i1 %223, label %225, label %224

224:                                              ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %217)
  br label %225

225:                                              ; preds = %224, %buchar_arc_elems_release_n.exit
  store ptr %140, ptr %0, align 8, !tbaa !22
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %17, ptr %226, align 8, !tbaa !24
  br i1 %41, label %245, label %227

227:                                              ; preds = %225
  %228 = add i64 %5, 40
  %229 = sub i64 %228, %4
  %230 = icmp ult i64 %229, 32
  br i1 %230, label %245, label %231

231:                                              ; preds = %227
  %232 = and i64 %8, 9223372036854775804
  br label %233

233:                                              ; preds = %233, %231
  %234 = phi i64 [ 0, %231 ], [ %241, %233 ]
  %235 = getelementptr inbounds nuw i64, ptr %1, i64 %234
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 16
  %237 = load <2 x i64>, ptr %235, align 8, !tbaa !24
  %238 = load <2 x i64>, ptr %236, align 8, !tbaa !24
  %239 = getelementptr inbounds nuw i64, ptr %23, i64 %234
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 16
  store <2 x i64> %237, ptr %239, align 8, !tbaa !24
  store <2 x i64> %238, ptr %240, align 8, !tbaa !24
  %241 = add nuw i64 %234, 4
  %242 = icmp eq i64 %241, %232
  br i1 %242, label %243, label %233, !llvm.loop !43

243:                                              ; preds = %233
  %244 = icmp eq i64 %8, %232
  br i1 %244, label %.loopexit65, label %245

245:                                              ; preds = %227, %225, %243
  %246 = phi i64 [ 0, %227 ], [ 0, %225 ], [ %232, %243 ]
  %247 = and i64 %8, 3
  %248 = icmp eq i64 %247, 0
  br i1 %248, label %.loopexit67, label %.preheader66

.preheader66:                                     ; preds = %245, %.preheader66
  %249 = phi i64 [ %254, %.preheader66 ], [ %246, %245 ]
  %250 = phi i64 [ %255, %.preheader66 ], [ 0, %245 ]
  %251 = getelementptr inbounds nuw i64, ptr %1, i64 %249
  %252 = load i64, ptr %251, align 8, !tbaa !24
  %253 = getelementptr inbounds nuw i64, ptr %23, i64 %249
  store i64 %252, ptr %253, align 8, !tbaa !24
  %254 = add nuw nsw i64 %249, 1
  %255 = add nuw nsw i64 %250, 1
  %256 = icmp eq i64 %255, %247
  br i1 %256, label %.loopexit67, label %.preheader66, !llvm.loop !44

.loopexit67:                                      ; preds = %.preheader66, %245
  %257 = phi i64 [ %246, %245 ], [ %254, %.preheader66 ]
  %258 = sub nsw i64 %246, %8
  %259 = icmp ugt i64 %258, -4
  br i1 %259, label %.loopexit65, label %.preheader64

.loopexit65:                                      ; preds = %.preheader64, %.loopexit67, %243
  %260 = icmp ne ptr %2, null
  %261 = icmp sgt i64 %122, 0
  %262 = select i1 %260, i1 %261, i1 false
  br i1 %262, label %263, label %.loopexit63

263:                                              ; preds = %.loopexit65
  %264 = mul i64 %127, %37
  %265 = add nsw i64 %8, -2
  br label %284

.preheader64:                                     ; preds = %.loopexit67, %.preheader64
  %266 = phi i64 [ %282, %.preheader64 ], [ %257, %.loopexit67 ]
  %267 = getelementptr inbounds nuw i64, ptr %1, i64 %266
  %268 = load i64, ptr %267, align 8, !tbaa !24
  %269 = getelementptr inbounds nuw i64, ptr %23, i64 %266
  store i64 %268, ptr %269, align 8, !tbaa !24
  %270 = add nuw nsw i64 %266, 1
  %271 = getelementptr inbounds nuw i64, ptr %1, i64 %270
  %272 = load i64, ptr %271, align 8, !tbaa !24
  %273 = getelementptr inbounds nuw i64, ptr %23, i64 %270
  store i64 %272, ptr %273, align 8, !tbaa !24
  %274 = add nuw nsw i64 %266, 2
  %275 = getelementptr inbounds nuw i64, ptr %1, i64 %274
  %276 = load i64, ptr %275, align 8, !tbaa !24
  %277 = getelementptr inbounds nuw i64, ptr %23, i64 %274
  store i64 %276, ptr %277, align 8, !tbaa !24
  %278 = add nuw nsw i64 %266, 3
  %279 = getelementptr inbounds nuw i64, ptr %1, i64 %278
  %280 = load i64, ptr %279, align 8, !tbaa !24
  %281 = getelementptr inbounds nuw i64, ptr %23, i64 %278
  store i64 %280, ptr %281, align 8, !tbaa !24
  %282 = add nuw nsw i64 %266, 4
  %283 = icmp eq i64 %282, %8
  br i1 %283, label %.loopexit65, label %.preheader64, !llvm.loop !45

284:                                              ; preds = %.loopexit62, %263
  %285 = phi i64 [ 0, %263 ], [ %304, %.loopexit62 ]
  %286 = mul i64 %264, %285
  %287 = getelementptr inbounds i8, ptr %140, i64 %286
  br label %288

288:                                              ; preds = %284, %298
  %289 = phi i64 [ %299, %298 ], [ %265, %284 ]
  %290 = phi i64 [ %293, %298 ], [ %285, %284 ]
  %291 = getelementptr inbounds nuw i64, ptr %1, i64 %289
  %292 = load i64, ptr %291, align 8, !tbaa !24
  %.frozen208 = freeze i64 %290
  %.frozen209 = freeze i64 %292
  %293 = sdiv i64 %.frozen208, %.frozen209
  %294 = mul i64 %293, %.frozen209
  %.decomposed210 = sub i64 %.frozen208, %294
  %295 = getelementptr inbounds nuw i64, ptr %121, i64 %289
  %296 = load i64, ptr %295, align 8, !tbaa !24
  %297 = icmp slt i64 %.decomposed210, %296
  br i1 %297, label %298, label %301

298:                                              ; preds = %288
  %299 = add nsw i64 %289, -1
  %300 = icmp sgt i64 %289, 0
  br i1 %300, label %288, label %301, !llvm.loop !46

301:                                              ; preds = %298, %288
  %302 = phi i64 [ %128, %298 ], [ 0, %288 ]
  %303 = icmp slt i64 %302, %127
  br i1 %303, label %.preheader61, label %.loopexit62

.loopexit62:                                      ; preds = %.preheader61, %301
  %304 = add nuw nsw i64 %285, 1
  %305 = icmp eq i64 %304, %122
  br i1 %305, label %.loopexit63, label %284, !llvm.loop !47

.preheader61:                                     ; preds = %301, %.preheader61
  %306 = phi i64 [ %309, %.preheader61 ], [ %302, %301 ]
  %307 = mul i64 %306, %37
  %308 = getelementptr inbounds i8, ptr %287, i64 %307
  tail call void %2(ptr noundef nonnull %308) #26
  %309 = add i64 %306, 1
  %310 = icmp eq i64 %309, %127
  br i1 %310, label %.loopexit62, label %.preheader61, !llvm.loop !48

.loopexit63:                                      ; preds = %.loopexit62, %.loopexit65
  %311 = icmp eq ptr %121, %6
  br i1 %311, label %313, label %312

312:                                              ; preds = %.loopexit63
  call void @free(ptr noundef nonnull %121)
  br label %313

313:                                              ; preds = %.loopexit63, %312
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #26
  br label %buchar_arc_elems_release_n.exit53

314:                                              ; preds = %24
  %315 = and i64 %8, 7
  %316 = icmp samesign ult i64 %8, 8
  br i1 %316, label %.thread55, label %317

317:                                              ; preds = %314
  %318 = and i64 %8, 9223372036854775800
  br label %319

319:                                              ; preds = %319, %317
  %320 = phi i64 [ 0, %317 ], [ %346, %319 ]
  %321 = phi i64 [ 1, %317 ], [ %345, %319 ]
  %322 = getelementptr inbounds nuw i64, ptr %23, i64 %320
  %323 = load i64, ptr %322, align 8, !tbaa !24
  %324 = mul i64 %323, %321
  %325 = getelementptr inbounds nuw i8, ptr %322, i64 8
  %326 = load i64, ptr %325, align 8, !tbaa !24
  %327 = mul i64 %324, %326
  %328 = getelementptr inbounds nuw i8, ptr %322, i64 16
  %329 = load i64, ptr %328, align 8, !tbaa !24
  %330 = mul i64 %327, %329
  %331 = getelementptr inbounds nuw i8, ptr %322, i64 24
  %332 = load i64, ptr %331, align 8, !tbaa !24
  %333 = mul i64 %330, %332
  %334 = getelementptr inbounds nuw i8, ptr %322, i64 32
  %335 = load i64, ptr %334, align 8, !tbaa !24
  %336 = mul i64 %333, %335
  %337 = getelementptr inbounds nuw i8, ptr %322, i64 40
  %338 = load i64, ptr %337, align 8, !tbaa !24
  %339 = mul i64 %336, %338
  %340 = getelementptr inbounds nuw i8, ptr %322, i64 48
  %341 = load i64, ptr %340, align 8, !tbaa !24
  %342 = mul i64 %339, %341
  %343 = getelementptr inbounds nuw i8, ptr %322, i64 56
  %344 = load i64, ptr %343, align 8, !tbaa !24
  %345 = mul i64 %342, %344
  %346 = add nuw nsw i64 %320, 8
  %347 = icmp eq i64 %346, %318
  br i1 %347, label %348, label %319, !llvm.loop !26

348:                                              ; preds = %319
  %349 = icmp eq i64 %315, 0
  br i1 %349, label %.loopexit60, label %.thread55

.thread55:                                        ; preds = %20, %348, %314
  %350 = phi i64 [ %315, %314 ], [ %315, %348 ], [ 1, %20 ]
  %351 = phi i64 [ 0, %314 ], [ %318, %348 ], [ 0, %20 ]
  %352 = phi i64 [ 1, %314 ], [ %345, %348 ], [ 1, %20 ]
  %353 = icmp ne i64 %350, 0
  tail call void @llvm.assume(i1 %353)
  %354 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %355

355:                                              ; preds = %355, %.thread55
  %356 = phi i64 [ %351, %.thread55 ], [ %362, %355 ]
  %357 = phi i64 [ %352, %.thread55 ], [ %361, %355 ]
  %358 = phi i64 [ 0, %.thread55 ], [ %363, %355 ]
  %359 = getelementptr inbounds nuw i64, ptr %354, i64 %356
  %360 = load i64, ptr %359, align 8, !tbaa !24
  %361 = mul i64 %360, %357
  %362 = add nuw nsw i64 %356, 1
  %363 = add nuw nsw i64 %358, 1
  %364 = icmp eq i64 %363, %350
  br i1 %364, label %.loopexit60, label %355, !llvm.loop !49

.loopexit60:                                      ; preds = %355, %348, %3
  %365 = phi i64 [ %17, %348 ], [ 1, %3 ], [ %17, %355 ]
  %366 = phi i64 [ %345, %348 ], [ 1, %3 ], [ %361, %355 ]
  %367 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %368 = load i64, ptr %367, align 8, !tbaa !24
  %369 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %370 = load i64, ptr %369, align 8, !tbaa !24
  %371 = icmp sgt i64 %365, %370
  %372 = load ptr, ptr %0, align 8, !tbaa !22
  br i1 %371, label %373, label %415

373:                                              ; preds = %.loopexit60
  %374 = sdiv i64 %370, 2
  %375 = add i64 %374, %370
  %376 = tail call i64 @llvm.smax.i64(i64 %375, i64 %365)
  %377 = shl i64 %8, 3
  %378 = add i64 %377, 55
  %379 = and i64 %378, -16
  %380 = getelementptr inbounds i8, ptr %0, i64 %379
  %381 = icmp eq ptr %372, %380
  %382 = icmp slt i64 %376, 0
  br i1 %381, label %383, label %399

383:                                              ; preds = %373
  br i1 %382, label %384, label %385

384:                                              ; preds = %383
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %376) #26
  unreachable

385:                                              ; preds = %383
  %386 = icmp eq i64 %368, 0
  br i1 %386, label %391, label %387

387:                                              ; preds = %385
  %388 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %368, i64 %376)
  %389 = extractvalue { i64, i1 } %388, 1
  br i1 %389, label %390, label %391

390:                                              ; preds = %387
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %376) #26
  unreachable

391:                                              ; preds = %387, %385
  %392 = mul i64 %376, %368
  %393 = tail call i64 @llvm.umax.i64(i64 %392, i64 1)
  %394 = tail call ptr @malloc(i64 noundef %393) #27
  %395 = icmp eq ptr %394, null
  br i1 %395, label %396, label %397

396:                                              ; preds = %391
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.63) #26
  unreachable

397:                                              ; preds = %391
  %398 = mul i64 %368, %366
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %394, ptr align 1 %372, i64 %398, i1 false)
  br label %413

399:                                              ; preds = %373
  br i1 %382, label %400, label %401

400:                                              ; preds = %399
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %376) #26
  unreachable

401:                                              ; preds = %399
  %402 = icmp eq i64 %368, 0
  br i1 %402, label %407, label %403

403:                                              ; preds = %401
  %404 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %368, i64 %376)
  %405 = extractvalue { i64, i1 } %404, 1
  br i1 %405, label %406, label %407

406:                                              ; preds = %403
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.63, i64 noundef %376) #26
  unreachable

407:                                              ; preds = %403, %401
  %408 = mul i64 %376, %368
  %409 = tail call i64 @llvm.umax.i64(i64 %408, i64 1)
  %410 = tail call ptr @realloc(ptr noundef %372, i64 noundef %409) #29
  %411 = icmp eq ptr %410, null
  br i1 %411, label %412, label %413

412:                                              ; preds = %407
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.63) #26
  unreachable

413:                                              ; preds = %407, %397
  %414 = phi ptr [ %394, %397 ], [ %410, %407 ]
  store ptr %414, ptr %0, align 8, !tbaa !22
  store i64 %376, ptr %369, align 8, !tbaa !24
  br label %415

415:                                              ; preds = %413, %.loopexit60
  %416 = phi ptr [ %414, %413 ], [ %372, %.loopexit60 ]
  %417 = icmp slt i64 %365, %366
  %418 = tail call i64 @llvm.smin.i64(i64 %365, i64 %366)
  %419 = mul i64 %418, %368
  %420 = getelementptr inbounds i8, ptr %416, i64 %419
  %421 = icmp sgt i64 %365, %366
  br i1 %421, label %422, label %425

422:                                              ; preds = %415
  %423 = sub i64 %365, %366
  %424 = mul i64 %423, %368
  tail call void @llvm.memset.p0.i64(ptr align 1 %420, i8 0, i64 %424, i1 false)
  br label %425

425:                                              ; preds = %422, %415
  %426 = load i64, ptr %7, align 8, !tbaa !24
  %427 = icmp sgt i64 %426, 0
  br i1 %427, label %428, label %.loopexit

428:                                              ; preds = %425
  %429 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %430 = icmp samesign ult i64 %426, 8
  br i1 %430, label %449, label %431

431:                                              ; preds = %428
  %432 = add i64 %5, 40
  %433 = sub i64 %432, %4
  %434 = icmp ult i64 %433, 32
  br i1 %434, label %449, label %435

435:                                              ; preds = %431
  %436 = and i64 %426, 9223372036854775804
  br label %437

437:                                              ; preds = %437, %435
  %438 = phi i64 [ 0, %435 ], [ %445, %437 ]
  %439 = getelementptr inbounds nuw i64, ptr %1, i64 %438
  %440 = getelementptr inbounds nuw i8, ptr %439, i64 16
  %441 = load <2 x i64>, ptr %439, align 8, !tbaa !24
  %442 = load <2 x i64>, ptr %440, align 8, !tbaa !24
  %443 = getelementptr inbounds nuw i64, ptr %429, i64 %438
  %444 = getelementptr inbounds nuw i8, ptr %443, i64 16
  store <2 x i64> %441, ptr %443, align 8, !tbaa !24
  store <2 x i64> %442, ptr %444, align 8, !tbaa !24
  %445 = add nuw nsw i64 %438, 4
  %446 = icmp eq i64 %445, %436
  br i1 %446, label %447, label %437, !llvm.loop !50

447:                                              ; preds = %437
  %448 = icmp eq i64 %426, %436
  br i1 %448, label %.loopexit, label %449

449:                                              ; preds = %431, %428, %447
  %450 = phi i64 [ 0, %431 ], [ 0, %428 ], [ %436, %447 ]
  %451 = and i64 %426, 3
  %452 = icmp eq i64 %451, 0
  br i1 %452, label %.loopexit59, label %.preheader58

.preheader58:                                     ; preds = %449, %.preheader58
  %453 = phi i64 [ %458, %.preheader58 ], [ %450, %449 ]
  %454 = phi i64 [ %459, %.preheader58 ], [ 0, %449 ]
  %455 = getelementptr inbounds nuw i64, ptr %1, i64 %453
  %456 = load i64, ptr %455, align 8, !tbaa !24
  %457 = getelementptr inbounds nuw i64, ptr %429, i64 %453
  store i64 %456, ptr %457, align 8, !tbaa !24
  %458 = add nuw nsw i64 %453, 1
  %459 = add nuw nsw i64 %454, 1
  %460 = icmp eq i64 %459, %451
  br i1 %460, label %.loopexit59, label %.preheader58, !llvm.loop !51

.loopexit59:                                      ; preds = %.preheader58, %449
  %461 = phi i64 [ %450, %449 ], [ %458, %.preheader58 ]
  %462 = sub nsw i64 %450, %426
  %463 = icmp ugt i64 %462, -4
  br i1 %463, label %.loopexit, label %.preheader57

.loopexit:                                        ; preds = %.preheader57, %.loopexit59, %447, %425
  br i1 %417, label %482, label %489

.preheader57:                                     ; preds = %.loopexit59, %.preheader57
  %464 = phi i64 [ %480, %.preheader57 ], [ %461, %.loopexit59 ]
  %465 = getelementptr inbounds nuw i64, ptr %1, i64 %464
  %466 = load i64, ptr %465, align 8, !tbaa !24
  %467 = getelementptr inbounds nuw i64, ptr %429, i64 %464
  store i64 %466, ptr %467, align 8, !tbaa !24
  %468 = add nuw nsw i64 %464, 1
  %469 = getelementptr inbounds nuw i64, ptr %1, i64 %468
  %470 = load i64, ptr %469, align 8, !tbaa !24
  %471 = getelementptr inbounds nuw i64, ptr %429, i64 %468
  store i64 %470, ptr %471, align 8, !tbaa !24
  %472 = add nuw nsw i64 %464, 2
  %473 = getelementptr inbounds nuw i64, ptr %1, i64 %472
  %474 = load i64, ptr %473, align 8, !tbaa !24
  %475 = getelementptr inbounds nuw i64, ptr %429, i64 %472
  store i64 %474, ptr %475, align 8, !tbaa !24
  %476 = add nuw nsw i64 %464, 3
  %477 = getelementptr inbounds nuw i64, ptr %1, i64 %476
  %478 = load i64, ptr %477, align 8, !tbaa !24
  %479 = getelementptr inbounds nuw i64, ptr %429, i64 %476
  store i64 %478, ptr %479, align 8, !tbaa !24
  %480 = add nuw nsw i64 %464, 4
  %481 = icmp eq i64 %480, %426
  br i1 %481, label %.loopexit, label %.preheader57, !llvm.loop !52

482:                                              ; preds = %.loopexit
  %483 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %484 = load ptr, ptr %483, align 8, !tbaa !22
  %485 = sub i64 %366, %365
  %.not.i47 = icmp ne ptr %484, null
  %486 = icmp sgt i64 %485, 0
  %or.cond.i48 = and i1 %486, %.not.i47
  br i1 %or.cond.i48, label %body.i49, label %buchar_arc_elems_release_n.exit53

body.i49:                                         ; preds = %482, %body.i49
  %j1.i50 = phi i64 [ %488, %body.i49 ], [ 0, %482 ]
  %487 = mul i64 %j1.i50, %368
  %slot.i51 = getelementptr i8, ptr %420, i64 %487
  tail call void %484(i64 2, ptr %slot.i51) #26
  %488 = add nuw nsw i64 %j1.i50, 1
  %exitcond.not.i52 = icmp eq i64 %488, %485
  br i1 %exitcond.not.i52, label %buchar_arc_elems_release_n.exit53, label %body.i49

489:                                              ; preds = %.loopexit
  %490 = icmp eq ptr %2, null
  br i1 %490, label %buchar_arc_elems_release_n.exit53, label %491

491:                                              ; preds = %489
  %492 = sub i64 %365, %366
  %493 = icmp sgt i64 %492, 0
  br i1 %493, label %.preheader, label %buchar_arc_elems_release_n.exit53

.preheader:                                       ; preds = %491, %.preheader
  %494 = phi i64 [ %497, %.preheader ], [ 0, %491 ]
  %495 = mul i64 %494, %368
  %496 = getelementptr inbounds i8, ptr %420, i64 %495
  tail call void %2(ptr noundef %496) #26
  %497 = add nuw nsw i64 %494, 1
  %498 = icmp eq i64 %497, %492
  br i1 %498, label %buchar_arc_elems_release_n.exit53, label %.preheader, !llvm.loop !53

buchar_arc_elems_release_n.exit53:                ; preds = %.preheader, %body.i49, %482, %491, %489, %313
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #17

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #18

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.2.42) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.3.43) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #20 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.82) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.2.84) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.3.85) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.131)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #22 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #23 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !54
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #26
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !57
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %21) #26
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #27
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #26
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !54
  store i8 0, ptr %26, align 1, !tbaa !58
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !58
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !59
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !59
  %4 = load i64, ptr %1, align 8, !tbaa !59
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !54
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !54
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
  %3 = load ptr, ptr %2, align 8, !tbaa !54
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %3) #26
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !60
  %4 = load i64, ptr %1, align 8, !tbaa !60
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
  %9 = load i64, ptr %8, align 8, !tbaa !24
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !24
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
  %33 = load i64, ptr %32, align 8, !tbaa !24
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !59
  %39 = load i64, ptr %37, align 8, !tbaa !59
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !54
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !54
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.126, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #25

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #25

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nounwind uwtable }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #23 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
attributes #26 = { nounwind }
attributes #27 = { allocsize(0) }
attributes #28 = { allocsize(0,1) }
attributes #29 = { allocsize(1) }
attributes #30 = { cold noreturn nounwind }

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
!25 = !{!"long long", !15, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.unroll.disable"}
!30 = distinct !{!30, !29}
!31 = distinct !{!31, !27, !32, !33}
!32 = !{!"llvm.loop.isvectorized", i32 1}
!33 = !{!"llvm.loop.unroll.runtime.disable"}
!34 = distinct !{!34, !27}
!35 = distinct !{!35, !27, !32}
!36 = distinct !{!36, !27}
!37 = distinct !{!37, !27}
!38 = distinct !{!38, !29}
!39 = distinct !{!39, !27}
!40 = distinct !{!40, !27}
!41 = distinct !{!41, !27}
!42 = distinct !{!42, !27}
!43 = distinct !{!43, !27, !32, !33}
!44 = distinct !{!44, !29}
!45 = distinct !{!45, !27, !32}
!46 = distinct !{!46, !27}
!47 = distinct !{!47, !27}
!48 = distinct !{!48, !27}
!49 = distinct !{!49, !29}
!50 = distinct !{!50, !27, !32, !33}
!51 = distinct !{!51, !29}
!52 = distinct !{!52, !27, !32}
!53 = distinct !{!53, !27}
!54 = !{!55, !56, i64 16}
!55 = !{!"BucleString", !25, i64 0, !25, i64 8, !56, i64 16}
!56 = !{!"p1 omnipotent char", !23, i64 0}
!57 = !{!55, !25, i64 8}
!58 = !{!15, !15, i64 0}
!59 = !{!55, !25, i64 0}
!60 = !{!61, !25, i64 0}
!61 = !{!"BucharVariant", !25, i64 0, !15, i64 8}
