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
@.str.12.105 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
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
entry:
  store ptr null, ptr @__bucle.src.1.a, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.r, align 8
  %1 = alloca i64, align 8
  store i64 2, ptr %0, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 4, ptr %3, align 4
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = load i64, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store i64 5, ptr %7, align 4
  store ptr %2, ptr @__bucle.src.1.a, align 8
  store i64 3, ptr %1, align 8
  %8 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  store ptr %8, ptr @__bucle.src.1.r, align 8
  %9 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.12.copy_shifted(ptr %9, ptr nonnull @__bucle.src.1.r)
  tail call void @__bucle.src.4.grow(ptr nonnull @__bucle.src.1.r)
  %10 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = icmp sgt i64 %12, 0
  br i1 %13, label %buchar_dynarray_addr1.exit, label %14

14:                                               ; preds = %entry
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %12)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %entry
  %15 = load ptr, ptr %10, align 8, !tbaa !22
  %16 = load i64, ptr %15, align 4, !tbaa !29
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %16) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %18 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 40
  %20 = load i64, ptr %19, align 8, !tbaa !24
  %21 = icmp sgt i64 %20, 1
  br i1 %21, label %buchar_dynarray_addr1.exit1, label %22

22:                                               ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %20)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %23 = load ptr, ptr %18, align 8, !tbaa !22
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 24
  %25 = load i64, ptr %24, align 8, !tbaa !24
  %26 = getelementptr inbounds i8, ptr %23, i64 %25
  %27 = load i64, ptr %26, align 4, !tbaa !29
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %27) #27
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %29 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 40
  %31 = load i64, ptr %30, align 8, !tbaa !24
  %32 = icmp sgt i64 %31, 2
  br i1 %32, label %buchar_dynarray_addr1.exit3, label %33

33:                                               ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %31)
  unreachable

buchar_dynarray_addr1.exit3:                      ; preds = %buchar_dynarray_addr1.exit1
  %34 = load ptr, ptr %29, align 8, !tbaa !22
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 24
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = shl i64 %36, 1
  %38 = getelementptr inbounds i8, ptr %34, i64 %37
  %39 = load i64, ptr %38, align 4, !tbaa !29
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %39) #27
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %41 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 40
  %43 = load i64, ptr %42, align 8, !tbaa !24
  %44 = icmp sgt i64 %43, 4
  br i1 %44, label %buchar_dynarray_addr1.exit5, label %45

45:                                               ; preds = %buchar_dynarray_addr1.exit3
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 4, i64 noundef %43)
  unreachable

buchar_dynarray_addr1.exit5:                      ; preds = %buchar_dynarray_addr1.exit3
  %46 = load ptr, ptr %41, align 8, !tbaa !22
  %47 = getelementptr inbounds nuw i8, ptr %41, i64 24
  %48 = load i64, ptr %47, align 8, !tbaa !24
  %49 = shl i64 %48, 2
  %50 = getelementptr inbounds i8, ptr %46, i64 %49
  %51 = load i64, ptr %50, align 4, !tbaa !29
  %52 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %51) #27
  %putchar.i6 = tail call i32 @putchar(i32 10)
  %53 = load ptr, ptr @__bucle.src.1.a, align 8
  %54 = icmp eq ptr %53, null
  br i1 %54, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit5
  %hdr.i = getelementptr i8, ptr %53, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %55 = icmp eq i64 %rc1.i, 0
  br i1 %55, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %53, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %56 = add i32 %tid.i, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %58 = icmp eq ptr %desc.i, null
  br i1 %58, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %59 = icmp eq ptr %dtor.i, null
  br i1 %59, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %53)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit5, %do_release.i, %skip_dtor.i
  %60 = load ptr, ptr @__bucle.src.1.r, align 8
  %61 = icmp eq ptr %60, null
  br i1 %61, label %bucle_arc_release.exit23, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %60, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %62 = icmp eq i64 %rc1.i10, 0
  br i1 %62, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %60, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %63 = add i32 %tid.i13, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %65 = icmp eq ptr %desc.i18, null
  br i1 %65, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %66 = icmp eq ptr %dtor.i21, null
  br i1 %66, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %60)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @free(ptr %hdr.i8)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %do_release.i7, %skip_dtor.i14
  ret i64 0
}

; Function Attrs: uwtable
define void @__bucle.src.12.copy_shifted(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %4 = load ptr, ptr %3, align 8, !tbaa !22
  %5 = ptrtoint ptr %4 to i64
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %7 = load i64, ptr %6, align 8, !tbaa !24
  %8 = load ptr, ptr %0, align 8, !tbaa !22
  %9 = ptrtoint ptr %8 to i64
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !24
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %while.body1.preheader, label %while.exit2

while.body1.preheader:                            ; preds = %entry
  %13 = add i64 %7, -9223372036854775807
  %smax = tail call i64 @llvm.smax.i64(i64 %13, i64 1)
  %14 = sub i64 %7, %smax
  %isnotneg.inv = icmp slt i64 %7, 0
  %15 = tail call i64 @llvm.smin.i64(i64 %11, i64 %14)
  %16 = tail call i64 @llvm.smax.i64(i64 %15, i64 0)
  %.not57 = icmp slt i64 %14, 1
  %.not = select i1 %isnotneg.inv, i1 true, i1 %.not57
  br i1 %.not, label %while.body1.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %while.body1.preheader
  %min.iters.check = icmp slt i64 %15, 4
  br i1 %min.iters.check, label %while.body1.preheader61, label %vector.memcheck

vector.memcheck:                                  ; preds = %iter.check
  %17 = add i64 %5, 8
  %18 = sub i64 %17, %9
  %diff.check = icmp ult i64 %18, 128
  br i1 %diff.check, label %while.body1.preheader61, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %vector.memcheck
  %min.iters.check47 = icmp slt i64 %15, 16
  br i1 %min.iters.check47, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %16, 12
  %n.vec = and i64 %16, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %19 = shl i64 %index, 3
  %20 = getelementptr inbounds i8, ptr %8, i64 %19
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 32
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 64
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 96
  %wide.load = load <4 x i64>, ptr %20, align 4, !tbaa !29
  %wide.load48 = load <4 x i64>, ptr %21, align 4, !tbaa !29
  %wide.load49 = load <4 x i64>, ptr %22, align 4, !tbaa !29
  %wide.load50 = load <4 x i64>, ptr %23, align 4, !tbaa !29
  %24 = shl i64 %index, 3
  %25 = getelementptr i8, ptr %4, i64 %24
  %26 = getelementptr i8, ptr %25, i64 8
  %27 = getelementptr i8, ptr %25, i64 40
  %28 = getelementptr i8, ptr %25, i64 72
  %29 = getelementptr i8, ptr %25, i64 104
  store <4 x i64> %wide.load, ptr %26, align 4, !tbaa !29
  store <4 x i64> %wide.load48, ptr %27, align 4, !tbaa !29
  store <4 x i64> %wide.load49, ptr %28, align 4, !tbaa !29
  store <4 x i64> %wide.load50, ptr %29, align 4, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %30 = icmp eq i64 %index.next, %n.vec
  br i1 %30, label %middle.block, label %vector.body, !llvm.loop !31

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %15, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %while.body1.preheader61, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec52 = and i64 %16, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index53 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next55, %vec.epilog.vector.body ]
  %31 = shl i64 %index53, 3
  %32 = getelementptr inbounds i8, ptr %8, i64 %31
  %wide.load54 = load <4 x i64>, ptr %32, align 4, !tbaa !29
  %33 = shl i64 %index53, 3
  %34 = getelementptr i8, ptr %4, i64 %33
  %35 = getelementptr i8, ptr %34, i64 8
  store <4 x i64> %wide.load54, ptr %35, align 4, !tbaa !29
  %index.next55 = add nuw i64 %index53, 4
  %36 = icmp eq i64 %index.next55, %n.vec52
  br i1 %36, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !35

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n56 = icmp eq i64 %15, %n.vec52
  br i1 %cmp.n56, label %main.exit.selector, label %while.body1.preheader61

while.body1.preheader61:                          ; preds = %vector.memcheck, %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.010.ph = phi i64 [ 0, %iter.check ], [ 0, %vector.memcheck ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec52, %vec.epilog.middle.block ]
  %37 = sub nsw i64 %15, %.010.ph
  %xtraiter = and i64 %37, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %while.body1.prol.loopexit, label %while.body1.prol

while.body1.prol:                                 ; preds = %while.body1.preheader61, %while.body1.prol
  %.010.prol = phi i64 [ %38, %while.body1.prol ], [ %.010.ph, %while.body1.preheader61 ]
  %prol.iter = phi i64 [ %prol.iter.next, %while.body1.prol ], [ 0, %while.body1.preheader61 ]
  %38 = add nuw nsw i64 %.010.prol, 1
  %39 = shl i64 %.010.prol, 3
  %40 = getelementptr inbounds i8, ptr %8, i64 %39
  %41 = load i64, ptr %40, align 4, !tbaa !29
  %42 = shl i64 %38, 3
  %43 = getelementptr inbounds i8, ptr %4, i64 %42
  store i64 %41, ptr %43, align 4, !tbaa !29
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %while.body1.prol.loopexit, label %while.body1.prol, !llvm.loop !36

while.body1.prol.loopexit:                        ; preds = %while.body1.prol, %while.body1.preheader61
  %.010.unr = phi i64 [ %.010.ph, %while.body1.preheader61 ], [ %38, %while.body1.prol ]
  %44 = sub nsw i64 %.010.ph, %15
  %45 = icmp ugt i64 %44, -8
  br i1 %45, label %main.exit.selector, label %while.body1

while.body1:                                      ; preds = %while.body1.prol.loopexit, %while.body1
  %.010 = phi i64 [ %88, %while.body1 ], [ %.010.unr, %while.body1.prol.loopexit ]
  %46 = add nuw nsw i64 %.010, 1
  %47 = shl i64 %.010, 3
  %48 = getelementptr inbounds i8, ptr %8, i64 %47
  %49 = load i64, ptr %48, align 4, !tbaa !29
  %50 = shl i64 %46, 3
  %51 = getelementptr inbounds i8, ptr %4, i64 %50
  store i64 %49, ptr %51, align 4, !tbaa !29
  %52 = add nuw nsw i64 %.010, 2
  %53 = shl i64 %46, 3
  %54 = getelementptr inbounds i8, ptr %8, i64 %53
  %55 = load i64, ptr %54, align 4, !tbaa !29
  %56 = shl i64 %52, 3
  %57 = getelementptr inbounds i8, ptr %4, i64 %56
  store i64 %55, ptr %57, align 4, !tbaa !29
  %58 = add nuw nsw i64 %.010, 3
  %59 = shl i64 %52, 3
  %60 = getelementptr inbounds i8, ptr %8, i64 %59
  %61 = load i64, ptr %60, align 4, !tbaa !29
  %62 = shl i64 %58, 3
  %63 = getelementptr inbounds i8, ptr %4, i64 %62
  store i64 %61, ptr %63, align 4, !tbaa !29
  %64 = add nuw nsw i64 %.010, 4
  %65 = shl i64 %58, 3
  %66 = getelementptr inbounds i8, ptr %8, i64 %65
  %67 = load i64, ptr %66, align 4, !tbaa !29
  %68 = shl i64 %64, 3
  %69 = getelementptr inbounds i8, ptr %4, i64 %68
  store i64 %67, ptr %69, align 4, !tbaa !29
  %70 = add nuw nsw i64 %.010, 5
  %71 = shl i64 %64, 3
  %72 = getelementptr inbounds i8, ptr %8, i64 %71
  %73 = load i64, ptr %72, align 4, !tbaa !29
  %74 = shl i64 %70, 3
  %75 = getelementptr inbounds i8, ptr %4, i64 %74
  store i64 %73, ptr %75, align 4, !tbaa !29
  %76 = add nuw nsw i64 %.010, 6
  %77 = shl i64 %70, 3
  %78 = getelementptr inbounds i8, ptr %8, i64 %77
  %79 = load i64, ptr %78, align 4, !tbaa !29
  %80 = shl i64 %76, 3
  %81 = getelementptr inbounds i8, ptr %4, i64 %80
  store i64 %79, ptr %81, align 4, !tbaa !29
  %82 = add nuw nsw i64 %.010, 7
  %83 = shl i64 %76, 3
  %84 = getelementptr inbounds i8, ptr %8, i64 %83
  %85 = load i64, ptr %84, align 4, !tbaa !29
  %86 = shl i64 %82, 3
  %87 = getelementptr inbounds i8, ptr %4, i64 %86
  store i64 %85, ptr %87, align 4, !tbaa !29
  %88 = add nuw nsw i64 %.010, 8
  %89 = shl i64 %82, 3
  %90 = getelementptr inbounds i8, ptr %8, i64 %89
  %91 = load i64, ptr %90, align 4, !tbaa !29
  %92 = shl i64 %88, 3
  %93 = getelementptr inbounds i8, ptr %4, i64 %92
  store i64 %91, ptr %93, align 4, !tbaa !29
  %exitcond.not.7 = icmp eq i64 %15, %88
  br i1 %exitcond.not.7, label %main.exit.selector, label %while.body1, !llvm.loop !38

.loopexit:                                        ; preds = %while.body1.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.010.postloop, i64 noundef %11)
  unreachable

.loopexit22:                                      ; preds = %buchar_dynarray_at1.exit.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %101, i64 noundef %7)
  unreachable

main.exit.selector:                               ; preds = %while.body1.prol.loopexit, %while.body1, %vec.epilog.middle.block, %middle.block
  %94 = icmp slt i64 %14, %11
  br i1 %94, label %while.body1.postloop.preheader, label %while.exit2

while.body1.postloop.preheader:                   ; preds = %while.body1.preheader, %main.exit.selector
  %.010.postloop.ph = phi i64 [ %16, %main.exit.selector ], [ 0, %while.body1.preheader ]
  br label %while.body1.postloop

while.exit2:                                      ; preds = %buchar_dynarray_at1.exit11.postloop, %main.exit.selector, %entry
  %rc.i13 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i13, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %95 = icmp eq i64 %rc1.i, 0
  br i1 %95, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %while.exit2
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %96 = add i32 %tid.i, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %98 = icmp eq ptr %desc.i, null
  br i1 %98, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %99 = icmp eq ptr %dtor.i, null
  br i1 %99, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %while.exit2, %skip_dtor.i
  ret void

while.body1.postloop:                             ; preds = %while.body1.postloop.preheader, %buchar_dynarray_at1.exit11.postloop
  %.010.postloop = phi i64 [ %101, %buchar_dynarray_at1.exit11.postloop ], [ %.010.postloop.ph, %while.body1.postloop.preheader ]
  %100 = icmp slt i64 %.010.postloop, %11
  br i1 %100, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %while.body1.postloop
  %101 = add nuw nsw i64 %.010.postloop, 1
  %102 = icmp slt i64 %101, %7
  br i1 %102, label %buchar_dynarray_at1.exit11.postloop, label %.loopexit22

buchar_dynarray_at1.exit11.postloop:              ; preds = %buchar_dynarray_at1.exit.postloop
  %103 = shl i64 %.010.postloop, 3
  %104 = getelementptr inbounds i8, ptr %8, i64 %103
  %105 = load i64, ptr %104, align 4, !tbaa !29
  %106 = shl i64 %101, 3
  %107 = getelementptr inbounds i8, ptr %4, i64 %106
  store i64 %105, ptr %107, align 4, !tbaa !29
  %108 = icmp slt i64 %101, %11
  br i1 %108, label %while.body1.postloop, label %while.exit2, !llvm.loop !39, !loop_constrainer.loop.clone !26
}

; Function Attrs: nounwind uwtable
define void @__bucle.src.4.grow(ptr readonly captures(none) %0) local_unnamed_addr #1 {
entry:
  %1 = alloca i64, align 8
  %2 = load ptr, ptr %0, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %4 = load i64, ptr %3, align 8, !tbaa !24
  %5 = add i64 %4, 1
  store i64 %5, ptr %1, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %2, ptr nonnull %1, ptr null)
  %6 = load ptr, ptr %0, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %8 = load i64, ptr %7, align 8, !tbaa !24
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %buchar_dynarray_addr1.exit12, label %10

10:                                               ; preds = %buchar_dynarray_addr1.exit12, %entry
  %.011.lcssa = phi i64 [ 0, %entry ], [ 1, %buchar_dynarray_addr1.exit12 ]
  %.lcssa = phi i64 [ %8, %entry ], [ %20, %buchar_dynarray_addr1.exit12 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.011.lcssa, i64 noundef %.lcssa)
  unreachable

buchar_dynarray_addr1.exit12:                     ; preds = %entry
  %11 = load ptr, ptr %6, align 8, !tbaa !22
  %12 = load i64, ptr %11, align 4, !tbaa !29
  %13 = add i64 %12, 1
  store i64 %13, ptr %11, align 4, !tbaa !29
  %14 = load ptr, ptr %0, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = add i64 %16, 1
  store i64 %17, ptr %1, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %14, ptr nonnull %1, ptr null)
  %18 = load ptr, ptr %0, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 40
  %20 = load i64, ptr %19, align 8, !tbaa !24
  %21 = icmp sgt i64 %20, 1
  br i1 %21, label %buchar_dynarray_addr1.exit12.1, label %10

buchar_dynarray_addr1.exit12.1:                   ; preds = %buchar_dynarray_addr1.exit12
  %22 = load ptr, ptr %18, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = getelementptr inbounds i8, ptr %22, i64 %24
  %26 = load i64, ptr %25, align 4, !tbaa !29
  %27 = add i64 %26, 1
  store i64 %27, ptr %25, align 4, !tbaa !29
  ret void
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #27
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #8 {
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
  br i1 %42, label %43, label %14, !llvm.loop !43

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !47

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
  tail call void %3(i64 2, ptr %slot.i) #27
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
declare void @llvm.assume(i1 noundef) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #11 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #12 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #11 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %11) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #27
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !48

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !29
  %29 = icmp sgt i64 %28, -1
  br i1 %29, label %30, label %.loopexit12

30:                                               ; preds = %.preheader15
  %31 = icmp eq i64 %28, 0
  br i1 %31, label %32, label %.loopexit13

32:                                               ; preds = %30
  %33 = add nuw nsw i64 %25, 1
  %.not33.not.not.not = icmp eq i64 %33, %0
  br i1 %.not33.not.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !49

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #27
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %47) #27
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %65) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #27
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !29
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !29
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !24
  store <2 x i64> %90, ptr %92, align 8, !tbaa !24
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !51

95:                                               ; preds = %85
  %96 = icmp eq i64 %0, %84
  br i1 %96, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %80, %95
  %97 = phi i64 [ 0, %80 ], [ %84, %95 ]
  %98 = shl i64 %97, 3
  %99 = getelementptr i8, ptr %hdr.i.i, i64 %98
  %scevgep = getelementptr i8, ptr %99, i64 56
  %scevgep81 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !52
  %.pre = load i64, ptr %78, align 8, !tbaa !24
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !22
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !24
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #13 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #18

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_resize_nd(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #8 {
  %4 = alloca [8 x i64], align 16
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %.preheader61, label %.loopexit48

.preheader61:                                     ; preds = %3, %22
  %8 = phi i64 [ %24, %22 ], [ 1, %3 ]
  %9 = phi i64 [ %25, %22 ], [ 0, %3 ]
  %10 = phi i32 [ %23, %22 ], [ 0, %3 ]
  %11 = getelementptr inbounds nuw i64, ptr %1, i64 %9
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = icmp sgt i64 %12, -1
  br i1 %13, label %15, label %14

14:                                               ; preds = %.preheader61
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %12) #27
  unreachable

15:                                               ; preds = %.preheader61
  %16 = icmp eq i64 %12, 0
  br i1 %16, label %22, label %17

17:                                               ; preds = %15
  %18 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %8, i64 %12)
  %19 = extractvalue { i64, i1 } %18, 1
  %20 = extractvalue { i64, i1 } %18, 0
  br i1 %19, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #27
  unreachable

22:                                               ; preds = %17, %15
  %23 = phi i32 [ 1, %15 ], [ %10, %17 ]
  %24 = phi i64 [ %8, %15 ], [ %20, %17 ]
  %25 = add nuw nsw i64 %9, 1
  %26 = icmp eq i64 %25, %6
  br i1 %26, label %27, label %.preheader61, !llvm.loop !53

27:                                               ; preds = %22
  %28 = icmp eq i32 %23, 0
  %29 = select i1 %28, i64 %24, i64 0
  %30 = icmp eq i64 %6, 1
  br i1 %30, label %.thread87, label %31

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %36

33:                                               ; preds = %36
  %34 = add nuw nsw i64 %37, 1
  %35 = icmp eq i64 %34, %6
  br i1 %35, label %.loopexit60, label %36, !llvm.loop !54

36:                                               ; preds = %31, %33
  %37 = phi i64 [ 1, %31 ], [ %34, %33 ]
  %38 = getelementptr inbounds nuw i64, ptr %32, i64 %37
  %39 = load i64, ptr %38, align 8, !tbaa !24
  %40 = getelementptr inbounds nuw i64, ptr %1, i64 %37
  %41 = load i64, ptr %40, align 8, !tbaa !29
  %42 = icmp eq i64 %39, %41
  br i1 %42, label %33, label %43

43:                                               ; preds = %36
  %44 = add nsw i64 %6, -1
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %46 = load i64, ptr %45, align 8, !tbaa !24
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %48 = load ptr, ptr %47, align 8, !tbaa !22
  %49 = and i64 %6, 7
  %50 = icmp samesign ult i64 %6, 8
  br i1 %50, label %84, label %51

51:                                               ; preds = %43
  %52 = and i64 %6, 9223372036854775800
  br label %53

53:                                               ; preds = %53, %51
  %54 = phi i64 [ 0, %51 ], [ %80, %53 ]
  %55 = phi i64 [ 1, %51 ], [ %79, %53 ]
  %56 = getelementptr inbounds nuw i64, ptr %32, i64 %54
  %57 = load i64, ptr %56, align 8, !tbaa !24
  %58 = mul i64 %57, %55
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %60 = load i64, ptr %59, align 8, !tbaa !24
  %61 = mul i64 %58, %60
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %63 = load i64, ptr %62, align 8, !tbaa !24
  %64 = mul i64 %61, %63
  %65 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %66 = load i64, ptr %65, align 8, !tbaa !24
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds nuw i8, ptr %56, i64 32
  %69 = load i64, ptr %68, align 8, !tbaa !24
  %70 = mul i64 %67, %69
  %71 = getelementptr inbounds nuw i8, ptr %56, i64 40
  %72 = load i64, ptr %71, align 8, !tbaa !24
  %73 = mul i64 %70, %72
  %74 = getelementptr inbounds nuw i8, ptr %56, i64 48
  %75 = load i64, ptr %74, align 8, !tbaa !24
  %76 = mul i64 %73, %75
  %77 = getelementptr inbounds nuw i8, ptr %56, i64 56
  %78 = load i64, ptr %77, align 8, !tbaa !24
  %79 = mul i64 %76, %78
  %80 = add nuw nsw i64 %54, 8
  %81 = icmp eq i64 %80, %52
  br i1 %81, label %82, label %53, !llvm.loop !55

82:                                               ; preds = %53
  %83 = icmp eq i64 %49, 0
  br i1 %83, label %.loopexit59, label %84

84:                                               ; preds = %82, %43
  %85 = phi i64 [ 0, %43 ], [ %52, %82 ]
  %86 = phi i64 [ 1, %43 ], [ %79, %82 ]
  %87 = icmp ne i64 %49, 0
  tail call void @llvm.assume(i1 %87)
  br label %88

88:                                               ; preds = %88, %84
  %89 = phi i64 [ %95, %88 ], [ %85, %84 ]
  %90 = phi i64 [ %94, %88 ], [ %86, %84 ]
  %91 = phi i64 [ %96, %88 ], [ 0, %84 ]
  %92 = getelementptr inbounds nuw i64, ptr %32, i64 %89
  %93 = load i64, ptr %92, align 8, !tbaa !24
  %94 = mul i64 %93, %90
  %95 = add nuw nsw i64 %89, 1
  %96 = add nuw nsw i64 %91, 1
  %97 = icmp eq i64 %96, %49
  br i1 %97, label %.loopexit59, label %88, !llvm.loop !56

.loopexit59:                                      ; preds = %88, %82
  %98 = phi i64 [ %79, %82 ], [ %94, %88 ]
  %99 = load ptr, ptr %0, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #27
  %100 = icmp slt i64 %6, 10
  br i1 %100, label %109, label %101

101:                                              ; preds = %.loopexit59
  %102 = icmp samesign ugt i64 %6, 2305843009213693952
  br i1 %102, label %103, label %104

103:                                              ; preds = %101
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %44) #27
  unreachable

104:                                              ; preds = %101
  %105 = shl nuw i64 %44, 3
  %106 = tail call ptr @malloc(i64 noundef %105) #28
  %107 = icmp eq ptr %106, null
  br i1 %107, label %108, label %.thread

108:                                              ; preds = %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #27
  unreachable

109:                                              ; preds = %.loopexit59
  %110 = icmp eq i64 %6, 2
  br i1 %110, label %116, label %.thread

.thread:                                          ; preds = %104, %109
  %111 = phi ptr [ %4, %109 ], [ %106, %104 ]
  %112 = and i64 %44, -2
  br label %162

113:                                              ; preds = %162
  %114 = and i64 %44, 1
  %115 = icmp eq i64 %114, 0
  br i1 %115, label %129, label %116

116:                                              ; preds = %113, %109
  %117 = phi ptr [ %4, %109 ], [ %111, %113 ]
  %118 = phi i64 [ 1, %109 ], [ %181, %113 ]
  %119 = phi i64 [ 1, %109 ], [ %182, %113 ]
  %120 = phi i64 [ 0, %109 ], [ %112, %113 ]
  %121 = getelementptr inbounds nuw i64, ptr %32, i64 %120
  %122 = load i64, ptr %121, align 8, !tbaa !24
  %123 = getelementptr inbounds nuw i64, ptr %1, i64 %120
  %124 = load i64, ptr %123, align 8, !tbaa !29
  %125 = tail call i64 @llvm.smin.i64(i64 %122, i64 %124)
  %126 = getelementptr inbounds nuw i64, ptr %117, i64 %120
  store i64 %125, ptr %126, align 8, !tbaa !29
  %127 = mul i64 %125, %118
  %128 = mul i64 %124, %119
  br label %129

129:                                              ; preds = %116, %113
  %130 = phi ptr [ %117, %116 ], [ %111, %113 ]
  %131 = phi i64 [ %128, %116 ], [ %182, %113 ]
  %132 = phi i64 [ %127, %116 ], [ %181, %113 ]
  %133 = getelementptr inbounds nuw i64, ptr %32, i64 %44
  %134 = load i64, ptr %133, align 8, !tbaa !24
  %135 = getelementptr inbounds nuw i64, ptr %1, i64 %44
  %136 = load i64, ptr %135, align 8, !tbaa !29
  %137 = tail call i64 @llvm.smin.i64(i64 %134, i64 %136)
  %138 = icmp slt i64 %29, 0
  br i1 %138, label %139, label %140

139:                                              ; preds = %129
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %29) #27
  unreachable

140:                                              ; preds = %129
  %141 = icmp eq i64 %46, 0
  br i1 %141, label %146, label %142

142:                                              ; preds = %140
  %143 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %46, i64 %29)
  %144 = extractvalue { i64, i1 } %143, 1
  br i1 %144, label %145, label %146

145:                                              ; preds = %142
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %29) #27
  unreachable

146:                                              ; preds = %142, %140
  %147 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %148 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %149 = tail call ptr @calloc(i64 noundef %147, i64 noundef %148) #29
  %150 = icmp eq ptr %149, null
  br i1 %150, label %151, label %152

151:                                              ; preds = %146
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #27
  unreachable

152:                                              ; preds = %146
  %153 = icmp sgt i64 %137, 0
  %154 = select i1 %153, i64 %132, i64 0
  %155 = icmp sgt i64 %154, 0
  br i1 %155, label %156, label %.loopexit58

156:                                              ; preds = %152
  %157 = add nsw i64 %6, -2
  %158 = mul i64 %137, %46
  %159 = icmp eq ptr %48, null
  %160 = icmp slt i64 %137, 1
  %161 = select i1 %159, i1 true, i1 %160
  br label %.preheader57.preheader

162:                                              ; preds = %162, %.thread
  %163 = phi i64 [ 1, %.thread ], [ %181, %162 ]
  %164 = phi i64 [ 1, %.thread ], [ %182, %162 ]
  %165 = phi i64 [ 0, %.thread ], [ %183, %162 ]
  %166 = getelementptr inbounds nuw i64, ptr %32, i64 %165
  %167 = load i64, ptr %166, align 8, !tbaa !24
  %168 = getelementptr inbounds nuw i64, ptr %1, i64 %165
  %169 = load i64, ptr %168, align 8, !tbaa !29
  %170 = tail call i64 @llvm.smin.i64(i64 %167, i64 %169)
  %171 = getelementptr inbounds nuw i64, ptr %111, i64 %165
  store i64 %170, ptr %171, align 8, !tbaa !29
  %172 = mul i64 %170, %163
  %173 = mul i64 %169, %164
  %174 = or disjoint i64 %165, 1
  %175 = getelementptr inbounds nuw i64, ptr %32, i64 %174
  %176 = load i64, ptr %175, align 8, !tbaa !24
  %177 = getelementptr inbounds nuw i64, ptr %1, i64 %174
  %178 = load i64, ptr %177, align 8, !tbaa !29
  %179 = tail call i64 @llvm.smin.i64(i64 %176, i64 %178)
  %180 = getelementptr inbounds nuw i64, ptr %111, i64 %174
  store i64 %179, ptr %180, align 8, !tbaa !29
  %181 = mul i64 %172, %179
  %182 = mul i64 %173, %178
  %183 = add nuw i64 %165, 2
  %184 = icmp eq i64 %183, %112
  br i1 %184, label %113, label %162, !llvm.loop !57

.loopexit58:                                      ; preds = %.loopexit56, %152
  %185 = icmp ne ptr %48, null
  %186 = icmp sgt i64 %98, 0
  %or.cond = select i1 %185, i1 %186, i1 false
  br i1 %or.cond, label %body.i, label %buchar_arc_elems_release_n.exit

.preheader57.preheader:                           ; preds = %.loopexit56, %156
  %187 = phi i64 [ 0, %156 ], [ %220, %.loopexit56 ]
  br label %.preheader57

188:                                              ; preds = %.preheader57
  %189 = mul i64 %206, %46
  %190 = mul i64 %204, %46
  %191 = getelementptr inbounds i8, ptr %149, i64 %189
  %192 = getelementptr inbounds i8, ptr %99, i64 %190
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %191, ptr align 1 %192, i64 %158, i1 false)
  br i1 %161, label %.loopexit56, label %.preheader55

.preheader57:                                     ; preds = %.preheader57.preheader, %.preheader57
  %193 = phi i64 [ %213, %.preheader57 ], [ %157, %.preheader57.preheader ]
  %194 = phi i64 [ %212, %.preheader57 ], [ %136, %.preheader57.preheader ]
  %195 = phi i64 [ %209, %.preheader57 ], [ %134, %.preheader57.preheader ]
  %196 = phi i64 [ %206, %.preheader57 ], [ 0, %.preheader57.preheader ]
  %197 = phi i64 [ %204, %.preheader57 ], [ 0, %.preheader57.preheader ]
  %198 = phi i64 [ %202, %.preheader57 ], [ %187, %.preheader57.preheader ]
  %199 = getelementptr inbounds nuw i64, ptr %130, i64 %193
  %200 = load i64, ptr %199, align 8, !tbaa !29
  %201 = srem i64 %198, %200
  %202 = sdiv i64 %198, %200
  %203 = mul i64 %201, %195
  %204 = add i64 %203, %197
  %205 = mul i64 %201, %194
  %206 = add i64 %205, %196
  %207 = getelementptr inbounds nuw i64, ptr %32, i64 %193
  %208 = load i64, ptr %207, align 8, !tbaa !24
  %209 = mul i64 %208, %195
  %210 = getelementptr inbounds nuw i64, ptr %1, i64 %193
  %211 = load i64, ptr %210, align 8, !tbaa !29
  %212 = mul i64 %211, %194
  %213 = add nsw i64 %193, -1
  %214 = icmp eq i64 %193, 0
  br i1 %214, label %188, label %.preheader57, !llvm.loop !58

.preheader55:                                     ; preds = %188, %.preheader55
  %215 = phi i64 [ %218, %.preheader55 ], [ 0, %188 ]
  %216 = mul i64 %215, %46
  %217 = getelementptr inbounds i8, ptr %191, i64 %216
  tail call void %48(i64 1, ptr nonnull %217) #27
  %218 = add nuw nsw i64 %215, 1
  %219 = icmp eq i64 %218, %137
  br i1 %219, label %.loopexit56, label %.preheader55, !llvm.loop !59

.loopexit56:                                      ; preds = %.preheader55, %188
  %220 = add nuw nsw i64 %187, 1
  %221 = icmp eq i64 %220, %154
  br i1 %221, label %.loopexit58, label %.preheader57.preheader, !llvm.loop !60

body.i:                                           ; preds = %.loopexit58, %body.i
  %j1.i = phi i64 [ %223, %body.i ], [ 0, %.loopexit58 ]
  %222 = mul i64 %j1.i, %46
  %slot.i = getelementptr i8, ptr %99, i64 %222
  tail call void %48(i64 2, ptr %slot.i) #27
  %223 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %223, %98
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %.loopexit58
  %224 = load ptr, ptr %0, align 8, !tbaa !22
  %225 = load i64, ptr %5, align 8, !tbaa !24
  %226 = shl i64 %225, 3
  %227 = getelementptr i8, ptr %0, i64 %226
  %228 = getelementptr i8, ptr %227, i64 71
  %229 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %228, i64 -32)
  %230 = icmp eq ptr %224, %229
  br i1 %230, label %232, label %231

231:                                              ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %224)
  br label %232

232:                                              ; preds = %231, %buchar_arc_elems_release_n.exit
  store ptr %149, ptr %0, align 8, !tbaa !22
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %29, ptr %233, align 8, !tbaa !24
  %234 = icmp samesign ult i64 %6, 4
  br i1 %234, label %.preheader213, label %235

235:                                              ; preds = %232
  %236 = and i64 %6, 9223372036854775804
  br label %237

237:                                              ; preds = %237, %235
  %238 = phi i64 [ 0, %235 ], [ %245, %237 ]
  %239 = getelementptr inbounds nuw i64, ptr %1, i64 %238
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 16
  %241 = load <2 x i64>, ptr %239, align 8, !tbaa !29
  %242 = load <2 x i64>, ptr %240, align 8, !tbaa !29
  %243 = getelementptr inbounds nuw i64, ptr %32, i64 %238
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 16
  store <2 x i64> %241, ptr %243, align 8, !tbaa !24
  store <2 x i64> %242, ptr %244, align 8, !tbaa !24
  %245 = add nuw i64 %238, 4
  %246 = icmp eq i64 %245, %236
  br i1 %246, label %247, label %237, !llvm.loop !61

247:                                              ; preds = %237
  %248 = icmp eq i64 %6, %236
  br i1 %248, label %.loopexit54, label %.preheader213

.preheader213:                                    ; preds = %232, %247
  %.ph214 = phi i64 [ %236, %247 ], [ 0, %232 ]
  br label %257

.loopexit54:                                      ; preds = %257, %247
  %249 = icmp ne ptr %2, null
  %250 = icmp sgt i64 %136, 0
  %251 = select i1 %249, i1 %250, i1 false
  %252 = icmp sgt i64 %131, 0
  %253 = select i1 %251, i1 %252, i1 false
  br i1 %253, label %254, label %.loopexit53

254:                                              ; preds = %.loopexit54
  %255 = mul i64 %136, %46
  %256 = add nsw i64 %6, -2
  br label %.preheader51.preheader

257:                                              ; preds = %.preheader213, %257
  %258 = phi i64 [ %262, %257 ], [ %.ph214, %.preheader213 ]
  %259 = getelementptr inbounds nuw i64, ptr %1, i64 %258
  %260 = load i64, ptr %259, align 8, !tbaa !29
  %261 = getelementptr inbounds nuw i64, ptr %32, i64 %258
  store i64 %260, ptr %261, align 8, !tbaa !24
  %262 = add nuw nsw i64 %258, 1
  %263 = icmp eq i64 %262, %6
  br i1 %263, label %.loopexit54, label %257, !llvm.loop !62

.preheader51.preheader:                           ; preds = %.loopexit50, %254
  %264 = phi i64 [ 0, %254 ], [ %280, %.loopexit50 ]
  %265 = mul i64 %255, %264
  %266 = getelementptr inbounds i8, ptr %149, i64 %265
  br label %.preheader51

.preheader51:                                     ; preds = %.preheader51.preheader, %276
  %267 = phi i64 [ %277, %276 ], [ %256, %.preheader51.preheader ]
  %268 = phi i64 [ %272, %276 ], [ %264, %.preheader51.preheader ]
  %269 = getelementptr inbounds nuw i64, ptr %1, i64 %267
  %270 = load i64, ptr %269, align 8, !tbaa !29
  %271 = srem i64 %268, %270
  %272 = sdiv i64 %268, %270
  %273 = getelementptr inbounds nuw i64, ptr %130, i64 %267
  %274 = load i64, ptr %273, align 8, !tbaa !29
  %275 = icmp slt i64 %271, %274
  br i1 %275, label %276, label %.loopexit52

276:                                              ; preds = %.preheader51
  %277 = add nsw i64 %267, -1
  %278 = icmp sgt i64 %267, 0
  br i1 %278, label %.preheader51, label %.loopexit52, !llvm.loop !63

.loopexit52:                                      ; preds = %276, %.preheader51
  %.ph = phi i64 [ 0, %.preheader51 ], [ %137, %276 ]
  %279 = icmp slt i64 %.ph, %136
  br i1 %279, label %.preheader49, label %.loopexit50

.loopexit50:                                      ; preds = %.preheader49, %.loopexit52
  %280 = add nuw nsw i64 %264, 1
  %281 = icmp eq i64 %280, %131
  br i1 %281, label %.loopexit53, label %.preheader51.preheader, !llvm.loop !64

.preheader49:                                     ; preds = %.loopexit52, %.preheader49
  %282 = phi i64 [ %285, %.preheader49 ], [ %.ph, %.loopexit52 ]
  %283 = mul i64 %282, %46
  %284 = getelementptr inbounds i8, ptr %266, i64 %283
  tail call void %2(ptr noundef nonnull %284) #27
  %285 = add i64 %282, 1
  %286 = icmp eq i64 %285, %136
  br i1 %286, label %.loopexit50, label %.preheader49, !llvm.loop !65

.loopexit53:                                      ; preds = %.loopexit50, %.loopexit54
  %287 = icmp eq ptr %130, %4
  br i1 %287, label %289, label %288

288:                                              ; preds = %.loopexit53
  call void @free(ptr noundef nonnull %130)
  br label %289

289:                                              ; preds = %.loopexit53, %288
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #27
  br label %.loopexit

.loopexit60:                                      ; preds = %33
  %290 = and i64 %6, 7
  %291 = icmp samesign ult i64 %6, 8
  br i1 %291, label %.thread87, label %292

292:                                              ; preds = %.loopexit60
  %293 = and i64 %6, 9223372036854775800
  br label %294

294:                                              ; preds = %294, %292
  %295 = phi i64 [ 0, %292 ], [ %321, %294 ]
  %296 = phi i64 [ 1, %292 ], [ %320, %294 ]
  %297 = getelementptr inbounds nuw i64, ptr %32, i64 %295
  %298 = load i64, ptr %297, align 8, !tbaa !24
  %299 = mul i64 %298, %296
  %300 = getelementptr inbounds nuw i8, ptr %297, i64 8
  %301 = load i64, ptr %300, align 8, !tbaa !24
  %302 = mul i64 %299, %301
  %303 = getelementptr inbounds nuw i8, ptr %297, i64 16
  %304 = load i64, ptr %303, align 8, !tbaa !24
  %305 = mul i64 %302, %304
  %306 = getelementptr inbounds nuw i8, ptr %297, i64 24
  %307 = load i64, ptr %306, align 8, !tbaa !24
  %308 = mul i64 %305, %307
  %309 = getelementptr inbounds nuw i8, ptr %297, i64 32
  %310 = load i64, ptr %309, align 8, !tbaa !24
  %311 = mul i64 %308, %310
  %312 = getelementptr inbounds nuw i8, ptr %297, i64 40
  %313 = load i64, ptr %312, align 8, !tbaa !24
  %314 = mul i64 %311, %313
  %315 = getelementptr inbounds nuw i8, ptr %297, i64 48
  %316 = load i64, ptr %315, align 8, !tbaa !24
  %317 = mul i64 %314, %316
  %318 = getelementptr inbounds nuw i8, ptr %297, i64 56
  %319 = load i64, ptr %318, align 8, !tbaa !24
  %320 = mul i64 %317, %319
  %321 = add nuw nsw i64 %295, 8
  %322 = icmp eq i64 %321, %293
  br i1 %322, label %323, label %294, !llvm.loop !66

323:                                              ; preds = %294
  %324 = icmp eq i64 %290, 0
  br i1 %324, label %.loopexit48, label %.thread87

.thread87:                                        ; preds = %27, %323, %.loopexit60
  %325 = phi i64 [ %290, %.loopexit60 ], [ %290, %323 ], [ 1, %27 ]
  %326 = phi i64 [ 0, %.loopexit60 ], [ %293, %323 ], [ 0, %27 ]
  %327 = phi i64 [ 1, %.loopexit60 ], [ %320, %323 ], [ 1, %27 ]
  %328 = icmp ne i64 %325, 0
  tail call void @llvm.assume(i1 %328)
  %329 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %330

330:                                              ; preds = %330, %.thread87
  %331 = phi i64 [ %326, %.thread87 ], [ %337, %330 ]
  %332 = phi i64 [ %327, %.thread87 ], [ %336, %330 ]
  %333 = phi i64 [ 0, %.thread87 ], [ %338, %330 ]
  %334 = getelementptr inbounds nuw i64, ptr %329, i64 %331
  %335 = load i64, ptr %334, align 8, !tbaa !24
  %336 = mul i64 %335, %332
  %337 = add nuw nsw i64 %331, 1
  %338 = add nuw nsw i64 %333, 1
  %339 = icmp eq i64 %338, %325
  br i1 %339, label %.loopexit48, label %330, !llvm.loop !67

.loopexit48:                                      ; preds = %330, %323, %3
  %340 = phi i64 [ %29, %323 ], [ 1, %3 ], [ %29, %330 ]
  %341 = phi i64 [ %320, %323 ], [ 1, %3 ], [ %336, %330 ]
  %342 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %343 = load i64, ptr %342, align 8, !tbaa !24
  %344 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %345 = load i64, ptr %344, align 8, !tbaa !24
  %346 = icmp sgt i64 %340, %345
  %347 = load ptr, ptr %0, align 8, !tbaa !22
  br i1 %346, label %348, label %390

348:                                              ; preds = %.loopexit48
  %349 = sdiv i64 %345, 2
  %350 = add i64 %349, %345
  %351 = tail call i64 @llvm.smax.i64(i64 %350, i64 %340)
  %352 = shl i64 %6, 3
  %353 = getelementptr i8, ptr %0, i64 %352
  %354 = getelementptr i8, ptr %353, i64 71
  %355 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %354, i64 -32)
  %356 = icmp eq ptr %347, %355
  %357 = icmp slt i64 %351, 0
  br i1 %356, label %358, label %374

358:                                              ; preds = %348
  br i1 %357, label %359, label %360

359:                                              ; preds = %358
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %351) #27
  unreachable

360:                                              ; preds = %358
  %361 = icmp eq i64 %343, 0
  br i1 %361, label %366, label %362

362:                                              ; preds = %360
  %363 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %343, i64 %351)
  %364 = extractvalue { i64, i1 } %363, 1
  br i1 %364, label %365, label %366

365:                                              ; preds = %362
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %351) #27
  unreachable

366:                                              ; preds = %362, %360
  %367 = mul i64 %351, %343
  %368 = tail call i64 @llvm.umax.i64(i64 %367, i64 1)
  %369 = tail call ptr @malloc(i64 noundef %368) #28
  %370 = icmp eq ptr %369, null
  br i1 %370, label %371, label %372

371:                                              ; preds = %366
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #27
  unreachable

372:                                              ; preds = %366
  %373 = mul i64 %343, %341
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %369, ptr align 1 %347, i64 %373, i1 false)
  br label %388

374:                                              ; preds = %348
  br i1 %357, label %375, label %376

375:                                              ; preds = %374
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %351) #27
  unreachable

376:                                              ; preds = %374
  %377 = icmp eq i64 %343, 0
  br i1 %377, label %382, label %378

378:                                              ; preds = %376
  %379 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %343, i64 %351)
  %380 = extractvalue { i64, i1 } %379, 1
  br i1 %380, label %381, label %382

381:                                              ; preds = %378
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %351) #27
  unreachable

382:                                              ; preds = %378, %376
  %383 = mul i64 %351, %343
  %384 = tail call i64 @llvm.umax.i64(i64 %383, i64 1)
  %385 = tail call ptr @realloc(ptr noundef %347, i64 noundef %384) #30
  %386 = icmp eq ptr %385, null
  br i1 %386, label %387, label %388

387:                                              ; preds = %382
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #27
  unreachable

388:                                              ; preds = %382, %372
  %389 = phi ptr [ %369, %372 ], [ %385, %382 ]
  store ptr %389, ptr %0, align 8, !tbaa !22
  store i64 %351, ptr %344, align 8, !tbaa !24
  br label %390

390:                                              ; preds = %388, %.loopexit48
  %391 = phi ptr [ %389, %388 ], [ %347, %.loopexit48 ]
  %392 = icmp slt i64 %340, %341
  %393 = tail call i64 @llvm.smin.i64(i64 %340, i64 %341)
  %394 = mul i64 %393, %343
  %395 = getelementptr inbounds i8, ptr %391, i64 %394
  %396 = icmp sgt i64 %340, %341
  br i1 %396, label %397, label %400

397:                                              ; preds = %390
  %398 = sub i64 %340, %341
  %399 = mul i64 %398, %343
  tail call void @llvm.memset.p0.i64(ptr align 1 %395, i8 0, i64 %399, i1 false)
  br label %400

400:                                              ; preds = %397, %390
  %401 = load i64, ptr %5, align 8, !tbaa !24
  %402 = icmp sgt i64 %401, 0
  br i1 %402, label %403, label %.loopexit47

403:                                              ; preds = %400
  %404 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %405 = icmp samesign ult i64 %401, 4
  br i1 %405, label %.preheader210, label %406

406:                                              ; preds = %403
  %407 = and i64 %401, 9223372036854775804
  br label %408

408:                                              ; preds = %408, %406
  %409 = phi i64 [ 0, %406 ], [ %416, %408 ]
  %410 = getelementptr inbounds nuw i64, ptr %1, i64 %409
  %411 = getelementptr inbounds nuw i8, ptr %410, i64 16
  %412 = load <2 x i64>, ptr %410, align 8, !tbaa !29
  %413 = load <2 x i64>, ptr %411, align 8, !tbaa !29
  %414 = getelementptr inbounds nuw i64, ptr %404, i64 %409
  %415 = getelementptr inbounds nuw i8, ptr %414, i64 16
  store <2 x i64> %412, ptr %414, align 8, !tbaa !24
  store <2 x i64> %413, ptr %415, align 8, !tbaa !24
  %416 = add nuw nsw i64 %409, 4
  %417 = icmp eq i64 %416, %407
  br i1 %417, label %418, label %408, !llvm.loop !68

418:                                              ; preds = %408
  %419 = icmp eq i64 %401, %407
  br i1 %419, label %.loopexit47, label %.preheader210

.preheader210:                                    ; preds = %403, %418
  %.ph211 = phi i64 [ %407, %418 ], [ 0, %403 ]
  br label %420

.loopexit47:                                      ; preds = %420, %418, %400
  br i1 %392, label %427, label %434

420:                                              ; preds = %.preheader210, %420
  %421 = phi i64 [ %425, %420 ], [ %.ph211, %.preheader210 ]
  %422 = getelementptr inbounds nuw i64, ptr %1, i64 %421
  %423 = load i64, ptr %422, align 8, !tbaa !29
  %424 = getelementptr inbounds nuw i64, ptr %404, i64 %421
  store i64 %423, ptr %424, align 8, !tbaa !24
  %425 = add nuw nsw i64 %421, 1
  %426 = icmp eq i64 %425, %401
  br i1 %426, label %.loopexit47, label %420, !llvm.loop !69

427:                                              ; preds = %.loopexit47
  %428 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %429 = load ptr, ptr %428, align 8, !tbaa !22
  %430 = sub i64 %341, %340
  %.not.i78 = icmp ne ptr %429, null
  %431 = icmp sgt i64 %430, 0
  %or.cond.i79 = and i1 %431, %.not.i78
  br i1 %or.cond.i79, label %body.i81, label %.loopexit

body.i81:                                         ; preds = %427, %body.i81
  %j1.i82 = phi i64 [ %433, %body.i81 ], [ 0, %427 ]
  %432 = mul i64 %j1.i82, %343
  %slot.i83 = getelementptr i8, ptr %395, i64 %432
  tail call void %429(i64 2, ptr %slot.i83) #27
  %433 = add nuw nsw i64 %j1.i82, 1
  %exitcond.not.i84 = icmp eq i64 %433, %430
  br i1 %exitcond.not.i84, label %.loopexit, label %body.i81

434:                                              ; preds = %.loopexit47
  %435 = icmp eq ptr %2, null
  br i1 %435, label %.loopexit, label %436

436:                                              ; preds = %434
  %437 = sub i64 %340, %341
  %438 = icmp sgt i64 %437, 0
  br i1 %438, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %436, %.preheader
  %439 = phi i64 [ %442, %.preheader ], [ 0, %436 ]
  %440 = mul i64 %439, %343
  %441 = getelementptr inbounds i8, ptr %395, i64 %440
  tail call void %2(ptr noundef %441) #27
  %442 = add nuw nsw i64 %439, 1
  %443 = icmp eq i64 %442, %437
  br i1 %443, label %.loopexit, label %.preheader, !llvm.loop !70

.loopexit:                                        ; preds = %.preheader, %body.i81, %427, %436, %434, %289
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #19

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.2.42) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.3.43) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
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
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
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
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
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
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #21 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #22

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #23 {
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
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.82) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.2.84) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.3.85) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.131)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !71
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !74
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #28
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #27
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !71
  store i8 0, ptr %26, align 1, !tbaa !52
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !52
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !75
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !75
  %4 = load i64, ptr %1, align 8, !tbaa !75
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !71
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !71
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !71
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !76
  %4 = load i64, ptr %1, align 8, !tbaa !76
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
  %38 = load i64, ptr %34, align 8, !tbaa !75
  %39 = load i64, ptr %37, align 8, !tbaa !75
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !71
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !71
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.126, double noundef %1) #27
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { allocsize(0,1) }
attributes #30 = { allocsize(1) }
attributes #31 = { cold noreturn nounwind }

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
!26 = !{}
!27 = !{i64 48}
!28 = !{i64 8}
!29 = !{!30, !30, i64 0}
!30 = !{!"long long", !15, i64 0}
!31 = distinct !{!31, !32, !33}
!32 = !{!"llvm.loop.isvectorized", i32 1}
!33 = !{!"llvm.loop.unroll.runtime.disable"}
!34 = !{!"branch_weights", i32 4, i32 12}
!35 = distinct !{!35, !32, !33}
!36 = distinct !{!36, !37}
!37 = !{!"llvm.loop.unroll.disable"}
!38 = distinct !{!38, !32}
!39 = distinct !{!39, !37, !40, !41, !42}
!40 = !{!"llvm.loop.vectorize.enable", i1 false}
!41 = !{!"llvm.loop.licm_versioning.disable"}
!42 = !{!"llvm.loop.distribute.enable", i1 false}
!43 = distinct !{!43, !44, !45, !46, !33}
!44 = !{!"llvm.loop.mustprogress"}
!45 = !{!"llvm.loop.vectorize.width", i32 1}
!46 = !{!"llvm.loop.interleave.count", i32 1}
!47 = distinct !{!47, !37, !45, !46}
!48 = distinct !{!48, !44, !45, !46, !33}
!49 = distinct !{!49, !44, !50, !45, !46, !33}
!50 = !{!"llvm.loop.peeled.count", i32 1}
!51 = distinct !{!51, !44, !32, !33}
!52 = !{!15, !15, i64 0}
!53 = distinct !{!53, !44, !45, !46, !33}
!54 = distinct !{!54, !44, !45, !46, !33}
!55 = distinct !{!55, !44, !45, !46, !33}
!56 = distinct !{!56, !37, !45, !46}
!57 = distinct !{!57, !44, !45, !46, !33}
!58 = distinct !{!58, !44, !45, !46, !33}
!59 = distinct !{!59, !44, !45, !46, !33}
!60 = distinct !{!60, !44, !45, !46, !33}
!61 = distinct !{!61, !44, !32, !33}
!62 = distinct !{!62, !44, !33, !32}
!63 = distinct !{!63, !44, !45, !46, !33}
!64 = distinct !{!64, !44, !45, !46, !33}
!65 = distinct !{!65, !44, !45, !46, !33}
!66 = distinct !{!66, !44, !45, !46, !33}
!67 = distinct !{!67, !37, !45, !46}
!68 = distinct !{!68, !44, !32, !33}
!69 = distinct !{!69, !44, !33, !32}
!70 = distinct !{!70, !44, !45, !46, !33}
!71 = !{!72, !73, i64 16}
!72 = !{!"BucleString", !30, i64 0, !30, i64 8, !73, i64 16}
!73 = !{!"p1 omnipotent char", !23, i64 0}
!74 = !{!72, !30, i64 8}
!75 = !{!72, !30, i64 0}
!76 = !{!77, !30, i64 0}
!77 = !{!"BucharVariant", !30, i64 0, !15, i64 8}
