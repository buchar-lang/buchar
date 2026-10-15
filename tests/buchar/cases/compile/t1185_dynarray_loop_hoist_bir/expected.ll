; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.r = local_unnamed_addr global ptr null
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
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.a, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.r, align 8
  %2 = alloca i64, align 8
  store i64 2, ptr %1, align 8
  %3 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %4 = load ptr, ptr %3, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 4, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8, !tbaa !22
  %7 = load i64, ptr %5, align 8, !tbaa !24
  %8 = getelementptr inbounds i8, ptr %6, i64 %7
  store i64 5, ptr %8, align 4
  store ptr %3, ptr @__bucle.src.1.a, align 8
  store i64 3, ptr %2, align 8
  %9 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  store ptr %9, ptr @__bucle.src.1.r, align 8
  %10 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i = getelementptr i8, ptr %10, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %11 = add i64 %rc.i.i, 1
  store i64 %11, ptr %hdr.i.i, align 4
  %12 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %13 = load ptr, ptr %12, align 8, !tbaa !22
  %14 = ptrtoint ptr %13 to i64
  %15 = getelementptr inbounds nuw i8, ptr %12, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = load ptr, ptr %10, align 8, !tbaa !22
  %18 = ptrtoint ptr %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %20 = load i64, ptr %19, align 8, !tbaa !24
  %21 = icmp sgt i64 %20, 0
  br i1 %21, label %buchar_dynarray_at1.exit.lr.ph.i, label %while.exit2.i

buchar_dynarray_at1.exit.lr.ph.i:                 ; preds = %entry
  %22 = add i64 %16, -9223372036854775807
  %smax.i = tail call i64 @llvm.smax.i64(i64 %22, i64 1)
  %23 = sub i64 %16, %smax.i
  %isnotneg.inv.i = icmp slt i64 %16, 0
  %24 = tail call i64 @llvm.smin.i64(i64 %20, i64 %23)
  %25 = tail call i64 @llvm.smax.i64(i64 %24, i64 0)
  %.not.i36 = icmp slt i64 %23, 1
  %.not.i = select i1 %isnotneg.inv.i, i1 true, i1 %.not.i36
  br i1 %.not.i, label %buchar_dynarray_at1.exit.postloop.i.preheader, label %iter.check

buchar_dynarray_at1.exit.postloop.i.preheader:    ; preds = %main.exit.selector.i, %buchar_dynarray_at1.exit.lr.ph.i
  %.013.postloop.i.ph = phi i64 [ %25, %main.exit.selector.i ], [ 0, %buchar_dynarray_at1.exit.lr.ph.i ]
  br label %buchar_dynarray_at1.exit.postloop.i

iter.check:                                       ; preds = %buchar_dynarray_at1.exit.lr.ph.i
  %min.iters.check = icmp ult i64 %24, 4
  br i1 %min.iters.check, label %buchar_dynarray_at1.exit.i.preheader, label %vector.memcheck

vector.memcheck:                                  ; preds = %iter.check
  %26 = add i64 %14, 8
  %27 = sub i64 %26, %18
  %diff.check = icmp ult i64 %27, 128
  br i1 %diff.check, label %buchar_dynarray_at1.exit.i.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %vector.memcheck
  %min.iters.check42 = icmp ult i64 %24, 16
  br i1 %min.iters.check42, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %24, 12
  %n.vec = and i64 %24, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %28 = shl i64 %index, 3
  %29 = getelementptr inbounds i8, ptr %17, i64 %28
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 64
  %32 = getelementptr inbounds nuw i8, ptr %29, i64 96
  %wide.load = load <4 x i64>, ptr %29, align 4, !tbaa !29
  %wide.load43 = load <4 x i64>, ptr %30, align 4, !tbaa !29
  %wide.load44 = load <4 x i64>, ptr %31, align 4, !tbaa !29
  %wide.load45 = load <4 x i64>, ptr %32, align 4, !tbaa !29
  %33 = shl i64 %index, 3
  %34 = getelementptr i8, ptr %13, i64 %33
  %35 = getelementptr i8, ptr %34, i64 8
  %36 = getelementptr i8, ptr %34, i64 40
  %37 = getelementptr i8, ptr %34, i64 72
  %38 = getelementptr i8, ptr %34, i64 104
  store <4 x i64> %wide.load, ptr %35, align 4, !tbaa !29
  store <4 x i64> %wide.load43, ptr %36, align 4, !tbaa !29
  store <4 x i64> %wide.load44, ptr %37, align 4, !tbaa !29
  store <4 x i64> %wide.load45, ptr %38, align 4, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %39 = icmp eq i64 %index.next, %n.vec
  br i1 %39, label %middle.block, label %vector.body, !llvm.loop !31

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %24, %n.vec
  br i1 %cmp.n, label %main.exit.selector.i, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %buchar_dynarray_at1.exit.i.preheader, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec47 = and i64 %24, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index48 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next50, %vec.epilog.vector.body ]
  %40 = shl i64 %index48, 3
  %41 = getelementptr inbounds i8, ptr %17, i64 %40
  %wide.load49 = load <4 x i64>, ptr %41, align 4, !tbaa !29
  %42 = shl i64 %index48, 3
  %43 = getelementptr i8, ptr %13, i64 %42
  %44 = getelementptr i8, ptr %43, i64 8
  store <4 x i64> %wide.load49, ptr %44, align 4, !tbaa !29
  %index.next50 = add nuw i64 %index48, 4
  %45 = icmp eq i64 %index.next50, %n.vec47
  br i1 %45, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !35

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n51 = icmp eq i64 %24, %n.vec47
  br i1 %cmp.n51, label %main.exit.selector.i, label %buchar_dynarray_at1.exit.i.preheader

buchar_dynarray_at1.exit.i.preheader:             ; preds = %vector.memcheck, %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.013.i.ph = phi i64 [ 0, %iter.check ], [ 0, %vector.memcheck ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec47, %vec.epilog.middle.block ]
  %46 = sub nsw i64 %24, %.013.i.ph
  %xtraiter = and i64 %46, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %buchar_dynarray_at1.exit.i.prol.loopexit, label %buchar_dynarray_at1.exit.i.prol

buchar_dynarray_at1.exit.i.prol:                  ; preds = %buchar_dynarray_at1.exit.i.preheader, %buchar_dynarray_at1.exit.i.prol
  %.013.i.prol = phi i64 [ %47, %buchar_dynarray_at1.exit.i.prol ], [ %.013.i.ph, %buchar_dynarray_at1.exit.i.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %buchar_dynarray_at1.exit.i.prol ], [ 0, %buchar_dynarray_at1.exit.i.preheader ]
  %47 = add nuw nsw i64 %.013.i.prol, 1
  %48 = shl i64 %.013.i.prol, 3
  %49 = getelementptr inbounds i8, ptr %17, i64 %48
  %50 = load i64, ptr %49, align 4, !tbaa !29
  %51 = shl i64 %47, 3
  %52 = getelementptr inbounds i8, ptr %13, i64 %51
  store i64 %50, ptr %52, align 4, !tbaa !29
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %buchar_dynarray_at1.exit.i.prol.loopexit, label %buchar_dynarray_at1.exit.i.prol, !llvm.loop !36

buchar_dynarray_at1.exit.i.prol.loopexit:         ; preds = %buchar_dynarray_at1.exit.i.prol, %buchar_dynarray_at1.exit.i.preheader
  %.013.i.unr = phi i64 [ %.013.i.ph, %buchar_dynarray_at1.exit.i.preheader ], [ %47, %buchar_dynarray_at1.exit.i.prol ]
  %53 = sub nsw i64 %.013.i.ph, %24
  %54 = icmp ugt i64 %53, -8
  br i1 %54, label %main.exit.selector.i, label %buchar_dynarray_at1.exit.i

buchar_dynarray_at1.exit.i:                       ; preds = %buchar_dynarray_at1.exit.i.prol.loopexit, %buchar_dynarray_at1.exit.i
  %.013.i = phi i64 [ %97, %buchar_dynarray_at1.exit.i ], [ %.013.i.unr, %buchar_dynarray_at1.exit.i.prol.loopexit ]
  %55 = add nuw nsw i64 %.013.i, 1
  %56 = shl i64 %.013.i, 3
  %57 = getelementptr inbounds i8, ptr %17, i64 %56
  %58 = load i64, ptr %57, align 4, !tbaa !29
  %59 = shl i64 %55, 3
  %60 = getelementptr inbounds i8, ptr %13, i64 %59
  store i64 %58, ptr %60, align 4, !tbaa !29
  %61 = add nuw nsw i64 %.013.i, 2
  %62 = shl i64 %55, 3
  %63 = getelementptr inbounds i8, ptr %17, i64 %62
  %64 = load i64, ptr %63, align 4, !tbaa !29
  %65 = shl i64 %61, 3
  %66 = getelementptr inbounds i8, ptr %13, i64 %65
  store i64 %64, ptr %66, align 4, !tbaa !29
  %67 = add nuw nsw i64 %.013.i, 3
  %68 = shl i64 %61, 3
  %69 = getelementptr inbounds i8, ptr %17, i64 %68
  %70 = load i64, ptr %69, align 4, !tbaa !29
  %71 = shl i64 %67, 3
  %72 = getelementptr inbounds i8, ptr %13, i64 %71
  store i64 %70, ptr %72, align 4, !tbaa !29
  %73 = add nuw nsw i64 %.013.i, 4
  %74 = shl i64 %67, 3
  %75 = getelementptr inbounds i8, ptr %17, i64 %74
  %76 = load i64, ptr %75, align 4, !tbaa !29
  %77 = shl i64 %73, 3
  %78 = getelementptr inbounds i8, ptr %13, i64 %77
  store i64 %76, ptr %78, align 4, !tbaa !29
  %79 = add nuw nsw i64 %.013.i, 5
  %80 = shl i64 %73, 3
  %81 = getelementptr inbounds i8, ptr %17, i64 %80
  %82 = load i64, ptr %81, align 4, !tbaa !29
  %83 = shl i64 %79, 3
  %84 = getelementptr inbounds i8, ptr %13, i64 %83
  store i64 %82, ptr %84, align 4, !tbaa !29
  %85 = add nuw nsw i64 %.013.i, 6
  %86 = shl i64 %79, 3
  %87 = getelementptr inbounds i8, ptr %17, i64 %86
  %88 = load i64, ptr %87, align 4, !tbaa !29
  %89 = shl i64 %85, 3
  %90 = getelementptr inbounds i8, ptr %13, i64 %89
  store i64 %88, ptr %90, align 4, !tbaa !29
  %91 = add nuw nsw i64 %.013.i, 7
  %92 = shl i64 %85, 3
  %93 = getelementptr inbounds i8, ptr %17, i64 %92
  %94 = load i64, ptr %93, align 4, !tbaa !29
  %95 = shl i64 %91, 3
  %96 = getelementptr inbounds i8, ptr %13, i64 %95
  store i64 %94, ptr %96, align 4, !tbaa !29
  %97 = add nuw nsw i64 %.013.i, 8
  %98 = shl i64 %91, 3
  %99 = getelementptr inbounds i8, ptr %17, i64 %98
  %100 = load i64, ptr %99, align 4, !tbaa !29
  %101 = shl i64 %97, 3
  %102 = getelementptr inbounds i8, ptr %13, i64 %101
  store i64 %100, ptr %102, align 4, !tbaa !29
  %exitcond.not.i.7 = icmp eq i64 %24, %97
  br i1 %exitcond.not.i.7, label %main.exit.selector.i, label %buchar_dynarray_at1.exit.i, !llvm.loop !38

.loopexit.i:                                      ; preds = %buchar_dynarray_at1.exit.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %109, i64 noundef %16)
  unreachable

main.exit.selector.i:                             ; preds = %buchar_dynarray_at1.exit.i.prol.loopexit, %buchar_dynarray_at1.exit.i, %vec.epilog.middle.block, %middle.block
  %103 = icmp samesign ult i64 %23, %20
  br i1 %103, label %buchar_dynarray_at1.exit.postloop.i.preheader, label %while.exit2.i

while.exit2.i:                                    ; preds = %buchar_dynarray_at1.exit10.postloop.i, %main.exit.selector.i, %entry
  %rc.i12.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i12.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %104 = icmp eq i64 %rc1.i.i, 0
  br i1 %104, label %do_free.i.i, label %__bucle.src.12.copy_shifted.exit

do_free.i.i:                                      ; preds = %while.exit2.i
  %tidp.i.i = getelementptr i8, ptr %10, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %105 = add i32 %tid.i.i, -1
  %106 = icmp ult i32 %105, 63
  br i1 %106, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %107 = icmp eq ptr %desc.i.i, null
  br i1 %107, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %108 = icmp eq ptr %dtor.i.i, null
  br i1 %108, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %10)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.12.copy_shifted.exit

buchar_dynarray_at1.exit.postloop.i:              ; preds = %buchar_dynarray_at1.exit.postloop.i.preheader, %buchar_dynarray_at1.exit10.postloop.i
  %.013.postloop.i = phi i64 [ %109, %buchar_dynarray_at1.exit10.postloop.i ], [ %.013.postloop.i.ph, %buchar_dynarray_at1.exit.postloop.i.preheader ]
  %109 = add nuw nsw i64 %.013.postloop.i, 1
  %110 = icmp slt i64 %109, %16
  br i1 %110, label %buchar_dynarray_at1.exit10.postloop.i, label %.loopexit.i

buchar_dynarray_at1.exit10.postloop.i:            ; preds = %buchar_dynarray_at1.exit.postloop.i
  %111 = shl i64 %.013.postloop.i, 3
  %112 = getelementptr inbounds i8, ptr %17, i64 %111
  %113 = load i64, ptr %112, align 4, !tbaa !29
  %114 = shl i64 %109, 3
  %115 = getelementptr inbounds i8, ptr %13, i64 %114
  store i64 %113, ptr %115, align 4, !tbaa !29
  %116 = icmp slt i64 %109, %20
  br i1 %116, label %buchar_dynarray_at1.exit.postloop.i, label %while.exit2.i, !llvm.loop !39, !loop_constrainer.loop.clone !26

__bucle.src.12.copy_shifted.exit:                 ; preds = %while.exit2.i, %skip_dtor.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %117 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !24
  %120 = add i64 %119, 1
  store i64 %120, ptr %0, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %117, ptr nonnull %0, ptr null)
  %121 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 40
  %123 = load i64, ptr %122, align 8, !tbaa !24
  %124 = icmp sgt i64 %123, 0
  br i1 %124, label %buchar_dynarray_addr1.exit11.i, label %125

125:                                              ; preds = %buchar_dynarray_addr1.exit11.i, %__bucle.src.12.copy_shifted.exit
  %.013.lcssa.i = phi i64 [ 0, %__bucle.src.12.copy_shifted.exit ], [ 1, %buchar_dynarray_addr1.exit11.i ]
  %.lcssa.i = phi i64 [ %123, %__bucle.src.12.copy_shifted.exit ], [ %135, %buchar_dynarray_addr1.exit11.i ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.lcssa.i, i64 noundef %.lcssa.i)
  unreachable

buchar_dynarray_addr1.exit11.i:                   ; preds = %__bucle.src.12.copy_shifted.exit
  %126 = load ptr, ptr %121, align 8, !tbaa !22
  %127 = load i64, ptr %126, align 4, !tbaa !29
  %128 = add i64 %127, 1
  store i64 %128, ptr %126, align 4, !tbaa !29
  %129 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 40
  %131 = load i64, ptr %130, align 8, !tbaa !24
  %132 = add i64 %131, 1
  store i64 %132, ptr %0, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %129, ptr nonnull %0, ptr null)
  %133 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 40
  %135 = load i64, ptr %134, align 8, !tbaa !24
  %136 = icmp sgt i64 %135, 1
  br i1 %136, label %buchar_dynarray_addr1.exit, label %125

buchar_dynarray_addr1.exit:                       ; preds = %buchar_dynarray_addr1.exit11.i
  %137 = load ptr, ptr %133, align 8, !tbaa !22
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 24
  %139 = load i64, ptr %138, align 8, !tbaa !24
  %140 = getelementptr inbounds i8, ptr %137, i64 %139
  %141 = load i64, ptr %140, align 4, !tbaa !29
  %142 = add i64 %141, 1
  store i64 %142, ptr %140, align 4, !tbaa !29
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %143 = load i64, ptr %137, align 4, !tbaa !29
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %143) #26
  %putchar.i = tail call i32 @putchar(i32 10)
  %145 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 40
  %147 = load i64, ptr %146, align 8, !tbaa !24
  %148 = icmp sgt i64 %147, 1
  br i1 %148, label %buchar_dynarray_addr1.exit1, label %149

149:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %147)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %150 = load ptr, ptr %145, align 8, !tbaa !22
  %151 = getelementptr inbounds nuw i8, ptr %145, i64 24
  %152 = load i64, ptr %151, align 8, !tbaa !24
  %153 = getelementptr inbounds i8, ptr %150, i64 %152
  %154 = load i64, ptr %153, align 4, !tbaa !29
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %154) #26
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %156 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 40
  %158 = load i64, ptr %157, align 8, !tbaa !24
  %159 = icmp sgt i64 %158, 2
  br i1 %159, label %buchar_dynarray_addr1.exit3, label %160

160:                                              ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %158)
  unreachable

buchar_dynarray_addr1.exit3:                      ; preds = %buchar_dynarray_addr1.exit1
  %161 = load ptr, ptr %156, align 8, !tbaa !22
  %162 = getelementptr inbounds nuw i8, ptr %156, i64 24
  %163 = load i64, ptr %162, align 8, !tbaa !24
  %164 = shl i64 %163, 1
  %165 = getelementptr inbounds i8, ptr %161, i64 %164
  %166 = load i64, ptr %165, align 4, !tbaa !29
  %167 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %166) #26
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %168 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 40
  %170 = load i64, ptr %169, align 8, !tbaa !24
  %171 = icmp sgt i64 %170, 4
  br i1 %171, label %buchar_dynarray_addr1.exit5, label %172

172:                                              ; preds = %buchar_dynarray_addr1.exit3
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 4, i64 noundef %170)
  unreachable

buchar_dynarray_addr1.exit5:                      ; preds = %buchar_dynarray_addr1.exit3
  %173 = load ptr, ptr %168, align 8, !tbaa !22
  %174 = getelementptr inbounds nuw i8, ptr %168, i64 24
  %175 = load i64, ptr %174, align 8, !tbaa !24
  %176 = shl i64 %175, 2
  %177 = getelementptr inbounds i8, ptr %173, i64 %176
  %178 = load i64, ptr %177, align 4, !tbaa !29
  %179 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %178) #26
  %putchar.i6 = tail call i32 @putchar(i32 10)
  %180 = load ptr, ptr @__bucle.src.1.a, align 8
  %181 = icmp eq ptr %180, null
  br i1 %181, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit5
  %hdr.i = getelementptr i8, ptr %180, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %182 = icmp eq i64 %rc1.i, 0
  br i1 %182, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %180, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %183 = add i32 %tid.i, -1
  %184 = icmp ult i32 %183, 63
  br i1 %184, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %185 = icmp eq ptr %desc.i, null
  br i1 %185, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %186 = icmp eq ptr %dtor.i, null
  br i1 %186, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %180)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit5, %do_release.i, %skip_dtor.i
  %187 = load ptr, ptr @__bucle.src.1.r, align 8
  %188 = icmp eq ptr %187, null
  br i1 %188, label %bucle_arc_release.exit23, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %187, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %189 = icmp eq i64 %rc1.i10, 0
  br i1 %189, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %187, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %190 = add i32 %tid.i13, -1
  %191 = icmp ult i32 %190, 63
  br i1 %191, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %192 = icmp eq ptr %desc.i18, null
  br i1 %192, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %193 = icmp eq ptr %dtor.i21, null
  br i1 %193, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %187)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @free(ptr %hdr.i8)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %do_release.i7, %skip_dtor.i14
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
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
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
  tail call void %3(i64 2, ptr %slot.i) #26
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
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #5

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
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %11) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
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
  %.not61.not.not = icmp eq i64 %33, %0
  br i1 %.not61.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !49

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #26
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %47) #26
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %65) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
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
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !52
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
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #5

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
define dso_local void @buchar_dynarray_resize_nd(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #7 {
  %4 = alloca [8 x i64], align 16
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %.preheader72, label %.loopexit60

.preheader72:                                     ; preds = %3, %22
  %8 = phi i64 [ %24, %22 ], [ 1, %3 ]
  %9 = phi i64 [ %25, %22 ], [ 0, %3 ]
  %10 = phi i32 [ %23, %22 ], [ 0, %3 ]
  %11 = getelementptr inbounds nuw i64, ptr %1, i64 %9
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = icmp sgt i64 %12, -1
  br i1 %13, label %15, label %14

14:                                               ; preds = %.preheader72
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %12) #26
  unreachable

15:                                               ; preds = %.preheader72
  %16 = icmp eq i64 %12, 0
  br i1 %16, label %22, label %17

17:                                               ; preds = %15
  %18 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %8, i64 %12)
  %19 = extractvalue { i64, i1 } %18, 1
  %20 = extractvalue { i64, i1 } %18, 0
  br i1 %19, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

22:                                               ; preds = %17, %15
  %23 = phi i32 [ 1, %15 ], [ %10, %17 ]
  %24 = phi i64 [ %8, %15 ], [ %20, %17 ]
  %25 = add nuw nsw i64 %9, 1
  %26 = icmp eq i64 %25, %6
  br i1 %26, label %27, label %.preheader72, !llvm.loop !53

27:                                               ; preds = %22
  %28 = icmp eq i32 %23, 0
  %29 = select i1 %28, i64 %24, i64 0
  %30 = icmp eq i64 %6, 1
  br i1 %30, label %.thread58, label %31

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %36

33:                                               ; preds = %36
  %34 = add nuw nsw i64 %37, 1
  %35 = icmp eq i64 %34, %6
  br i1 %35, label %292, label %36, !llvm.loop !54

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
  br i1 %83, label %.loopexit71, label %84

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
  br i1 %97, label %.loopexit71, label %88, !llvm.loop !56

.loopexit71:                                      ; preds = %88, %82
  %98 = phi i64 [ %79, %82 ], [ %94, %88 ]
  %99 = load ptr, ptr %0, align 8, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #26
  %100 = icmp slt i64 %6, 10
  br i1 %100, label %109, label %101

101:                                              ; preds = %.loopexit71
  %102 = icmp samesign ugt i64 %6, 2305843009213693952
  br i1 %102, label %103, label %104

103:                                              ; preds = %101
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %44) #26
  unreachable

104:                                              ; preds = %101
  %105 = shl nuw i64 %44, 3
  %106 = tail call ptr @malloc(i64 noundef %105) #27
  %107 = icmp eq ptr %106, null
  br i1 %107, label %108, label %.thread

108:                                              ; preds = %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

109:                                              ; preds = %.loopexit71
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %29) #26
  unreachable

140:                                              ; preds = %129
  %141 = icmp eq i64 %46, 0
  br i1 %141, label %146, label %142

142:                                              ; preds = %140
  %143 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %46, i64 %29)
  %144 = extractvalue { i64, i1 } %143, 1
  br i1 %144, label %145, label %146

145:                                              ; preds = %142
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %29) #26
  unreachable

146:                                              ; preds = %142, %140
  %147 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %148 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %149 = tail call ptr @calloc(i64 noundef %147, i64 noundef %148) #28
  %150 = icmp eq ptr %149, null
  br i1 %150, label %151, label %152

151:                                              ; preds = %146
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

152:                                              ; preds = %146
  %153 = icmp sgt i64 %137, 0
  %154 = select i1 %153, i64 %132, i64 0
  %155 = icmp sgt i64 %154, 0
  br i1 %155, label %156, label %.loopexit70

156:                                              ; preds = %152
  %157 = add nsw i64 %6, -2
  %158 = mul i64 %137, %46
  %159 = icmp eq ptr %48, null
  %160 = icmp slt i64 %137, 1
  %161 = select i1 %159, i1 true, i1 %160
  br label %.preheader69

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

.loopexit70:                                      ; preds = %.loopexit68, %152
  %185 = icmp ne ptr %48, null
  %186 = icmp sgt i64 %98, 0
  %or.cond = select i1 %185, i1 %186, i1 false
  br i1 %or.cond, label %body.i, label %buchar_arc_elems_release_n.exit

.preheader69:                                     ; preds = %.loopexit68, %156
  %187 = phi i64 [ 0, %156 ], [ %221, %.loopexit68 ]
  br label %193

188:                                              ; preds = %193
  %189 = mul i64 %207, %46
  %190 = mul i64 %205, %46
  %191 = getelementptr inbounds i8, ptr %149, i64 %189
  %192 = getelementptr inbounds i8, ptr %99, i64 %190
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %191, ptr align 1 %192, i64 %158, i1 false)
  br i1 %161, label %.loopexit68, label %.preheader67

193:                                              ; preds = %.preheader69, %193
  %194 = phi i64 [ %214, %193 ], [ %157, %.preheader69 ]
  %195 = phi i64 [ %213, %193 ], [ %136, %.preheader69 ]
  %196 = phi i64 [ %210, %193 ], [ %134, %.preheader69 ]
  %197 = phi i64 [ %207, %193 ], [ 0, %.preheader69 ]
  %198 = phi i64 [ %205, %193 ], [ 0, %.preheader69 ]
  %199 = phi i64 [ %203, %193 ], [ %187, %.preheader69 ]
  %200 = getelementptr inbounds nuw i64, ptr %130, i64 %194
  %201 = load i64, ptr %200, align 8, !tbaa !29
  %202 = srem i64 %199, %201
  %203 = sdiv i64 %199, %201
  %204 = mul i64 %202, %196
  %205 = add i64 %204, %198
  %206 = mul i64 %202, %195
  %207 = add i64 %206, %197
  %208 = getelementptr inbounds nuw i64, ptr %32, i64 %194
  %209 = load i64, ptr %208, align 8, !tbaa !24
  %210 = mul i64 %209, %196
  %211 = getelementptr inbounds nuw i64, ptr %1, i64 %194
  %212 = load i64, ptr %211, align 8, !tbaa !29
  %213 = mul i64 %212, %195
  %214 = add nsw i64 %194, -1
  %215 = icmp eq i64 %194, 0
  br i1 %215, label %188, label %193, !llvm.loop !58

.preheader67:                                     ; preds = %188, %.preheader67
  %216 = phi i64 [ %219, %.preheader67 ], [ 0, %188 ]
  %217 = mul i64 %216, %46
  %218 = getelementptr inbounds i8, ptr %191, i64 %217
  tail call void %48(i64 1, ptr nonnull %218) #26
  %219 = add nuw nsw i64 %216, 1
  %220 = icmp eq i64 %219, %137
  br i1 %220, label %.loopexit68, label %.preheader67, !llvm.loop !59

.loopexit68:                                      ; preds = %.preheader67, %188
  %221 = add nuw nsw i64 %187, 1
  %222 = icmp eq i64 %221, %154
  br i1 %222, label %.loopexit70, label %.preheader69, !llvm.loop !60

body.i:                                           ; preds = %.loopexit70, %body.i
  %j1.i = phi i64 [ %224, %body.i ], [ 0, %.loopexit70 ]
  %223 = mul i64 %j1.i, %46
  %slot.i = getelementptr i8, ptr %99, i64 %223
  tail call void %48(i64 2, ptr %slot.i) #26
  %224 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %224, %98
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %.loopexit70
  %225 = load ptr, ptr %0, align 8, !tbaa !22
  %226 = load i64, ptr %5, align 8, !tbaa !24
  %227 = shl i64 %226, 3
  %228 = getelementptr i8, ptr %0, i64 %227
  %229 = getelementptr i8, ptr %228, i64 71
  %230 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %229, i64 -32)
  %231 = icmp eq ptr %225, %230
  br i1 %231, label %233, label %232

232:                                              ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %225)
  br label %233

233:                                              ; preds = %232, %buchar_arc_elems_release_n.exit
  store ptr %149, ptr %0, align 8, !tbaa !22
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %29, ptr %234, align 8, !tbaa !24
  %235 = icmp samesign ult i64 %6, 4
  br i1 %235, label %.preheader236, label %236

236:                                              ; preds = %233
  %237 = and i64 %6, 9223372036854775804
  br label %238

238:                                              ; preds = %238, %236
  %239 = phi i64 [ 0, %236 ], [ %246, %238 ]
  %240 = getelementptr inbounds nuw i64, ptr %1, i64 %239
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 16
  %242 = load <2 x i64>, ptr %240, align 8, !tbaa !29
  %243 = load <2 x i64>, ptr %241, align 8, !tbaa !29
  %244 = getelementptr inbounds nuw i64, ptr %32, i64 %239
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 16
  store <2 x i64> %242, ptr %244, align 8, !tbaa !24
  store <2 x i64> %243, ptr %245, align 8, !tbaa !24
  %246 = add nuw i64 %239, 4
  %247 = icmp eq i64 %246, %237
  br i1 %247, label %248, label %238, !llvm.loop !61

248:                                              ; preds = %238
  %249 = icmp eq i64 %6, %237
  br i1 %249, label %.loopexit66, label %.preheader236

.preheader236:                                    ; preds = %233, %248
  %.ph237 = phi i64 [ %237, %248 ], [ 0, %233 ]
  br label %258

.loopexit66:                                      ; preds = %258, %248
  %250 = icmp ne ptr %2, null
  %251 = icmp sgt i64 %136, 0
  %252 = select i1 %250, i1 %251, i1 false
  %253 = icmp sgt i64 %131, 0
  %254 = select i1 %252, i1 %253, i1 false
  br i1 %254, label %255, label %.loopexit65

255:                                              ; preds = %.loopexit66
  %256 = mul i64 %136, %46
  %257 = add nsw i64 %6, -2
  br label %.preheader63

258:                                              ; preds = %.preheader236, %258
  %259 = phi i64 [ %263, %258 ], [ %.ph237, %.preheader236 ]
  %260 = getelementptr inbounds nuw i64, ptr %1, i64 %259
  %261 = load i64, ptr %260, align 8, !tbaa !29
  %262 = getelementptr inbounds nuw i64, ptr %32, i64 %259
  store i64 %261, ptr %262, align 8, !tbaa !24
  %263 = add nuw nsw i64 %259, 1
  %264 = icmp eq i64 %263, %6
  br i1 %264, label %.loopexit66, label %258, !llvm.loop !62

.preheader63:                                     ; preds = %.loopexit62, %255
  %265 = phi i64 [ 0, %255 ], [ %282, %.loopexit62 ]
  %266 = mul i64 %256, %265
  %267 = getelementptr inbounds i8, ptr %149, i64 %266
  br label %268

268:                                              ; preds = %.preheader63, %278
  %269 = phi i64 [ %279, %278 ], [ %257, %.preheader63 ]
  %270 = phi i64 [ %274, %278 ], [ %265, %.preheader63 ]
  %271 = getelementptr inbounds nuw i64, ptr %1, i64 %269
  %272 = load i64, ptr %271, align 8, !tbaa !29
  %273 = srem i64 %270, %272
  %274 = sdiv i64 %270, %272
  %275 = getelementptr inbounds nuw i64, ptr %130, i64 %269
  %276 = load i64, ptr %275, align 8, !tbaa !29
  %277 = icmp slt i64 %273, %276
  br i1 %277, label %278, label %.loopexit64

278:                                              ; preds = %268
  %279 = add nsw i64 %269, -1
  %280 = icmp sgt i64 %269, 0
  br i1 %280, label %268, label %.loopexit64, !llvm.loop !63

.loopexit64:                                      ; preds = %278, %268
  %.ph = phi i64 [ %137, %278 ], [ 0, %268 ]
  %281 = icmp slt i64 %.ph, %136
  br i1 %281, label %.preheader61, label %.loopexit62

.loopexit62:                                      ; preds = %.preheader61, %.loopexit64
  %282 = add nuw nsw i64 %265, 1
  %283 = icmp eq i64 %282, %131
  br i1 %283, label %.loopexit65, label %.preheader63, !llvm.loop !64

.preheader61:                                     ; preds = %.loopexit64, %.preheader61
  %284 = phi i64 [ %287, %.preheader61 ], [ %.ph, %.loopexit64 ]
  %285 = mul i64 %284, %46
  %286 = getelementptr inbounds i8, ptr %267, i64 %285
  tail call void %2(ptr noundef nonnull %286) #26
  %287 = add i64 %284, 1
  %288 = icmp eq i64 %287, %136
  br i1 %288, label %.loopexit62, label %.preheader61, !llvm.loop !65

.loopexit65:                                      ; preds = %.loopexit62, %.loopexit66
  %289 = icmp eq ptr %130, %4
  br i1 %289, label %291, label %290

290:                                              ; preds = %.loopexit65
  call void @free(ptr noundef nonnull %130)
  br label %291

291:                                              ; preds = %.loopexit65, %290
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #26
  br label %buchar_arc_elems_release_n.exit56

292:                                              ; preds = %33
  %293 = and i64 %6, 7
  %294 = icmp samesign ult i64 %6, 8
  br i1 %294, label %.thread58, label %295

295:                                              ; preds = %292
  %296 = and i64 %6, 9223372036854775800
  br label %297

297:                                              ; preds = %297, %295
  %298 = phi i64 [ 0, %295 ], [ %324, %297 ]
  %299 = phi i64 [ 1, %295 ], [ %323, %297 ]
  %300 = getelementptr inbounds nuw i64, ptr %32, i64 %298
  %301 = load i64, ptr %300, align 8, !tbaa !24
  %302 = mul i64 %301, %299
  %303 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %304 = load i64, ptr %303, align 8, !tbaa !24
  %305 = mul i64 %302, %304
  %306 = getelementptr inbounds nuw i8, ptr %300, i64 16
  %307 = load i64, ptr %306, align 8, !tbaa !24
  %308 = mul i64 %305, %307
  %309 = getelementptr inbounds nuw i8, ptr %300, i64 24
  %310 = load i64, ptr %309, align 8, !tbaa !24
  %311 = mul i64 %308, %310
  %312 = getelementptr inbounds nuw i8, ptr %300, i64 32
  %313 = load i64, ptr %312, align 8, !tbaa !24
  %314 = mul i64 %311, %313
  %315 = getelementptr inbounds nuw i8, ptr %300, i64 40
  %316 = load i64, ptr %315, align 8, !tbaa !24
  %317 = mul i64 %314, %316
  %318 = getelementptr inbounds nuw i8, ptr %300, i64 48
  %319 = load i64, ptr %318, align 8, !tbaa !24
  %320 = mul i64 %317, %319
  %321 = getelementptr inbounds nuw i8, ptr %300, i64 56
  %322 = load i64, ptr %321, align 8, !tbaa !24
  %323 = mul i64 %320, %322
  %324 = add nuw nsw i64 %298, 8
  %325 = icmp eq i64 %324, %296
  br i1 %325, label %326, label %297, !llvm.loop !66

326:                                              ; preds = %297
  %327 = icmp eq i64 %293, 0
  br i1 %327, label %.loopexit60, label %.thread58

.thread58:                                        ; preds = %27, %326, %292
  %328 = phi i64 [ %293, %292 ], [ %293, %326 ], [ 1, %27 ]
  %329 = phi i64 [ 0, %292 ], [ %296, %326 ], [ 0, %27 ]
  %330 = phi i64 [ 1, %292 ], [ %323, %326 ], [ 1, %27 ]
  %331 = icmp ne i64 %328, 0
  tail call void @llvm.assume(i1 %331)
  %332 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %333

333:                                              ; preds = %333, %.thread58
  %334 = phi i64 [ %329, %.thread58 ], [ %340, %333 ]
  %335 = phi i64 [ %330, %.thread58 ], [ %339, %333 ]
  %336 = phi i64 [ 0, %.thread58 ], [ %341, %333 ]
  %337 = getelementptr inbounds nuw i64, ptr %332, i64 %334
  %338 = load i64, ptr %337, align 8, !tbaa !24
  %339 = mul i64 %338, %335
  %340 = add nuw nsw i64 %334, 1
  %341 = add nuw nsw i64 %336, 1
  %342 = icmp eq i64 %341, %328
  br i1 %342, label %.loopexit60, label %333, !llvm.loop !67

.loopexit60:                                      ; preds = %333, %326, %3
  %343 = phi i64 [ %29, %326 ], [ 1, %3 ], [ %29, %333 ]
  %344 = phi i64 [ %323, %326 ], [ 1, %3 ], [ %339, %333 ]
  %345 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %346 = load i64, ptr %345, align 8, !tbaa !24
  %347 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %348 = load i64, ptr %347, align 8, !tbaa !24
  %349 = icmp sgt i64 %343, %348
  %350 = load ptr, ptr %0, align 8, !tbaa !22
  br i1 %349, label %351, label %393

351:                                              ; preds = %.loopexit60
  %352 = sdiv i64 %348, 2
  %353 = add i64 %352, %348
  %354 = tail call i64 @llvm.smax.i64(i64 %353, i64 %343)
  %355 = shl i64 %6, 3
  %356 = getelementptr i8, ptr %0, i64 %355
  %357 = getelementptr i8, ptr %356, i64 71
  %358 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %357, i64 -32)
  %359 = icmp eq ptr %350, %358
  %360 = icmp slt i64 %354, 0
  br i1 %359, label %361, label %377

361:                                              ; preds = %351
  br i1 %360, label %362, label %363

362:                                              ; preds = %361
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %354) #26
  unreachable

363:                                              ; preds = %361
  %364 = icmp eq i64 %346, 0
  br i1 %364, label %369, label %365

365:                                              ; preds = %363
  %366 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %346, i64 %354)
  %367 = extractvalue { i64, i1 } %366, 1
  br i1 %367, label %368, label %369

368:                                              ; preds = %365
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %354) #26
  unreachable

369:                                              ; preds = %365, %363
  %370 = mul i64 %354, %346
  %371 = tail call i64 @llvm.umax.i64(i64 %370, i64 1)
  %372 = tail call ptr @malloc(i64 noundef %371) #27
  %373 = icmp eq ptr %372, null
  br i1 %373, label %374, label %375

374:                                              ; preds = %369
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

375:                                              ; preds = %369
  %376 = mul i64 %346, %344
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %372, ptr align 1 %350, i64 %376, i1 false)
  br label %391

377:                                              ; preds = %351
  br i1 %360, label %378, label %379

378:                                              ; preds = %377
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %354) #26
  unreachable

379:                                              ; preds = %377
  %380 = icmp eq i64 %346, 0
  br i1 %380, label %385, label %381

381:                                              ; preds = %379
  %382 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %346, i64 %354)
  %383 = extractvalue { i64, i1 } %382, 1
  br i1 %383, label %384, label %385

384:                                              ; preds = %381
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %354) #26
  unreachable

385:                                              ; preds = %381, %379
  %386 = mul i64 %354, %346
  %387 = tail call i64 @llvm.umax.i64(i64 %386, i64 1)
  %388 = tail call ptr @realloc(ptr noundef %350, i64 noundef %387) #29
  %389 = icmp eq ptr %388, null
  br i1 %389, label %390, label %391

390:                                              ; preds = %385
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

391:                                              ; preds = %385, %375
  %392 = phi ptr [ %372, %375 ], [ %388, %385 ]
  store ptr %392, ptr %0, align 8, !tbaa !22
  store i64 %354, ptr %347, align 8, !tbaa !24
  br label %393

393:                                              ; preds = %391, %.loopexit60
  %394 = phi ptr [ %392, %391 ], [ %350, %.loopexit60 ]
  %395 = icmp slt i64 %343, %344
  %396 = tail call i64 @llvm.smin.i64(i64 %343, i64 %344)
  %397 = mul i64 %396, %346
  %398 = getelementptr inbounds i8, ptr %394, i64 %397
  %399 = icmp sgt i64 %343, %344
  br i1 %399, label %400, label %403

400:                                              ; preds = %393
  %401 = sub i64 %343, %344
  %402 = mul i64 %401, %346
  tail call void @llvm.memset.p0.i64(ptr align 1 %398, i8 0, i64 %402, i1 false)
  br label %403

403:                                              ; preds = %400, %393
  %404 = load i64, ptr %5, align 8, !tbaa !24
  %405 = icmp sgt i64 %404, 0
  br i1 %405, label %406, label %.loopexit

406:                                              ; preds = %403
  %407 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %408 = icmp samesign ult i64 %404, 4
  br i1 %408, label %.preheader233, label %409

409:                                              ; preds = %406
  %410 = and i64 %404, 9223372036854775804
  br label %411

411:                                              ; preds = %411, %409
  %412 = phi i64 [ 0, %409 ], [ %419, %411 ]
  %413 = getelementptr inbounds nuw i64, ptr %1, i64 %412
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 16
  %415 = load <2 x i64>, ptr %413, align 8, !tbaa !29
  %416 = load <2 x i64>, ptr %414, align 8, !tbaa !29
  %417 = getelementptr inbounds nuw i64, ptr %407, i64 %412
  %418 = getelementptr inbounds nuw i8, ptr %417, i64 16
  store <2 x i64> %415, ptr %417, align 8, !tbaa !24
  store <2 x i64> %416, ptr %418, align 8, !tbaa !24
  %419 = add nuw nsw i64 %412, 4
  %420 = icmp eq i64 %419, %410
  br i1 %420, label %421, label %411, !llvm.loop !68

421:                                              ; preds = %411
  %422 = icmp eq i64 %404, %410
  br i1 %422, label %.loopexit, label %.preheader233

.preheader233:                                    ; preds = %406, %421
  %.ph234 = phi i64 [ %410, %421 ], [ 0, %406 ]
  br label %423

.loopexit:                                        ; preds = %423, %421, %403
  br i1 %395, label %430, label %437

423:                                              ; preds = %.preheader233, %423
  %424 = phi i64 [ %428, %423 ], [ %.ph234, %.preheader233 ]
  %425 = getelementptr inbounds nuw i64, ptr %1, i64 %424
  %426 = load i64, ptr %425, align 8, !tbaa !29
  %427 = getelementptr inbounds nuw i64, ptr %407, i64 %424
  store i64 %426, ptr %427, align 8, !tbaa !24
  %428 = add nuw nsw i64 %424, 1
  %429 = icmp eq i64 %428, %404
  br i1 %429, label %.loopexit, label %423, !llvm.loop !69

430:                                              ; preds = %.loopexit
  %431 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %432 = load ptr, ptr %431, align 8, !tbaa !22
  %433 = sub i64 %344, %343
  %.not.i48 = icmp ne ptr %432, null
  %434 = icmp sgt i64 %433, 0
  %or.cond.i49 = and i1 %434, %.not.i48
  br i1 %or.cond.i49, label %body.i51, label %buchar_arc_elems_release_n.exit56

body.i51:                                         ; preds = %430, %body.i51
  %j1.i52 = phi i64 [ %436, %body.i51 ], [ 0, %430 ]
  %435 = mul i64 %j1.i52, %346
  %slot.i53 = getelementptr i8, ptr %398, i64 %435
  tail call void %432(i64 2, ptr %slot.i53) #26
  %436 = add nuw nsw i64 %j1.i52, 1
  %exitcond.not.i54 = icmp eq i64 %436, %433
  br i1 %exitcond.not.i54, label %buchar_arc_elems_release_n.exit56, label %body.i51

437:                                              ; preds = %.loopexit
  %438 = icmp eq ptr %2, null
  br i1 %438, label %buchar_arc_elems_release_n.exit56, label %439

439:                                              ; preds = %437
  %440 = sub i64 %343, %344
  %441 = icmp sgt i64 %440, 0
  br i1 %441, label %.preheader, label %buchar_arc_elems_release_n.exit56

.preheader:                                       ; preds = %439, %.preheader
  %442 = phi i64 [ %445, %.preheader ], [ 0, %439 ]
  %443 = mul i64 %442, %346
  %444 = getelementptr inbounds i8, ptr %398, i64 %443
  tail call void %2(ptr noundef %444) #26
  %445 = add nuw nsw i64 %442, 1
  %446 = icmp eq i64 %445, %440
  br i1 %446, label %buchar_arc_elems_release_n.exit56, label %.preheader, !llvm.loop !70

buchar_arc_elems_release_n.exit56:                ; preds = %.preheader, %body.i51, %430, %439, %437, %291
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #17

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #18

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.2.42) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.3.43) #26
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #20 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #22 {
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
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.82) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.2.84) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef nonnull @.str.3.85) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.131)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #23 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !71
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
  store i64 %1, ptr %20, align 8, !tbaa !74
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
  store ptr %26, ptr %29, align 8, !tbaa !71
  store i8 0, ptr %26, align 1, !tbaa !52
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !52
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !75
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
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
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !71
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.105, ptr noundef %3) #26
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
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
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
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
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
