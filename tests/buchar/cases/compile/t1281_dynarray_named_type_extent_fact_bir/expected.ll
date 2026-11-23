; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.42 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.43 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.76 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.79 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.82 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.146 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.147 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.148 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.150 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.159 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.160 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.161 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.a, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.s, align 8
  store ptr null, ptr @__bucle.src.1.t, align 8
  store i64 3, ptr %2, align 8
  %3 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %4 = load ptr, ptr %3, align 8, !tbaa !42
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8, !tbaa !42
  %7 = load i64, ptr %5, align 8, !tbaa !44
  %8 = getelementptr inbounds i8, ptr %6, i64 %7
  store i64 2, ptr %8, align 4
  %9 = load ptr, ptr %3, align 8, !tbaa !42
  %10 = load i64, ptr %5, align 8, !tbaa !44
  %11 = shl i64 %10, 1
  %12 = getelementptr inbounds i8, ptr %9, i64 %11
  store i64 3, ptr %12, align 4
  store ptr %3, ptr @__bucle.src.1.a, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %hdr.i.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %13 = add i64 %rc.i.i, 1
  store i64 %13, ptr %hdr.i.i, align 8
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %15 = load i64, ptr %14, align 8, !tbaa !44
  store i64 %15, ptr %1, align 8
  %16 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %17 = load ptr, ptr %16, align 8, !tbaa !42
  %18 = load ptr, ptr %3, align 8, !tbaa !42
  %19 = icmp sgt i64 %15, 0
  br i1 %19, label %iter.check, label %for.exit3.i

iter.check:                                       ; preds = %entry
  %20 = ptrtoint ptr %18 to i64
  %21 = ptrtoint ptr %17 to i64
  %min.iters.check = icmp ult i64 %15, 4
  %22 = sub i64 %21, %20
  %diff.check = icmp ult i64 %22, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body1.i.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check69 = icmp ult i64 %15, 16
  br i1 %min.iters.check69, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %15, 12
  %n.vec = and i64 %15, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %23 = shl i64 %index, 3
  %24 = getelementptr inbounds i8, ptr %18, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 32
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 96
  %wide.load = load <4 x i64>, ptr %24, align 4, !tbaa !46
  %wide.load70 = load <4 x i64>, ptr %25, align 4, !tbaa !46
  %wide.load71 = load <4 x i64>, ptr %26, align 4, !tbaa !46
  %wide.load72 = load <4 x i64>, ptr %27, align 4, !tbaa !46
  %28 = shl <4 x i64> %wide.load, splat (i64 1)
  %29 = shl <4 x i64> %wide.load70, splat (i64 1)
  %30 = shl <4 x i64> %wide.load71, splat (i64 1)
  %31 = shl <4 x i64> %wide.load72, splat (i64 1)
  %32 = getelementptr inbounds i8, ptr %17, i64 %23
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 64
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 96
  store <4 x i64> %28, ptr %32, align 4, !tbaa !46
  store <4 x i64> %29, ptr %33, align 4, !tbaa !46
  store <4 x i64> %30, ptr %34, align 4, !tbaa !46
  store <4 x i64> %31, ptr %35, align 4, !tbaa !46
  %index.next = add nuw i64 %index, 16
  %36 = icmp eq i64 %index.next, %n.vec
  br i1 %36, label %middle.block, label %vector.body, !llvm.loop !48

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %15, %n.vec
  br i1 %cmp.n, label %for.exit3.i, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body1.i.preheader, label %vec.epilog.ph, !prof !51

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec74 = and i64 %15, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index75 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next77, %vec.epilog.vector.body ]
  %37 = shl i64 %index75, 3
  %38 = getelementptr inbounds i8, ptr %18, i64 %37
  %wide.load76 = load <4 x i64>, ptr %38, align 4, !tbaa !46
  %39 = shl <4 x i64> %wide.load76, splat (i64 1)
  %40 = getelementptr inbounds i8, ptr %17, i64 %37
  store <4 x i64> %39, ptr %40, align 4, !tbaa !46
  %index.next77 = add nuw i64 %index75, 4
  %41 = icmp eq i64 %index.next77, %n.vec74
  br i1 %41, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !52

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n78 = icmp eq i64 %15, %n.vec74
  br i1 %cmp.n78, label %for.exit3.i, label %for.body1.i.preheader

for.body1.i.preheader:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.018.i.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec74, %vec.epilog.middle.block ]
  %42 = sub nsw i64 %15, %.018.i.ph
  %xtraiter = and i64 %42, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol

for.body1.i.prol:                                 ; preds = %for.body1.i.preheader, %for.body1.i.prol
  %.018.i.prol = phi i64 [ %48, %for.body1.i.prol ], [ %.018.i.ph, %for.body1.i.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body1.i.prol ], [ 0, %for.body1.i.preheader ]
  %43 = shl i64 %.018.i.prol, 3
  %44 = getelementptr inbounds i8, ptr %18, i64 %43
  %45 = load i64, ptr %44, align 4, !tbaa !46
  %46 = shl i64 %45, 1
  %47 = getelementptr inbounds i8, ptr %17, i64 %43
  store i64 %46, ptr %47, align 4, !tbaa !46
  %48 = add nuw nsw i64 %.018.i.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol, !llvm.loop !53

for.body1.i.prol.loopexit:                        ; preds = %for.body1.i.prol, %for.body1.i.preheader
  %.018.i.unr = phi i64 [ %.018.i.ph, %for.body1.i.preheader ], [ %48, %for.body1.i.prol ]
  %49 = sub nsw i64 %.018.i.ph, %15
  %50 = icmp ugt i64 %49, -8
  br i1 %50, label %for.exit3.i, label %for.body1.i

for.body1.i:                                      ; preds = %for.body1.i.prol.loopexit, %for.body1.i
  %.018.i = phi i64 [ %98, %for.body1.i ], [ %.018.i.unr, %for.body1.i.prol.loopexit ]
  %51 = shl i64 %.018.i, 3
  %52 = getelementptr inbounds i8, ptr %18, i64 %51
  %53 = load i64, ptr %52, align 4, !tbaa !46
  %54 = shl i64 %53, 1
  %55 = getelementptr inbounds i8, ptr %17, i64 %51
  store i64 %54, ptr %55, align 4, !tbaa !46
  %56 = shl i64 %.018.i, 3
  %57 = add i64 %56, 8
  %58 = getelementptr inbounds i8, ptr %18, i64 %57
  %59 = load i64, ptr %58, align 4, !tbaa !46
  %60 = shl i64 %59, 1
  %61 = getelementptr inbounds i8, ptr %17, i64 %57
  store i64 %60, ptr %61, align 4, !tbaa !46
  %62 = shl i64 %.018.i, 3
  %63 = add i64 %62, 16
  %64 = getelementptr inbounds i8, ptr %18, i64 %63
  %65 = load i64, ptr %64, align 4, !tbaa !46
  %66 = shl i64 %65, 1
  %67 = getelementptr inbounds i8, ptr %17, i64 %63
  store i64 %66, ptr %67, align 4, !tbaa !46
  %68 = shl i64 %.018.i, 3
  %69 = add i64 %68, 24
  %70 = getelementptr inbounds i8, ptr %18, i64 %69
  %71 = load i64, ptr %70, align 4, !tbaa !46
  %72 = shl i64 %71, 1
  %73 = getelementptr inbounds i8, ptr %17, i64 %69
  store i64 %72, ptr %73, align 4, !tbaa !46
  %74 = shl i64 %.018.i, 3
  %75 = add i64 %74, 32
  %76 = getelementptr inbounds i8, ptr %18, i64 %75
  %77 = load i64, ptr %76, align 4, !tbaa !46
  %78 = shl i64 %77, 1
  %79 = getelementptr inbounds i8, ptr %17, i64 %75
  store i64 %78, ptr %79, align 4, !tbaa !46
  %80 = shl i64 %.018.i, 3
  %81 = add i64 %80, 40
  %82 = getelementptr inbounds i8, ptr %18, i64 %81
  %83 = load i64, ptr %82, align 4, !tbaa !46
  %84 = shl i64 %83, 1
  %85 = getelementptr inbounds i8, ptr %17, i64 %81
  store i64 %84, ptr %85, align 4, !tbaa !46
  %86 = shl i64 %.018.i, 3
  %87 = add i64 %86, 48
  %88 = getelementptr inbounds i8, ptr %18, i64 %87
  %89 = load i64, ptr %88, align 4, !tbaa !46
  %90 = shl i64 %89, 1
  %91 = getelementptr inbounds i8, ptr %17, i64 %87
  store i64 %90, ptr %91, align 4, !tbaa !46
  %92 = shl i64 %.018.i, 3
  %93 = add i64 %92, 56
  %94 = getelementptr inbounds i8, ptr %18, i64 %93
  %95 = load i64, ptr %94, align 4, !tbaa !46
  %96 = shl i64 %95, 1
  %97 = getelementptr inbounds i8, ptr %17, i64 %93
  store i64 %96, ptr %97, align 4, !tbaa !46
  %98 = add nuw nsw i64 %.018.i, 8
  %exitcond.not.i.7 = icmp eq i64 %98, %15
  br i1 %exitcond.not.i.7, label %for.exit3.i, label %for.body1.i, !llvm.loop !55

for.exit3.i:                                      ; preds = %for.body1.i.prol.loopexit, %for.body1.i, %middle.block, %vec.epilog.middle.block, %entry
  %rc.i17.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i17.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %99 = icmp eq i64 %rc1.i.i, 0
  br i1 %99, label %do_free.i.i, label %__bucle.src.11.scale_plain.exit

do_free.i.i:                                      ; preds = %for.exit3.i
  %tidp.i.i = getelementptr i8, ptr %3, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 8
  %100 = add i32 %tid.i.i, -1
  %101 = icmp ult i32 %100, 63
  br i1 %101, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %102 = icmp eq ptr %desc.i.i, null
  br i1 %102, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %103 = icmp eq ptr %dtor.i.i, null
  br i1 %103, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %3)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.11.scale_plain.exit

__bucle.src.11.scale_plain.exit:                  ; preds = %for.exit3.i, %skip_dtor.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  store ptr %16, ptr @__bucle.src.1.s, align 8
  %104 = load ptr, ptr @__bucle.src.1.a, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %hdr.i.i1 = getelementptr i8, ptr %104, i64 -16
  %rc.i.i2 = load i64, ptr %hdr.i.i1, align 4
  %105 = add i64 %rc.i.i2, 1
  store i64 %105, ptr %hdr.i.i1, align 4
  %106 = getelementptr inbounds nuw i8, ptr %104, i64 40
  %107 = load i64, ptr %106, align 8, !tbaa !44
  store i64 %107, ptr %0, align 8
  %108 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %109 = load ptr, ptr %108, align 8, !tbaa !42
  %110 = load ptr, ptr %104, align 8, !tbaa !42
  %111 = icmp sgt i64 %107, 0
  br i1 %111, label %iter.check83, label %for.exit7.i

iter.check83:                                     ; preds = %__bucle.src.11.scale_plain.exit
  %112 = ptrtoint ptr %110 to i64
  %113 = ptrtoint ptr %109 to i64
  %min.iters.check81 = icmp ult i64 %107, 4
  %114 = sub i64 %113, %112
  %diff.check80 = icmp ult i64 %114, 128
  %or.cond112 = select i1 %min.iters.check81, i1 true, i1 %diff.check80
  br i1 %or.cond112, label %for.body5.i.preheader, label %vector.main.loop.iter.check85

vector.main.loop.iter.check85:                    ; preds = %iter.check83
  %min.iters.check84 = icmp ult i64 %107, 16
  br i1 %min.iters.check84, label %vec.epilog.ph102, label %vector.ph86

vector.ph86:                                      ; preds = %vector.main.loop.iter.check85
  %n.mod.vf87 = and i64 %107, 12
  %n.vec88 = and i64 %107, 9223372036854775792
  br label %vector.body89

vector.body89:                                    ; preds = %vector.body89, %vector.ph86
  %index90 = phi i64 [ 0, %vector.ph86 ], [ %index.next95, %vector.body89 ]
  %115 = shl i64 %index90, 3
  %116 = getelementptr inbounds i8, ptr %110, i64 %115
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 32
  %118 = getelementptr inbounds nuw i8, ptr %116, i64 64
  %119 = getelementptr inbounds nuw i8, ptr %116, i64 96
  %wide.load91 = load <4 x i64>, ptr %116, align 4, !tbaa !46
  %wide.load92 = load <4 x i64>, ptr %117, align 4, !tbaa !46
  %wide.load93 = load <4 x i64>, ptr %118, align 4, !tbaa !46
  %wide.load94 = load <4 x i64>, ptr %119, align 4, !tbaa !46
  %120 = shl <4 x i64> %wide.load91, splat (i64 1)
  %121 = shl <4 x i64> %wide.load92, splat (i64 1)
  %122 = shl <4 x i64> %wide.load93, splat (i64 1)
  %123 = shl <4 x i64> %wide.load94, splat (i64 1)
  %124 = getelementptr inbounds i8, ptr %109, i64 %115
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 32
  %126 = getelementptr inbounds nuw i8, ptr %124, i64 64
  %127 = getelementptr inbounds nuw i8, ptr %124, i64 96
  store <4 x i64> %120, ptr %124, align 4, !tbaa !46
  store <4 x i64> %121, ptr %125, align 4, !tbaa !46
  store <4 x i64> %122, ptr %126, align 4, !tbaa !46
  store <4 x i64> %123, ptr %127, align 4, !tbaa !46
  %index.next95 = add nuw i64 %index90, 16
  %128 = icmp eq i64 %index.next95, %n.vec88
  br i1 %128, label %middle.block96, label %vector.body89, !llvm.loop !56

middle.block96:                                   ; preds = %vector.body89
  %cmp.n97 = icmp eq i64 %107, %n.vec88
  br i1 %cmp.n97, label %for.exit7.i, label %vec.epilog.iter.check100

vec.epilog.iter.check100:                         ; preds = %middle.block96
  %min.epilog.iters.check101 = icmp eq i64 %n.mod.vf87, 0
  br i1 %min.epilog.iters.check101, label %for.body5.i.preheader, label %vec.epilog.ph102, !prof !51

vec.epilog.ph102:                                 ; preds = %vector.main.loop.iter.check85, %vec.epilog.iter.check100
  %vec.epilog.resume.val98 = phi i64 [ %n.vec88, %vec.epilog.iter.check100 ], [ 0, %vector.main.loop.iter.check85 ]
  %n.vec104 = and i64 %107, 9223372036854775804
  br label %vec.epilog.vector.body105

vec.epilog.vector.body105:                        ; preds = %vec.epilog.vector.body105, %vec.epilog.ph102
  %index106 = phi i64 [ %vec.epilog.resume.val98, %vec.epilog.ph102 ], [ %index.next108, %vec.epilog.vector.body105 ]
  %129 = shl i64 %index106, 3
  %130 = getelementptr inbounds i8, ptr %110, i64 %129
  %wide.load107 = load <4 x i64>, ptr %130, align 4, !tbaa !46
  %131 = shl <4 x i64> %wide.load107, splat (i64 1)
  %132 = getelementptr inbounds i8, ptr %109, i64 %129
  store <4 x i64> %131, ptr %132, align 4, !tbaa !46
  %index.next108 = add nuw i64 %index106, 4
  %133 = icmp eq i64 %index.next108, %n.vec104
  br i1 %133, label %vec.epilog.middle.block109, label %vec.epilog.vector.body105, !llvm.loop !57

vec.epilog.middle.block109:                       ; preds = %vec.epilog.vector.body105
  %cmp.n110 = icmp eq i64 %107, %n.vec104
  br i1 %cmp.n110, label %for.exit7.i, label %for.body5.i.preheader

for.body5.i.preheader:                            ; preds = %iter.check83, %vec.epilog.iter.check100, %vec.epilog.middle.block109
  %.022.i.ph = phi i64 [ 0, %iter.check83 ], [ %n.vec88, %vec.epilog.iter.check100 ], [ %n.vec104, %vec.epilog.middle.block109 ]
  %134 = sub nsw i64 %107, %.022.i.ph
  %xtraiter113 = and i64 %134, 7
  %lcmp.mod114.not = icmp eq i64 %xtraiter113, 0
  br i1 %lcmp.mod114.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol

for.body5.i.prol:                                 ; preds = %for.body5.i.preheader, %for.body5.i.prol
  %.022.i.prol = phi i64 [ %140, %for.body5.i.prol ], [ %.022.i.ph, %for.body5.i.preheader ]
  %prol.iter115 = phi i64 [ %prol.iter115.next, %for.body5.i.prol ], [ 0, %for.body5.i.preheader ]
  %135 = shl i64 %.022.i.prol, 3
  %136 = getelementptr inbounds i8, ptr %110, i64 %135
  %137 = load i64, ptr %136, align 4, !tbaa !46
  %138 = shl i64 %137, 1
  %139 = getelementptr inbounds i8, ptr %109, i64 %135
  store i64 %138, ptr %139, align 4, !tbaa !46
  %140 = add nuw nsw i64 %.022.i.prol, 1
  %prol.iter115.next = add i64 %prol.iter115, 1
  %prol.iter115.cmp.not = icmp eq i64 %prol.iter115.next, %xtraiter113
  br i1 %prol.iter115.cmp.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol, !llvm.loop !58

for.body5.i.prol.loopexit:                        ; preds = %for.body5.i.prol, %for.body5.i.preheader
  %.022.i.unr = phi i64 [ %.022.i.ph, %for.body5.i.preheader ], [ %140, %for.body5.i.prol ]
  %141 = sub nsw i64 %.022.i.ph, %107
  %142 = icmp ugt i64 %141, -8
  br i1 %142, label %for.exit7.i, label %for.body5.i

for.body5.i:                                      ; preds = %for.body5.i.prol.loopexit, %for.body5.i
  %.022.i = phi i64 [ %190, %for.body5.i ], [ %.022.i.unr, %for.body5.i.prol.loopexit ]
  %143 = shl i64 %.022.i, 3
  %144 = getelementptr inbounds i8, ptr %110, i64 %143
  %145 = load i64, ptr %144, align 4, !tbaa !46
  %146 = shl i64 %145, 1
  %147 = getelementptr inbounds i8, ptr %109, i64 %143
  store i64 %146, ptr %147, align 4, !tbaa !46
  %148 = shl i64 %.022.i, 3
  %149 = add i64 %148, 8
  %150 = getelementptr inbounds i8, ptr %110, i64 %149
  %151 = load i64, ptr %150, align 4, !tbaa !46
  %152 = shl i64 %151, 1
  %153 = getelementptr inbounds i8, ptr %109, i64 %149
  store i64 %152, ptr %153, align 4, !tbaa !46
  %154 = shl i64 %.022.i, 3
  %155 = add i64 %154, 16
  %156 = getelementptr inbounds i8, ptr %110, i64 %155
  %157 = load i64, ptr %156, align 4, !tbaa !46
  %158 = shl i64 %157, 1
  %159 = getelementptr inbounds i8, ptr %109, i64 %155
  store i64 %158, ptr %159, align 4, !tbaa !46
  %160 = shl i64 %.022.i, 3
  %161 = add i64 %160, 24
  %162 = getelementptr inbounds i8, ptr %110, i64 %161
  %163 = load i64, ptr %162, align 4, !tbaa !46
  %164 = shl i64 %163, 1
  %165 = getelementptr inbounds i8, ptr %109, i64 %161
  store i64 %164, ptr %165, align 4, !tbaa !46
  %166 = shl i64 %.022.i, 3
  %167 = add i64 %166, 32
  %168 = getelementptr inbounds i8, ptr %110, i64 %167
  %169 = load i64, ptr %168, align 4, !tbaa !46
  %170 = shl i64 %169, 1
  %171 = getelementptr inbounds i8, ptr %109, i64 %167
  store i64 %170, ptr %171, align 4, !tbaa !46
  %172 = shl i64 %.022.i, 3
  %173 = add i64 %172, 40
  %174 = getelementptr inbounds i8, ptr %110, i64 %173
  %175 = load i64, ptr %174, align 4, !tbaa !46
  %176 = shl i64 %175, 1
  %177 = getelementptr inbounds i8, ptr %109, i64 %173
  store i64 %176, ptr %177, align 4, !tbaa !46
  %178 = shl i64 %.022.i, 3
  %179 = add i64 %178, 48
  %180 = getelementptr inbounds i8, ptr %110, i64 %179
  %181 = load i64, ptr %180, align 4, !tbaa !46
  %182 = shl i64 %181, 1
  %183 = getelementptr inbounds i8, ptr %109, i64 %179
  store i64 %182, ptr %183, align 4, !tbaa !46
  %184 = shl i64 %.022.i, 3
  %185 = add i64 %184, 56
  %186 = getelementptr inbounds i8, ptr %110, i64 %185
  %187 = load i64, ptr %186, align 4, !tbaa !46
  %188 = shl i64 %187, 1
  %189 = getelementptr inbounds i8, ptr %109, i64 %185
  store i64 %188, ptr %189, align 4, !tbaa !46
  %190 = add nuw nsw i64 %.022.i, 8
  %exitcond.not.i16.7 = icmp eq i64 %190, %107
  br i1 %exitcond.not.i16.7, label %for.exit7.i, label %for.body5.i, !llvm.loop !59

for.exit7.i:                                      ; preds = %for.body5.i.prol.loopexit, %for.body5.i, %middle.block96, %vec.epilog.middle.block109, %__bucle.src.11.scale_plain.exit
  %rc.i21.i = load i64, ptr %hdr.i.i1, align 4
  %rc1.i.i3 = add i64 %rc.i21.i, -1
  store i64 %rc1.i.i3, ptr %hdr.i.i1, align 4
  %191 = icmp eq i64 %rc1.i.i3, 0
  br i1 %191, label %do_free.i.i4, label %__bucle.src.5.scale.exit

do_free.i.i4:                                     ; preds = %for.exit7.i
  %tidp.i.i5 = getelementptr i8, ptr %104, i64 -8
  %tid.i.i6 = load i32, ptr %tidp.i.i5, align 4
  %192 = add i32 %tid.i.i6, -1
  %193 = icmp ult i32 %192, 63
  br i1 %193, label %lookup_desc.i.i8, label %skip_dtor.i.i7

lookup_desc.i.i8:                                 ; preds = %do_free.i.i4
  %idx.i.i9 = zext nneg i32 %tid.i.i6 to i64
  %slot.i.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i9
  %desc.i.i11 = load ptr, ptr %slot.i.i10, align 8
  %194 = icmp eq ptr %desc.i.i11, null
  br i1 %194, label %skip_dtor.i.i7, label %read_dtor.i.i12

read_dtor.i.i12:                                  ; preds = %lookup_desc.i.i8
  %dtorp.i.i13 = getelementptr inbounds nuw i8, ptr %desc.i.i11, i64 16
  %dtor.i.i14 = load ptr, ptr %dtorp.i.i13, align 8
  %195 = icmp eq ptr %dtor.i.i14, null
  br i1 %195, label %skip_dtor.i.i7, label %call_dtor.i.i15

call_dtor.i.i15:                                  ; preds = %read_dtor.i.i12
  tail call void %dtor.i.i14(ptr nonnull align 8 dereferenceable(48) %104)
  br label %skip_dtor.i.i7

skip_dtor.i.i7:                                   ; preds = %call_dtor.i.i15, %read_dtor.i.i12, %lookup_desc.i.i8, %do_free.i.i4
  tail call void @bucle_pool_free(ptr %hdr.i.i1)
  br label %__bucle.src.5.scale.exit

__bucle.src.5.scale.exit:                         ; preds = %for.exit7.i, %skip_dtor.i.i7
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  store ptr %108, ptr @__bucle.src.1.t, align 8
  %196 = load ptr, ptr @__bucle.src.1.s, align 8, !tbaa !42, !nonnull !60, !dereferenceable !61, !align !62, !noundef !60
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 40
  %198 = load i64, ptr %197, align 8, !tbaa !44
  %199 = icmp sgt i64 %198, 0
  br i1 %199, label %buchar_dynarray_addr1.exit, label %200

200:                                              ; preds = %__bucle.src.5.scale.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %198)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.5.scale.exit
  %201 = load ptr, ptr %196, align 8, !tbaa !42
  %202 = load i64, ptr %201, align 4, !tbaa !46
  %.not = icmp eq i64 %198, 1
  br i1 %.not, label %203, label %buchar_dynarray_addr1.exit17

203:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit17:                     ; preds = %buchar_dynarray_addr1.exit
  %204 = icmp samesign ugt i64 %198, 2
  br i1 %204, label %buchar_dynarray_addr1.exit18, label %205

205:                                              ; preds = %buchar_dynarray_addr1.exit17
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit18:                     ; preds = %buchar_dynarray_addr1.exit17
  %206 = getelementptr inbounds nuw i8, ptr %196, i64 24
  %207 = load i64, ptr %206, align 8, !tbaa !44
  %208 = getelementptr inbounds i8, ptr %201, i64 %207
  %209 = load i64, ptr %208, align 4, !tbaa !46
  %210 = shl i64 %207, 1
  %211 = getelementptr inbounds i8, ptr %201, i64 %210
  %212 = load i64, ptr %211, align 4, !tbaa !46
  %213 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %202) #26
  %putchar.i = tail call i32 @putchar(i32 32)
  %214 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %209) #26
  %putchar.i19 = tail call i32 @putchar(i32 32)
  %215 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %212) #26
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %216 = load ptr, ptr @__bucle.src.1.t, align 8, !tbaa !42, !nonnull !60, !dereferenceable !61, !align !62, !noundef !60
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 40
  %218 = load i64, ptr %217, align 8, !tbaa !44
  %219 = icmp sgt i64 %218, 0
  br i1 %219, label %buchar_dynarray_addr1.exit21, label %220

220:                                              ; preds = %buchar_dynarray_addr1.exit18
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %218)
  unreachable

buchar_dynarray_addr1.exit21:                     ; preds = %buchar_dynarray_addr1.exit18
  %221 = load ptr, ptr %216, align 8, !tbaa !42
  %222 = load i64, ptr %221, align 4, !tbaa !46
  %.not61 = icmp eq i64 %218, 1
  br i1 %.not61, label %223, label %buchar_dynarray_addr1.exit22

223:                                              ; preds = %buchar_dynarray_addr1.exit21
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit22:                     ; preds = %buchar_dynarray_addr1.exit21
  %224 = icmp samesign ugt i64 %218, 2
  br i1 %224, label %buchar_dynarray_addr1.exit23, label %225

225:                                              ; preds = %buchar_dynarray_addr1.exit22
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit23:                     ; preds = %buchar_dynarray_addr1.exit22
  %226 = getelementptr inbounds nuw i8, ptr %216, i64 24
  %227 = load i64, ptr %226, align 8, !tbaa !44
  %228 = getelementptr inbounds i8, ptr %221, i64 %227
  %229 = load i64, ptr %228, align 4, !tbaa !46
  %230 = shl i64 %227, 1
  %231 = getelementptr inbounds i8, ptr %221, i64 %230
  %232 = load i64, ptr %231, align 4, !tbaa !46
  %233 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %222) #26
  %putchar.i24 = tail call i32 @putchar(i32 32)
  %234 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %229) #26
  %putchar.i25 = tail call i32 @putchar(i32 32)
  %235 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %232) #26
  %putchar.i26 = tail call i32 @putchar(i32 10)
  %236 = load ptr, ptr @__bucle.src.1.a, align 8
  %237 = icmp eq ptr %236, null
  br i1 %237, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit23
  %hdr.i = getelementptr i8, ptr %236, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %238 = icmp eq i64 %rc1.i, 0
  br i1 %238, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %236, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %239 = add i32 %tid.i, -1
  %240 = icmp ult i32 %239, 63
  br i1 %240, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %241 = icmp eq ptr %desc.i, null
  br i1 %241, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %242 = icmp eq ptr %dtor.i, null
  br i1 %242, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %236)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit23, %do_release.i, %skip_dtor.i
  %243 = load ptr, ptr @__bucle.src.1.s, align 8
  %244 = icmp eq ptr %243, null
  br i1 %244, label %bucle_arc_release.exit43, label %do_release.i27

do_release.i27:                                   ; preds = %bucle_arc_release.exit
  %hdr.i28 = getelementptr i8, ptr %243, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %245 = icmp eq i64 %rc1.i30, 0
  br i1 %245, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %do_release.i27
  %tidp.i32 = getelementptr i8, ptr %243, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %246 = add i32 %tid.i33, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %248 = icmp eq ptr %desc.i38, null
  br i1 %248, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %249 = icmp eq ptr %dtor.i41, null
  br i1 %249, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %243)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @bucle_pool_free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_release.exit, %do_release.i27, %skip_dtor.i34
  %250 = load ptr, ptr @__bucle.src.1.t, align 8
  %251 = icmp eq ptr %250, null
  br i1 %251, label %bucle_arc_release.exit60, label %do_release.i44

do_release.i44:                                   ; preds = %bucle_arc_release.exit43
  %hdr.i45 = getelementptr i8, ptr %250, i64 -16
  %rc.i46 = load i64, ptr %hdr.i45, align 4
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i45, align 4
  %252 = icmp eq i64 %rc1.i47, 0
  br i1 %252, label %do_free.i48, label %bucle_arc_release.exit60

do_free.i48:                                      ; preds = %do_release.i44
  %tidp.i49 = getelementptr i8, ptr %250, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %253 = add i32 %tid.i50, -1
  %254 = icmp ult i32 %253, 63
  br i1 %254, label %lookup_desc.i52, label %skip_dtor.i51

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %255 = icmp eq ptr %desc.i55, null
  br i1 %255, label %skip_dtor.i51, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %256 = icmp eq ptr %dtor.i58, null
  br i1 %256, label %skip_dtor.i51, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %250)
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i59, %read_dtor.i56, %lookup_desc.i52, %do_free.i48
  tail call void @bucle_pool_free(ptr %hdr.i45)
  br label %bucle_arc_release.exit60

bucle_arc_release.exit60:                         ; preds = %bucle_arc_release.exit43, %do_release.i44, %skip_dtor.i51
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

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
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #9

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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #11 {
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !46
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !46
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
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !44
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.2.42) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.3.43) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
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
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !42
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !42
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ]
  ret ptr %6
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.76) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.159)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.2.148) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.3.79) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.160)
  tail call void @exit(i32 noundef 1) #28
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
  %10 = load ptr, ptr %9, align 8, !tbaa !76
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !77
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !81
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !82
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !76
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !83
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !84
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !84
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !85
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !76
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !83
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !76
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !84
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !76
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !81
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !86
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !85
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !77
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !82
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !87
  store ptr %58, ptr %9, align 8, !tbaa !76
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !86
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !77
  store ptr %27, ptr %9, align 8, !tbaa !76
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !82
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !88
  store ptr %75, ptr %74, align 8, !tbaa !77
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !82
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !87
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !87
  store ptr %82, ptr %83, align 8, !tbaa !90
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #29
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !90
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
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #20 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !68
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !91

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.146) #30
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !90
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !77
  store ptr %15, ptr %9, align 8, !tbaa !88
  store ptr %9, ptr %14, align 8, !tbaa !77
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !87
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !87
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !85
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !76
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !77
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !82
  store i32 0, ptr %16, align 8, !tbaa !87
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !86
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !83
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !84
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !84
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !76
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !83
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !86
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !76
  store ptr %53, ptr %10, align 8, !tbaa !84
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !76
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !76
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !83
  store ptr %58, ptr %10, align 8, !tbaa !84
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !83
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !76
  store i32 1, ptr %31, align 8, !tbaa !86
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef nonnull @.str.2.148) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.150, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.161)
  tail call void @exit(i32 noundef 1) #28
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
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !68
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !91

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.147) #30
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !90
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #31
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !85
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

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #25

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #25

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
attributes #25 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #26 = { nounwind }
attributes #27 = { allocsize(0,1) }
attributes #28 = { cold noreturn nounwind }
attributes #29 = { allocsize(0) }
attributes #30 = { cold noreturn }
attributes #31 = { allocsize(1) }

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
!48 = distinct !{!48, !49, !50}
!49 = !{!"llvm.loop.isvectorized", i32 1}
!50 = !{!"llvm.loop.unroll.runtime.disable"}
!51 = !{!"branch_weights", i32 4, i32 12}
!52 = distinct !{!52, !49, !50}
!53 = distinct !{!53, !54}
!54 = !{!"llvm.loop.unroll.disable"}
!55 = distinct !{!55, !49}
!56 = distinct !{!56, !49, !50}
!57 = distinct !{!57, !49, !50}
!58 = distinct !{!58, !54}
!59 = distinct !{!59, !49}
!60 = !{}
!61 = !{i64 48}
!62 = !{i64 8}
!63 = distinct !{!63, !64, !65, !66, !50}
!64 = !{!"llvm.loop.mustprogress"}
!65 = !{!"llvm.loop.vectorize.width", i32 1}
!66 = !{!"llvm.loop.interleave.count", i32 1}
!67 = distinct !{!67, !54, !65, !66}
!68 = !{!69, !47, i64 8}
!69 = !{!"PoolHeader", !70, i64 0, !47, i64 8}
!70 = !{!"p1 _ZTS8PoolPage", !43, i64 0}
!71 = distinct !{!71, !64, !65, !66, !50}
!72 = distinct !{!72, !64, !73, !65, !66, !50}
!73 = !{!"llvm.loop.peeled.count", i32 1}
!74 = distinct !{!74, !64, !49, !50}
!75 = !{!31, !31, i64 0}
!76 = !{!70, !70, i64 0}
!77 = !{!78, !79, i64 16}
!78 = !{!"PoolPage", !70, i64 0, !70, i64 8, !79, i64 16, !80, i64 24, !80, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!79 = !{!"p1 _ZTS8PoolFree", !43, i64 0}
!80 = !{!"p1 omnipotent char", !43, i64 0}
!81 = !{!78, !80, i64 32}
!82 = !{!78, !80, i64 24}
!83 = !{!78, !70, i64 8}
!84 = !{!78, !70, i64 0}
!85 = !{!78, !30, i64 44}
!86 = !{!78, !30, i64 48}
!87 = !{!78, !30, i64 40}
!88 = !{!89, !79, i64 0}
!89 = !{!"PoolFree", !79, i64 0}
!90 = !{!69, !70, i64 0}
!91 = !{!"branch_weights", !"expected", i32 2000, i32 1}
