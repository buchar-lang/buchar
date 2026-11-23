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
@.str.3.85 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.88 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.152 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.153 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.154 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.156 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.165 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.166 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.167 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %4 = load ptr, ptr %3, align 8, !tbaa !42
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 4, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8, !tbaa !42
  %7 = load i64, ptr %5, align 8, !tbaa !44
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
  %12 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %13 = load ptr, ptr %12, align 8, !tbaa !42
  %14 = ptrtoint ptr %13 to i64
  %15 = getelementptr inbounds nuw i8, ptr %12, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !44
  %17 = load ptr, ptr %10, align 8, !tbaa !42
  %18 = ptrtoint ptr %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %20 = load i64, ptr %19, align 8, !tbaa !44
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
  %wide.load = load <4 x i64>, ptr %29, align 4, !tbaa !49
  %wide.load43 = load <4 x i64>, ptr %30, align 4, !tbaa !49
  %wide.load44 = load <4 x i64>, ptr %31, align 4, !tbaa !49
  %wide.load45 = load <4 x i64>, ptr %32, align 4, !tbaa !49
  %33 = shl i64 %index, 3
  %34 = getelementptr i8, ptr %13, i64 %33
  %35 = getelementptr i8, ptr %34, i64 8
  %36 = getelementptr i8, ptr %34, i64 40
  %37 = getelementptr i8, ptr %34, i64 72
  %38 = getelementptr i8, ptr %34, i64 104
  store <4 x i64> %wide.load, ptr %35, align 4, !tbaa !49
  store <4 x i64> %wide.load43, ptr %36, align 4, !tbaa !49
  store <4 x i64> %wide.load44, ptr %37, align 4, !tbaa !49
  store <4 x i64> %wide.load45, ptr %38, align 4, !tbaa !49
  %index.next = add nuw i64 %index, 16
  %39 = icmp eq i64 %index.next, %n.vec
  br i1 %39, label %middle.block, label %vector.body, !llvm.loop !51

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %24, %n.vec
  br i1 %cmp.n, label %main.exit.selector.i, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %buchar_dynarray_at1.exit.i.preheader, label %vec.epilog.ph, !prof !54

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec47 = and i64 %24, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index48 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next50, %vec.epilog.vector.body ]
  %40 = shl i64 %index48, 3
  %41 = getelementptr inbounds i8, ptr %17, i64 %40
  %wide.load49 = load <4 x i64>, ptr %41, align 4, !tbaa !49
  %42 = shl i64 %index48, 3
  %43 = getelementptr i8, ptr %13, i64 %42
  %44 = getelementptr i8, ptr %43, i64 8
  store <4 x i64> %wide.load49, ptr %44, align 4, !tbaa !49
  %index.next50 = add nuw i64 %index48, 4
  %45 = icmp eq i64 %index.next50, %n.vec47
  br i1 %45, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !55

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
  %50 = load i64, ptr %49, align 4, !tbaa !49
  %51 = shl i64 %47, 3
  %52 = getelementptr inbounds i8, ptr %13, i64 %51
  store i64 %50, ptr %52, align 4, !tbaa !49
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %buchar_dynarray_at1.exit.i.prol.loopexit, label %buchar_dynarray_at1.exit.i.prol, !llvm.loop !56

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
  %58 = load i64, ptr %57, align 4, !tbaa !49
  %59 = shl i64 %55, 3
  %60 = getelementptr inbounds i8, ptr %13, i64 %59
  store i64 %58, ptr %60, align 4, !tbaa !49
  %61 = add nuw nsw i64 %.013.i, 2
  %62 = shl i64 %55, 3
  %63 = getelementptr inbounds i8, ptr %17, i64 %62
  %64 = load i64, ptr %63, align 4, !tbaa !49
  %65 = shl i64 %61, 3
  %66 = getelementptr inbounds i8, ptr %13, i64 %65
  store i64 %64, ptr %66, align 4, !tbaa !49
  %67 = add nuw nsw i64 %.013.i, 3
  %68 = shl i64 %61, 3
  %69 = getelementptr inbounds i8, ptr %17, i64 %68
  %70 = load i64, ptr %69, align 4, !tbaa !49
  %71 = shl i64 %67, 3
  %72 = getelementptr inbounds i8, ptr %13, i64 %71
  store i64 %70, ptr %72, align 4, !tbaa !49
  %73 = add nuw nsw i64 %.013.i, 4
  %74 = shl i64 %67, 3
  %75 = getelementptr inbounds i8, ptr %17, i64 %74
  %76 = load i64, ptr %75, align 4, !tbaa !49
  %77 = shl i64 %73, 3
  %78 = getelementptr inbounds i8, ptr %13, i64 %77
  store i64 %76, ptr %78, align 4, !tbaa !49
  %79 = add nuw nsw i64 %.013.i, 5
  %80 = shl i64 %73, 3
  %81 = getelementptr inbounds i8, ptr %17, i64 %80
  %82 = load i64, ptr %81, align 4, !tbaa !49
  %83 = shl i64 %79, 3
  %84 = getelementptr inbounds i8, ptr %13, i64 %83
  store i64 %82, ptr %84, align 4, !tbaa !49
  %85 = add nuw nsw i64 %.013.i, 6
  %86 = shl i64 %79, 3
  %87 = getelementptr inbounds i8, ptr %17, i64 %86
  %88 = load i64, ptr %87, align 4, !tbaa !49
  %89 = shl i64 %85, 3
  %90 = getelementptr inbounds i8, ptr %13, i64 %89
  store i64 %88, ptr %90, align 4, !tbaa !49
  %91 = add nuw nsw i64 %.013.i, 7
  %92 = shl i64 %85, 3
  %93 = getelementptr inbounds i8, ptr %17, i64 %92
  %94 = load i64, ptr %93, align 4, !tbaa !49
  %95 = shl i64 %91, 3
  %96 = getelementptr inbounds i8, ptr %13, i64 %95
  store i64 %94, ptr %96, align 4, !tbaa !49
  %97 = add nuw nsw i64 %.013.i, 8
  %98 = shl i64 %91, 3
  %99 = getelementptr inbounds i8, ptr %17, i64 %98
  %100 = load i64, ptr %99, align 4, !tbaa !49
  %101 = shl i64 %97, 3
  %102 = getelementptr inbounds i8, ptr %13, i64 %101
  store i64 %100, ptr %102, align 4, !tbaa !49
  %exitcond.not.i.7 = icmp eq i64 %24, %97
  br i1 %exitcond.not.i.7, label %main.exit.selector.i, label %buchar_dynarray_at1.exit.i, !llvm.loop !58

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
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.12.copy_shifted.exit

buchar_dynarray_at1.exit.postloop.i:              ; preds = %buchar_dynarray_at1.exit.postloop.i.preheader, %buchar_dynarray_at1.exit10.postloop.i
  %.013.postloop.i = phi i64 [ %109, %buchar_dynarray_at1.exit10.postloop.i ], [ %.013.postloop.i.ph, %buchar_dynarray_at1.exit.postloop.i.preheader ]
  %109 = add nuw nsw i64 %.013.postloop.i, 1
  %110 = icmp slt i64 %109, %16
  br i1 %110, label %buchar_dynarray_at1.exit10.postloop.i, label %.loopexit.i

buchar_dynarray_at1.exit10.postloop.i:            ; preds = %buchar_dynarray_at1.exit.postloop.i
  %111 = shl i64 %.013.postloop.i, 3
  %112 = getelementptr inbounds i8, ptr %17, i64 %111
  %113 = load i64, ptr %112, align 4, !tbaa !49
  %114 = shl i64 %109, 3
  %115 = getelementptr inbounds i8, ptr %13, i64 %114
  store i64 %113, ptr %115, align 4, !tbaa !49
  %116 = icmp slt i64 %109, %20
  br i1 %116, label %buchar_dynarray_at1.exit.postloop.i, label %while.exit2.i, !llvm.loop !59, !loop_constrainer.loop.clone !46

__bucle.src.12.copy_shifted.exit:                 ; preds = %while.exit2.i, %skip_dtor.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %117 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !44
  %120 = add i64 %119, 1
  store i64 %120, ptr %0, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %117, ptr nonnull %0, ptr null)
  %121 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 40
  %123 = load i64, ptr %122, align 8, !tbaa !44
  %124 = icmp sgt i64 %123, 0
  br i1 %124, label %buchar_dynarray_addr1.exit11.i, label %125

125:                                              ; preds = %buchar_dynarray_addr1.exit11.i, %__bucle.src.12.copy_shifted.exit
  %.013.lcssa.i = phi i64 [ 0, %__bucle.src.12.copy_shifted.exit ], [ 1, %buchar_dynarray_addr1.exit11.i ]
  %.lcssa.i = phi i64 [ %123, %__bucle.src.12.copy_shifted.exit ], [ %135, %buchar_dynarray_addr1.exit11.i ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.lcssa.i, i64 noundef %.lcssa.i)
  unreachable

buchar_dynarray_addr1.exit11.i:                   ; preds = %__bucle.src.12.copy_shifted.exit
  %126 = load ptr, ptr %121, align 8, !tbaa !42
  %127 = load i64, ptr %126, align 4, !tbaa !49
  %128 = add i64 %127, 1
  store i64 %128, ptr %126, align 4, !tbaa !49
  %129 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 40
  %131 = load i64, ptr %130, align 8, !tbaa !44
  %132 = add i64 %131, 1
  store i64 %132, ptr %0, align 8
  call void @buchar_dynarray_resize_nd(ptr nonnull %129, ptr nonnull %0, ptr null)
  %133 = load ptr, ptr @__bucle.src.1.r, align 8, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 40
  %135 = load i64, ptr %134, align 8, !tbaa !44
  %136 = icmp sgt i64 %135, 1
  br i1 %136, label %buchar_dynarray_addr1.exit, label %125

buchar_dynarray_addr1.exit:                       ; preds = %buchar_dynarray_addr1.exit11.i
  %137 = load ptr, ptr %133, align 8, !tbaa !42
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 24
  %139 = load i64, ptr %138, align 8, !tbaa !44
  %140 = getelementptr inbounds i8, ptr %137, i64 %139
  %141 = load i64, ptr %140, align 4, !tbaa !49
  %142 = add i64 %141, 1
  store i64 %142, ptr %140, align 4, !tbaa !49
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %143 = load i64, ptr %137, align 4, !tbaa !49
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %143) #26
  %putchar.i = tail call i32 @putchar(i32 10)
  %145 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !42, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 40
  %147 = load i64, ptr %146, align 8, !tbaa !44
  %148 = icmp sgt i64 %147, 1
  br i1 %148, label %buchar_dynarray_addr1.exit1, label %149

149:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %147)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %150 = load ptr, ptr %145, align 8, !tbaa !42
  %151 = getelementptr inbounds nuw i8, ptr %145, i64 24
  %152 = load i64, ptr %151, align 8, !tbaa !44
  %153 = getelementptr inbounds i8, ptr %150, i64 %152
  %154 = load i64, ptr %153, align 4, !tbaa !49
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %154) #26
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %156 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !42, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 40
  %158 = load i64, ptr %157, align 8, !tbaa !44
  %159 = icmp sgt i64 %158, 2
  br i1 %159, label %buchar_dynarray_addr1.exit3, label %160

160:                                              ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %158)
  unreachable

buchar_dynarray_addr1.exit3:                      ; preds = %buchar_dynarray_addr1.exit1
  %161 = load ptr, ptr %156, align 8, !tbaa !42
  %162 = getelementptr inbounds nuw i8, ptr %156, i64 24
  %163 = load i64, ptr %162, align 8, !tbaa !44
  %164 = shl i64 %163, 1
  %165 = getelementptr inbounds i8, ptr %161, i64 %164
  %166 = load i64, ptr %165, align 4, !tbaa !49
  %167 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %166) #26
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %168 = load ptr, ptr @__bucle.src.1.r, align 8, !tbaa !42, !nonnull !46, !dereferenceable !47, !align !48, !noundef !46
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 40
  %170 = load i64, ptr %169, align 8, !tbaa !44
  %171 = icmp sgt i64 %170, 4
  br i1 %171, label %buchar_dynarray_addr1.exit5, label %172

172:                                              ; preds = %buchar_dynarray_addr1.exit3
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 4, i64 noundef %170)
  unreachable

buchar_dynarray_addr1.exit5:                      ; preds = %buchar_dynarray_addr1.exit3
  %173 = load ptr, ptr %168, align 8, !tbaa !42
  %174 = getelementptr inbounds nuw i8, ptr %168, i64 24
  %175 = load i64, ptr %174, align 8, !tbaa !44
  %176 = shl i64 %175, 2
  %177 = getelementptr inbounds i8, ptr %173, i64 %176
  %178 = load i64, ptr %177, align 4, !tbaa !49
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
  tail call void @bucle_pool_free(ptr %hdr.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i8)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #26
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
  br i1 %42, label %43, label %14, !llvm.loop !63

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !67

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
  tail call void %3(i64 2, ptr %slot.i) #26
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #27
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !68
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
  %9 = load i64, ptr %8, align 8, !tbaa !49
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
  br i1 %23, label %5, label %.preheader15, !llvm.loop !71

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !49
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !72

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
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #27
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !68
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !49
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !49
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !44
  store <2 x i64> %102, ptr %104, align 8, !tbaa !44
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !74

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !75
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
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !44
  ret i64 %5
}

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

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #17

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_resize_nd(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #7 {
  %4 = alloca [8 x i64], align 16
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !44
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %.preheader72, label %.loopexit60

.preheader72:                                     ; preds = %3, %22
  %8 = phi i64 [ %24, %22 ], [ 1, %3 ]
  %9 = phi i64 [ %25, %22 ], [ 0, %3 ]
  %10 = phi i32 [ %23, %22 ], [ 0, %3 ]
  %11 = getelementptr inbounds nuw i64, ptr %1, i64 %9
  %12 = load i64, ptr %11, align 8, !tbaa !49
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
  br i1 %26, label %27, label %.preheader72, !llvm.loop !76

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
  br i1 %35, label %308, label %36, !llvm.loop !77

36:                                               ; preds = %31, %33
  %37 = phi i64 [ 1, %31 ], [ %34, %33 ]
  %38 = getelementptr inbounds nuw i64, ptr %32, i64 %37
  %39 = load i64, ptr %38, align 8, !tbaa !44
  %40 = getelementptr inbounds nuw i64, ptr %1, i64 %37
  %41 = load i64, ptr %40, align 8, !tbaa !49
  %42 = icmp eq i64 %39, %41
  br i1 %42, label %33, label %43

43:                                               ; preds = %36
  %44 = add nsw i64 %6, -1
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %46 = load i64, ptr %45, align 8, !tbaa !44
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %48 = load ptr, ptr %47, align 8, !tbaa !42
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
  %57 = load i64, ptr %56, align 8, !tbaa !44
  %58 = mul i64 %57, %55
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %60 = load i64, ptr %59, align 8, !tbaa !44
  %61 = mul i64 %58, %60
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %63 = load i64, ptr %62, align 8, !tbaa !44
  %64 = mul i64 %61, %63
  %65 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %66 = load i64, ptr %65, align 8, !tbaa !44
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds nuw i8, ptr %56, i64 32
  %69 = load i64, ptr %68, align 8, !tbaa !44
  %70 = mul i64 %67, %69
  %71 = getelementptr inbounds nuw i8, ptr %56, i64 40
  %72 = load i64, ptr %71, align 8, !tbaa !44
  %73 = mul i64 %70, %72
  %74 = getelementptr inbounds nuw i8, ptr %56, i64 48
  %75 = load i64, ptr %74, align 8, !tbaa !44
  %76 = mul i64 %73, %75
  %77 = getelementptr inbounds nuw i8, ptr %56, i64 56
  %78 = load i64, ptr %77, align 8, !tbaa !44
  %79 = mul i64 %76, %78
  %80 = add nuw nsw i64 %54, 8
  %81 = icmp eq i64 %80, %52
  br i1 %81, label %82, label %53, !llvm.loop !78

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
  %93 = load i64, ptr %92, align 8, !tbaa !44
  %94 = mul i64 %93, %90
  %95 = add nuw nsw i64 %89, 1
  %96 = add nuw nsw i64 %91, 1
  %97 = icmp eq i64 %96, %49
  br i1 %97, label %.loopexit71, label %88, !llvm.loop !79

.loopexit71:                                      ; preds = %88, %82
  %98 = phi i64 [ %79, %82 ], [ %94, %88 ]
  %99 = load ptr, ptr %0, align 8, !tbaa !42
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
  %106 = tail call ptr @bucle_pool_malloc(i64 noundef %105) #28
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
  br label %178

113:                                              ; preds = %178
  %114 = and i64 %44, 1
  %115 = icmp eq i64 %114, 0
  br i1 %115, label %129, label %116

116:                                              ; preds = %113, %109
  %117 = phi ptr [ %4, %109 ], [ %111, %113 ]
  %118 = phi i64 [ 1, %109 ], [ %197, %113 ]
  %119 = phi i64 [ 1, %109 ], [ %198, %113 ]
  %120 = phi i64 [ 0, %109 ], [ %112, %113 ]
  %121 = getelementptr inbounds nuw i64, ptr %32, i64 %120
  %122 = load i64, ptr %121, align 8, !tbaa !44
  %123 = getelementptr inbounds nuw i64, ptr %1, i64 %120
  %124 = load i64, ptr %123, align 8, !tbaa !49
  %125 = tail call i64 @llvm.smin.i64(i64 %122, i64 %124)
  %126 = getelementptr inbounds nuw i64, ptr %117, i64 %120
  store i64 %125, ptr %126, align 8, !tbaa !49
  %127 = mul i64 %125, %118
  %128 = mul i64 %124, %119
  br label %129

129:                                              ; preds = %116, %113
  %130 = phi ptr [ %117, %116 ], [ %111, %113 ]
  %131 = phi i64 [ %128, %116 ], [ %198, %113 ]
  %132 = phi i64 [ %127, %116 ], [ %197, %113 ]
  %133 = getelementptr inbounds nuw i64, ptr %32, i64 %44
  %134 = load i64, ptr %133, align 8, !tbaa !44
  %135 = getelementptr inbounds nuw i64, ptr %1, i64 %44
  %136 = load i64, ptr %135, align 8, !tbaa !49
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
  %149 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %148, i64 %147)
  %150 = extractvalue { i64, i1 } %149, 1
  br i1 %150, label %167, label %151

151:                                              ; preds = %146
  %152 = mul i64 %148, %147
  %153 = icmp ult i64 %152, 257
  br i1 %153, label %154, label %158

154:                                              ; preds = %151
  %155 = tail call ptr @bucle_pool_malloc(i64 noundef %152)
  %156 = icmp eq ptr %155, null
  br i1 %156, label %167, label %157

157:                                              ; preds = %154
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %155, i8 0, i64 range(i64 0, 257) %152, i1 false)
  br label %bucle_pool_calloc.exit

158:                                              ; preds = %151
  %159 = icmp ugt i64 %152, -17
  br i1 %159, label %167, label %160

160:                                              ; preds = %158
  %161 = add nuw i64 %152, 16
  %162 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %161) #27
  %163 = icmp eq ptr %162, null
  br i1 %163, label %167, label %164

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr %162, i64 8
  store i64 5498700876338124098, ptr %165, align 8, !tbaa !68
  %166 = getelementptr inbounds nuw i8, ptr %162, i64 16
  br label %bucle_pool_calloc.exit

167:                                              ; preds = %146, %158, %154, %160
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

bucle_pool_calloc.exit:                           ; preds = %164, %157
  %168 = phi ptr [ %166, %164 ], [ %155, %157 ]
  %169 = icmp sgt i64 %137, 0
  %170 = select i1 %169, i64 %132, i64 0
  %171 = icmp sgt i64 %170, 0
  br i1 %171, label %172, label %.loopexit70

172:                                              ; preds = %bucle_pool_calloc.exit
  %173 = add nsw i64 %6, -2
  %174 = mul i64 %137, %46
  %175 = icmp eq ptr %48, null
  %176 = icmp slt i64 %137, 1
  %177 = select i1 %175, i1 true, i1 %176
  br label %.preheader69

178:                                              ; preds = %178, %.thread
  %179 = phi i64 [ 1, %.thread ], [ %197, %178 ]
  %180 = phi i64 [ 1, %.thread ], [ %198, %178 ]
  %181 = phi i64 [ 0, %.thread ], [ %199, %178 ]
  %182 = getelementptr inbounds nuw i64, ptr %32, i64 %181
  %183 = load i64, ptr %182, align 8, !tbaa !44
  %184 = getelementptr inbounds nuw i64, ptr %1, i64 %181
  %185 = load i64, ptr %184, align 8, !tbaa !49
  %186 = tail call i64 @llvm.smin.i64(i64 %183, i64 %185)
  %187 = getelementptr inbounds nuw i64, ptr %111, i64 %181
  store i64 %186, ptr %187, align 8, !tbaa !49
  %188 = mul i64 %186, %179
  %189 = mul i64 %185, %180
  %190 = or disjoint i64 %181, 1
  %191 = getelementptr inbounds nuw i64, ptr %32, i64 %190
  %192 = load i64, ptr %191, align 8, !tbaa !44
  %193 = getelementptr inbounds nuw i64, ptr %1, i64 %190
  %194 = load i64, ptr %193, align 8, !tbaa !49
  %195 = tail call i64 @llvm.smin.i64(i64 %192, i64 %194)
  %196 = getelementptr inbounds nuw i64, ptr %111, i64 %190
  store i64 %195, ptr %196, align 8, !tbaa !49
  %197 = mul i64 %188, %195
  %198 = mul i64 %189, %194
  %199 = add nuw i64 %181, 2
  %200 = icmp eq i64 %199, %112
  br i1 %200, label %113, label %178, !llvm.loop !80

.loopexit70:                                      ; preds = %.loopexit68, %bucle_pool_calloc.exit
  %201 = icmp ne ptr %48, null
  %202 = icmp sgt i64 %98, 0
  %or.cond = select i1 %201, i1 %202, i1 false
  br i1 %or.cond, label %body.i, label %buchar_arc_elems_release_n.exit

.preheader69:                                     ; preds = %.loopexit68, %172
  %203 = phi i64 [ 0, %172 ], [ %237, %.loopexit68 ]
  br label %209

204:                                              ; preds = %209
  %205 = mul i64 %223, %46
  %206 = mul i64 %221, %46
  %207 = getelementptr inbounds i8, ptr %168, i64 %205
  %208 = getelementptr inbounds i8, ptr %99, i64 %206
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %207, ptr align 1 %208, i64 %174, i1 false)
  br i1 %177, label %.loopexit68, label %.preheader67

209:                                              ; preds = %.preheader69, %209
  %210 = phi i64 [ %230, %209 ], [ %173, %.preheader69 ]
  %211 = phi i64 [ %229, %209 ], [ %136, %.preheader69 ]
  %212 = phi i64 [ %226, %209 ], [ %134, %.preheader69 ]
  %213 = phi i64 [ %223, %209 ], [ 0, %.preheader69 ]
  %214 = phi i64 [ %221, %209 ], [ 0, %.preheader69 ]
  %215 = phi i64 [ %219, %209 ], [ %203, %.preheader69 ]
  %216 = getelementptr inbounds nuw i64, ptr %130, i64 %210
  %217 = load i64, ptr %216, align 8, !tbaa !49
  %218 = srem i64 %215, %217
  %219 = sdiv i64 %215, %217
  %220 = mul i64 %218, %212
  %221 = add i64 %220, %214
  %222 = mul i64 %218, %211
  %223 = add i64 %222, %213
  %224 = getelementptr inbounds nuw i64, ptr %32, i64 %210
  %225 = load i64, ptr %224, align 8, !tbaa !44
  %226 = mul i64 %225, %212
  %227 = getelementptr inbounds nuw i64, ptr %1, i64 %210
  %228 = load i64, ptr %227, align 8, !tbaa !49
  %229 = mul i64 %228, %211
  %230 = add nsw i64 %210, -1
  %231 = icmp eq i64 %210, 0
  br i1 %231, label %204, label %209, !llvm.loop !81

.preheader67:                                     ; preds = %204, %.preheader67
  %232 = phi i64 [ %235, %.preheader67 ], [ 0, %204 ]
  %233 = mul i64 %232, %46
  %234 = getelementptr inbounds i8, ptr %207, i64 %233
  tail call void %48(i64 1, ptr nonnull %234) #26
  %235 = add nuw nsw i64 %232, 1
  %236 = icmp eq i64 %235, %137
  br i1 %236, label %.loopexit68, label %.preheader67, !llvm.loop !82

.loopexit68:                                      ; preds = %.preheader67, %204
  %237 = add nuw nsw i64 %203, 1
  %238 = icmp eq i64 %237, %170
  br i1 %238, label %.loopexit70, label %.preheader69, !llvm.loop !83

body.i:                                           ; preds = %.loopexit70, %body.i
  %j1.i = phi i64 [ %240, %body.i ], [ 0, %.loopexit70 ]
  %239 = mul i64 %j1.i, %46
  %slot.i = getelementptr i8, ptr %99, i64 %239
  tail call void %48(i64 2, ptr %slot.i) #26
  %240 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %240, %98
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %.loopexit70
  %241 = load ptr, ptr %0, align 8, !tbaa !42
  %242 = load i64, ptr %5, align 8, !tbaa !44
  %243 = shl i64 %242, 3
  %244 = getelementptr i8, ptr %0, i64 %243
  %245 = getelementptr i8, ptr %244, i64 71
  %246 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %245, i64 -32)
  %247 = icmp eq ptr %241, %246
  br i1 %247, label %249, label %248

248:                                              ; preds = %buchar_arc_elems_release_n.exit
  tail call void @bucle_pool_free(ptr noundef %241)
  br label %249

249:                                              ; preds = %248, %buchar_arc_elems_release_n.exit
  store ptr %168, ptr %0, align 8, !tbaa !42
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %29, ptr %250, align 8, !tbaa !44
  %251 = icmp samesign ult i64 %6, 4
  br i1 %251, label %.preheader238, label %252

252:                                              ; preds = %249
  %253 = and i64 %6, 9223372036854775804
  br label %254

254:                                              ; preds = %254, %252
  %255 = phi i64 [ 0, %252 ], [ %262, %254 ]
  %256 = getelementptr inbounds nuw i64, ptr %1, i64 %255
  %257 = getelementptr inbounds nuw i8, ptr %256, i64 16
  %258 = load <2 x i64>, ptr %256, align 8, !tbaa !49
  %259 = load <2 x i64>, ptr %257, align 8, !tbaa !49
  %260 = getelementptr inbounds nuw i64, ptr %32, i64 %255
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 16
  store <2 x i64> %258, ptr %260, align 8, !tbaa !44
  store <2 x i64> %259, ptr %261, align 8, !tbaa !44
  %262 = add nuw i64 %255, 4
  %263 = icmp eq i64 %262, %253
  br i1 %263, label %264, label %254, !llvm.loop !84

264:                                              ; preds = %254
  %265 = icmp eq i64 %6, %253
  br i1 %265, label %.loopexit66, label %.preheader238

.preheader238:                                    ; preds = %249, %264
  %.ph239 = phi i64 [ %253, %264 ], [ 0, %249 ]
  br label %274

.loopexit66:                                      ; preds = %274, %264
  %266 = icmp ne ptr %2, null
  %267 = icmp sgt i64 %136, 0
  %268 = select i1 %266, i1 %267, i1 false
  %269 = icmp sgt i64 %131, 0
  %270 = select i1 %268, i1 %269, i1 false
  br i1 %270, label %271, label %.loopexit65

271:                                              ; preds = %.loopexit66
  %272 = mul i64 %136, %46
  %273 = add nsw i64 %6, -2
  br label %.preheader63

274:                                              ; preds = %.preheader238, %274
  %275 = phi i64 [ %279, %274 ], [ %.ph239, %.preheader238 ]
  %276 = getelementptr inbounds nuw i64, ptr %1, i64 %275
  %277 = load i64, ptr %276, align 8, !tbaa !49
  %278 = getelementptr inbounds nuw i64, ptr %32, i64 %275
  store i64 %277, ptr %278, align 8, !tbaa !44
  %279 = add nuw nsw i64 %275, 1
  %280 = icmp eq i64 %279, %6
  br i1 %280, label %.loopexit66, label %274, !llvm.loop !85

.preheader63:                                     ; preds = %.loopexit62, %271
  %281 = phi i64 [ 0, %271 ], [ %298, %.loopexit62 ]
  %282 = mul i64 %272, %281
  %283 = getelementptr inbounds i8, ptr %168, i64 %282
  br label %284

284:                                              ; preds = %.preheader63, %294
  %285 = phi i64 [ %295, %294 ], [ %273, %.preheader63 ]
  %286 = phi i64 [ %290, %294 ], [ %281, %.preheader63 ]
  %287 = getelementptr inbounds nuw i64, ptr %1, i64 %285
  %288 = load i64, ptr %287, align 8, !tbaa !49
  %289 = srem i64 %286, %288
  %290 = sdiv i64 %286, %288
  %291 = getelementptr inbounds nuw i64, ptr %130, i64 %285
  %292 = load i64, ptr %291, align 8, !tbaa !49
  %293 = icmp slt i64 %289, %292
  br i1 %293, label %294, label %.loopexit64

294:                                              ; preds = %284
  %295 = add nsw i64 %285, -1
  %296 = icmp sgt i64 %285, 0
  br i1 %296, label %284, label %.loopexit64, !llvm.loop !86

.loopexit64:                                      ; preds = %294, %284
  %.ph = phi i64 [ %137, %294 ], [ 0, %284 ]
  %297 = icmp slt i64 %.ph, %136
  br i1 %297, label %.preheader61, label %.loopexit62

.loopexit62:                                      ; preds = %.preheader61, %.loopexit64
  %298 = add nuw nsw i64 %281, 1
  %299 = icmp eq i64 %298, %131
  br i1 %299, label %.loopexit65, label %.preheader63, !llvm.loop !87

.preheader61:                                     ; preds = %.loopexit64, %.preheader61
  %300 = phi i64 [ %303, %.preheader61 ], [ %.ph, %.loopexit64 ]
  %301 = mul i64 %300, %46
  %302 = getelementptr inbounds i8, ptr %283, i64 %301
  tail call void %2(ptr noundef nonnull %302) #26
  %303 = add i64 %300, 1
  %304 = icmp eq i64 %303, %136
  br i1 %304, label %.loopexit62, label %.preheader61, !llvm.loop !88

.loopexit65:                                      ; preds = %.loopexit62, %.loopexit66
  %305 = icmp eq ptr %130, %4
  br i1 %305, label %307, label %306

306:                                              ; preds = %.loopexit65
  call void @bucle_pool_free(ptr noundef nonnull %130)
  br label %307

307:                                              ; preds = %.loopexit65, %306
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #26
  br label %buchar_arc_elems_release_n.exit56

308:                                              ; preds = %33
  %309 = and i64 %6, 7
  %310 = icmp samesign ult i64 %6, 8
  br i1 %310, label %.thread58, label %311

311:                                              ; preds = %308
  %312 = and i64 %6, 9223372036854775800
  br label %313

313:                                              ; preds = %313, %311
  %314 = phi i64 [ 0, %311 ], [ %340, %313 ]
  %315 = phi i64 [ 1, %311 ], [ %339, %313 ]
  %316 = getelementptr inbounds nuw i64, ptr %32, i64 %314
  %317 = load i64, ptr %316, align 8, !tbaa !44
  %318 = mul i64 %317, %315
  %319 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %320 = load i64, ptr %319, align 8, !tbaa !44
  %321 = mul i64 %318, %320
  %322 = getelementptr inbounds nuw i8, ptr %316, i64 16
  %323 = load i64, ptr %322, align 8, !tbaa !44
  %324 = mul i64 %321, %323
  %325 = getelementptr inbounds nuw i8, ptr %316, i64 24
  %326 = load i64, ptr %325, align 8, !tbaa !44
  %327 = mul i64 %324, %326
  %328 = getelementptr inbounds nuw i8, ptr %316, i64 32
  %329 = load i64, ptr %328, align 8, !tbaa !44
  %330 = mul i64 %327, %329
  %331 = getelementptr inbounds nuw i8, ptr %316, i64 40
  %332 = load i64, ptr %331, align 8, !tbaa !44
  %333 = mul i64 %330, %332
  %334 = getelementptr inbounds nuw i8, ptr %316, i64 48
  %335 = load i64, ptr %334, align 8, !tbaa !44
  %336 = mul i64 %333, %335
  %337 = getelementptr inbounds nuw i8, ptr %316, i64 56
  %338 = load i64, ptr %337, align 8, !tbaa !44
  %339 = mul i64 %336, %338
  %340 = add nuw nsw i64 %314, 8
  %341 = icmp eq i64 %340, %312
  br i1 %341, label %342, label %313, !llvm.loop !89

342:                                              ; preds = %313
  %343 = icmp eq i64 %309, 0
  br i1 %343, label %.loopexit60, label %.thread58

.thread58:                                        ; preds = %27, %342, %308
  %344 = phi i64 [ %309, %308 ], [ %309, %342 ], [ 1, %27 ]
  %345 = phi i64 [ 0, %308 ], [ %312, %342 ], [ 0, %27 ]
  %346 = phi i64 [ 1, %308 ], [ %339, %342 ], [ 1, %27 ]
  %347 = icmp ne i64 %344, 0
  tail call void @llvm.assume(i1 %347)
  %348 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %349

349:                                              ; preds = %349, %.thread58
  %350 = phi i64 [ %345, %.thread58 ], [ %356, %349 ]
  %351 = phi i64 [ %346, %.thread58 ], [ %355, %349 ]
  %352 = phi i64 [ 0, %.thread58 ], [ %357, %349 ]
  %353 = getelementptr inbounds nuw i64, ptr %348, i64 %350
  %354 = load i64, ptr %353, align 8, !tbaa !44
  %355 = mul i64 %354, %351
  %356 = add nuw nsw i64 %350, 1
  %357 = add nuw nsw i64 %352, 1
  %358 = icmp eq i64 %357, %344
  br i1 %358, label %.loopexit60, label %349, !llvm.loop !90

.loopexit60:                                      ; preds = %349, %342, %3
  %359 = phi i64 [ %29, %342 ], [ 1, %3 ], [ %29, %349 ]
  %360 = phi i64 [ %339, %342 ], [ 1, %3 ], [ %355, %349 ]
  %361 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %362 = load i64, ptr %361, align 8, !tbaa !44
  %363 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %364 = load i64, ptr %363, align 8, !tbaa !44
  %365 = icmp sgt i64 %359, %364
  %366 = load ptr, ptr %0, align 8, !tbaa !42
  br i1 %365, label %367, label %410

367:                                              ; preds = %.loopexit60
  %368 = sdiv i64 %364, 2
  %369 = add i64 %368, %364
  %370 = tail call i64 @llvm.smax.i64(i64 %369, i64 %359)
  %371 = shl i64 %6, 3
  %372 = getelementptr i8, ptr %0, i64 %371
  %373 = getelementptr i8, ptr %372, i64 71
  %374 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %373, i64 -32)
  %375 = icmp eq ptr %366, %374
  %376 = icmp slt i64 %370, 0
  br i1 %375, label %377, label %394

377:                                              ; preds = %367
  br i1 %376, label %378, label %379

378:                                              ; preds = %377
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %370) #26
  unreachable

379:                                              ; preds = %377
  %380 = icmp eq i64 %362, 0
  br i1 %380, label %385, label %381

381:                                              ; preds = %379
  %382 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %362, i64 %370)
  %383 = extractvalue { i64, i1 } %382, 1
  br i1 %383, label %384, label %385

384:                                              ; preds = %381
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %370) #26
  unreachable

385:                                              ; preds = %381, %379
  %386 = mul i64 %370, %362
  %387 = tail call i64 @llvm.umax.i64(i64 %386, i64 1)
  %388 = tail call ptr @bucle_pool_malloc(i64 noundef %387) #28
  %389 = icmp eq ptr %388, null
  br i1 %389, label %390, label %391

390:                                              ; preds = %385
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

391:                                              ; preds = %385
  %392 = load ptr, ptr %0, align 8, !tbaa !42
  %393 = mul i64 %362, %360
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %388, ptr align 1 %392, i64 %393, i1 false)
  br label %408

394:                                              ; preds = %367
  br i1 %376, label %395, label %396

395:                                              ; preds = %394
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %370) #26
  unreachable

396:                                              ; preds = %394
  %397 = icmp eq i64 %362, 0
  br i1 %397, label %402, label %398

398:                                              ; preds = %396
  %399 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %362, i64 %370)
  %400 = extractvalue { i64, i1 } %399, 1
  br i1 %400, label %401, label %402

401:                                              ; preds = %398
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.46, i64 noundef %370) #26
  unreachable

402:                                              ; preds = %398, %396
  %403 = mul i64 %370, %362
  %404 = tail call i64 @llvm.umax.i64(i64 %403, i64 1)
  %405 = tail call ptr @bucle_pool_realloc(ptr noundef %366, i64 noundef %404) #29
  %406 = icmp eq ptr %405, null
  br i1 %406, label %407, label %408

407:                                              ; preds = %402
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.46) #26
  unreachable

408:                                              ; preds = %402, %391
  %409 = phi ptr [ %388, %391 ], [ %405, %402 ]
  store ptr %409, ptr %0, align 8, !tbaa !42
  store i64 %370, ptr %363, align 8, !tbaa !44
  br label %410

410:                                              ; preds = %408, %.loopexit60
  %411 = phi ptr [ %409, %408 ], [ %366, %.loopexit60 ]
  %412 = icmp slt i64 %359, %360
  %413 = tail call i64 @llvm.smin.i64(i64 %359, i64 %360)
  %414 = mul i64 %413, %362
  %415 = getelementptr inbounds i8, ptr %411, i64 %414
  %416 = icmp sgt i64 %359, %360
  br i1 %416, label %417, label %420

417:                                              ; preds = %410
  %418 = sub i64 %359, %360
  %419 = mul i64 %418, %362
  tail call void @llvm.memset.p0.i64(ptr align 1 %415, i8 0, i64 %419, i1 false)
  br label %420

420:                                              ; preds = %417, %410
  %421 = load i64, ptr %5, align 8, !tbaa !44
  %422 = icmp sgt i64 %421, 0
  br i1 %422, label %423, label %.loopexit

423:                                              ; preds = %420
  %424 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %425 = icmp samesign ult i64 %421, 4
  br i1 %425, label %.preheader235, label %426

426:                                              ; preds = %423
  %427 = and i64 %421, 9223372036854775804
  br label %428

428:                                              ; preds = %428, %426
  %429 = phi i64 [ 0, %426 ], [ %436, %428 ]
  %430 = getelementptr inbounds nuw i64, ptr %1, i64 %429
  %431 = getelementptr inbounds nuw i8, ptr %430, i64 16
  %432 = load <2 x i64>, ptr %430, align 8, !tbaa !49
  %433 = load <2 x i64>, ptr %431, align 8, !tbaa !49
  %434 = getelementptr inbounds nuw i64, ptr %424, i64 %429
  %435 = getelementptr inbounds nuw i8, ptr %434, i64 16
  store <2 x i64> %432, ptr %434, align 8, !tbaa !44
  store <2 x i64> %433, ptr %435, align 8, !tbaa !44
  %436 = add nuw nsw i64 %429, 4
  %437 = icmp eq i64 %436, %427
  br i1 %437, label %438, label %428, !llvm.loop !91

438:                                              ; preds = %428
  %439 = icmp eq i64 %421, %427
  br i1 %439, label %.loopexit, label %.preheader235

.preheader235:                                    ; preds = %423, %438
  %.ph236 = phi i64 [ %427, %438 ], [ 0, %423 ]
  br label %440

.loopexit:                                        ; preds = %440, %438, %420
  br i1 %412, label %447, label %454

440:                                              ; preds = %.preheader235, %440
  %441 = phi i64 [ %445, %440 ], [ %.ph236, %.preheader235 ]
  %442 = getelementptr inbounds nuw i64, ptr %1, i64 %441
  %443 = load i64, ptr %442, align 8, !tbaa !49
  %444 = getelementptr inbounds nuw i64, ptr %424, i64 %441
  store i64 %443, ptr %444, align 8, !tbaa !44
  %445 = add nuw nsw i64 %441, 1
  %446 = icmp eq i64 %445, %421
  br i1 %446, label %.loopexit, label %440, !llvm.loop !92

447:                                              ; preds = %.loopexit
  %448 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %449 = load ptr, ptr %448, align 8, !tbaa !42
  %450 = sub i64 %360, %359
  %.not.i48 = icmp ne ptr %449, null
  %451 = icmp sgt i64 %450, 0
  %or.cond.i49 = and i1 %451, %.not.i48
  br i1 %or.cond.i49, label %body.i51, label %buchar_arc_elems_release_n.exit56

body.i51:                                         ; preds = %447, %body.i51
  %j1.i52 = phi i64 [ %453, %body.i51 ], [ 0, %447 ]
  %452 = mul i64 %j1.i52, %362
  %slot.i53 = getelementptr i8, ptr %415, i64 %452
  tail call void %449(i64 2, ptr %slot.i53) #26
  %453 = add nuw nsw i64 %j1.i52, 1
  %exitcond.not.i54 = icmp eq i64 %453, %450
  br i1 %exitcond.not.i54, label %buchar_arc_elems_release_n.exit56, label %body.i51

454:                                              ; preds = %.loopexit
  %455 = icmp eq ptr %2, null
  br i1 %455, label %buchar_arc_elems_release_n.exit56, label %456

456:                                              ; preds = %454
  %457 = sub i64 %359, %360
  %458 = icmp sgt i64 %457, 0
  br i1 %458, label %.preheader, label %buchar_arc_elems_release_n.exit56

.preheader:                                       ; preds = %456, %.preheader
  %459 = phi i64 [ %462, %.preheader ], [ 0, %456 ]
  %460 = mul i64 %459, %362
  %461 = getelementptr inbounds i8, ptr %415, i64 %460
  tail call void %2(ptr noundef %461) #26
  %462 = add nuw nsw i64 %459, 1
  %463 = icmp eq i64 %462, %457
  br i1 %463, label %buchar_arc_elems_release_n.exit56, label %.preheader, !llvm.loop !93

buchar_arc_elems_release_n.exit56:                ; preds = %.preheader, %body.i51, %447, %456, %454, %307
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #17

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #18

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.2.42) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.3.43) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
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
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.82) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.165)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.2.154) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.3.85) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.166)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #20 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !94
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !95
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !99
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !100
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !94
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !101
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !102
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !102
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !103
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !94
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !101
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !94
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !102
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !94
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
  store ptr %55, ptr %56, align 8, !tbaa !99
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !104
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !103
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !95
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !100
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !105
  store ptr %58, ptr %9, align 8, !tbaa !94
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !104
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !95
  store ptr %27, ptr %9, align 8, !tbaa !94
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !100
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !106
  store ptr %75, ptr %74, align 8, !tbaa !95
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !100
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !105
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !105
  store ptr %82, ptr %83, align 8, !tbaa !108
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
  store ptr null, ptr %91, align 8, !tbaa !108
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !68
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !68
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !109

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.152) #31
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !108
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !95
  store ptr %15, ptr %9, align 8, !tbaa !106
  store ptr %9, ptr %14, align 8, !tbaa !95
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !105
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !105
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !103
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !94
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !95
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !100
  store i32 0, ptr %16, align 8, !tbaa !105
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !104
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !101
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !102
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !102
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !94
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !101
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !104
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !94
  store ptr %53, ptr %10, align 8, !tbaa !102
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !94
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !94
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !101
  store ptr %58, ptr %10, align 8, !tbaa !102
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !101
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !94
  store i32 1, ptr %31, align 8, !tbaa !104
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef nonnull @.str.2.154) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.156, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.167)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #23 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #27
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !68
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !68
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !109

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.153) #31
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !108
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #29
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !103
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
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
attributes #26 = { nounwind }
attributes #27 = { allocsize(0,1) }
attributes #28 = { allocsize(0) }
attributes #29 = { allocsize(1) }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { cold noreturn }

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
!46 = !{}
!47 = !{i64 48}
!48 = !{i64 8}
!49 = !{!50, !50, i64 0}
!50 = !{!"long long", !31, i64 0}
!51 = distinct !{!51, !52, !53}
!52 = !{!"llvm.loop.isvectorized", i32 1}
!53 = !{!"llvm.loop.unroll.runtime.disable"}
!54 = !{!"branch_weights", i32 4, i32 12}
!55 = distinct !{!55, !52, !53}
!56 = distinct !{!56, !57}
!57 = !{!"llvm.loop.unroll.disable"}
!58 = distinct !{!58, !52}
!59 = distinct !{!59, !57, !60, !61, !62}
!60 = !{!"llvm.loop.vectorize.enable", i1 false}
!61 = !{!"llvm.loop.licm_versioning.disable"}
!62 = !{!"llvm.loop.distribute.enable", i1 false}
!63 = distinct !{!63, !64, !65, !66, !53}
!64 = !{!"llvm.loop.mustprogress"}
!65 = !{!"llvm.loop.vectorize.width", i32 1}
!66 = !{!"llvm.loop.interleave.count", i32 1}
!67 = distinct !{!67, !57, !65, !66}
!68 = !{!69, !50, i64 8}
!69 = !{!"PoolHeader", !70, i64 0, !50, i64 8}
!70 = !{!"p1 _ZTS8PoolPage", !43, i64 0}
!71 = distinct !{!71, !64, !65, !66, !53}
!72 = distinct !{!72, !64, !73, !65, !66, !53}
!73 = !{!"llvm.loop.peeled.count", i32 1}
!74 = distinct !{!74, !64, !52, !53}
!75 = !{!31, !31, i64 0}
!76 = distinct !{!76, !64, !65, !66, !53}
!77 = distinct !{!77, !64, !65, !66, !53}
!78 = distinct !{!78, !64, !65, !66, !53}
!79 = distinct !{!79, !57, !65, !66}
!80 = distinct !{!80, !64, !65, !66, !53}
!81 = distinct !{!81, !64, !65, !66, !53}
!82 = distinct !{!82, !64, !65, !66, !53}
!83 = distinct !{!83, !64, !65, !66, !53}
!84 = distinct !{!84, !64, !52, !53}
!85 = distinct !{!85, !64, !53, !52}
!86 = distinct !{!86, !64, !65, !66, !53}
!87 = distinct !{!87, !64, !65, !66, !53}
!88 = distinct !{!88, !64, !65, !66, !53}
!89 = distinct !{!89, !64, !65, !66, !53}
!90 = distinct !{!90, !57, !65, !66}
!91 = distinct !{!91, !64, !52, !53}
!92 = distinct !{!92, !64, !53, !52}
!93 = distinct !{!93, !64, !65, !66, !53}
!94 = !{!70, !70, i64 0}
!95 = !{!96, !97, i64 16}
!96 = !{!"PoolPage", !70, i64 0, !70, i64 8, !97, i64 16, !98, i64 24, !98, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!97 = !{!"p1 _ZTS8PoolFree", !43, i64 0}
!98 = !{!"p1 omnipotent char", !43, i64 0}
!99 = !{!96, !98, i64 32}
!100 = !{!96, !98, i64 24}
!101 = !{!96, !70, i64 8}
!102 = !{!96, !70, i64 0}
!103 = !{!96, !30, i64 44}
!104 = !{!96, !30, i64 48}
!105 = !{!96, !30, i64 40}
!106 = !{!107, !97, i64 0}
!107 = !{!"PoolFree", !97, i64 0}
!108 = !{!69, !70, i64 0}
!109 = !{!"branch_weights", !"expected", i32 2000, i32 1}
