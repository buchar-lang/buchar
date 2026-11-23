; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@kBubasStringTypeId = internal unnamed_addr global i32 0, align 4
@kBubasStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.9, i64 16, ptr @bubas_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.10 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.2.9 = private unnamed_addr constant [13 x i8] c"bubas_string\00", align 1
@.str.23 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.26 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.29 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.1.35 = private unnamed_addr constant [9 x i8] c"argument\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.41 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.42 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.43 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.45 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.54 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.55 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  tail call void @srand(i32 noundef 42) #27
  br label %sm_dispatch

sm_dispatch:                                      ; preds = %sm_dispatch.backedge, %entry
  %1 = phi i1 [ true, %entry ], [ false, %sm_dispatch.backedge ]
  %2 = phi i1 [ false, %entry ], [ %1, %sm_dispatch.backedge ]
  %3 = phi i1 [ false, %entry ], [ %.be27, %sm_dispatch.backedge ]
  %4 = phi i1 [ false, %entry ], [ %.be28, %sm_dispatch.backedge ]
  %5 = phi i1 [ false, %entry ], [ %.be29, %sm_dispatch.backedge ]
  %6 = phi i1 [ false, %entry ], [ %.be30, %sm_dispatch.backedge ]
  %7 = phi i1 [ false, %entry ], [ %.be31, %sm_dispatch.backedge ]
  %8 = phi i1 [ false, %entry ], [ %.be32, %sm_dispatch.backedge ]
  %9 = phi i1 [ false, %entry ], [ %.be33, %sm_dispatch.backedge ]
  %.011 = phi ptr [ null, %entry ], [ %.011.be, %sm_dispatch.backedge ]
  br i1 %1, label %sm_line10, label %sm_check20

sm_check20:                                       ; preds = %sm_dispatch
  br i1 %2, label %sm_line20, label %sm_check30

sm_check30:                                       ; preds = %sm_check20
  br i1 %3, label %sm_line30, label %sm_check40

sm_check40:                                       ; preds = %sm_check30
  br i1 %4, label %sm_line40, label %sm_check50

sm_check50:                                       ; preds = %sm_check40
  br i1 %5, label %sm_line50, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  br i1 %6, label %sm_line60, label %sm_check70

sm_check70:                                       ; preds = %sm_check60
  br i1 %7, label %sm_line70, label %sm_check80

sm_check80:                                       ; preds = %sm_check70
  br i1 %8, label %sm_line80, label %sm_check90

sm_check90:                                       ; preds = %sm_check80
  br i1 %9, label %sm_line90, label %common.ret

common.ret:                                       ; preds = %sm_check90
  ret i32 0

sm_line10:                                        ; preds = %sm_dispatch
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #27
  %10 = tail call ptr @GetCommandLineW() #27
  %11 = call fastcc i64 @scan_command_line(ptr noundef %10, i64 noundef -1, ptr noundef null, ptr noundef %0)
  %12 = add i64 %11, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #27
  %13 = sitofp i64 %12 to double
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %13) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line20:                                        ; preds = %sm_check20
  %15 = tail call ptr @bucle_args_get(i64 1)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %17 = load ptr, ptr %16, align 8, !tbaa !38
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %17) #27
  %putchar.i13 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line30:                                        ; preds = %sm_check30
  %19 = tail call ptr @bucle_args_get(i64 2)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load ptr, ptr %20, align 8, !tbaa !38
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %21) #27
  %putchar.i14 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line40:                                        ; preds = %sm_check40
  %23 = tail call ptr @bucle_args_get(i64 4)
  %24 = icmp eq ptr %.011, null
  br i1 %24, label %sm_dispatch.backedge, label %do_release.i

do_release.i:                                     ; preds = %sm_line40
  %hdr.i = getelementptr i8, ptr %.011, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %25 = icmp eq i64 %rc1.i, 0
  br i1 %25, label %do_free.i, label %sm_dispatch.backedge

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %.011, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %26 = add i32 %tid.i, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %28 = icmp eq ptr %desc.i, null
  br i1 %28, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %29 = icmp eq ptr %dtor.i, null
  br i1 %29, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %.011)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %sm_dispatch.backedge

sm_dispatch.backedge:                             ; preds = %skip_dtor.i, %do_release.i, %sm_line40, %sm_line10, %sm_line20, %sm_line30, %sm_line50, %sm_line60, %sm_line70, %sm_line90, %sm_line80
  %.be27 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ true, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be28 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ true, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be29 = phi i1 [ true, %skip_dtor.i ], [ true, %do_release.i ], [ true, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be30 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ true, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be31 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ true, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be32 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ true, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be33 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ true, %sm_line80 ]
  %.011.be = phi ptr [ %23, %skip_dtor.i ], [ %23, %do_release.i ], [ %23, %sm_line40 ], [ %.011, %sm_line10 ], [ %.011, %sm_line20 ], [ %.011, %sm_line30 ], [ %.011, %sm_line50 ], [ %.011, %sm_line60 ], [ %.011, %sm_line70 ], [ %.011, %sm_line90 ], [ %.011, %sm_line80 ]
  br label %sm_dispatch

sm_line50:                                        ; preds = %sm_check50
  %30 = getelementptr inbounds nuw i8, ptr %.011, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !38
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %31) #27
  %putchar.i15 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line60:                                        ; preds = %sm_check60
  %33 = tail call ptr @bucle_args_get(i64 5)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %35 = load ptr, ptr %34, align 8, !tbaa !38
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %35) #27
  %putchar.i16 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line70:                                        ; preds = %sm_check70
  %37 = tail call ptr @bucle_args_get(i64 7)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %39 = load ptr, ptr %38, align 8, !tbaa !38
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %39) #27
  %putchar.i17 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line80:                                        ; preds = %sm_check80
  %41 = tail call ptr @bucle_args_get(i64 8)
  %42 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load ptr, ptr %43, align 8, !tbaa !38
  store i8 0, ptr %44, align 1, !tbaa !43
  store i64 0, ptr %42, align 8, !tbaa !44
  %45 = tail call ptr @bucle_args_get(i64 8)
  %46 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %48 = load ptr, ptr %47, align 8, !tbaa !38
  store i8 0, ptr %48, align 1, !tbaa !43
  store i64 0, ptr %46, align 8, !tbaa !44
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %50 = load ptr, ptr %49, align 8, !tbaa !38
  %51 = load ptr, ptr %47, align 8, !tbaa !38
  %52 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %50, ptr noundef nonnull dereferenceable(1) %51) #27
  %53 = icmp eq i32 %52, 0
  %.0 = select i1 %53, double 1.000000e+00, double 0.000000e+00
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.0) #27
  %putchar.i18 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line90:                                        ; preds = %sm_check90
  %55 = tail call ptr @bucle_args_get(i64 1)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %57 = load ptr, ptr %56, align 8, !tbaa !38
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %57) #27
  %putchar.i19 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_newline() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_tab() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 9)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @bubas_rng_init() local_unnamed_addr #3 {
  tail call void @srand(i32 noundef 42) #27
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @bubas_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  tail call void @bucle_pool_free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #9 {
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
define internal fastcc nonnull ptr @bubas_string_alloc(i64 noundef %0) unnamed_addr #9 {
  %2 = load i32, ptr @kBubasStringTypeId, align 4, !tbaa !25
  %3 = icmp eq i32 %2, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i4.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBubasStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBubasStringTypeId, align 4, !tbaa !25
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i4
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i5 = sext i32 %9 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10) #27
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !44
  %19 = add i64 %0, 1
  %20 = icmp slt i64 %19, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10, i64 noundef %19) #27
  unreachable

22:                                               ; preds = %18
  %23 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %24 = tail call ptr @bucle_pool_malloc(i64 noundef %23) #28
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10) #27
  unreachable

27:                                               ; preds = %22
  %28 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %24, ptr %28, align 8, !tbaa !38
  store i8 0, ptr %24, align 1, !tbaa !43
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bubas_string_from_cstr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #1 {
  %3 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !38
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !43
  store i64 %1, ptr %3, align 8, !tbaa !44
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #1 {
  %3 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !38
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !43
  store i64 %1, ptr %3, align 8, !tbaa !44
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bubas_string_cmp(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !38
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !38
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %4, ptr noundef nonnull dereferenceable(1) %6) #27
  %8 = sitofp i32 %7 to double
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.23) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.3.26) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.29, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local i64 @bucle_args_count() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #27
  %2 = tail call ptr @GetCommandLineW() #27
  %3 = call fastcc i64 @scan_command_line(ptr noundef %2, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %4 = add i64 %3, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #27
  ret i64 %4
}

declare dso_local ptr @GetCommandLineW() local_unnamed_addr #4

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i64 @scan_command_line(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef nonnull writeonly captures(none) initializes((0, 8)) %3) unnamed_addr #18 {
  store i64 0, ptr %3, align 8, !tbaa !45
  %5 = icmp eq i64 %1, 0
  %6 = icmp eq ptr %2, null
  br label %7

7:                                                ; preds = %24, %4
  %8 = phi i64 [ 0, %4 ], [ %25, %24 ]
  %9 = phi i32 [ 0, %4 ], [ %26, %24 ]
  %10 = phi ptr [ %0, %4 ], [ %27, %24 ]
  %11 = load i16, ptr %10, align 2, !tbaa !46
  switch i16 %11, label %15 [
    i16 0, label %.preheader109
    i16 34, label %12
  ]

12:                                               ; preds = %7
  %13 = icmp eq i32 %9, 0
  %14 = zext i1 %13 to i32
  br label %24

15:                                               ; preds = %7
  %16 = icmp eq i32 %9, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  switch i16 %11, label %18 [
    i16 32, label %.preheader109
    i16 9, label %.preheader109
  ]

.preheader109:                                    ; preds = %7, %17, %17
  br label %28

18:                                               ; preds = %17, %15
  br i1 %5, label %19, label %24

19:                                               ; preds = %18
  br i1 %6, label %22, label %20

20:                                               ; preds = %19
  %21 = getelementptr inbounds i16, ptr %2, i64 %8
  store i16 %11, ptr %21, align 2, !tbaa !46
  br label %22

22:                                               ; preds = %19, %20
  %23 = add i64 %8, 1
  store i64 %23, ptr %3, align 8, !tbaa !45
  br label %24

24:                                               ; preds = %18, %22, %12
  %25 = phi i64 [ %8, %12 ], [ %23, %22 ], [ %8, %18 ]
  %26 = phi i32 [ %14, %12 ], [ %9, %22 ], [ %9, %18 ]
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 2
  br label %7, !llvm.loop !48

.loopexit107:                                     ; preds = %109, %109, %.loopexit
  %.ph = phi i16 [ 0, %.loopexit ], [ %106, %109 ], [ %106, %109 ]
  %.ph108 = phi i32 [ %69, %.loopexit ], [ 0, %109 ], [ 0, %109 ]
  br label %28

28:                                               ; preds = %.preheader109, %.loopexit107
  %29 = phi i16 [ %.ph, %.loopexit107 ], [ %11, %.preheader109 ]
  %30 = phi i64 [ %105, %.loopexit107 ], [ %8, %.preheader109 ]
  %31 = phi i32 [ %.ph108, %.loopexit107 ], [ 0, %.preheader109 ]
  %32 = phi i64 [ %40, %.loopexit107 ], [ 0, %.preheader109 ]
  %33 = phi ptr [ %70, %.loopexit107 ], [ %10, %.preheader109 ]
  br label %34

34:                                               ; preds = %37, %28
  %35 = phi i16 [ %29, %28 ], [ %.pre, %37 ]
  %36 = phi ptr [ %33, %28 ], [ %38, %37 ]
  switch i16 %35, label %39 [
    i16 32, label %37
    i16 9, label %37
    i16 0, label %119
  ]

37:                                               ; preds = %34, %34
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 2
  %.pre = load i16, ptr %38, align 2, !tbaa !46
  br label %34, !llvm.loop !52

39:                                               ; preds = %34
  %40 = add i64 %32, 1
  %41 = icmp eq i64 %40, %1
  br label %42

42:                                               ; preds = %116, %39
  %43 = phi i64 [ %30, %39 ], [ %117, %116 ]
  %44 = phi i32 [ %31, %39 ], [ %69, %116 ]
  %45 = phi ptr [ %36, %39 ], [ %118, %116 ]
  br label %46

46:                                               ; preds = %50, %42
  %47 = phi ptr [ %45, %42 ], [ %51, %50 ]
  %48 = phi i64 [ 0, %42 ], [ %52, %50 ]
  %49 = load i16, ptr %47, align 2, !tbaa !46
  switch i16 %49, label %.loopexit4 [
    i16 92, label %50
    i16 34, label %53
  ]

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %52 = add i64 %48, 1
  br label %46, !llvm.loop !54

53:                                               ; preds = %46
  %54 = and i64 %48, 1
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %64

56:                                               ; preds = %53
  %57 = icmp eq i32 %44, 0
  br i1 %57, label %62, label %58

58:                                               ; preds = %56
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %60 = load i16, ptr %59, align 2, !tbaa !46
  %61 = icmp eq i16 %60, 34
  br i1 %61, label %64, label %62

62:                                               ; preds = %58, %56
  %63 = zext i1 %57 to i32
  br label %64

64:                                               ; preds = %58, %62, %53
  %65 = phi i32 [ %44, %53 ], [ %63, %62 ], [ 1, %58 ]
  %66 = phi ptr [ %47, %53 ], [ %47, %62 ], [ %59, %58 ]
  %67 = phi i1 [ %41, %53 ], [ false, %62 ], [ %41, %58 ]
  %68 = sdiv i64 %48, 2
  br label %.loopexit4

.loopexit4:                                       ; preds = %46, %64
  %69 = phi i32 [ %65, %64 ], [ %44, %46 ]
  %70 = phi ptr [ %66, %64 ], [ %47, %46 ]
  %71 = phi i1 [ %67, %64 ], [ %41, %46 ]
  %72 = phi i64 [ %68, %64 ], [ %48, %46 ]
  %73 = icmp sgt i64 %72, 0
  br i1 %73, label %74, label %.loopexit

74:                                               ; preds = %.loopexit4
  %75 = and i64 %72, 1
  %76 = icmp eq i64 %75, 0
  br i1 %76, label %86, label %77

77:                                               ; preds = %74
  br i1 %41, label %78, label %83

78:                                               ; preds = %77
  br i1 %6, label %81, label %79

79:                                               ; preds = %78
  %80 = getelementptr inbounds i16, ptr %2, i64 %43
  store i16 92, ptr %80, align 2, !tbaa !46
  br label %81

81:                                               ; preds = %79, %78
  %82 = add i64 %43, 1
  store i64 %82, ptr %3, align 8, !tbaa !45
  br label %83

83:                                               ; preds = %81, %77
  %84 = phi i64 [ %43, %77 ], [ %82, %81 ]
  %85 = add nsw i64 %72, -1
  br label %86

86:                                               ; preds = %83, %74
  %87 = phi i64 [ %43, %74 ], [ %84, %83 ]
  %88 = phi i64 [ %72, %74 ], [ %85, %83 ]
  %89 = phi i64 [ poison, %74 ], [ %84, %83 ]
  %90 = icmp eq i64 %72, 1
  br i1 %90, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %86, %101
  %91 = phi i64 [ %102, %101 ], [ %87, %86 ]
  %92 = phi i64 [ %103, %101 ], [ %88, %86 ]
  br i1 %41, label %93, label %101

93:                                               ; preds = %.preheader
  br i1 %6, label %.thread3, label %95

.thread3:                                         ; preds = %93
  %94 = add i64 %91, 1
  br label %99

95:                                               ; preds = %93
  %96 = getelementptr inbounds i16, ptr %2, i64 %91
  store i16 92, ptr %96, align 2, !tbaa !46
  %97 = add i64 %91, 1
  %98 = getelementptr inbounds i16, ptr %2, i64 %97
  store i16 92, ptr %98, align 2, !tbaa !46
  br label %99

99:                                               ; preds = %.thread3, %95
  %.sink = phi i64 [ %94, %.thread3 ], [ %97, %95 ]
  %100 = add i64 %.sink, 1
  store i64 %100, ptr %3, align 8, !tbaa !45
  br label %101

101:                                              ; preds = %.preheader, %99
  %102 = phi i64 [ %100, %99 ], [ %91, %.preheader ]
  %103 = add nsw i64 %92, -2
  %104 = icmp sgt i64 %92, 2
  br i1 %104, label %.preheader, label %.loopexit, !llvm.loop !55

.loopexit:                                        ; preds = %101, %86, %.loopexit4
  %105 = phi i64 [ %43, %.loopexit4 ], [ %89, %86 ], [ %102, %101 ]
  %106 = load i16, ptr %70, align 2, !tbaa !46
  %.not.not.not = icmp eq i16 %106, 0
  br i1 %.not.not.not, label %.loopexit107, label %107, !llvm.loop !56

107:                                              ; preds = %.loopexit
  %108 = icmp eq i32 %69, 0
  br i1 %108, label %109, label %110

109:                                              ; preds = %107
  switch i16 %106, label %110 [
    i16 32, label %.loopexit107
    i16 9, label %.loopexit107
  ], !llvm.loop !56

110:                                              ; preds = %109, %107
  br i1 %71, label %111, label %116

111:                                              ; preds = %110
  br i1 %6, label %114, label %112

112:                                              ; preds = %111
  %113 = getelementptr inbounds i16, ptr %2, i64 %105
  store i16 %106, ptr %113, align 2, !tbaa !46
  br label %114

114:                                              ; preds = %111, %112
  %115 = add i64 %105, 1
  store i64 %115, ptr %3, align 8, !tbaa !45
  br label %116

116:                                              ; preds = %110, %114
  %117 = phi i64 [ %115, %114 ], [ %105, %110 ]
  %118 = getelementptr inbounds nuw i8, ptr %70, i64 2
  br label %42, !llvm.loop !57

119:                                              ; preds = %34
  %120 = add i64 %32, 1
  ret i64 %120
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_args_get(i64 noundef %0) local_unnamed_addr #3 {
  %2 = alloca i64, align 8
  %3 = tail call ptr @GetCommandLineW() #27
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #27
  %4 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef null, ptr noundef %2)
  %5 = icmp slt i64 %0, 0
  br i1 %5, label %11, label %6

6:                                                ; preds = %1
  %7 = icmp sge i64 %0, %4
  %8 = load i64, ptr %2, align 8
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %7, i1 true, i1 %9
  br i1 %10, label %11, label %15

11:                                               ; preds = %6, %1
  %12 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !38
  store i8 0, ptr %14, align 1, !tbaa !43
  store i64 0, ptr %12, align 8, !tbaa !44
  br label %49

15:                                               ; preds = %6
  %16 = icmp slt i64 %8, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.35, i64 noundef range(i64 1, 0) %8) #27
  unreachable

18:                                               ; preds = %15
  %19 = shl nuw i64 %8, 1
  %20 = tail call ptr @bucle_pool_malloc(i64 noundef %19) #28
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.35) #27
  unreachable

23:                                               ; preds = %18
  %24 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef nonnull %20, ptr noundef %2)
  %25 = load i64, ptr %2, align 8, !tbaa !45
  %26 = trunc i64 %25 to i32
  %27 = icmp slt i32 %26, 1
  br i1 %27, label %33, label %28

28:                                               ; preds = %23
  %29 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %20, i32 noundef %26, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #27
  %30 = sext i32 %29 to i64
  %31 = icmp slt i32 %29, 0
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.35, i64 noundef range(i64 -2147483648, 2147483648) %30) #27
  unreachable

33:                                               ; preds = %23, %28
  %34 = phi i64 [ %30, %28 ], [ 0, %23 ]
  %35 = phi i32 [ %29, %28 ], [ 0, %23 ]
  %36 = tail call i64 @llvm.umax.i64(i64 range(i64 -2147483648, 2147483648) %34, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #28
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %33
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.35) #27
  unreachable

40:                                               ; preds = %33
  br i1 %27, label %43, label %41

41:                                               ; preds = %40
  %42 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %20, i32 noundef %26, ptr noundef nonnull %37, i32 noundef %35, ptr noundef null, ptr noundef null) #27
  br label %43

43:                                               ; preds = %40, %41
  %44 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %34)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  %46 = load ptr, ptr %45, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %46, ptr nonnull readonly align 1 %37, i64 %34, i1 false)
  %47 = load ptr, ptr %45, align 8, !tbaa !38
  %48 = getelementptr inbounds i8, ptr %47, i64 %34
  store i8 0, ptr %48, align 1, !tbaa !43
  store i64 %34, ptr %44, align 8, !tbaa !44
  tail call void @bucle_pool_free(ptr noundef nonnull %37)
  tail call void @bucle_pool_free(ptr noundef nonnull %20)
  br label %49

49:                                               ; preds = %43, %11
  %50 = phi ptr [ %12, %11 ], [ %44, %43 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #27
  ret ptr %50
}

declare dso_local i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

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
  %10 = load ptr, ptr %9, align 8, !tbaa !58
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !60
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !63
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !64
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !58
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !65
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !66
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !66
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !67
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !58
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !65
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !58
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !66
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !58
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !25
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !63
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !68
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !67
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !60
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !64
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !69
  store ptr %58, ptr %9, align 8, !tbaa !58
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !68
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !60
  store ptr %27, ptr %9, align 8, !tbaa !58
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !64
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !70
  store ptr %75, ptr %74, align 8, !tbaa !60
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !64
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !69
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !69
  store ptr %82, ptr %83, align 8, !tbaa !72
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
  store ptr null, ptr %91, align 8, !tbaa !72
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !74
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
  %5 = load i64, ptr %4, align 8, !tbaa !74
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !75

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.41) #30
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !72
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !60
  store ptr %15, ptr %9, align 8, !tbaa !70
  store ptr %9, ptr %14, align 8, !tbaa !60
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !69
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !69
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !67
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !58
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !60
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !64
  store i32 0, ptr %16, align 8, !tbaa !69
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !68
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !65
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !66
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !66
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !58
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !65
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !68
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !58
  store ptr %53, ptr %10, align 8, !tbaa !66
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !58
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !25
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !58
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !65
  store ptr %58, ptr %10, align 8, !tbaa !66
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !65
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !58
  store i32 1, ptr %31, align 8, !tbaa !68
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.55)
  tail call void @exit(i32 noundef 1) #29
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #31
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !74
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #23

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !74
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !75

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.42) #30
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !72
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #32
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !67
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

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #25

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { cold noreturn nounwind }
attributes #30 = { cold noreturn }
attributes #31 = { allocsize(0,1) }
attributes #32 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22}
!llvm.ident = !{!24}
!llvm.errno.tbaa = !{!25, !29}
!llvm.module.flags = !{!33, !34, !35, !36, !37}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C11, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C11, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_args_rt.c", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C11, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!24 = !{!"clang version 22.1.8"}
!25 = !{!26, !26, i64 0}
!26 = !{!"int", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C/C++ TBAA"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 1, !"wchar_size", i32 2}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 2}
!37 = !{i32 1, !"MaxTLSAlign", i32 65536}
!38 = !{!39, !41, i64 8}
!39 = !{!"BubasString", !40, i64 0, !41, i64 8}
!40 = !{!"long long", !27, i64 0}
!41 = !{!"p1 omnipotent char", !42, i64 0}
!42 = !{!"any pointer", !27, i64 0}
!43 = !{!27, !27, i64 0}
!44 = !{!39, !40, i64 0}
!45 = !{!40, !40, i64 0}
!46 = !{!47, !47, i64 0}
!47 = !{!"short", !27, i64 0}
!48 = distinct !{!48, !49, !50, !51}
!49 = !{!"llvm.loop.vectorize.width", i32 1}
!50 = !{!"llvm.loop.interleave.count", i32 1}
!51 = !{!"llvm.loop.unroll.runtime.disable"}
!52 = distinct !{!52, !53, !49, !50, !51}
!53 = !{!"llvm.loop.mustprogress"}
!54 = distinct !{!54, !53, !49, !50, !51}
!55 = distinct !{!55, !53, !49, !50, !51}
!56 = distinct !{!56, !49, !50, !51}
!57 = distinct !{!57, !49, !50, !51}
!58 = !{!59, !59, i64 0}
!59 = !{!"p1 _ZTS8PoolPage", !42, i64 0}
!60 = !{!61, !62, i64 16}
!61 = !{!"PoolPage", !59, i64 0, !59, i64 8, !62, i64 16, !41, i64 24, !41, i64 32, !26, i64 40, !26, i64 44, !26, i64 48}
!62 = !{!"p1 _ZTS8PoolFree", !42, i64 0}
!63 = !{!61, !41, i64 32}
!64 = !{!61, !41, i64 24}
!65 = !{!61, !59, i64 8}
!66 = !{!61, !59, i64 0}
!67 = !{!61, !26, i64 44}
!68 = !{!61, !26, i64 48}
!69 = !{!61, !26, i64 40}
!70 = !{!71, !62, i64 0}
!71 = !{!"PoolFree", !62, i64 0}
!72 = !{!73, !59, i64 0}
!73 = !{!"PoolHeader", !59, i64 0, !40, i64 8}
!74 = !{!73, !40, i64 8}
!75 = !{!"branch_weights", !"expected", i32 2000, i32 1}
