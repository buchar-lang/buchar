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
@.str.6.46 = private unnamed_addr constant [16 x i8] c"dynarray.resize\00", align 1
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

define noundef i64 @main() local_unnamed_addr {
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
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %40) #1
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
  %52 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %51) #1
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
  %64 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %63) #1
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
  %76 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %75) #1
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

; Function Attrs: nofree nounwind
define void @__bucle.src.12.copy_shifted(ptr readonly captures(address_is_null) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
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

; Function Attrs: nounwind
define void @__bucle.src.4.grow(ptr readonly captures(none) %0) local_unnamed_addr #1 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #1
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #1
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(address) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !24
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !24
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #1
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !24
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

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #2 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #8 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #9 {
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
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !26

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %27) #1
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %31) #1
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %39) #1
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %55) #1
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #1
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
  br i1 %88, label %89, label %79, !llvm.loop !28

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
  br i1 %130, label %11, label %102, !llvm.loop !32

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
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !33
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #11 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_resize_nd(ptr noundef captures(address) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #6 {
  %4 = ptrtoint ptr %1 to i64
  %5 = ptrtoint ptr %0 to i64
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8, !tbaa !24
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8, !tbaa !24
  %10 = load ptr, ptr %0, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %12 = load ptr, ptr %11, align 8, !tbaa !22
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i64, ptr %13, align 8, !tbaa !24
  %15 = icmp slt i64 %7, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %7) #1
  unreachable

17:                                               ; preds = %3
  %18 = icmp samesign ugt i64 %7, 2305843009213693951
  br i1 %18, label %19, label %20

19:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %7) #1
  unreachable

20:                                               ; preds = %17
  %21 = shl nuw i64 %7, 3
  %22 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %23 = tail call ptr @malloc(i64 noundef %22) #22
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #1
  unreachable

26:                                               ; preds = %20
  %27 = tail call ptr @malloc(i64 noundef %22) #22
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %26
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #1
  unreachable

30:                                               ; preds = %26
  %31 = tail call ptr @malloc(i64 noundef %22) #22
  %32 = icmp eq ptr %31, null
  br i1 %32, label %33, label %34

33:                                               ; preds = %30
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #1
  unreachable

34:                                               ; preds = %30
  %.not.not = icmp eq i64 %7, 0
  br i1 %.not.not, label %102, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %37 = and i64 %7, 1
  %38 = icmp eq i64 %7, 1
  br i1 %38, label %71, label %39

39:                                               ; preds = %35
  %40 = and i64 %7, 2305843009213693950
  br label %45

41:                                               ; preds = %._crit_edge, %.thread
  %.pre-phi = phi i64 [ %.pre, %._crit_edge ], [ %40, %.thread ]
  %42 = phi i64 [ %83, %._crit_edge ], [ %70, %.thread ]
  %43 = phi i64 [ %82, %._crit_edge ], [ %65, %.thread ]
  %44 = phi i64 [ %81, %._crit_edge ], [ %64, %.thread ]
  br label %119

45:                                               ; preds = %45, %39
  %46 = phi i64 [ 1, %39 ], [ %64, %45 ]
  %47 = phi i64 [ 1, %39 ], [ %65, %45 ]
  %48 = phi i64 [ 0, %39 ], [ %66, %45 ]
  %49 = getelementptr inbounds nuw i64, ptr %36, i64 %48
  %50 = load i64, ptr %49, align 8, !tbaa !24
  %51 = getelementptr inbounds nuw i64, ptr %1, i64 %48
  %52 = load i64, ptr %51, align 8, !tbaa !24
  %53 = tail call i64 @llvm.smin.i64(i64 %50, i64 %52)
  %54 = getelementptr inbounds nuw i64, ptr %23, i64 %48
  store i64 %53, ptr %54, align 8, !tbaa !24
  %55 = mul i64 %52, %46
  %56 = mul i64 %53, %47
  %57 = or disjoint i64 %48, 1
  %58 = getelementptr inbounds nuw i64, ptr %36, i64 %57
  %59 = load i64, ptr %58, align 8, !tbaa !24
  %60 = getelementptr inbounds nuw i64, ptr %1, i64 %57
  %61 = load i64, ptr %60, align 8, !tbaa !24
  %62 = tail call i64 @llvm.smin.i64(i64 %59, i64 %61)
  %63 = getelementptr inbounds nuw i64, ptr %23, i64 %57
  store i64 %62, ptr %63, align 8, !tbaa !24
  %64 = mul i64 %55, %61
  %65 = mul i64 %56, %62
  %66 = add nuw i64 %48, 2
  %67 = icmp eq i64 %66, %40
  br i1 %67, label %68, label %45, !llvm.loop !34

68:                                               ; preds = %45
  %69 = icmp eq i64 %37, 0
  br i1 %69, label %.thread, label %71

.thread:                                          ; preds = %68
  %70 = add nsw i64 %7, -1
  br label %41

71:                                               ; preds = %35, %68
  %72 = phi i64 [ 1, %35 ], [ %64, %68 ]
  %73 = phi i64 [ 1, %35 ], [ %65, %68 ]
  %74 = phi i64 [ 0, %35 ], [ %40, %68 ]
  %75 = getelementptr inbounds nuw i64, ptr %36, i64 %74
  %76 = load i64, ptr %75, align 8, !tbaa !24
  %77 = getelementptr inbounds nuw i64, ptr %1, i64 %74
  %78 = load i64, ptr %77, align 8, !tbaa !24
  %79 = tail call i64 @llvm.smin.i64(i64 %76, i64 %78)
  %80 = getelementptr inbounds nuw i64, ptr %23, i64 %74
  store i64 %79, ptr %80, align 8, !tbaa !24
  %81 = mul i64 %78, %72
  %82 = mul i64 %79, %73
  %83 = add nsw i64 %7, -1
  %84 = icmp eq i64 %83, 0
  br i1 %84, label %87, label %._crit_edge

._crit_edge:                                      ; preds = %71
  %.pre = and i64 %7, 2305843009213693950
  br label %41

85:                                               ; preds = %119
  %86 = icmp eq i64 %37, 0
  br i1 %86, label %96, label %87

87:                                               ; preds = %85, %71
  %88 = phi i64 [ 0, %71 ], [ %42, %85 ]
  %89 = phi i64 [ %82, %71 ], [ %43, %85 ]
  %90 = phi i64 [ %81, %71 ], [ %44, %85 ]
  %91 = phi i64 [ 1, %71 ], [ %137, %85 ]
  %92 = phi i64 [ 1, %71 ], [ %140, %85 ]
  %93 = phi i64 [ 0, %71 ], [ %141, %85 ]
  %94 = getelementptr inbounds nuw i64, ptr %27, i64 %93
  store i64 %91, ptr %94, align 8, !tbaa !24
  %95 = getelementptr inbounds nuw i64, ptr %31, i64 %93
  store i64 %92, ptr %95, align 8, !tbaa !24
  br label %96

96:                                               ; preds = %85, %87
  %97 = phi i64 [ %42, %85 ], [ %88, %87 ]
  %98 = phi i64 [ %43, %85 ], [ %89, %87 ]
  %99 = phi i64 [ %44, %85 ], [ %90, %87 ]
  %100 = icmp slt i64 %99, 0
  br i1 %100, label %101, label %102

101:                                              ; preds = %96
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %99) #1
  unreachable

102:                                              ; preds = %34, %96
  %103 = phi i64 [ %98, %96 ], [ 1, %34 ]
  %104 = phi i64 [ %99, %96 ], [ 1, %34 ]
  %105 = phi i64 [ %97, %96 ], [ -1, %34 ]
  %106 = icmp eq i64 %9, 0
  br i1 %106, label %111, label %107

107:                                              ; preds = %102
  %108 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %104)
  %109 = extractvalue { i64, i1 } %108, 1
  br i1 %109, label %110, label %111

110:                                              ; preds = %107
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %104) #1
  unreachable

111:                                              ; preds = %107, %102
  %112 = tail call i64 @llvm.umax.i64(i64 %104, i64 1)
  %113 = tail call i64 @llvm.umax.i64(i64 %9, i64 1)
  %114 = tail call ptr @calloc(i64 noundef %112, i64 noundef %113) #23
  %115 = icmp eq ptr %114, null
  br i1 %115, label %116, label %117

116:                                              ; preds = %111
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #1
  unreachable

117:                                              ; preds = %111
  %118 = icmp sgt i64 %103, 0
  br i1 %118, label %.preheader24, label %.loopexit25

.preheader24:                                     ; preds = %117
  %.not.i16 = icmp eq ptr %12, null
  br label %144

119:                                              ; preds = %119, %41
  %120 = phi i64 [ 1, %41 ], [ %137, %119 ]
  %121 = phi i64 [ 1, %41 ], [ %140, %119 ]
  %122 = phi i64 [ %42, %41 ], [ %141, %119 ]
  %123 = phi i64 [ 0, %41 ], [ %142, %119 ]
  %124 = getelementptr inbounds nuw i64, ptr %27, i64 %122
  store i64 %120, ptr %124, align 8, !tbaa !24
  %125 = getelementptr inbounds nuw i64, ptr %31, i64 %122
  store i64 %121, ptr %125, align 8, !tbaa !24
  %126 = getelementptr inbounds nuw i64, ptr %36, i64 %122
  %127 = load i64, ptr %126, align 8, !tbaa !24
  %128 = mul i64 %127, %120
  %129 = getelementptr inbounds nuw i64, ptr %1, i64 %122
  %130 = load i64, ptr %129, align 8, !tbaa !24
  %131 = mul i64 %130, %121
  %132 = add nsw i64 %122, -1
  %133 = getelementptr inbounds nuw i64, ptr %27, i64 %132
  store i64 %128, ptr %133, align 8, !tbaa !24
  %134 = getelementptr inbounds nuw i64, ptr %31, i64 %132
  store i64 %131, ptr %134, align 8, !tbaa !24
  %135 = getelementptr inbounds nuw i64, ptr %36, i64 %132
  %136 = load i64, ptr %135, align 8, !tbaa !24
  %137 = mul i64 %136, %128
  %138 = getelementptr inbounds nuw i64, ptr %1, i64 %132
  %139 = load i64, ptr %138, align 8, !tbaa !24
  %140 = mul i64 %139, %131
  %141 = add nsw i64 %122, -2
  %142 = add i64 %123, 2
  %143 = icmp eq i64 %142, %.pre-phi
  br i1 %143, label %85, label %119, !llvm.loop !35

144:                                              ; preds = %.preheader24, %buchar_arc_elem_retain.exit
  %145 = phi i64 [ %202, %buchar_arc_elem_retain.exit ], [ 0, %.preheader24 ]
  br i1 %.not.not, label %197, label %.preheader23

.loopexit25:                                      ; preds = %buchar_arc_elem_retain.exit, %117
  %.not.i = icmp ne ptr %12, null
  %146 = icmp sgt i64 %14, 0
  %or.cond.i = and i1 %.not.i, %146
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit25, %body.i
  %j1.i = phi i64 [ %148, %body.i ], [ 0, %.loopexit25 ]
  %147 = mul i64 %j1.i, %9
  %slot.i = getelementptr i8, ptr %10, i64 %147
  tail call void %12(i64 2, ptr %slot.i) #1
  %148 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %148, %14
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %.loopexit25
  %149 = load ptr, ptr %0, align 8, !tbaa !22
  %150 = load i64, ptr %6, align 8, !tbaa !24
  %151 = shl i64 %150, 3
  %152 = add i64 %151, 55
  %153 = and i64 %152, -16
  %154 = getelementptr inbounds i8, ptr %0, i64 %153
  %155 = icmp eq ptr %149, %154
  br i1 %155, label %157, label %156

156:                                              ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %149)
  br label %157

157:                                              ; preds = %buchar_arc_elems_release_n.exit, %156
  store ptr %114, ptr %0, align 8, !tbaa !22
  store i64 %104, ptr %13, align 8, !tbaa !24
  br i1 %.not.not, label %.loopexit20, label %158

158:                                              ; preds = %157
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %160 = icmp ult i64 %7, 8
  br i1 %160, label %179, label %161

161:                                              ; preds = %158
  %162 = add i64 %5, 40
  %163 = sub i64 %162, %4
  %164 = icmp ult i64 %163, 32
  br i1 %164, label %179, label %165

165:                                              ; preds = %161
  %166 = and i64 %7, 2305843009213693948
  br label %167

167:                                              ; preds = %167, %165
  %168 = phi i64 [ 0, %165 ], [ %175, %167 ]
  %169 = getelementptr inbounds nuw i64, ptr %1, i64 %168
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %171 = load <2 x i64>, ptr %169, align 8, !tbaa !24
  %172 = load <2 x i64>, ptr %170, align 8, !tbaa !24
  %173 = getelementptr inbounds nuw i64, ptr %159, i64 %168
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  store <2 x i64> %171, ptr %173, align 8, !tbaa !24
  store <2 x i64> %172, ptr %174, align 8, !tbaa !24
  %175 = add nuw i64 %168, 4
  %176 = icmp eq i64 %175, %166
  br i1 %176, label %177, label %167, !llvm.loop !36

177:                                              ; preds = %167
  %178 = icmp eq i64 %7, %166
  br i1 %178, label %.loopexit20, label %179

179:                                              ; preds = %161, %158, %177
  %180 = phi i64 [ 0, %161 ], [ 0, %158 ], [ %166, %177 ]
  %181 = and i64 %7, 3
  %182 = icmp eq i64 %181, 0
  br i1 %182, label %.loopexit22, label %.preheader21

.preheader21:                                     ; preds = %179, %.preheader21
  %183 = phi i64 [ %188, %.preheader21 ], [ %180, %179 ]
  %184 = phi i64 [ %189, %.preheader21 ], [ 0, %179 ]
  %185 = getelementptr inbounds nuw i64, ptr %1, i64 %183
  %186 = load i64, ptr %185, align 8, !tbaa !24
  %187 = getelementptr inbounds nuw i64, ptr %159, i64 %183
  store i64 %186, ptr %187, align 8, !tbaa !24
  %188 = add nuw nsw i64 %183, 1
  %189 = add nuw nsw i64 %184, 1
  %190 = icmp eq i64 %189, %181
  br i1 %190, label %.loopexit22, label %.preheader21, !llvm.loop !37

.loopexit22:                                      ; preds = %.preheader21, %179
  %191 = phi i64 [ %180, %179 ], [ %188, %.preheader21 ]
  %192 = sub nsw i64 %180, %7
  %193 = icmp ugt i64 %192, -4
  br i1 %193, label %.loopexit20, label %.preheader19

194:                                              ; preds = %.preheader23
  %195 = mul i64 %219, %9
  %196 = mul i64 %215, %9
  br label %197

197:                                              ; preds = %194, %144
  %198 = phi i64 [ 0, %144 ], [ %196, %194 ]
  %199 = phi i64 [ 0, %144 ], [ %195, %194 ]
  %200 = getelementptr inbounds i8, ptr %114, i64 %199
  %201 = getelementptr inbounds i8, ptr %10, i64 %198
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %200, ptr align 1 %201, i64 %9, i1 false)
  br i1 %.not.i16, label %buchar_arc_elem_retain.exit, label %do.i

do.i:                                             ; preds = %197
  tail call void %12(i64 1, ptr nonnull %200) #1
  br label %buchar_arc_elem_retain.exit

buchar_arc_elem_retain.exit:                      ; preds = %197, %do.i
  %202 = add nuw nsw i64 %145, 1
  %203 = icmp eq i64 %202, %103
  br i1 %203, label %.loopexit25, label %144, !llvm.loop !38

.preheader23:                                     ; preds = %144, %.preheader23
  %204 = phi i64 [ %220, %.preheader23 ], [ %105, %144 ]
  %205 = phi i64 [ %219, %.preheader23 ], [ 0, %144 ]
  %206 = phi i64 [ %215, %.preheader23 ], [ 0, %144 ]
  %207 = phi i64 [ %210, %.preheader23 ], [ %145, %144 ]
  %208 = getelementptr inbounds nuw i64, ptr %23, i64 %204
  %209 = load i64, ptr %208, align 8, !tbaa !24
  %.frozen = freeze i64 %207
  %.frozen92 = freeze i64 %209
  %210 = sdiv i64 %.frozen, %.frozen92
  %211 = mul i64 %210, %.frozen92
  %.decomposed = sub i64 %.frozen, %211
  %212 = getelementptr inbounds nuw i64, ptr %27, i64 %204
  %213 = load i64, ptr %212, align 8, !tbaa !24
  %214 = mul i64 %213, %.decomposed
  %215 = add i64 %214, %206
  %216 = getelementptr inbounds nuw i64, ptr %31, i64 %204
  %217 = load i64, ptr %216, align 8, !tbaa !24
  %218 = mul i64 %217, %.decomposed
  %219 = add i64 %218, %205
  %220 = add nsw i64 %204, -1
  %221 = icmp sgt i64 %204, 0
  br i1 %221, label %.preheader23, label %194, !llvm.loop !39

.loopexit20:                                      ; preds = %.preheader19, %.loopexit22, %177, %157
  %222 = icmp ne ptr %2, null
  %223 = icmp ne i64 %104, 0
  %224 = and i1 %222, %223
  br i1 %224, label %.preheader17, label %.loopexit18

.preheader19:                                     ; preds = %.loopexit22, %.preheader19
  %225 = phi i64 [ %241, %.preheader19 ], [ %191, %.loopexit22 ]
  %226 = getelementptr inbounds nuw i64, ptr %1, i64 %225
  %227 = load i64, ptr %226, align 8, !tbaa !24
  %228 = getelementptr inbounds nuw i64, ptr %159, i64 %225
  store i64 %227, ptr %228, align 8, !tbaa !24
  %229 = add nuw nsw i64 %225, 1
  %230 = getelementptr inbounds nuw i64, ptr %1, i64 %229
  %231 = load i64, ptr %230, align 8, !tbaa !24
  %232 = getelementptr inbounds nuw i64, ptr %159, i64 %229
  store i64 %231, ptr %232, align 8, !tbaa !24
  %233 = add nuw nsw i64 %225, 2
  %234 = getelementptr inbounds nuw i64, ptr %1, i64 %233
  %235 = load i64, ptr %234, align 8, !tbaa !24
  %236 = getelementptr inbounds nuw i64, ptr %159, i64 %233
  store i64 %235, ptr %236, align 8, !tbaa !24
  %237 = add nuw nsw i64 %225, 3
  %238 = getelementptr inbounds nuw i64, ptr %1, i64 %237
  %239 = load i64, ptr %238, align 8, !tbaa !24
  %240 = getelementptr inbounds nuw i64, ptr %159, i64 %237
  store i64 %239, ptr %240, align 8, !tbaa !24
  %241 = add nuw nsw i64 %225, 4
  %242 = icmp eq i64 %241, %7
  br i1 %242, label %.loopexit20, label %.preheader19, !llvm.loop !40

.preheader17:                                     ; preds = %.loopexit20, %.loopexit
  %243 = phi i64 [ %260, %.loopexit ], [ 0, %.loopexit20 ]
  br i1 %.not.not, label %.loopexit, label %.preheader

244:                                              ; preds = %.preheader
  %245 = add nuw nsw i64 %247, 1
  %246 = icmp eq i64 %245, %7
  br i1 %246, label %.loopexit, label %.preheader, !llvm.loop !41

.preheader:                                       ; preds = %.preheader17, %244
  %247 = phi i64 [ %245, %244 ], [ 0, %.preheader17 ]
  %248 = getelementptr inbounds nuw i64, ptr %31, i64 %247
  %249 = load i64, ptr %248, align 8, !tbaa !24
  %250 = sdiv i64 %243, %249
  %251 = getelementptr inbounds nuw i64, ptr %1, i64 %247
  %252 = load i64, ptr %251, align 8, !tbaa !24
  %253 = srem i64 %250, %252
  %254 = getelementptr inbounds nuw i64, ptr %23, i64 %247
  %255 = load i64, ptr %254, align 8, !tbaa !24
  %256 = icmp slt i64 %253, %255
  br i1 %256, label %244, label %257

257:                                              ; preds = %.preheader
  %258 = mul i64 %243, %9
  %259 = getelementptr inbounds i8, ptr %114, i64 %258
  tail call void %2(ptr noundef nonnull %259) #1
  br label %.loopexit

.loopexit:                                        ; preds = %244, %.preheader17, %257
  %260 = add nuw nsw i64 %243, 1
  %261 = icmp eq i64 %260, %104
  br i1 %261, label %.loopexit18, label %.preheader17, !llvm.loop !42

.loopexit18:                                      ; preds = %.loopexit, %.loopexit20
  tail call void @free(ptr noundef %23)
  tail call void @free(ptr noundef %27)
  tail call void @free(ptr noundef %31)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.2.42) #1
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #1
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.3.43) #1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #1
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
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
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #16 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.82) #1
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %0) #1
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.2.84) #1
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %0) #1
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef nonnull @.str.3.85) #1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #1
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.131)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #18 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !43
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #1
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !46
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %21) #1
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #22
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #1
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !43
  store i8 0, ptr %26, align 1, !tbaa !47
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !47
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !48
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = load i64, ptr %0, align 8, !tbaa !48
  %4 = load i64, ptr %1, align 8, !tbaa !48
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !43
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !43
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
  %3 = load ptr, ptr %2, align 8, !tbaa !43
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.106, ptr noundef %3) #1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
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
  %38 = load i64, ptr %34, align 8, !tbaa !48
  %39 = load i64, ptr %37, align 8, !tbaa !48
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !43
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !43
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #1
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.126, double noundef %1) #1
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #21

attributes #0 = { nofree nounwind }
attributes #1 = { nounwind }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #22 = { allocsize(0) }
attributes #23 = { allocsize(0,1) }
attributes #24 = { cold noreturn nounwind }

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
!27 = !{!"llvm.loop.unroll.disable"}
!28 = distinct !{!28, !29, !30, !31}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!"llvm.loop.isvectorized", i32 1}
!31 = !{!"llvm.loop.unroll.runtime.disable"}
!32 = distinct !{!32, !29}
!33 = distinct !{!33, !29, !30}
!34 = distinct !{!34, !29}
!35 = distinct !{!35, !29}
!36 = distinct !{!36, !29, !30, !31}
!37 = distinct !{!37, !27}
!38 = distinct !{!38, !29}
!39 = distinct !{!39, !29}
!40 = distinct !{!40, !29, !30}
!41 = distinct !{!41, !29}
!42 = distinct !{!42, !29}
!43 = !{!44, !45, i64 16}
!44 = !{!"BucleString", !25, i64 0, !25, i64 8, !45, i64 16}
!45 = !{!"p1 omnipotent char", !23, i64 0}
!46 = !{!44, !25, i64 8}
!47 = !{!15, !15, i64 0}
!48 = !{!44, !25, i64 0}
!49 = !{!50, !25, i64 0}
!50 = !{!"BucharVariant", !25, i64 0, !15, i64 8}
