; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.8.readings = local_unnamed_addr global ptr null
@__bucle.src.4.grid = local_unnamed_addr global ptr null
@__bucle.src.4.word = local_unnamed_addr global ptr null
@__bucle.src.5.names = local_unnamed_addr global ptr null
@.str.lit.171 = private unnamed_addr constant [3 x i8] c"ok\00", align 1
@.str.lit.178 = private unnamed_addr constant [6 x i8] c"seven\00", align 1
@.str.38 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.69, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.69 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.3.72 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.76, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.76 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.77 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@kBucharAssocTypeId = internal unnamed_addr global i32 0, align 4
@kBucharAssocDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.12.81, i64 112, ptr @buchar_assoc_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.12.81 = private unnamed_addr constant [6 x i8] c"assoc\00", align 1
@.str.13.82 = private unnamed_addr constant [13 x i8] c"assoc.states\00", align 1
@.str.14.83 = private unnamed_addr constant [13 x i8] c"assoc.hashes\00", align 1
@.str.15.84 = private unnamed_addr constant [11 x i8] c"assoc.keys\00", align 1
@.str.16.85 = private unnamed_addr constant [13 x i8] c"assoc.values\00", align 1
@.str.17.86 = private unnamed_addr constant [17 x i8] c"assoc.insert.key\00", align 1
@.str.18.87 = private unnamed_addr constant [19 x i8] c"assoc.insert.value\00", align 1
@.str.23.92 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.123 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.126 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.129 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.170 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.171 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.172 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.174 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.183 = private unnamed_addr constant [51 x i8] c"runtime error: assoc.insert key is already present\00", align 1
@str.184 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.185 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.186 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.8.readings, align 8
  store ptr null, ptr @__bucle.src.4.grid, align 8
  %0 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.4.word, align 8
  store ptr null, ptr @__bucle.src.5.names, align 8
  %1 = alloca i64, align 8
  %2 = alloca ptr, align 8
  %3 = tail call ptr @buchar_list_new(i64 8)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = add i64 %5, 1
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %8 = load i64, ptr %7, align 8, !tbaa !46
  %9 = icmp slt i64 %8, %6
  br i1 %9, label %10, label %buchar_list_append_slot.exit

10:                                               ; preds = %entry
  tail call fastcc void @list_grow(ptr noundef nonnull %3, i64 noundef %6) #31
  %.pre = load i64, ptr %7, align 8, !tbaa !46
  br label %buchar_list_append_slot.exit

buchar_list_append_slot.exit:                     ; preds = %entry, %10
  %11 = phi i64 [ %8, %entry ], [ %.pre, %10 ]
  store i64 %6, ptr %4, align 8, !tbaa !42
  %12 = load ptr, ptr %3, align 8, !tbaa !47
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !48
  %15 = mul i64 %14, %5
  %16 = getelementptr inbounds i8, ptr %12, i64 %15
  store double 1.500000e+00, ptr %16, align 8, !tbaa !49
  %17 = add i64 %5, 2
  %18 = icmp slt i64 %11, %17
  br i1 %18, label %19, label %buchar_list_append_slot.exit1

19:                                               ; preds = %buchar_list_append_slot.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %3, i64 noundef %17) #31
  %.pre166 = load ptr, ptr %3, align 8, !tbaa !47
  %.pre167 = load i64, ptr %13, align 8, !tbaa !48
  %.pre168 = load i64, ptr %7, align 8, !tbaa !46
  br label %buchar_list_append_slot.exit1

buchar_list_append_slot.exit1:                    ; preds = %buchar_list_append_slot.exit, %19
  %20 = phi i64 [ %11, %buchar_list_append_slot.exit ], [ %.pre168, %19 ]
  %21 = phi i64 [ %14, %buchar_list_append_slot.exit ], [ %.pre167, %19 ]
  %22 = phi ptr [ %12, %buchar_list_append_slot.exit ], [ %.pre166, %19 ]
  store i64 %17, ptr %4, align 8, !tbaa !42
  %23 = mul i64 %21, %6
  %24 = getelementptr inbounds i8, ptr %22, i64 %23
  store double 2.000000e+00, ptr %24, align 8, !tbaa !49
  %25 = add i64 %5, 3
  %26 = icmp slt i64 %20, %25
  br i1 %26, label %27, label %buchar_list_append_slot.exit2

27:                                               ; preds = %buchar_list_append_slot.exit1
  tail call fastcc void @list_grow(ptr noundef nonnull %3, i64 noundef %25) #31
  %.pre169 = load ptr, ptr %3, align 8, !tbaa !47
  %.pre170 = load i64, ptr %13, align 8, !tbaa !48
  br label %buchar_list_append_slot.exit2

buchar_list_append_slot.exit2:                    ; preds = %buchar_list_append_slot.exit1, %27
  %28 = phi i64 [ %21, %buchar_list_append_slot.exit1 ], [ %.pre170, %27 ]
  %29 = phi ptr [ %22, %buchar_list_append_slot.exit1 ], [ %.pre169, %27 ]
  store i64 %25, ptr %4, align 8, !tbaa !42
  %30 = mul i64 %28, %17
  %31 = getelementptr inbounds i8, ptr %29, i64 %30
  store double 4.250000e+00, ptr %31, align 8, !tbaa !49
  store ptr %3, ptr @__bucle.src.8.readings, align 8
  %hdr.i.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %32 = add i64 %rc.i.i, 1
  store i64 %32, ptr %hdr.i.i, align 8
  %33 = icmp sgt i64 %25, 0
  br i1 %33, label %buchar_list_addr.exit.lr.ph.i, label %do_release.i.i

buchar_list_addr.exit.lr.ph.i:                    ; preds = %buchar_list_append_slot.exit2
  %34 = load ptr, ptr %3, align 8, !tbaa !47
  %35 = add i64 %5, 2
  %xtraiter = and i64 %25, 7
  %36 = icmp ult i64 %35, 7
  br i1 %36, label %buchar_list_addr.exit.i.epil.preheader, label %buchar_list_addr.exit.lr.ph.i.new

buchar_list_addr.exit.lr.ph.i.new:                ; preds = %buchar_list_addr.exit.lr.ph.i
  %unroll_iter = and i64 %25, 9223372036854775800
  br label %buchar_list_addr.exit.i

buchar_list_addr.exit.i:                          ; preds = %buchar_list_addr.exit.i, %buchar_list_addr.exit.lr.ph.i.new
  %.09.i = phi double [ 0.000000e+00, %buchar_list_addr.exit.lr.ph.i.new ], [ %75, %buchar_list_addr.exit.i ]
  %.058.i = phi i64 [ 0, %buchar_list_addr.exit.lr.ph.i.new ], [ %76, %buchar_list_addr.exit.i ]
  %niter = phi i64 [ 0, %buchar_list_addr.exit.lr.ph.i.new ], [ %niter.next.7, %buchar_list_addr.exit.i ]
  %37 = mul i64 %.058.i, %28
  %38 = getelementptr inbounds i8, ptr %34, i64 %37
  %39 = load double, ptr %38, align 8
  %40 = fadd double %.09.i, %39
  %41 = or disjoint i64 %.058.i, 1
  %42 = mul i64 %41, %28
  %43 = getelementptr inbounds i8, ptr %34, i64 %42
  %44 = load double, ptr %43, align 8
  %45 = fadd double %40, %44
  %46 = or disjoint i64 %.058.i, 2
  %47 = mul i64 %46, %28
  %48 = getelementptr inbounds i8, ptr %34, i64 %47
  %49 = load double, ptr %48, align 8
  %50 = fadd double %45, %49
  %51 = or disjoint i64 %.058.i, 3
  %52 = mul i64 %51, %28
  %53 = getelementptr inbounds i8, ptr %34, i64 %52
  %54 = load double, ptr %53, align 8
  %55 = fadd double %50, %54
  %56 = or disjoint i64 %.058.i, 4
  %57 = mul i64 %56, %28
  %58 = getelementptr inbounds i8, ptr %34, i64 %57
  %59 = load double, ptr %58, align 8
  %60 = fadd double %55, %59
  %61 = or disjoint i64 %.058.i, 5
  %62 = mul i64 %61, %28
  %63 = getelementptr inbounds i8, ptr %34, i64 %62
  %64 = load double, ptr %63, align 8
  %65 = fadd double %60, %64
  %66 = or disjoint i64 %.058.i, 6
  %67 = mul i64 %66, %28
  %68 = getelementptr inbounds i8, ptr %34, i64 %67
  %69 = load double, ptr %68, align 8
  %70 = fadd double %65, %69
  %71 = or disjoint i64 %.058.i, 7
  %72 = mul i64 %71, %28
  %73 = getelementptr inbounds i8, ptr %34, i64 %72
  %74 = load double, ptr %73, align 8
  %75 = fadd double %70, %74
  %76 = add nuw nsw i64 %.058.i, 8
  %niter.next.7 = add i64 %niter, 8
  %niter.ncmp.7 = icmp eq i64 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %do_release.i.i.loopexit.unr-lcssa, label %buchar_list_addr.exit.i

do_release.i.i.loopexit.unr-lcssa:                ; preds = %buchar_list_addr.exit.i
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %do_release.i.i, label %buchar_list_addr.exit.i.epil.preheader

buchar_list_addr.exit.i.epil.preheader:           ; preds = %do_release.i.i.loopexit.unr-lcssa, %buchar_list_addr.exit.lr.ph.i
  %.09.i.epil.init = phi double [ 0.000000e+00, %buchar_list_addr.exit.lr.ph.i ], [ %75, %do_release.i.i.loopexit.unr-lcssa ]
  %.058.i.epil.init = phi i64 [ 0, %buchar_list_addr.exit.lr.ph.i ], [ %76, %do_release.i.i.loopexit.unr-lcssa ]
  %lcmp.mod220 = icmp ne i64 %xtraiter, 0
  tail call void @llvm.assume(i1 %lcmp.mod220)
  br label %buchar_list_addr.exit.i.epil

buchar_list_addr.exit.i.epil:                     ; preds = %buchar_list_addr.exit.i.epil, %buchar_list_addr.exit.i.epil.preheader
  %.09.i.epil = phi double [ %.09.i.epil.init, %buchar_list_addr.exit.i.epil.preheader ], [ %80, %buchar_list_addr.exit.i.epil ]
  %.058.i.epil = phi i64 [ %.058.i.epil.init, %buchar_list_addr.exit.i.epil.preheader ], [ %81, %buchar_list_addr.exit.i.epil ]
  %epil.iter = phi i64 [ 0, %buchar_list_addr.exit.i.epil.preheader ], [ %epil.iter.next, %buchar_list_addr.exit.i.epil ]
  %77 = mul i64 %.058.i.epil, %28
  %78 = getelementptr inbounds i8, ptr %34, i64 %77
  %79 = load double, ptr %78, align 8
  %80 = fadd double %.09.i.epil, %79
  %81 = add nuw nsw i64 %.058.i.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %do_release.i.i, label %buchar_list_addr.exit.i.epil, !llvm.loop !51

do_release.i.i:                                   ; preds = %do_release.i.i.loopexit.unr-lcssa, %buchar_list_addr.exit.i.epil, %buchar_list_append_slot.exit2
  %.0.lcssa.i = phi double [ 0.000000e+00, %buchar_list_append_slot.exit2 ], [ %75, %do_release.i.i.loopexit.unr-lcssa ], [ %80, %buchar_list_addr.exit.i.epil ]
  store i64 %rc.i.i, ptr %hdr.i.i, align 4
  %82 = icmp eq i64 %rc.i.i, 0
  br i1 %82, label %do_free.i.i, label %__bucle.src.5.total.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %3, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %83 = add i32 %tid.i.i, -1
  %84 = icmp ult i32 %83, 63
  br i1 %84, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %85 = icmp eq ptr %desc.i.i, null
  br i1 %85, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %86 = icmp eq ptr %dtor.i.i, null
  br i1 %86, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %3)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.5.total.exit

__bucle.src.5.total.exit:                         ; preds = %do_release.i.i, %skip_dtor.i.i
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %.0.lcssa.i) #32
  %putchar.i = tail call i32 @putchar(i32 10)
  %88 = load ptr, ptr @__bucle.src.8.readings, align 8
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %90 = load i64, ptr %89, align 8, !tbaa !42
  %hdr.i.i3 = getelementptr i8, ptr %88, i64 -16
  %rc.i.i4 = load i64, ptr %hdr.i.i3, align 8
  %91 = add i64 %rc.i.i4, 1
  store i64 %91, ptr %hdr.i.i3, align 8
  %92 = icmp sgt i64 %90, 0
  br i1 %92, label %foreach.element8.lr.ph.i, label %do_release.i.i5

foreach.element8.lr.ph.i:                         ; preds = %__bucle.src.5.total.exit
  %93 = getelementptr inbounds nuw i8, ptr %88, i64 24
  br label %foreach.element8.i

foreach.element8.i:                               ; preds = %buchar_list_addr.exit.i18, %foreach.element8.lr.ph.i
  %.06.i = phi i64 [ 0, %foreach.element8.lr.ph.i ], [ %103, %buchar_list_addr.exit.i18 ]
  %94 = load i64, ptr %89, align 8, !tbaa !42
  %95 = icmp slt i64 %.06.i, %94
  br i1 %95, label %buchar_list_addr.exit.i18, label %96

96:                                               ; preds = %foreach.element8.i
  tail call fastcc void @buchar_list_oob(i64 noundef %.06.i, i64 noundef %94)
  unreachable

buchar_list_addr.exit.i18:                        ; preds = %foreach.element8.i
  %97 = load ptr, ptr %88, align 8, !tbaa !47
  %98 = load i64, ptr %93, align 8, !tbaa !48
  %99 = mul i64 %98, %.06.i
  %100 = getelementptr inbounds i8, ptr %97, i64 %99
  %101 = load double, ptr %100, align 8
  %102 = fmul double %101, 2.000000e+00
  store double %102, ptr %100, align 8
  %103 = add nuw nsw i64 %.06.i, 1
  %exitcond.not.i19 = icmp eq i64 %103, %90
  br i1 %exitcond.not.i19, label %do_release.i.loopexit.i20, label %foreach.element8.i

do_release.i.loopexit.i20:                        ; preds = %buchar_list_addr.exit.i18
  %rc.i4.pre.i = load i64, ptr %hdr.i.i3, align 4
  %104 = add i64 %rc.i4.pre.i, -1
  br label %do_release.i.i5

do_release.i.i5:                                  ; preds = %do_release.i.loopexit.i20, %__bucle.src.5.total.exit
  %rc.i4.i = phi i64 [ %104, %do_release.i.loopexit.i20 ], [ %rc.i.i4, %__bucle.src.5.total.exit ]
  store i64 %rc.i4.i, ptr %hdr.i.i3, align 4
  %105 = icmp eq i64 %rc.i4.i, 0
  br i1 %105, label %do_free.i.i6, label %__bucle.src.9.scale_all.exit

do_free.i.i6:                                     ; preds = %do_release.i.i5
  %tidp.i.i7 = getelementptr i8, ptr %88, i64 -8
  %tid.i.i8 = load i32, ptr %tidp.i.i7, align 4
  %106 = add i32 %tid.i.i8, -1
  %107 = icmp ult i32 %106, 63
  br i1 %107, label %lookup_desc.i.i10, label %skip_dtor.i.i9

lookup_desc.i.i10:                                ; preds = %do_free.i.i6
  %idx.i.i11 = zext nneg i32 %tid.i.i8 to i64
  %slot.i.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i11
  %desc.i.i13 = load ptr, ptr %slot.i.i12, align 8
  %108 = icmp eq ptr %desc.i.i13, null
  br i1 %108, label %skip_dtor.i.i9, label %read_dtor.i.i14

read_dtor.i.i14:                                  ; preds = %lookup_desc.i.i10
  %dtorp.i.i15 = getelementptr inbounds nuw i8, ptr %desc.i.i13, i64 16
  %dtor.i.i16 = load ptr, ptr %dtorp.i.i15, align 8
  %109 = icmp eq ptr %dtor.i.i16, null
  br i1 %109, label %skip_dtor.i.i9, label %call_dtor.i.i17

call_dtor.i.i17:                                  ; preds = %read_dtor.i.i14
  tail call void %dtor.i.i16(ptr nonnull %88)
  br label %skip_dtor.i.i9

skip_dtor.i.i9:                                   ; preds = %call_dtor.i.i17, %read_dtor.i.i14, %lookup_desc.i.i10, %do_free.i.i6
  tail call void @bucle_pool_free(ptr %hdr.i.i3)
  br label %__bucle.src.9.scale_all.exit

__bucle.src.9.scale_all.exit:                     ; preds = %do_release.i.i5, %skip_dtor.i.i9
  %110 = load ptr, ptr @__bucle.src.8.readings, align 8
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 8
  %112 = load i64, ptr %111, align 8, !tbaa !42
  %113 = icmp sgt i64 %112, 0
  br i1 %113, label %buchar_list_addr.exit, label %114

114:                                              ; preds = %__bucle.src.9.scale_all.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %112)
  unreachable

buchar_list_addr.exit:                            ; preds = %__bucle.src.9.scale_all.exit
  %115 = load ptr, ptr %110, align 8, !tbaa !47
  %116 = load double, ptr %115, align 8
  %.not = icmp eq i64 %112, 1
  br i1 %.not, label %117, label %buchar_list_addr.exit21

117:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit21:                          ; preds = %buchar_list_addr.exit
  %118 = icmp samesign ugt i64 %112, 2
  br i1 %118, label %buchar_list_addr.exit22, label %119

119:                                              ; preds = %buchar_list_addr.exit21
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit22:                          ; preds = %buchar_list_addr.exit21
  %120 = getelementptr inbounds nuw i8, ptr %110, i64 24
  %121 = load i64, ptr %120, align 8, !tbaa !48
  %122 = getelementptr inbounds i8, ptr %115, i64 %121
  %123 = load double, ptr %122, align 8
  %124 = shl i64 %121, 1
  %125 = getelementptr inbounds i8, ptr %115, i64 %124
  %126 = load double, ptr %125, align 8
  %127 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %116) #32
  %putchar.i23 = tail call i32 @putchar(i32 32)
  %128 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %123) #32
  %putchar.i24 = tail call i32 @putchar(i32 32)
  %129 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %126) #32
  %putchar.i25 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %0, align 8
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 2, ptr %130, align 8
  %131 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 8, ptr nonnull %0)
  %132 = load ptr, ptr %131, align 8, !tbaa !53
  %133 = getelementptr inbounds nuw i8, ptr %131, i64 24
  store i64 1, ptr %132, align 4
  %134 = load ptr, ptr %131, align 8, !tbaa !53
  %135 = load i64, ptr %133, align 8, !tbaa !54
  %136 = getelementptr inbounds i8, ptr %134, i64 %135
  store i64 2, ptr %136, align 4
  %137 = load ptr, ptr %131, align 8, !tbaa !53
  %138 = load i64, ptr %133, align 8, !tbaa !54
  %139 = shl i64 %138, 1
  %140 = getelementptr inbounds i8, ptr %137, i64 %139
  store i64 3, ptr %140, align 4
  %141 = load ptr, ptr %131, align 8, !tbaa !53
  %142 = load i64, ptr %133, align 8, !tbaa !54
  %143 = mul i64 %142, 3
  %144 = getelementptr inbounds i8, ptr %141, i64 %143
  store i64 4, ptr %144, align 4
  store ptr %131, ptr @__bucle.src.4.grid, align 8
  %145 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %146 = load i64, ptr %145, align 8, !tbaa !54
  %147 = icmp sgt i64 %146, 0
  br i1 %147, label %149, label %buchar_dynarray_len.exit.thread.i

buchar_dynarray_len.exit.thread.i:                ; preds = %buchar_list_addr.exit22
  %hdr.i17.i = getelementptr i8, ptr %131, i64 -16
  %rc.i18.i = load i64, ptr %hdr.i17.i, align 8
  %148 = add i64 %rc.i18.i, 1
  store i64 %148, ptr %hdr.i17.i, align 8
  br label %foreach.element14.lr.ph.i

149:                                              ; preds = %buchar_list_addr.exit22
  %150 = getelementptr inbounds nuw i8, ptr %131, i64 40
  %151 = and i64 %146, 7
  %152 = icmp samesign ult i64 %146, 8
  br i1 %152, label %186, label %153

153:                                              ; preds = %149
  %154 = and i64 %146, 9223372036854775800
  br label %155

155:                                              ; preds = %155, %153
  %156 = phi i64 [ 0, %153 ], [ %182, %155 ]
  %157 = phi i64 [ 1, %153 ], [ %181, %155 ]
  %158 = getelementptr inbounds nuw i64, ptr %150, i64 %156
  %159 = load i64, ptr %158, align 8, !tbaa !54
  %160 = mul i64 %159, %157
  %161 = getelementptr inbounds nuw i8, ptr %158, i64 8
  %162 = load i64, ptr %161, align 8, !tbaa !54
  %163 = mul i64 %160, %162
  %164 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %165 = load i64, ptr %164, align 8, !tbaa !54
  %166 = mul i64 %163, %165
  %167 = getelementptr inbounds nuw i8, ptr %158, i64 24
  %168 = load i64, ptr %167, align 8, !tbaa !54
  %169 = mul i64 %166, %168
  %170 = getelementptr inbounds nuw i8, ptr %158, i64 32
  %171 = load i64, ptr %170, align 8, !tbaa !54
  %172 = mul i64 %169, %171
  %173 = getelementptr inbounds nuw i8, ptr %158, i64 40
  %174 = load i64, ptr %173, align 8, !tbaa !54
  %175 = mul i64 %172, %174
  %176 = getelementptr inbounds nuw i8, ptr %158, i64 48
  %177 = load i64, ptr %176, align 8, !tbaa !54
  %178 = mul i64 %175, %177
  %179 = getelementptr inbounds nuw i8, ptr %158, i64 56
  %180 = load i64, ptr %179, align 8, !tbaa !54
  %181 = mul i64 %178, %180
  %182 = add nuw nsw i64 %156, 8
  %183 = icmp eq i64 %182, %154
  br i1 %183, label %184, label %155, !llvm.loop !55

184:                                              ; preds = %155
  %185 = icmp eq i64 %151, 0
  br i1 %185, label %buchar_dynarray_len.exit.i, label %186

186:                                              ; preds = %184, %149
  %187 = phi i64 [ 0, %149 ], [ %154, %184 ]
  %188 = phi i64 [ 1, %149 ], [ %181, %184 ]
  %189 = icmp ne i64 %151, 0
  tail call void @llvm.assume(i1 %189)
  br label %190

190:                                              ; preds = %190, %186
  %191 = phi i64 [ %187, %186 ], [ %197, %190 ]
  %192 = phi i64 [ %188, %186 ], [ %196, %190 ]
  %193 = phi i64 [ 0, %186 ], [ %198, %190 ]
  %194 = getelementptr inbounds nuw i64, ptr %150, i64 %191
  %195 = load i64, ptr %194, align 8, !tbaa !54
  %196 = mul i64 %195, %192
  %197 = add nuw nsw i64 %191, 1
  %198 = add nuw nsw i64 %193, 1
  %199 = icmp eq i64 %198, %151
  br i1 %199, label %buchar_dynarray_len.exit.i, label %190, !llvm.loop !60

buchar_dynarray_len.exit.i:                       ; preds = %190, %184
  %200 = phi i64 [ %181, %184 ], [ %196, %190 ]
  %hdr.i.i40 = getelementptr i8, ptr %131, i64 -16
  %rc.i.i41 = load i64, ptr %hdr.i.i40, align 8
  %201 = add i64 %rc.i.i41, 1
  store i64 %201, ptr %hdr.i.i40, align 8
  %202 = icmp sgt i64 %200, 0
  br i1 %202, label %foreach.element14.lr.ph.i, label %foreach.exit17.i

foreach.element14.lr.ph.i:                        ; preds = %buchar_dynarray_len.exit.i, %buchar_dynarray_len.exit.thread.i
  %hdr.i20.i = phi ptr [ %hdr.i17.i, %buchar_dynarray_len.exit.thread.i ], [ %hdr.i.i40, %buchar_dynarray_len.exit.i ]
  %203 = phi i64 [ 1, %buchar_dynarray_len.exit.thread.i ], [ %200, %buchar_dynarray_len.exit.i ]
  %204 = getelementptr inbounds nuw i8, ptr %131, i64 48
  br label %foreach.element14.i

foreach.element14.i:                              ; preds = %foreach.element14.i, %foreach.element14.lr.ph.i
  %.09.i26 = phi i64 [ 0, %foreach.element14.lr.ph.i ], [ %216, %foreach.element14.i ]
  %205 = load ptr, ptr %131, align 8, !tbaa !53
  %206 = load i64, ptr %133, align 8, !tbaa !54
  %207 = mul i64 %206, %.09.i26
  %208 = getelementptr inbounds i8, ptr %205, i64 %207
  %209 = load i64, ptr %204, align 8, !tbaa !54
  %210 = sdiv i64 %.09.i26, %209
  %211 = srem i64 %.09.i26, %209
  %212 = load i64, ptr %208, align 4
  %213 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %210) #32
  %putchar.i.i = tail call i32 @putchar(i32 32)
  %214 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %211) #32
  %putchar.i4.i = tail call i32 @putchar(i32 32)
  %215 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %212) #32
  %putchar.i5.i = tail call i32 @putchar(i32 10)
  %216 = add nuw nsw i64 %.09.i26, 1
  %exitcond.not.i27 = icmp eq i64 %216, %203
  br i1 %exitcond.not.i27, label %foreach.exit17.loopexit.i, label %foreach.element14.i

foreach.exit17.loopexit.i:                        ; preds = %foreach.element14.i
  %rc.i7.pre.i = load i64, ptr %hdr.i20.i, align 4
  %217 = add i64 %rc.i7.pre.i, -1
  br label %foreach.exit17.i

foreach.exit17.i:                                 ; preds = %foreach.exit17.loopexit.i, %buchar_dynarray_len.exit.i
  %hdr.i19.i = phi ptr [ %hdr.i20.i, %foreach.exit17.loopexit.i ], [ %hdr.i.i40, %buchar_dynarray_len.exit.i ]
  %rc.i7.i = phi i64 [ %217, %foreach.exit17.loopexit.i ], [ %rc.i.i41, %buchar_dynarray_len.exit.i ]
  store i64 %rc.i7.i, ptr %hdr.i19.i, align 4
  %218 = icmp eq i64 %rc.i7.i, 0
  br i1 %218, label %do_free.i.i28, label %__bucle.src.10.list_cells.exit

do_free.i.i28:                                    ; preds = %foreach.exit17.i
  %tidp.i.i29 = getelementptr i8, ptr %131, i64 -8
  %tid.i.i30 = load i32, ptr %tidp.i.i29, align 8
  %219 = add i32 %tid.i.i30, -1
  %220 = icmp ult i32 %219, 63
  br i1 %220, label %lookup_desc.i.i32, label %skip_dtor.i.i31

lookup_desc.i.i32:                                ; preds = %do_free.i.i28
  %idx.i.i33 = zext nneg i32 %tid.i.i30 to i64
  %slot.i.i34 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i33
  %desc.i.i35 = load ptr, ptr %slot.i.i34, align 8
  %221 = icmp eq ptr %desc.i.i35, null
  br i1 %221, label %skip_dtor.i.i31, label %read_dtor.i.i36

read_dtor.i.i36:                                  ; preds = %lookup_desc.i.i32
  %dtorp.i.i37 = getelementptr inbounds nuw i8, ptr %desc.i.i35, i64 16
  %dtor.i.i38 = load ptr, ptr %dtorp.i.i37, align 8
  %222 = icmp eq ptr %dtor.i.i38, null
  br i1 %222, label %skip_dtor.i.i31, label %call_dtor.i.i39

call_dtor.i.i39:                                  ; preds = %read_dtor.i.i36
  tail call void %dtor.i.i38(ptr nonnull %131)
  br label %skip_dtor.i.i31

skip_dtor.i.i31:                                  ; preds = %call_dtor.i.i39, %read_dtor.i.i36, %lookup_desc.i.i32, %do_free.i.i28
  tail call void @bucle_pool_free(ptr nonnull %hdr.i19.i)
  br label %__bucle.src.10.list_cells.exit

__bucle.src.10.list_cells.exit:                   ; preds = %foreach.exit17.i, %skip_dtor.i.i31
  %223 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.171, i64 2)
  store ptr %223, ptr @__bucle.src.4.word, align 8
  %224 = load i64, ptr %223, align 8, !tbaa !61
  %hdr.i.i42 = getelementptr i8, ptr %223, i64 -16
  %rc.i.i43 = load i64, ptr %hdr.i.i42, align 8
  %225 = add i64 %rc.i.i43, 1
  store i64 %225, ptr %hdr.i.i42, align 8
  %226 = icmp sgt i64 %224, 0
  br i1 %226, label %foreach.element20.lr.ph.i, label %do_release.i.i44

foreach.element20.lr.ph.i:                        ; preds = %__bucle.src.10.list_cells.exit
  %227 = getelementptr inbounds nuw i8, ptr %223, i64 16
  br label %foreach.element20.i

foreach.element20.i:                              ; preds = %foreach.element20.i, %foreach.element20.lr.ph.i
  %.08.i = phi i64 [ 0, %foreach.element20.lr.ph.i ], [ %233, %foreach.element20.i ]
  %228 = load ptr, ptr %227, align 8, !tbaa !65
  %229 = getelementptr inbounds nuw i8, ptr %228, i64 %.08.i
  %230 = load i8, ptr %229, align 1, !tbaa !66
  %231 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %.08.i) #32
  %putchar.i.i58 = tail call i32 @putchar(i32 32)
  %232 = zext i8 %230 to i32
  %putchar.i4.i59 = tail call i32 @putchar(i32 %232)
  %putchar.i5.i60 = tail call i32 @putchar(i32 10)
  %233 = add nuw nsw i64 %.08.i, 1
  %exitcond.not.i61 = icmp eq i64 %233, %224
  br i1 %exitcond.not.i61, label %do_release.i.loopexit.i62, label %foreach.element20.i

do_release.i.loopexit.i62:                        ; preds = %foreach.element20.i
  %rc.i7.pre.i63 = load i64, ptr %hdr.i.i42, align 4
  %234 = add i64 %rc.i7.pre.i63, -1
  br label %do_release.i.i44

do_release.i.i44:                                 ; preds = %do_release.i.loopexit.i62, %__bucle.src.10.list_cells.exit
  %rc.i7.i45 = phi i64 [ %234, %do_release.i.loopexit.i62 ], [ %rc.i.i43, %__bucle.src.10.list_cells.exit ]
  store i64 %rc.i7.i45, ptr %hdr.i.i42, align 4
  %235 = icmp eq i64 %rc.i7.i45, 0
  br i1 %235, label %do_free.i.i46, label %do_release.i.i64

do_free.i.i46:                                    ; preds = %do_release.i.i44
  %tidp.i.i47 = getelementptr i8, ptr %223, i64 -8
  %tid.i.i48 = load i32, ptr %tidp.i.i47, align 4
  %236 = add i32 %tid.i.i48, -1
  %237 = icmp ult i32 %236, 63
  br i1 %237, label %lookup_desc.i.i50, label %skip_dtor.i.i49

lookup_desc.i.i50:                                ; preds = %do_free.i.i46
  %idx.i.i51 = zext nneg i32 %tid.i.i48 to i64
  %slot.i.i52 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i51
  %desc.i.i53 = load ptr, ptr %slot.i.i52, align 8
  %238 = icmp eq ptr %desc.i.i53, null
  br i1 %238, label %skip_dtor.i.i49, label %read_dtor.i.i54

read_dtor.i.i54:                                  ; preds = %lookup_desc.i.i50
  %dtorp.i.i55 = getelementptr inbounds nuw i8, ptr %desc.i.i53, i64 16
  %dtor.i.i56 = load ptr, ptr %dtorp.i.i55, align 8
  %239 = icmp eq ptr %dtor.i.i56, null
  br i1 %239, label %skip_dtor.i.i49, label %call_dtor.i.i57

call_dtor.i.i57:                                  ; preds = %read_dtor.i.i54
  tail call void %dtor.i.i56(ptr nonnull %223)
  br label %skip_dtor.i.i49

skip_dtor.i.i49:                                  ; preds = %call_dtor.i.i57, %read_dtor.i.i54, %lookup_desc.i.i50, %do_free.i.i46
  tail call void @bucle_pool_free(ptr %hdr.i.i42)
  br label %do_release.i.i64

do_release.i.i64:                                 ; preds = %skip_dtor.i.i49, %do_release.i.i44
  %240 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.178, i64 5)
  %241 = tail call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr nonnull @buchar_elem_witness_string, ptr nonnull @__set_key_witness_int)
  store i64 7, ptr %1, align 8
  store ptr %240, ptr %2, align 8
  call void @buchar_assoc_insert(ptr nonnull %241, ptr nonnull %1, ptr nonnull %2)
  store ptr %241, ptr @__bucle.src.5.names, align 8
  %hdr.i.i65 = getelementptr i8, ptr %240, i64 -16
  %rc.i.i66 = load i64, ptr %hdr.i.i65, align 4
  %rc1.i.i = add i64 %rc.i.i66, -1
  store i64 %rc1.i.i, ptr %hdr.i.i65, align 4
  %242 = icmp eq i64 %rc1.i.i, 0
  br i1 %242, label %do_free.i.i67, label %__arc_elem_witness_tuple_int_string.exit

do_free.i.i67:                                    ; preds = %do_release.i.i64
  %tidp.i.i68 = getelementptr i8, ptr %240, i64 -8
  %tid.i.i69 = load i32, ptr %tidp.i.i68, align 4
  %243 = add i32 %tid.i.i69, -1
  %244 = icmp ult i32 %243, 63
  br i1 %244, label %lookup_desc.i.i71, label %skip_dtor.i.i70

lookup_desc.i.i71:                                ; preds = %do_free.i.i67
  %idx.i.i72 = zext nneg i32 %tid.i.i69 to i64
  %slot.i.i73 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i72
  %desc.i.i74 = load ptr, ptr %slot.i.i73, align 8
  %245 = icmp eq ptr %desc.i.i74, null
  br i1 %245, label %skip_dtor.i.i70, label %read_dtor.i.i75

read_dtor.i.i75:                                  ; preds = %lookup_desc.i.i71
  %dtorp.i.i76 = getelementptr inbounds nuw i8, ptr %desc.i.i74, i64 16
  %dtor.i.i77 = load ptr, ptr %dtorp.i.i76, align 8
  %246 = icmp eq ptr %dtor.i.i77, null
  br i1 %246, label %skip_dtor.i.i70, label %call_dtor.i.i78

call_dtor.i.i78:                                  ; preds = %read_dtor.i.i75
  call void %dtor.i.i77(ptr nonnull %240)
  br label %skip_dtor.i.i70

skip_dtor.i.i70:                                  ; preds = %call_dtor.i.i78, %read_dtor.i.i75, %lookup_desc.i.i71, %do_free.i.i67
  call void @bucle_pool_free(ptr %hdr.i.i65)
  br label %__arc_elem_witness_tuple_int_string.exit

__arc_elem_witness_tuple_int_string.exit:         ; preds = %do_release.i.i64, %skip_dtor.i.i70
  %247 = load ptr, ptr @__bucle.src.5.names, align 8
  %248 = getelementptr inbounds nuw i8, ptr %247, i64 48
  %249 = load i64, ptr %248, align 8, !tbaa !67
  %hdr.i.i79 = getelementptr i8, ptr %247, i64 -16
  %rc.i.i80 = load i64, ptr %hdr.i.i79, align 8
  %250 = add i64 %rc.i.i80, 1
  store i64 %250, ptr %hdr.i.i79, align 8
  %251 = icmp sgt i64 %249, 0
  br i1 %251, label %foreach.probe25.lr.ph.i, label %do_release.i.i81

foreach.probe25.lr.ph.i:                          ; preds = %__arc_elem_witness_tuple_int_string.exit
  %252 = getelementptr inbounds nuw i8, ptr %247, i64 24
  %253 = getelementptr inbounds nuw i8, ptr %247, i64 64
  %254 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %255 = getelementptr inbounds nuw i8, ptr %247, i64 56
  br label %foreach.probe25.i

foreach.probe25.i:                                ; preds = %foreach.step28.i, %foreach.probe25.lr.ph.i
  %.05.i = phi i64 [ 0, %foreach.probe25.lr.ph.i ], [ %276, %foreach.step28.i ]
  %256 = load i64, ptr %248, align 8, !tbaa !67
  %257 = icmp ult i64 %.05.i, %256
  br i1 %257, label %buchar_assoc_slot_state.exit.i, label %foreach.step28.i

buchar_assoc_slot_state.exit.i:                   ; preds = %foreach.probe25.i
  %258 = load ptr, ptr %247, align 8, !tbaa !70
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 %.05.i
  %260 = load i8, ptr %259, align 1, !tbaa !66
  %261 = icmp eq i8 %260, 1
  br i1 %261, label %foreach.element26.i, label %foreach.step28.i

foreach.element26.i:                              ; preds = %buchar_assoc_slot_state.exit.i
  %262 = load ptr, ptr %252, align 8, !tbaa !71
  %263 = load i64, ptr %253, align 8, !tbaa !72
  %264 = mul i64 %263, %.05.i
  %265 = getelementptr inbounds i8, ptr %262, i64 %264
  %266 = load ptr, ptr %254, align 8, !tbaa !73
  %267 = load i64, ptr %255, align 8, !tbaa !74
  %268 = mul i64 %267, %.05.i
  %269 = getelementptr inbounds i8, ptr %266, i64 %268
  %270 = load i64, ptr %269, align 4
  %271 = load ptr, ptr %265, align 8
  %272 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %270) #32
  %putchar.i.i98 = call i32 @putchar(i32 32)
  %273 = getelementptr inbounds nuw i8, ptr %271, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !65
  %275 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %274) #32
  %putchar.i2.i = call i32 @putchar(i32 10)
  br label %foreach.step28.i

foreach.step28.i:                                 ; preds = %foreach.element26.i, %buchar_assoc_slot_state.exit.i, %foreach.probe25.i
  %276 = add nuw nsw i64 %.05.i, 1
  %exitcond.not.i95 = icmp eq i64 %276, %249
  br i1 %exitcond.not.i95, label %do_release.i.loopexit.i96, label %foreach.probe25.i

do_release.i.loopexit.i96:                        ; preds = %foreach.step28.i
  %rc.i4.pre.i97 = load i64, ptr %hdr.i.i79, align 4
  %277 = add i64 %rc.i4.pre.i97, -1
  br label %do_release.i.i81

do_release.i.i81:                                 ; preds = %do_release.i.loopexit.i96, %__arc_elem_witness_tuple_int_string.exit
  %rc.i4.i82 = phi i64 [ %277, %do_release.i.loopexit.i96 ], [ %rc.i.i80, %__arc_elem_witness_tuple_int_string.exit ]
  store i64 %rc.i4.i82, ptr %hdr.i.i79, align 4
  %278 = icmp eq i64 %rc.i4.i82, 0
  br i1 %278, label %do_free.i.i83, label %__bucle.src.10.list_names.exit

do_free.i.i83:                                    ; preds = %do_release.i.i81
  %tidp.i.i84 = getelementptr i8, ptr %247, i64 -8
  %tid.i.i85 = load i32, ptr %tidp.i.i84, align 4
  %279 = add i32 %tid.i.i85, -1
  %280 = icmp ult i32 %279, 63
  br i1 %280, label %lookup_desc.i.i87, label %skip_dtor.i.i86

lookup_desc.i.i87:                                ; preds = %do_free.i.i83
  %idx.i.i88 = zext nneg i32 %tid.i.i85 to i64
  %slot.i.i89 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i88
  %desc.i.i90 = load ptr, ptr %slot.i.i89, align 8
  %281 = icmp eq ptr %desc.i.i90, null
  br i1 %281, label %skip_dtor.i.i86, label %read_dtor.i.i91

read_dtor.i.i91:                                  ; preds = %lookup_desc.i.i87
  %dtorp.i.i92 = getelementptr inbounds nuw i8, ptr %desc.i.i90, i64 16
  %dtor.i.i93 = load ptr, ptr %dtorp.i.i92, align 8
  %282 = icmp eq ptr %dtor.i.i93, null
  br i1 %282, label %skip_dtor.i.i86, label %call_dtor.i.i94

call_dtor.i.i94:                                  ; preds = %read_dtor.i.i91
  call void %dtor.i.i93(ptr nonnull %247)
  br label %skip_dtor.i.i86

skip_dtor.i.i86:                                  ; preds = %call_dtor.i.i94, %read_dtor.i.i91, %lookup_desc.i.i87, %do_free.i.i83
  call void @bucle_pool_free(ptr %hdr.i.i79)
  br label %__bucle.src.10.list_names.exit

__bucle.src.10.list_names.exit:                   ; preds = %do_release.i.i81, %skip_dtor.i.i86
  %283 = load ptr, ptr @__bucle.src.8.readings, align 8
  %284 = icmp eq ptr %283, null
  br i1 %284, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %__bucle.src.10.list_names.exit
  %hdr.i = getelementptr i8, ptr %283, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %285 = icmp eq i64 %rc1.i, 0
  br i1 %285, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %283, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %286 = add i32 %tid.i, -1
  %287 = icmp ult i32 %286, 63
  br i1 %287, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %288 = icmp eq ptr %desc.i, null
  br i1 %288, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %289 = icmp eq ptr %dtor.i, null
  br i1 %289, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %283)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %__bucle.src.10.list_names.exit, %do_release.i, %skip_dtor.i
  %290 = load ptr, ptr @__bucle.src.4.grid, align 8
  %291 = icmp eq ptr %290, null
  br i1 %291, label %bucle_arc_release.exit115, label %do_release.i99

do_release.i99:                                   ; preds = %bucle_arc_release.exit
  %hdr.i100 = getelementptr i8, ptr %290, i64 -16
  %rc.i101 = load i64, ptr %hdr.i100, align 4
  %rc1.i102 = add i64 %rc.i101, -1
  store i64 %rc1.i102, ptr %hdr.i100, align 4
  %292 = icmp eq i64 %rc1.i102, 0
  br i1 %292, label %do_free.i103, label %bucle_arc_release.exit115

do_free.i103:                                     ; preds = %do_release.i99
  %tidp.i104 = getelementptr i8, ptr %290, i64 -8
  %tid.i105 = load i32, ptr %tidp.i104, align 4
  %293 = add i32 %tid.i105, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i107, label %skip_dtor.i106

lookup_desc.i107:                                 ; preds = %do_free.i103
  %idx.i108 = zext nneg i32 %tid.i105 to i64
  %slot.i109 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i108
  %desc.i110 = load ptr, ptr %slot.i109, align 8
  %295 = icmp eq ptr %desc.i110, null
  br i1 %295, label %skip_dtor.i106, label %read_dtor.i111

read_dtor.i111:                                   ; preds = %lookup_desc.i107
  %dtorp.i112 = getelementptr inbounds nuw i8, ptr %desc.i110, i64 16
  %dtor.i113 = load ptr, ptr %dtorp.i112, align 8
  %296 = icmp eq ptr %dtor.i113, null
  br i1 %296, label %skip_dtor.i106, label %call_dtor.i114

call_dtor.i114:                                   ; preds = %read_dtor.i111
  call void %dtor.i113(ptr nonnull %290)
  br label %skip_dtor.i106

skip_dtor.i106:                                   ; preds = %call_dtor.i114, %read_dtor.i111, %lookup_desc.i107, %do_free.i103
  call void @bucle_pool_free(ptr %hdr.i100)
  br label %bucle_arc_release.exit115

bucle_arc_release.exit115:                        ; preds = %bucle_arc_release.exit, %do_release.i99, %skip_dtor.i106
  %297 = load ptr, ptr @__bucle.src.4.word, align 8
  %298 = icmp eq ptr %297, null
  br i1 %298, label %bucle_arc_release.exit132, label %do_release.i116

do_release.i116:                                  ; preds = %bucle_arc_release.exit115
  %hdr.i117 = getelementptr i8, ptr %297, i64 -16
  %rc.i118 = load i64, ptr %hdr.i117, align 4
  %rc1.i119 = add i64 %rc.i118, -1
  store i64 %rc1.i119, ptr %hdr.i117, align 4
  %299 = icmp eq i64 %rc1.i119, 0
  br i1 %299, label %do_free.i120, label %bucle_arc_release.exit132

do_free.i120:                                     ; preds = %do_release.i116
  %tidp.i121 = getelementptr i8, ptr %297, i64 -8
  %tid.i122 = load i32, ptr %tidp.i121, align 4
  %300 = add i32 %tid.i122, -1
  %301 = icmp ult i32 %300, 63
  br i1 %301, label %lookup_desc.i124, label %skip_dtor.i123

lookup_desc.i124:                                 ; preds = %do_free.i120
  %idx.i125 = zext nneg i32 %tid.i122 to i64
  %slot.i126 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i125
  %desc.i127 = load ptr, ptr %slot.i126, align 8
  %302 = icmp eq ptr %desc.i127, null
  br i1 %302, label %skip_dtor.i123, label %read_dtor.i128

read_dtor.i128:                                   ; preds = %lookup_desc.i124
  %dtorp.i129 = getelementptr inbounds nuw i8, ptr %desc.i127, i64 16
  %dtor.i130 = load ptr, ptr %dtorp.i129, align 8
  %303 = icmp eq ptr %dtor.i130, null
  br i1 %303, label %skip_dtor.i123, label %call_dtor.i131

call_dtor.i131:                                   ; preds = %read_dtor.i128
  call void %dtor.i130(ptr nonnull %297)
  br label %skip_dtor.i123

skip_dtor.i123:                                   ; preds = %call_dtor.i131, %read_dtor.i128, %lookup_desc.i124, %do_free.i120
  call void @bucle_pool_free(ptr %hdr.i117)
  br label %bucle_arc_release.exit132

bucle_arc_release.exit132:                        ; preds = %bucle_arc_release.exit115, %do_release.i116, %skip_dtor.i123
  %304 = load ptr, ptr @__bucle.src.5.names, align 8
  %305 = icmp eq ptr %304, null
  br i1 %305, label %bucle_arc_release.exit149, label %do_release.i133

do_release.i133:                                  ; preds = %bucle_arc_release.exit132
  %hdr.i134 = getelementptr i8, ptr %304, i64 -16
  %rc.i135 = load i64, ptr %hdr.i134, align 4
  %rc1.i136 = add i64 %rc.i135, -1
  store i64 %rc1.i136, ptr %hdr.i134, align 4
  %306 = icmp eq i64 %rc1.i136, 0
  br i1 %306, label %do_free.i137, label %bucle_arc_release.exit149

do_free.i137:                                     ; preds = %do_release.i133
  %tidp.i138 = getelementptr i8, ptr %304, i64 -8
  %tid.i139 = load i32, ptr %tidp.i138, align 4
  %307 = add i32 %tid.i139, -1
  %308 = icmp ult i32 %307, 63
  br i1 %308, label %lookup_desc.i141, label %skip_dtor.i140

lookup_desc.i141:                                 ; preds = %do_free.i137
  %idx.i142 = zext nneg i32 %tid.i139 to i64
  %slot.i143 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i142
  %desc.i144 = load ptr, ptr %slot.i143, align 8
  %309 = icmp eq ptr %desc.i144, null
  br i1 %309, label %skip_dtor.i140, label %read_dtor.i145

read_dtor.i145:                                   ; preds = %lookup_desc.i141
  %dtorp.i146 = getelementptr inbounds nuw i8, ptr %desc.i144, i64 16
  %dtor.i147 = load ptr, ptr %dtorp.i146, align 8
  %310 = icmp eq ptr %dtor.i147, null
  br i1 %310, label %skip_dtor.i140, label %call_dtor.i148

call_dtor.i148:                                   ; preds = %read_dtor.i145
  call void %dtor.i147(ptr nonnull %304)
  br label %skip_dtor.i140

skip_dtor.i140:                                   ; preds = %call_dtor.i148, %read_dtor.i145, %lookup_desc.i141, %do_free.i137
  call void @bucle_pool_free(ptr %hdr.i134)
  br label %bucle_arc_release.exit149

bucle_arc_release.exit149:                        ; preds = %bucle_arc_release.exit132, %do_release.i133, %skip_dtor.i140
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_char_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = trunc i64 %0 to i32
  %putchar = tail call i32 @putchar(i32 %1)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @__set_key_witness_int(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #2 {
entry:
  %3 = icmp eq i64 %0, 1
  %4 = load i64, ptr %1, align 4
  br i1 %3, label %eq, label %hash

common.ret:                                       ; preds = %eq, %hash
  %common.ret.op = phi i64 [ %6, %hash ], [ %., %eq ]
  ret i64 %common.ret.op

hash:                                             ; preds = %entry
  %5 = xor i64 %4, -3750763034362895579
  %6 = mul i64 %5, 1099511628211
  br label %common.ret

eq:                                               ; preds = %entry
  %7 = load i64, ptr %2, align 4
  %8 = icmp eq i64 %4, %7
  %. = zext i1 %8 to i64
  br label %common.ret
}

; Function Attrs: uwtable
define internal void @buchar_elem_witness_string(i64 %0, ptr captures(none) %1) #0 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = icmp eq ptr %p, null
  br i1 %2, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %3 = add i64 %rc.i, 1
  store i64 %3, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %copyin, %do_retain.i
  store ptr %p, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %4 = icmp eq ptr %p, null
  br i1 %4, label %ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %retain
  %hdr.i2 = getelementptr i8, ptr %p, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %5 = add i64 %rc.i3, 1
  store i64 %5, ptr %hdr.i2, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %6 = icmp eq ptr %p, null
  br i1 %6, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %p, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
  %7 = icmp eq i64 %rc1.i, 0
  br i1 %7, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %8 = add i32 %tid.i, -1
  %9 = icmp ult i32 %8, 63
  br i1 %9, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %10 = icmp eq ptr %desc.i, null
  br i1 %10, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %11 = icmp eq ptr %dtor.i, null
  br i1 %11, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i1, %retain, %bucle_arc_retain.exit, %entry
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %0) #32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %0) #32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !65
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !29
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4, !tbaa !29
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %1) #32
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %buchar_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #32
  unreachable

buchar_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !75
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !65
  store i8 0, ptr %26, align 8, !tbaa !66
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !66
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !61
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 256) i64 @buchar_string_byte_at(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !65
  %5 = getelementptr inbounds i8, ptr %4, i64 %1
  %6 = load i8, ptr %5, align 1, !tbaa !66
  %7 = zext i8 %6 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !65
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %3) #32
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i64, ptr %0, align 8, !tbaa !61
  ret i64 %2
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !53
  %4 = load ptr, ptr %0, align 8, !tbaa !53
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !54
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
  %18 = load i64, ptr %17, align 8, !tbaa !54
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !54
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !54
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !54
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !54
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !54
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !54
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !54
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !76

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
  %54 = load i64, ptr %53, align 8, !tbaa !54
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !77

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !54
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #32
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !53
  %.pre8 = load i64, ptr %5, align 8, !tbaa !54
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !78
  %4 = load ptr, ptr %0, align 8, !tbaa !47
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !42
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !48
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #32
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !47
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_assoc_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !67
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %19

.loopexit:                                        ; preds = %38, %1
  %12 = load ptr, ptr %0, align 8, !tbaa !70
  tail call void @bucle_pool_free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !79
  tail call void @bucle_pool_free(ptr noundef %14)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !73
  tail call void @bucle_pool_free(ptr noundef %16)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = load ptr, ptr %17, align 8, !tbaa !71
  tail call void @bucle_pool_free(ptr noundef %18)
  ret void

19:                                               ; preds = %5, %38
  %20 = phi i64 [ %3, %5 ], [ %39, %38 ]
  %21 = phi i64 [ 0, %5 ], [ %40, %38 ]
  %22 = load ptr, ptr %0, align 8, !tbaa !70
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %21
  %24 = load i8, ptr %23, align 1, !tbaa !66
  %25 = icmp eq i8 %24, 1
  br i1 %25, label %26, label %38

26:                                               ; preds = %19
  %27 = load ptr, ptr %6, align 8, !tbaa !80
  %.not.i = icmp eq ptr %27, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %26
  %28 = load ptr, ptr %7, align 8, !tbaa !73
  %29 = load i64, ptr %8, align 8, !tbaa !74
  %30 = mul i64 %29, %21
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #32
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %26, %do.i
  %32 = load ptr, ptr %9, align 8, !tbaa !81
  %.not.i3 = icmp eq ptr %32, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %33 = load ptr, ptr %10, align 8, !tbaa !71
  %34 = load i64, ptr %11, align 8, !tbaa !72
  %35 = mul i64 %34, %21
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  tail call void %32(i64 2, ptr %36) #32
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %37 = load i64, ptr %2, align 8, !tbaa !67
  br label %38

38:                                               ; preds = %19, %buchar_arc_elem_release.exit5
  %39 = phi i64 [ %20, %19 ], [ %37, %buchar_arc_elem_release.exit5 ]
  %40 = add nuw nsw i64 %21, 1
  %41 = icmp slt i64 %40, %39
  br i1 %41, label %19, label %.loopexit, !llvm.loop !82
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #33
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !83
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
  %9 = load i64, ptr %8, align 8, !tbaa !86
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef %11) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.69) #32
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !87

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !86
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !88

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef %21) #32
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef %39) #32
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef %39) #32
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef range(i64 1, 0) %47) #32
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.69, i64 noundef %65) #32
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
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #33
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !83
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.69) #32
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %90 = getelementptr i8, ptr %87, i64 24
  store i64 %0, ptr %90, align 8, !tbaa !54
  %91 = getelementptr i8, ptr %87, i64 40
  store i64 %1, ptr %91, align 8, !tbaa !54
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !86
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !86
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !54
  store <2 x i64> %102, ptr %104, align 8, !tbaa !54
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !90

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !66
  %.pre = load i64, ptr %90, align 8, !tbaa !54
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %107, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %107 ], [ %48, %dynarray_alloc.exit ]
  %113 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %114 = getelementptr i8, ptr %113, i64 71
  %115 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %114, i64 -32)
  store ptr %115, ptr %payload.i.i, align 8, !tbaa !53
  %116 = getelementptr i8, ptr %87, i64 32
  store i64 %39, ptr %116, align 8, !tbaa !54
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !54
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = and i64 %3, 7
  %8 = icmp samesign ult i64 %3, 8
  br i1 %8, label %42, label %9

9:                                                ; preds = %5
  %10 = and i64 %3, 9223372036854775800
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %38, %11 ]
  %13 = phi i64 [ 1, %9 ], [ %37, %11 ]
  %14 = getelementptr inbounds nuw i64, ptr %6, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !54
  %16 = mul i64 %15, %13
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !54
  %19 = mul i64 %16, %18
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !54
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !54
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %27 = load i64, ptr %26, align 8, !tbaa !54
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !54
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %33 = load i64, ptr %32, align 8, !tbaa !54
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %36 = load i64, ptr %35, align 8, !tbaa !54
  %37 = mul i64 %34, %36
  %38 = add nuw nsw i64 %12, 8
  %39 = icmp eq i64 %38, %10
  br i1 %39, label %40, label %11, !llvm.loop !55

40:                                               ; preds = %11
  %41 = icmp eq i64 %7, 0
  br i1 %41, label %.loopexit, label %42

42:                                               ; preds = %40, %5
  %43 = phi i64 [ 0, %5 ], [ %10, %40 ]
  %44 = phi i64 [ 1, %5 ], [ %37, %40 ]
  %45 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %45)
  br label %46

46:                                               ; preds = %46, %42
  %47 = phi i64 [ %43, %42 ], [ %53, %46 ]
  %48 = phi i64 [ %44, %42 ], [ %52, %46 ]
  %49 = phi i64 [ 0, %42 ], [ %54, %46 ]
  %50 = getelementptr inbounds nuw i64, ptr %6, i64 %47
  %51 = load i64, ptr %50, align 8, !tbaa !54
  %52 = mul i64 %51, %48
  %53 = add nuw nsw i64 %47, 1
  %54 = add nuw nsw i64 %49, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %46, !llvm.loop !60

.loopexit:                                        ; preds = %46, %40, %1
  %56 = phi i64 [ 1, %1 ], [ %37, %40 ], [ %52, %46 ]
  ret i64 %56
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !54
  ret i64 %5
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #20

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = load ptr, ptr %0, align 8, !tbaa !53
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !54
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #10 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !29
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
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !29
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.76) #32
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !48
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !78
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #11 {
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
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !42
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !46
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !92

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !47
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !48
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.92, i64 noundef %7) #32
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.92, i64 noundef %7) #32
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #34
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.92) #32
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !47
  store i64 %7, ptr %3, align 8, !tbaa !46
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #23 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.8.77) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.3.72) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !47
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !48
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_append_slot(ptr noundef captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !42
  %4 = add i64 %3, 1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !46
  %7 = icmp slt i64 %6, %4
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #31
  br label %9

9:                                                ; preds = %1, %8
  store i64 %4, ptr %2, align 8, !tbaa !42
  %10 = load ptr, ptr %0, align 8, !tbaa !47
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !48
  %13 = mul i64 %12, %3
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_new(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #10 {
  %6 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  %7 = icmp eq i32 %6, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %5
  %9 = icmp ugt i32 %count.i2.pre, 63
  br i1 %9, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %8
  %10 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %8
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharAssocDesc, ptr %slot.i, align 8
  %11 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  br label %12

12:                                               ; preds = %5, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %5 ], [ %11, %bucle_arc_register_type.exit ]
  %13 = phi i32 [ %6, %5 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i2
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i3 = sext i32 %13 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %18 = icmp eq ptr %hdr.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %19 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %13, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %20, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %21 = icmp eq ptr %payload.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread, label %22

bucle_arc_alloc.exit.thread:                      ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.81) #32
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store i64 %0, ptr %23, align 8, !tbaa !74
  %24 = getelementptr i8, ptr %hdr.i, i64 80
  store i64 %1, ptr %24, align 8, !tbaa !72
  %25 = getelementptr i8, ptr %hdr.i, i64 88
  store ptr %2, ptr %25, align 8, !tbaa !80
  %26 = getelementptr i8, ptr %hdr.i, i64 96
  store ptr %3, ptr %26, align 8, !tbaa !81
  %27 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %4, ptr %27, align 8, !tbaa !93
  %28 = getelementptr i8, ptr %hdr.i, i64 112
  store i64 -1, ptr %28, align 8, !tbaa !94
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !67
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 -128, 128) i64 @buchar_assoc_slot_state(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !67
  %5 = icmp ult i64 %1, %4
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = load ptr, ptr %0, align 8, !tbaa !70
  %8 = getelementptr inbounds i8, ptr %7, i64 %1
  %9 = load i8, ptr %8, align 1, !tbaa !66
  %10 = sext i8 %9 to i64
  br label %11

11:                                               ; preds = %2, %6
  %12 = phi i64 [ %10, %6 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !73
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %6 = load i64, ptr %5, align 8, !tbaa !74
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !71
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %6 = load i64, ptr %5, align 8, !tbaa !72
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_insert(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !93
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #32
  %7 = load ptr, ptr %4, align 8, !tbaa !93
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !67
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %.loopexit, label %11

11:                                               ; preds = %3
  %12 = add i64 %9, -1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %16

16:                                               ; preds = %34, %11
  %17 = phi i64 [ %6, %11 ], [ %35, %34 ]
  %18 = and i64 %17, %12
  %19 = load ptr, ptr %0, align 8, !tbaa !70
  %20 = getelementptr inbounds i8, ptr %19, i64 %18
  %21 = load i8, ptr %20, align 1, !tbaa !66
  switch i8 %21, label %34 [
    i8 0, label %.loopexit
    i8 1, label %22
  ]

22:                                               ; preds = %16
  %23 = load ptr, ptr %14, align 8, !tbaa !79
  %24 = getelementptr inbounds i64, ptr %23, i64 %18
  %25 = load i64, ptr %24, align 8, !tbaa !86
  %26 = icmp eq i64 %25, %6
  br i1 %26, label %27, label %34

27:                                               ; preds = %22
  %28 = load ptr, ptr %13, align 8, !tbaa !73
  %29 = load i64, ptr %15, align 8, !tbaa !74
  %30 = mul i64 %29, %18
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  %32 = tail call i64 %7(i64 noundef 1, ptr noundef %31, ptr noundef %1) #32
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %27, %22, %16
  %35 = add nuw i64 %18, 1
  br label %16, !llvm.loop !95

36:                                               ; preds = %27
  %37 = icmp sgt i64 %18, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  tail call fastcc void @assoc_duplicate_error()
  unreachable

.loopexit:                                        ; preds = %16, %3, %36
  %39 = ptrtoint ptr %1 to i64
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !73
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %43 = load ptr, ptr %42, align 8, !tbaa !71
  %44 = ptrtoint ptr %43 to i64
  %45 = icmp eq ptr %41, null
  %46 = icmp ult ptr %1, %41
  %47 = or i1 %45, %46
  %.pre18.pre.pre.pre = load i64, ptr %8, align 8, !tbaa !67
  br i1 %47, label %55, label %48

48:                                               ; preds = %.loopexit
  %49 = ptrtoint ptr %41 to i64
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %51 = load i64, ptr %50, align 8, !tbaa !74
  %52 = mul i64 %51, %.pre18.pre.pre.pre
  %53 = add i64 %52, %49
  %54 = icmp ugt i64 %53, %39
  br i1 %54, label %85, label %55

55:                                               ; preds = %48, %.loopexit
  %56 = icmp eq ptr %43, null
  %57 = icmp ult ptr %1, %43
  %58 = or i1 %56, %57
  br i1 %58, label %65, label %59

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %61 = load i64, ptr %60, align 8, !tbaa !72
  %62 = mul i64 %61, %.pre18.pre.pre.pre
  %63 = add i64 %62, %44
  %64 = icmp ugt i64 %63, %39
  br i1 %64, label %85, label %65

65:                                               ; preds = %59, %55
  %66 = ptrtoint ptr %2 to i64
  %67 = icmp ult ptr %2, %41
  %68 = or i1 %45, %67
  br i1 %68, label %76, label %69

69:                                               ; preds = %65
  %70 = ptrtoint ptr %41 to i64
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %72 = load i64, ptr %71, align 8, !tbaa !74
  %73 = mul i64 %72, %.pre18.pre.pre.pre
  %74 = add i64 %73, %70
  %75 = icmp ugt i64 %74, %66
  br i1 %75, label %85, label %76

76:                                               ; preds = %69, %65
  %77 = icmp ult ptr %2, %43
  %78 = or i1 %56, %77
  br i1 %78, label %125, label %79

79:                                               ; preds = %76
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %81 = load i64, ptr %80, align 8, !tbaa !72
  %82 = mul i64 %81, %.pre18.pre.pre.pre
  %83 = add i64 %82, %44
  %84 = icmp ugt i64 %83, %66
  br i1 %84, label %85, label %125

85:                                               ; preds = %79, %69, %59, %48
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %87 = load i64, ptr %86, align 8, !tbaa !74
  %88 = tail call i64 @llvm.umax.i64(i64 %87, i64 1)
  %89 = icmp ult i64 %87, 257
  br i1 %89, label %90, label %94

90:                                               ; preds = %85
  %91 = tail call ptr @bucle_pool_malloc(i64 noundef %88)
  %92 = icmp eq ptr %91, null
  br i1 %92, label %103, label %93

93:                                               ; preds = %90
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %91, i8 0, i64 range(i64 0, 257) %88, i1 false)
  br label %bucle_pool_calloc.exit.i

94:                                               ; preds = %85
  %95 = icmp ugt i64 %87, -17
  br i1 %95, label %103, label %96

96:                                               ; preds = %94
  %97 = add nuw i64 %88, 16
  %98 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %97) #33
  %99 = icmp eq ptr %98, null
  br i1 %99, label %103, label %100

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr %98, i64 8
  store i64 5498700876338124098, ptr %101, align 8, !tbaa !83
  %102 = getelementptr inbounds nuw i8, ptr %98, i64 16
  br label %bucle_pool_calloc.exit.i

103:                                              ; preds = %96, %94, %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17.86) #32
  unreachable

bucle_pool_calloc.exit.i:                         ; preds = %100, %93
  %104 = phi ptr [ %102, %100 ], [ %91, %93 ]
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %106 = load i64, ptr %105, align 8, !tbaa !72
  %107 = tail call i64 @llvm.umax.i64(i64 %106, i64 1)
  %108 = icmp ult i64 %106, 257
  br i1 %108, label %109, label %113

109:                                              ; preds = %bucle_pool_calloc.exit.i
  %110 = tail call ptr @bucle_pool_malloc(i64 noundef %107)
  %111 = icmp eq ptr %110, null
  br i1 %111, label %122, label %112

112:                                              ; preds = %109
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %110, i8 0, i64 range(i64 0, 257) %107, i1 false)
  br label %bucle_pool_calloc.exit6.i

113:                                              ; preds = %bucle_pool_calloc.exit.i
  %114 = icmp ugt i64 %106, -17
  br i1 %114, label %122, label %115

115:                                              ; preds = %113
  %116 = add nuw i64 %107, 16
  %117 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %116) #33
  %118 = icmp eq ptr %117, null
  br i1 %118, label %122, label %119

119:                                              ; preds = %115
  %120 = getelementptr inbounds nuw i8, ptr %117, i64 8
  store i64 5498700876338124098, ptr %120, align 8, !tbaa !83
  %121 = getelementptr inbounds nuw i8, ptr %117, i64 16
  br label %bucle_pool_calloc.exit6.i

122:                                              ; preds = %115, %113, %109
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.18.87) #32
  unreachable

bucle_pool_calloc.exit6.i:                        ; preds = %119, %112
  %123 = phi ptr [ %121, %119 ], [ %110, %112 ]
  %124 = load i64, ptr %86, align 8, !tbaa !74
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %104, ptr align 1 %1, i64 %124, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %123, ptr align 1 %2, i64 %106, i1 false)
  %.pre = load i64, ptr %8, align 8, !tbaa !67
  br label %125

125:                                              ; preds = %bucle_pool_calloc.exit6.i, %79, %76
  %126 = phi i64 [ %.pre, %bucle_pool_calloc.exit6.i ], [ %.pre18.pre.pre.pre, %79 ], [ %.pre18.pre.pre.pre, %76 ]
  %127 = phi i1 [ true, %bucle_pool_calloc.exit6.i ], [ false, %79 ], [ false, %76 ]
  %128 = phi ptr [ %104, %bucle_pool_calloc.exit6.i ], [ %1, %79 ], [ %1, %76 ]
  %129 = phi ptr [ %123, %bucle_pool_calloc.exit6.i ], [ %2, %79 ], [ %2, %76 ]
  %130 = icmp eq i64 %126, 0
  br i1 %130, label %.thread10.i, label %131

131:                                              ; preds = %125
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %133 = load i64, ptr %132, align 8, !tbaa !96
  %134 = shl i64 %133, 2
  %135 = add i64 %134, 4
  %136 = mul i64 %126, 3
  %137 = icmp sgt i64 %135, %136
  br i1 %137, label %138, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %131
  %.pre.i = load ptr, ptr %0, align 8, !tbaa !70
  %.pre22.i = add i64 %126, -1
  br label %289

138:                                              ; preds = %131
  %139 = shl i64 %126, 1
  %140 = icmp slt i64 %139, 0
  br i1 %140, label %141, label %142

141:                                              ; preds = %138
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.13.82, i64 noundef range(i64 0, -1) %139) #32
  unreachable

142:                                              ; preds = %138
  %143 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -1) %139, i64 1)
  %144 = icmp samesign ult i64 %139, 257
  br i1 %144, label %.thread10.i, label %149

.thread10.i:                                      ; preds = %142, %125
  %145 = phi i64 [ %143, %142 ], [ 8, %125 ]
  %146 = phi i64 [ %139, %142 ], [ 8, %125 ]
  %147 = tail call ptr @bucle_pool_malloc(i64 noundef %145)
  %148 = icmp eq ptr %147, null
  br i1 %148, label %153, label %157

149:                                              ; preds = %142
  %150 = add nuw i64 %143, 16
  %151 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %150) #33
  %152 = icmp eq ptr %151, null
  br i1 %152, label %153, label %bucle_pool_calloc.exit.i.i

153:                                              ; preds = %149, %.thread10.i
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13.82) #32
  unreachable

bucle_pool_calloc.exit.i.i:                       ; preds = %149
  %154 = getelementptr inbounds nuw i8, ptr %151, i64 8
  store i64 5498700876338124098, ptr %154, align 8, !tbaa !83
  %155 = icmp samesign ugt i64 %139, 2305843009213693951
  br i1 %155, label %156, label %164

156:                                              ; preds = %bucle_pool_calloc.exit.i.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.14.83, i64 noundef range(i64 0, -1) %139) #32
  unreachable

157:                                              ; preds = %.thread10.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %147, i8 0, i64 range(i64 0, 257) %145, i1 false)
  %158 = shl nuw nsw i64 %145, 3
  %159 = icmp samesign ult i64 %146, 33
  br i1 %159, label %160, label %.thread35.i.i

160:                                              ; preds = %157
  %161 = tail call ptr @bucle_pool_malloc(i64 noundef %158)
  %162 = icmp eq ptr %161, null
  br i1 %162, label %178, label %163

163:                                              ; preds = %160
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %161, i8 0, i64 range(i64 0, 257) %158, i1 false)
  br label %bucle_pool_calloc.exit9.i.i

164:                                              ; preds = %bucle_pool_calloc.exit.i.i
  %165 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %166 = shl nuw i64 %143, 3
  %167 = icmp samesign ugt i64 %139, 2305843009213693949
  br i1 %167, label %178, label %.thread35.i.i

.thread35.i.i:                                    ; preds = %164, %157
  %168 = phi i64 [ %143, %164 ], [ %145, %157 ]
  %169 = phi i64 [ %139, %164 ], [ %146, %157 ]
  %170 = phi ptr [ %165, %164 ], [ %147, %157 ]
  %171 = phi i64 [ %166, %164 ], [ %158, %157 ]
  %172 = add nuw i64 %171, 16
  %173 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %172) #33
  %174 = icmp eq ptr %173, null
  br i1 %174, label %178, label %175

175:                                              ; preds = %.thread35.i.i
  %176 = getelementptr inbounds nuw i8, ptr %173, i64 8
  store i64 5498700876338124098, ptr %176, align 8, !tbaa !83
  %177 = getelementptr inbounds nuw i8, ptr %173, i64 16
  br label %bucle_pool_calloc.exit9.i.i

178:                                              ; preds = %.thread35.i.i, %164, %160
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14.83) #32
  unreachable

bucle_pool_calloc.exit9.i.i:                      ; preds = %175, %163
  %179 = phi i64 [ %168, %175 ], [ %145, %163 ]
  %180 = phi i64 [ %169, %175 ], [ %146, %163 ]
  %181 = phi ptr [ %170, %175 ], [ %147, %163 ]
  %182 = phi ptr [ %177, %175 ], [ %161, %163 ]
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %184 = load i64, ptr %183, align 8, !tbaa !74
  %185 = icmp eq i64 %184, 0
  br i1 %185, label %190, label %186

186:                                              ; preds = %bucle_pool_calloc.exit9.i.i
  %187 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %184, i64 range(i64 0, -1) %180)
  %188 = extractvalue { i64, i1 } %187, 1
  br i1 %188, label %189, label %190

189:                                              ; preds = %186
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15.84, i64 noundef range(i64 0, -1) %180) #32
  unreachable

190:                                              ; preds = %186, %bucle_pool_calloc.exit9.i.i
  %191 = tail call i64 @llvm.umax.i64(i64 %184, i64 1)
  %192 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %191, i64 %179)
  %193 = extractvalue { i64, i1 } %192, 1
  br i1 %193, label %210, label %194

194:                                              ; preds = %190
  %195 = mul i64 %191, %179
  %196 = icmp ult i64 %195, 257
  br i1 %196, label %197, label %201

197:                                              ; preds = %194
  %198 = tail call ptr @bucle_pool_malloc(i64 noundef %195)
  %199 = icmp eq ptr %198, null
  br i1 %199, label %210, label %200

200:                                              ; preds = %197
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %198, i8 0, i64 range(i64 0, 257) %195, i1 false)
  br label %bucle_pool_calloc.exit10.i.i

201:                                              ; preds = %194
  %202 = icmp ugt i64 %195, -17
  br i1 %202, label %210, label %203

203:                                              ; preds = %201
  %204 = add nuw i64 %195, 16
  %205 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %204) #33
  %206 = icmp eq ptr %205, null
  br i1 %206, label %210, label %207

207:                                              ; preds = %203
  %208 = getelementptr inbounds nuw i8, ptr %205, i64 8
  store i64 5498700876338124098, ptr %208, align 8, !tbaa !83
  %209 = getelementptr inbounds nuw i8, ptr %205, i64 16
  br label %bucle_pool_calloc.exit10.i.i

210:                                              ; preds = %203, %201, %197, %190
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15.84) #32
  unreachable

bucle_pool_calloc.exit10.i.i:                     ; preds = %207, %200
  %211 = phi ptr [ %209, %207 ], [ %198, %200 ]
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %213 = load i64, ptr %212, align 8, !tbaa !72
  %214 = icmp eq i64 %213, 0
  br i1 %214, label %219, label %215

215:                                              ; preds = %bucle_pool_calloc.exit10.i.i
  %216 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %213, i64 range(i64 0, -1) %180)
  %217 = extractvalue { i64, i1 } %216, 1
  br i1 %217, label %218, label %219

218:                                              ; preds = %215
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.16.85, i64 noundef range(i64 0, -1) %180) #32
  unreachable

219:                                              ; preds = %215, %bucle_pool_calloc.exit10.i.i
  %220 = tail call i64 @llvm.umax.i64(i64 %213, i64 1)
  %221 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %220, i64 %179)
  %222 = extractvalue { i64, i1 } %221, 1
  br i1 %222, label %239, label %223

223:                                              ; preds = %219
  %224 = mul i64 %220, %179
  %225 = icmp ult i64 %224, 257
  br i1 %225, label %226, label %230

226:                                              ; preds = %223
  %227 = tail call ptr @bucle_pool_malloc(i64 noundef %224)
  %228 = icmp eq ptr %227, null
  br i1 %228, label %239, label %229

229:                                              ; preds = %226
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %227, i8 0, i64 range(i64 0, 257) %224, i1 false)
  br label %bucle_pool_calloc.exit11.i.i

230:                                              ; preds = %223
  %231 = icmp ugt i64 %224, -17
  br i1 %231, label %239, label %232

232:                                              ; preds = %230
  %233 = add nuw i64 %224, 16
  %234 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %233) #33
  %235 = icmp eq ptr %234, null
  br i1 %235, label %239, label %236

236:                                              ; preds = %232
  %237 = getelementptr inbounds nuw i8, ptr %234, i64 8
  store i64 5498700876338124098, ptr %237, align 8, !tbaa !83
  %238 = getelementptr inbounds nuw i8, ptr %234, i64 16
  br label %bucle_pool_calloc.exit11.i.i

239:                                              ; preds = %232, %230, %226, %219
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.16.85) #32
  unreachable

bucle_pool_calloc.exit11.i.i:                     ; preds = %236, %229
  %240 = phi ptr [ %238, %236 ], [ %227, %229 ]
  %241 = add nsw i64 %180, -1
  %242 = load i64, ptr %8, align 8, !tbaa !67
  %243 = icmp sgt i64 %242, 0
  %244 = load ptr, ptr %0, align 8, !tbaa !70
  br i1 %243, label %245, label %buchar_assoc_rehash.exit.i

245:                                              ; preds = %bucle_pool_calloc.exit11.i.i
  %246 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %247

247:                                              ; preds = %278, %245
  %248 = phi i64 [ 0, %245 ], [ %279, %278 ]
  %249 = getelementptr inbounds nuw i8, ptr %244, i64 %248
  %250 = load i8, ptr %249, align 1, !tbaa !66
  %251 = icmp eq i8 %250, 1
  br i1 %251, label %252, label %278

252:                                              ; preds = %247
  %253 = load ptr, ptr %246, align 8, !tbaa !79
  %254 = getelementptr inbounds nuw i64, ptr %253, i64 %248
  %255 = load i64, ptr %254, align 8, !tbaa !86
  br label %256

256:                                              ; preds = %256, %252
  %257 = phi i64 [ %255, %252 ], [ %262, %256 ]
  %258 = and i64 %257, %241
  %259 = getelementptr inbounds i8, ptr %181, i64 %258
  %260 = load i8, ptr %259, align 1, !tbaa !66
  %261 = icmp eq i8 %260, 1
  %262 = add i64 %258, 1
  br i1 %261, label %256, label %263, !llvm.loop !97

263:                                              ; preds = %256
  %264 = getelementptr inbounds i8, ptr %181, i64 %258
  store i8 1, ptr %264, align 1, !tbaa !66
  %265 = getelementptr inbounds i64, ptr %182, i64 %258
  store i64 %255, ptr %265, align 8, !tbaa !86
  %266 = load i64, ptr %183, align 8, !tbaa !74
  %267 = mul i64 %266, %258
  %268 = getelementptr inbounds i8, ptr %211, i64 %267
  %269 = load ptr, ptr %40, align 8, !tbaa !73
  %270 = mul i64 %266, %248
  %271 = getelementptr inbounds i8, ptr %269, i64 %270
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %268, ptr align 1 %271, i64 %266, i1 false)
  %272 = load i64, ptr %212, align 8, !tbaa !72
  %273 = mul i64 %272, %258
  %274 = getelementptr inbounds i8, ptr %240, i64 %273
  %275 = load ptr, ptr %42, align 8, !tbaa !71
  %276 = mul i64 %272, %248
  %277 = getelementptr inbounds i8, ptr %275, i64 %276
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %274, ptr align 1 %277, i64 %272, i1 false)
  br label %278

278:                                              ; preds = %263, %247
  %279 = add nuw nsw i64 %248, 1
  %280 = icmp eq i64 %279, %242
  br i1 %280, label %buchar_assoc_rehash.exit.i, label %247, !llvm.loop !98

buchar_assoc_rehash.exit.i:                       ; preds = %278, %bucle_pool_calloc.exit11.i.i
  tail call void @bucle_pool_free(ptr noundef %244)
  %281 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %282 = load ptr, ptr %281, align 8, !tbaa !79
  tail call void @bucle_pool_free(ptr noundef %282)
  %283 = load ptr, ptr %40, align 8, !tbaa !73
  tail call void @bucle_pool_free(ptr noundef %283)
  %284 = load ptr, ptr %42, align 8, !tbaa !71
  tail call void @bucle_pool_free(ptr noundef %284)
  store ptr %181, ptr %0, align 8, !tbaa !70
  store ptr %182, ptr %281, align 8, !tbaa !79
  store ptr %211, ptr %40, align 8, !tbaa !73
  store ptr %240, ptr %42, align 8, !tbaa !71
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %286 = load i64, ptr %285, align 8, !tbaa !99
  %287 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %286, ptr %287, align 8, !tbaa !96
  store i64 %180, ptr %8, align 8, !tbaa !67
  %288 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 -1, ptr %288, align 8, !tbaa !94
  br label %289

289:                                              ; preds = %buchar_assoc_rehash.exit.i, %._crit_edge.i
  %.pre-phi.i = phi i64 [ %.pre22.i, %._crit_edge.i ], [ %241, %buchar_assoc_rehash.exit.i ]
  %290 = phi ptr [ %.pre.i, %._crit_edge.i ], [ %181, %buchar_assoc_rehash.exit.i ]
  %291 = and i64 %.pre-phi.i, %6
  %292 = getelementptr inbounds i8, ptr %290, i64 %291
  %293 = load i8, ptr %292, align 1, !tbaa !66
  %294 = icmp eq i8 %293, 0
  br i1 %294, label %.loopexit.i, label %.preheader.i

.preheader.i:                                     ; preds = %289, %.preheader.i
  %295 = phi i8 [ %305, %.preheader.i ], [ %293, %289 ]
  %296 = phi i64 [ %303, %.preheader.i ], [ %291, %289 ]
  %297 = phi i64 [ %301, %.preheader.i ], [ -1, %289 ]
  %298 = icmp eq i8 %295, 2
  %299 = icmp eq i64 %297, -1
  %300 = select i1 %298, i1 %299, i1 false
  %301 = select i1 %300, i64 %296, i64 %297
  %302 = add i64 %296, 1
  %303 = and i64 %302, %.pre-phi.i
  %304 = getelementptr inbounds i8, ptr %290, i64 %303
  %305 = load i8, ptr %304, align 1, !tbaa !66
  %306 = icmp eq i8 %305, 0
  br i1 %306, label %.loopexit.i, label %.preheader.i, !llvm.loop !100

.loopexit.i:                                      ; preds = %.preheader.i, %289
  %307 = phi i64 [ -1, %289 ], [ %301, %.preheader.i ]
  %308 = phi i64 [ %291, %289 ], [ %303, %.preheader.i ]
  %309 = icmp eq i64 %307, -1
  %310 = select i1 %309, i64 %308, i64 %307
  %311 = getelementptr inbounds i8, ptr %290, i64 %310
  store i8 1, ptr %311, align 1, !tbaa !66
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %313 = load ptr, ptr %312, align 8, !tbaa !79
  %314 = getelementptr inbounds i64, ptr %313, i64 %310
  store i64 %6, ptr %314, align 8, !tbaa !86
  %315 = load ptr, ptr %40, align 8, !tbaa !73
  %316 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %317 = load i64, ptr %316, align 8, !tbaa !74
  %318 = mul i64 %317, %310
  %319 = getelementptr inbounds i8, ptr %315, i64 %318
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %319, ptr readonly align 1 %128, i64 %317, i1 false)
  %320 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %321 = load ptr, ptr %320, align 8, !tbaa !80
  %.not.i.i = icmp eq ptr %321, null
  br i1 %.not.i.i, label %buchar_arc_elem_copyin.exit.i, label %do.i.i

do.i.i:                                           ; preds = %.loopexit.i
  %322 = load ptr, ptr %40, align 8, !tbaa !73
  %323 = load i64, ptr %316, align 8, !tbaa !74
  %324 = mul i64 %323, %310
  %325 = getelementptr inbounds i8, ptr %322, i64 %324
  tail call void %321(i64 0, ptr %325) #32
  br label %buchar_arc_elem_copyin.exit.i

buchar_arc_elem_copyin.exit.i:                    ; preds = %do.i.i, %.loopexit.i
  %326 = load ptr, ptr %42, align 8, !tbaa !71
  %327 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %328 = load i64, ptr %327, align 8, !tbaa !72
  %329 = mul i64 %328, %310
  %330 = getelementptr inbounds i8, ptr %326, i64 %329
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %330, ptr readonly align 1 %129, i64 %328, i1 false)
  %331 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %332 = load ptr, ptr %331, align 8, !tbaa !81
  %.not.i7.i = icmp eq ptr %332, null
  br i1 %.not.i7.i, label %buchar_arc_elem_copyin.exit9.i, label %do.i8.i

do.i8.i:                                          ; preds = %buchar_arc_elem_copyin.exit.i
  %333 = load ptr, ptr %42, align 8, !tbaa !71
  %334 = load i64, ptr %327, align 8, !tbaa !72
  %335 = mul i64 %334, %310
  %336 = getelementptr inbounds i8, ptr %333, i64 %335
  tail call void %332(i64 0, ptr %336) #32
  br label %buchar_arc_elem_copyin.exit9.i

buchar_arc_elem_copyin.exit9.i:                   ; preds = %do.i8.i, %buchar_arc_elem_copyin.exit.i
  %337 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %338 = load i64, ptr %337, align 8, !tbaa !99
  %339 = add i64 %338, 1
  store i64 %339, ptr %337, align 8, !tbaa !99
  br i1 %309, label %340, label %344

340:                                              ; preds = %buchar_arc_elem_copyin.exit9.i
  %341 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %342 = load i64, ptr %341, align 8, !tbaa !96
  %343 = add i64 %342, 1
  store i64 %343, ptr %341, align 8, !tbaa !96
  br label %344

344:                                              ; preds = %340, %buchar_arc_elem_copyin.exit9.i
  br i1 %127, label %345, label %assoc_insert_new.exit

345:                                              ; preds = %344
  tail call void @bucle_pool_free(ptr noundef %128)
  tail call void @bucle_pool_free(ptr noundef %129)
  br label %assoc_insert_new.exit

assoc_insert_new.exit:                            ; preds = %344, %345
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_duplicate_error() unnamed_addr #23 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.183)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.123) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.184)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.172) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.3.126) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.129, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.185)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #25 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !101
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !102
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !105
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !106
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !101
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !107
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !108
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !108
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !109
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !101
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !107
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !101
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !108
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !101
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #36
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !105
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !110
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !109
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !102
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !106
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !111
  store ptr %58, ptr %9, align 8, !tbaa !101
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !110
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !102
  store ptr %27, ptr %9, align 8, !tbaa !101
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !106
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !112
  store ptr %75, ptr %74, align 8, !tbaa !102
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !106
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !111
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !111
  store ptr %82, ptr %83, align 8, !tbaa !114
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #36
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !114
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !83
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #26 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !83
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !115

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.170) #37
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !114
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !102
  store ptr %15, ptr %9, align 8, !tbaa !112
  store ptr %9, ptr %14, align 8, !tbaa !102
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !111
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !111
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !109
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !101
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !102
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !106
  store i32 0, ptr %16, align 8, !tbaa !111
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !110
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !107
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !108
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !108
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !101
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !107
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !110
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !101
  store ptr %53, ptr %10, align 8, !tbaa !108
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !101
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !101
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !107
  store ptr %58, ptr %10, align 8, !tbaa !108
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !107
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !101
  store i32 1, ptr %31, align 8, !tbaa !110
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.172) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.186)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #28 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #33
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !83
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !83
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !115

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.171) #37
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !114
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #34
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !109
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #30

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { cold }
attributes #32 = { nounwind }
attributes #33 = { allocsize(0,1) }
attributes #34 = { allocsize(1) }
attributes #35 = { cold noreturn nounwind }
attributes #36 = { allocsize(0) }
attributes #37 = { cold noreturn }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26}
!llvm.ident = !{!28}
!llvm.errno.tbaa = !{!29, !33}
!llvm.module.flags = !{!37, !38, !39, !40, !41}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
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
!42 = !{!43, !45, i64 8}
!43 = !{!"BucharList", !44, i64 0, !45, i64 8, !45, i64 16, !45, i64 24, !44, i64 32}
!44 = !{!"any pointer", !31, i64 0}
!45 = !{!"_BitInt(64)", !31, i64 0}
!46 = !{!43, !45, i64 16}
!47 = !{!43, !44, i64 0}
!48 = !{!43, !45, i64 24}
!49 = !{!50, !50, i64 0}
!50 = !{!"double", !31, i64 0}
!51 = distinct !{!51, !52}
!52 = !{!"llvm.loop.unroll.disable"}
!53 = !{!44, !44, i64 0}
!54 = !{!45, !45, i64 0}
!55 = distinct !{!55, !56, !57, !58, !59}
!56 = !{!"llvm.loop.mustprogress"}
!57 = !{!"llvm.loop.vectorize.width", i32 1}
!58 = !{!"llvm.loop.interleave.count", i32 1}
!59 = !{!"llvm.loop.unroll.runtime.disable"}
!60 = distinct !{!60, !52, !57, !58}
!61 = !{!62, !63, i64 0}
!62 = !{!"BucleString", !63, i64 0, !63, i64 8, !64, i64 16}
!63 = !{!"long long", !31, i64 0}
!64 = !{!"p1 omnipotent char", !44, i64 0}
!65 = !{!62, !64, i64 16}
!66 = !{!31, !31, i64 0}
!67 = !{!68, !63, i64 48}
!68 = !{!"BucharAssoc", !64, i64 0, !69, i64 8, !44, i64 16, !44, i64 24, !63, i64 32, !63, i64 40, !63, i64 48, !63, i64 56, !63, i64 64, !44, i64 72, !44, i64 80, !44, i64 88, !63, i64 96, !63, i64 104}
!69 = !{!"p1 long long", !44, i64 0}
!70 = !{!68, !64, i64 0}
!71 = !{!68, !44, i64 24}
!72 = !{!68, !63, i64 64}
!73 = !{!68, !44, i64 16}
!74 = !{!68, !63, i64 56}
!75 = !{!62, !63, i64 8}
!76 = distinct !{!76, !56, !57, !58, !59}
!77 = distinct !{!77, !52, !57, !58}
!78 = !{!43, !44, i64 32}
!79 = !{!68, !69, i64 8}
!80 = !{!68, !44, i64 72}
!81 = !{!68, !44, i64 80}
!82 = distinct !{!82, !56, !57, !58, !59}
!83 = !{!84, !63, i64 8}
!84 = !{!"PoolHeader", !85, i64 0, !63, i64 8}
!85 = !{!"p1 _ZTS8PoolPage", !44, i64 0}
!86 = !{!63, !63, i64 0}
!87 = distinct !{!87, !56, !57, !58, !59}
!88 = distinct !{!88, !56, !89, !57, !58, !59}
!89 = !{!"llvm.loop.peeled.count", i32 1}
!90 = distinct !{!90, !56, !91, !59}
!91 = !{!"llvm.loop.isvectorized", i32 1}
!92 = distinct !{!92, !56, !57, !58, !59}
!93 = !{!68, !44, i64 88}
!94 = !{!68, !63, i64 96}
!95 = distinct !{!95, !57, !58, !59}
!96 = !{!68, !63, i64 40}
!97 = distinct !{!97, !56, !57, !58, !59}
!98 = distinct !{!98, !56, !57, !58, !59}
!99 = !{!68, !63, i64 32}
!100 = distinct !{!100, !56, !57, !58, !59}
!101 = !{!85, !85, i64 0}
!102 = !{!103, !104, i64 16}
!103 = !{!"PoolPage", !85, i64 0, !85, i64 8, !104, i64 16, !64, i64 24, !64, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!104 = !{!"p1 _ZTS8PoolFree", !44, i64 0}
!105 = !{!103, !64, i64 32}
!106 = !{!103, !64, i64 24}
!107 = !{!103, !85, i64 8}
!108 = !{!103, !85, i64 0}
!109 = !{!103, !30, i64 44}
!110 = !{!103, !30, i64 48}
!111 = !{!103, !30, i64 40}
!112 = !{!113, !104, i64 0}
!113 = !{!"PoolFree", !104, i64 0}
!114 = !{!84, !85, i64 0}
!115 = !{!"branch_weights", !"expected", i32 2000, i32 1}
