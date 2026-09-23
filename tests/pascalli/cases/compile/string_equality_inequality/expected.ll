; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.12 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.17 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.14 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %pascal_strings_init.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %3 = icmp ugt i32 %count.i.i, 63
  br i1 %3, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %2
  %4 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %4)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %2
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %5 = add nuw nsw i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.12, i64 5)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %7 = icmp eq i64 %rc.i, 0
  br i1 %7, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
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
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %12 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.12, i64 5)
  %hdr.i12 = getelementptr i8, ptr %12, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %13 = icmp eq i64 %rc.i13, 0
  br i1 %13, label %do_free.i17, label %bucle_arc_release.exit29

do_free.i17:                                      ; preds = %bucle_arc_release.exit
  %tidp.i18 = getelementptr i8, ptr %12, i64 -8
  %tid.i19 = load i32, ptr %tidp.i18, align 4
  %14 = add i32 %tid.i19, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i21, label %skip_dtor.i20

lookup_desc.i21:                                  ; preds = %do_free.i17
  %idx.i22 = zext nneg i32 %tid.i19 to i64
  %slot.i23 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i22
  %desc.i24 = load ptr, ptr %slot.i23, align 8
  %16 = icmp eq ptr %desc.i24, null
  br i1 %16, label %skip_dtor.i20, label %read_dtor.i25

read_dtor.i25:                                    ; preds = %lookup_desc.i21
  %dtorp.i26 = getelementptr inbounds nuw i8, ptr %desc.i24, i64 16
  %dtor.i27 = load ptr, ptr %dtorp.i26, align 8
  %17 = icmp eq ptr %dtor.i27, null
  br i1 %17, label %skip_dtor.i20, label %call_dtor.i28

call_dtor.i28:                                    ; preds = %read_dtor.i25
  tail call void %dtor.i27(ptr nonnull %12)
  br label %skip_dtor.i20

skip_dtor.i20:                                    ; preds = %call_dtor.i28, %read_dtor.i25, %lookup_desc.i21, %do_free.i17
  tail call void @free(ptr %hdr.i12)
  br label %bucle_arc_release.exit29

bucle_arc_release.exit29:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i20
  %18 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.17, i64 5)
  %hdr.i30 = getelementptr i8, ptr %18, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 4
  %19 = icmp eq i64 %rc.i31, 0
  br i1 %19, label %do_free.i35, label %bucle_arc_release.exit47

do_free.i35:                                      ; preds = %bucle_arc_release.exit29
  %tidp.i36 = getelementptr i8, ptr %18, i64 -8
  %tid.i37 = load i32, ptr %tidp.i36, align 4
  %20 = add i32 %tid.i37, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i39, label %skip_dtor.i38

lookup_desc.i39:                                  ; preds = %do_free.i35
  %idx.i40 = zext nneg i32 %tid.i37 to i64
  %slot.i41 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i40
  %desc.i42 = load ptr, ptr %slot.i41, align 8
  %22 = icmp eq ptr %desc.i42, null
  br i1 %22, label %skip_dtor.i38, label %read_dtor.i43

read_dtor.i43:                                    ; preds = %lookup_desc.i39
  %dtorp.i44 = getelementptr inbounds nuw i8, ptr %desc.i42, i64 16
  %dtor.i45 = load ptr, ptr %dtorp.i44, align 8
  %23 = icmp eq ptr %dtor.i45, null
  br i1 %23, label %skip_dtor.i38, label %call_dtor.i46

call_dtor.i46:                                    ; preds = %read_dtor.i43
  tail call void %dtor.i45(ptr nonnull %18)
  br label %skip_dtor.i38

skip_dtor.i38:                                    ; preds = %call_dtor.i46, %read_dtor.i43, %lookup_desc.i39, %do_free.i35
  tail call void @free(ptr %hdr.i30)
  br label %bucle_arc_release.exit47

bucle_arc_release.exit47:                         ; preds = %bucle_arc_release.exit29, %skip_dtor.i38
  %24 = load i64, ptr %6, align 8, !tbaa !14
  %25 = load i64, ptr %12, align 8, !tbaa !14
  %26 = icmp eq i64 %24, %25
  br i1 %26, label %pascal_string_eq.exit, label %if.merge1

pascal_string_eq.exit:                            ; preds = %bucle_arc_release.exit47
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %28 = load ptr, ptr %27, align 8, !tbaa !19
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !19
  %31 = tail call i32 @memcmp(ptr noundef %28, ptr noundef %30, i64 noundef %24)
  %.not = icmp eq i32 %31, 0
  br i1 %.not, label %if.then0, label %if.merge1

if.then0:                                         ; preds = %pascal_string_eq.exit
  %32 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 1)
  %putchar.i = tail call i32 @putchar(i32 10)
  %.pre = load i64, ptr %6, align 8, !tbaa !14
  br label %if.merge1

if.merge1:                                        ; preds = %bucle_arc_release.exit47, %if.then0, %pascal_string_eq.exit
  %33 = phi i64 [ %24, %bucle_arc_release.exit47 ], [ %.pre, %if.then0 ], [ %24, %pascal_string_eq.exit ]
  %34 = load i64, ptr %18, align 8, !tbaa !14
  %35 = icmp eq i64 %33, %34
  br i1 %35, label %pascal_string_eq.exit48, label %if.then2

pascal_string_eq.exit48:                          ; preds = %if.merge1
  %36 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %37 = load ptr, ptr %36, align 8, !tbaa !19
  %38 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %39 = load ptr, ptr %38, align 8, !tbaa !19
  %40 = tail call i32 @memcmp(ptr noundef %37, ptr noundef %39, i64 noundef %33)
  %.not99 = icmp eq i32 %40, 0
  br i1 %.not99, label %if.merge3, label %if.then2

if.then2:                                         ; preds = %if.merge1, %pascal_string_eq.exit48
  %41 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 1)
  %putchar.i49 = tail call i32 @putchar(i32 10)
  br label %if.merge3

if.merge3:                                        ; preds = %if.then2, %pascal_string_eq.exit48
  %rc.i51 = load i64, ptr %hdr.i, align 4
  %rc1.i52 = add i64 %rc.i51, -1
  store i64 %rc1.i52, ptr %hdr.i, align 4
  %42 = icmp eq i64 %rc1.i52, 0
  br i1 %42, label %do_free.i53, label %bucle_arc_release.exit65

do_free.i53:                                      ; preds = %if.merge3
  %tidp.i54 = getelementptr i8, ptr %6, i64 -8
  %tid.i55 = load i32, ptr %tidp.i54, align 4
  %43 = add i32 %tid.i55, -1
  %44 = icmp ult i32 %43, 63
  br i1 %44, label %lookup_desc.i57, label %skip_dtor.i56

lookup_desc.i57:                                  ; preds = %do_free.i53
  %idx.i58 = zext nneg i32 %tid.i55 to i64
  %slot.i59 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i58
  %desc.i60 = load ptr, ptr %slot.i59, align 8
  %45 = icmp eq ptr %desc.i60, null
  br i1 %45, label %skip_dtor.i56, label %read_dtor.i61

read_dtor.i61:                                    ; preds = %lookup_desc.i57
  %dtorp.i62 = getelementptr inbounds nuw i8, ptr %desc.i60, i64 16
  %dtor.i63 = load ptr, ptr %dtorp.i62, align 8
  %46 = icmp eq ptr %dtor.i63, null
  br i1 %46, label %skip_dtor.i56, label %call_dtor.i64

call_dtor.i64:                                    ; preds = %read_dtor.i61
  tail call void %dtor.i63(ptr nonnull %6)
  br label %skip_dtor.i56

skip_dtor.i56:                                    ; preds = %call_dtor.i64, %read_dtor.i61, %lookup_desc.i57, %do_free.i53
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit65

bucle_arc_release.exit65:                         ; preds = %if.merge3, %skip_dtor.i56
  %rc.i67 = load i64, ptr %hdr.i12, align 4
  %rc1.i68 = add i64 %rc.i67, -1
  store i64 %rc1.i68, ptr %hdr.i12, align 4
  %47 = icmp eq i64 %rc1.i68, 0
  br i1 %47, label %do_free.i69, label %bucle_arc_release.exit81

do_free.i69:                                      ; preds = %bucle_arc_release.exit65
  %tidp.i70 = getelementptr i8, ptr %12, i64 -8
  %tid.i71 = load i32, ptr %tidp.i70, align 4
  %48 = add i32 %tid.i71, -1
  %49 = icmp ult i32 %48, 63
  br i1 %49, label %lookup_desc.i73, label %skip_dtor.i72

lookup_desc.i73:                                  ; preds = %do_free.i69
  %idx.i74 = zext nneg i32 %tid.i71 to i64
  %slot.i75 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74
  %desc.i76 = load ptr, ptr %slot.i75, align 8
  %50 = icmp eq ptr %desc.i76, null
  br i1 %50, label %skip_dtor.i72, label %read_dtor.i77

read_dtor.i77:                                    ; preds = %lookup_desc.i73
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i76, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %51 = icmp eq ptr %dtor.i79, null
  br i1 %51, label %skip_dtor.i72, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %read_dtor.i77
  tail call void %dtor.i79(ptr nonnull %12)
  br label %skip_dtor.i72

skip_dtor.i72:                                    ; preds = %call_dtor.i80, %read_dtor.i77, %lookup_desc.i73, %do_free.i69
  tail call void @free(ptr %hdr.i12)
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %bucle_arc_release.exit65, %skip_dtor.i72
  %rc.i83 = load i64, ptr %hdr.i30, align 4
  %rc1.i84 = add i64 %rc.i83, -1
  store i64 %rc1.i84, ptr %hdr.i30, align 4
  %52 = icmp eq i64 %rc1.i84, 0
  br i1 %52, label %do_free.i85, label %bucle_arc_release.exit97

do_free.i85:                                      ; preds = %bucle_arc_release.exit81
  %tidp.i86 = getelementptr i8, ptr %18, i64 -8
  %tid.i87 = load i32, ptr %tidp.i86, align 4
  %53 = add i32 %tid.i87, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i89, label %skip_dtor.i88

lookup_desc.i89:                                  ; preds = %do_free.i85
  %idx.i90 = zext nneg i32 %tid.i87 to i64
  %slot.i91 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i90
  %desc.i92 = load ptr, ptr %slot.i91, align 8
  %55 = icmp eq ptr %desc.i92, null
  br i1 %55, label %skip_dtor.i88, label %read_dtor.i93

read_dtor.i93:                                    ; preds = %lookup_desc.i89
  %dtorp.i94 = getelementptr inbounds nuw i8, ptr %desc.i92, i64 16
  %dtor.i95 = load ptr, ptr %dtorp.i94, align 8
  %56 = icmp eq ptr %dtor.i95, null
  br i1 %56, label %skip_dtor.i88, label %call_dtor.i96

call_dtor.i96:                                    ; preds = %read_dtor.i93
  tail call void %dtor.i95(ptr nonnull %18)
  br label %skip_dtor.i88

skip_dtor.i88:                                    ; preds = %call_dtor.i96, %read_dtor.i93, %lookup_desc.i89, %do_free.i85
  tail call void @free(ptr %hdr.i30)
  br label %bucle_arc_release.exit97

bucle_arc_release.exit97:                         ; preds = %bucle_arc_release.exit81, %skip_dtor.i88
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !19
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %7

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %4 = icmp ugt i32 %count.i, 63
  br i1 %4, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %3
  %5 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %5)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %3
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add nuw nsw i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #14
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !20
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #14
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #15
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #14
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !19
  store i8 0, ptr %26, align 1, !tbaa !21
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !14
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @pascal_string_eq(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !14
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = icmp eq i64 %7, %12
  br i1 %13, label %14, label %28

14:                                               ; preds = %11
  br i1 %3, label %18, label %15

15:                                               ; preds = %14
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !19
  br label %18

18:                                               ; preds = %14, %15
  %19 = phi ptr [ %17, %15 ], [ @kPascalEmptyStringData, %14 ]
  br i1 %8, label %23, label %20

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !19
  br label %23

23:                                               ; preds = %18, %20
  %24 = phi ptr [ %22, %20 ], [ @kPascalEmptyStringData, %18 ]
  %25 = tail call i32 @memcmp(ptr noundef %19, ptr noundef %24, i64 noundef %7)
  %26 = icmp eq i32 %25, 0
  %27 = zext i1 %26 to i64
  br label %28

28:                                               ; preds = %11, %23
  %29 = phi i64 [ %27, %23 ], [ 0, %11 ]
  ret i64 %29
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #14
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #14
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #16
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind }
attributes #15 = { allocsize(0) }
attributes #16 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!4 = !{!"clang version 22.1.8"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{!15, !16, i64 0}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!15, !17, i64 16}
!20 = !{!15, !16, i64 8}
!21 = !{!7, !7, i64 0}
