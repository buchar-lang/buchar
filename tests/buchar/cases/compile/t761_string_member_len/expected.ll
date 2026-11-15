; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.5.fixed = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@__bucle.src.6.values = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.3 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.8 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.3.72 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4.73 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6.91 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.92 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8.93 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.100 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.103 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.106 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.111 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.112 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.113 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.115 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.124 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.125 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.126 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.127 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.1.s, align 8
  %0 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %2, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.3, i64 3, i1 false)
  %3 = load ptr, ptr %1, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 3
  store i8 0, ptr %4, align 1, !tbaa !27
  store i64 3, ptr %0, align 8, !tbaa !28
  store ptr %0, ptr @__bucle.src.1.s, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.8, i64 6, i1 false)
  store i32 5, ptr @__bucle.src.5.fixed, align 8, !tbaa !13
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.6.values, i8 0, i64 16, i1 false)
  %5 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !22
  store i8 120, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !22
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 1
  store i8 0, ptr %9, align 1, !tbaa !27
  store i64 1, ptr %5, align 8, !tbaa !28
  store ptr %5, ptr @__bucle.src.6.values, align 8
  %10 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 4)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !22
  store i32 1920298854, ptr %12, align 1
  %13 = load ptr, ptr %11, align 8, !tbaa !22
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 4
  store i8 0, ptr %14, align 1, !tbaa !27
  store i64 4, ptr %10, align 8, !tbaa !28
  store ptr %10, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  %15 = load ptr, ptr @__bucle.src.1.s, align 8
  %16 = load i64, ptr %15, align 8, !tbaa !28
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %16) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %18 = load i32, ptr @__bucle.src.5.fixed, align 8, !tbaa !13
  %19 = zext i32 %18 to i64
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %19) #27
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %21 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  %22 = load i64, ptr %21, align 8, !tbaa !28
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %22) #27
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = load i64, ptr %24, align 8, !tbaa !28
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %25) #27
  %putchar.i3 = tail call i32 @putchar(i32 10)
  %27 = load ptr, ptr @__bucle.src.1.s, align 8
  %28 = load i64, ptr %27, align 8, !tbaa !28
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %28) #27
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %30 = load ptr, ptr @__bucle.src.1.s, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i = getelementptr i8, ptr %30, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %32 = icmp eq i64 %rc1.i, 0
  br i1 %32, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %30, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %33 = add i32 %tid.i, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %35 = icmp eq ptr %desc.i, null
  br i1 %35, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %36 = icmp eq ptr %dtor.i, null
  br i1 %36, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %30)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  %37 = load ptr, ptr @__bucle.src.6.values, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit
  %hdr.i.i = getelementptr i8, ptr %37, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %39 = icmp eq i64 %rc1.i.i, 0
  br i1 %39, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %37, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %40 = add i32 %tid.i.i, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %42 = icmp eq ptr %desc.i.i, null
  br i1 %42, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %43 = icmp eq ptr %dtor.i.i, null
  br i1 %43, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %37)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_release.exit
  %44 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  %45 = icmp eq ptr %44, null
  br i1 %45, label %__arc_elem_witness_array_string_2.exit, label %do_release.i1.i

do_release.i1.i:                                  ; preds = %bucle_arc_release.exit.i
  %hdr.i2.i = getelementptr i8, ptr %44, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %rc1.i4.i = add i64 %rc.i3.i, -1
  store i64 %rc1.i4.i, ptr %hdr.i2.i, align 4
  %46 = icmp eq i64 %rc1.i4.i, 0
  br i1 %46, label %do_free.i5.i, label %__arc_elem_witness_array_string_2.exit

do_free.i5.i:                                     ; preds = %do_release.i1.i
  %tidp.i6.i = getelementptr i8, ptr %44, i64 -8
  %tid.i7.i = load i32, ptr %tidp.i6.i, align 4
  %47 = add i32 %tid.i7.i, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i9.i, label %skip_dtor.i8.i

lookup_desc.i9.i:                                 ; preds = %do_free.i5.i
  %idx.i10.i = zext nneg i32 %tid.i7.i to i64
  %slot.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10.i
  %desc.i12.i = load ptr, ptr %slot.i11.i, align 8
  %49 = icmp eq ptr %desc.i12.i, null
  br i1 %49, label %skip_dtor.i8.i, label %read_dtor.i13.i

read_dtor.i13.i:                                  ; preds = %lookup_desc.i9.i
  %dtorp.i14.i = getelementptr inbounds nuw i8, ptr %desc.i12.i, i64 16
  %dtor.i15.i = load ptr, ptr %dtorp.i14.i, align 8
  %50 = icmp eq ptr %dtor.i15.i, null
  br i1 %50, label %skip_dtor.i8.i, label %call_dtor.i16.i

call_dtor.i16.i:                                  ; preds = %read_dtor.i13.i
  tail call void %dtor.i15.i(ptr nonnull %44)
  br label %skip_dtor.i8.i

skip_dtor.i8.i:                                   ; preds = %call_dtor.i16.i, %read_dtor.i13.i, %lookup_desc.i9.i, %do_free.i5.i
  tail call void @bucle_pool_free(ptr %hdr.i2.i)
  br label %__arc_elem_witness_array_string_2.exit

__arc_elem_witness_array_string_2.exit:           ; preds = %bucle_arc_release.exit.i, %do_release.i1.i, %skip_dtor.i8.i
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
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
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #9 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !13
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4, !tbaa !13
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %0) #27
  unreachable

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %0, 56
  %14 = and i64 %13, 9223372036854775792
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %15 = icmp eq i32 %9, 0
  %16 = icmp uge i32 %9, %count.i5
  %17 = or i1 %15, %16
  br i1 %17, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %9 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %14)
  %19 = icmp eq ptr %hdr.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %21, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %22 = icmp eq ptr %payload.i, null
  br i1 %22, label %bucle_arc_alloc_sized.exit.thread, label %23

bucle_arc_alloc_sized.exit.thread:                ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #27
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !28
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !29
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !22
  store i8 0, ptr %26, align 8, !tbaa !27
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #10 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !22
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !27
  store i64 %1, ptr %3, align 8, !tbaa !28
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i64, ptr %0, align 8, !tbaa !28
  ret i64 %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i64, ptr %0, align 8, !tbaa !28
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #16 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !29
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !22
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !27
  store i64 %1, ptr %3, align 8, !tbaa !28
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !29
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %buchar_string_reserve.exit

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !22
  %9 = icmp ugt i64 %1, 9223372036854775791
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %1) #27
  unreachable

11:                                               ; preds = %6
  %12 = and i64 %1, 9223372036854775792
  %13 = add nuw nsw i64 %12, 16
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %8, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %11
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef %13) #28
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #27
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %7, align 8, !tbaa !22
  %22 = load i64, ptr %0, align 8, !tbaa !28
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %11
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %8, i64 noundef range(i64 0, -15) %13) #29
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #27
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %7, align 8, !tbaa !22
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !29
  br label %buchar_string_reserve.exit

buchar_string_reserve.exit:                       ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !13
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %8, ptr align 1 %2, i64 %9, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4, !tbaa !13
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.3.72) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.4.73) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.124)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #19 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #5 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #18 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.6.91) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %0) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.7.92) #27
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %1) #27
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.8.93) #27
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %9) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.124)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.100) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.125)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.2.113) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.3.103) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.126)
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
  %10 = load ptr, ptr %9, align 8, !tbaa !30
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !32
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !35
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !36
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !30
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !37
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !38
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !38
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !39
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !30
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !37
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !30
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !38
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !30
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !13
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !13
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !35
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !40
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !39
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !32
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !36
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !41
  store ptr %58, ptr %9, align 8, !tbaa !30
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !40
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !32
  store ptr %27, ptr %9, align 8, !tbaa !30
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !36
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !42
  store ptr %75, ptr %74, align 8, !tbaa !32
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !36
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !41
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !41
  store ptr %82, ptr %83, align 8, !tbaa !44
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
  store ptr null, ptr %91, align 8, !tbaa !44
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !46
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
  %5 = load i64, ptr %4, align 8, !tbaa !46
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !47

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.111) #31
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !32
  store ptr %15, ptr %9, align 8, !tbaa !42
  store ptr %9, ptr %14, align 8, !tbaa !32
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !41
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !41
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !39
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !30
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !32
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !36
  store i32 0, ptr %16, align 8, !tbaa !41
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !40
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !37
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !38
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !38
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !30
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !37
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !13
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !30
  store ptr %53, ptr %10, align 8, !tbaa !38
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !30
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !13
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !30
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !37
  store ptr %58, ptr %10, align 8, !tbaa !38
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !37
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !30
  store i32 1, ptr %31, align 8, !tbaa !40
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef nonnull @.str.2.113) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.115, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.127)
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #32
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !46
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #24

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !46
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !47

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.112) #31
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !44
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
  %28 = load i32, ptr %27, align 4, !tbaa !39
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { allocsize(1) }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { cold noreturn }
attributes #32 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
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
!22 = !{!23, !25, i64 16}
!23 = !{!"BucleString", !24, i64 0, !24, i64 8, !25, i64 16}
!24 = !{!"long long", !15, i64 0}
!25 = !{!"p1 omnipotent char", !26, i64 0}
!26 = !{!"any pointer", !15, i64 0}
!27 = !{!15, !15, i64 0}
!28 = !{!23, !24, i64 0}
!29 = !{!23, !24, i64 8}
!30 = !{!31, !31, i64 0}
!31 = !{!"p1 _ZTS8PoolPage", !26, i64 0}
!32 = !{!33, !34, i64 16}
!33 = !{!"PoolPage", !31, i64 0, !31, i64 8, !34, i64 16, !25, i64 24, !25, i64 32, !14, i64 40, !14, i64 44, !14, i64 48}
!34 = !{!"p1 _ZTS8PoolFree", !26, i64 0}
!35 = !{!33, !25, i64 32}
!36 = !{!33, !25, i64 24}
!37 = !{!33, !31, i64 8}
!38 = !{!33, !31, i64 0}
!39 = !{!33, !14, i64 44}
!40 = !{!33, !14, i64 48}
!41 = !{!33, !14, i64 40}
!42 = !{!43, !34, i64 0}
!43 = !{!"PoolFree", !34, i64 0}
!44 = !{!45, !31, i64 0}
!45 = !{!"PoolHeader", !31, i64 0, !24, i64 8}
!46 = !{!45, !24, i64 8}
!47 = !{!"branch_weights", !"expected", i32 2000, i32 1}
