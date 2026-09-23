; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@msg = external local_unnamed_addr global ptr
@.str.lit.3 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.13 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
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
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.3, i64 5)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %7 = add i64 %rc.i, 1
  store i64 %7, ptr %hdr.i, align 4
  %8 = load ptr, ptr @msg, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i3 = getelementptr i8, ptr %8, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i = add i64 %rc.i4, -1
  store i64 %rc1.i, ptr %hdr.i3, align 4
  %10 = icmp eq i64 %rc1.i, 0
  br i1 %10, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %8, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %11 = add i32 %tid.i, -1
  %12 = icmp ult i32 %11, 63
  br i1 %12, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %14 = icmp eq ptr %dtor.i, null
  br i1 %14, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %8)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i3)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @msg, align 8
  %rc.i7 = load i64, ptr %hdr.i, align 4
  %rc1.i8 = add i64 %rc.i7, -1
  store i64 %rc1.i8, ptr %hdr.i, align 4
  %15 = icmp eq i64 %rc1.i8, 0
  br i1 %15, label %do_free.i9, label %bucle_arc_release.exit21

do_free.i9:                                       ; preds = %bucle_arc_release.exit
  %tidp.i10 = getelementptr i8, ptr %6, i64 -8
  %tid.i11 = load i32, ptr %tidp.i10, align 4
  %16 = add i32 %tid.i11, -1
  %17 = icmp ult i32 %16, 63
  br i1 %17, label %lookup_desc.i13, label %skip_dtor.i12

lookup_desc.i13:                                  ; preds = %do_free.i9
  %idx.i14 = zext nneg i32 %tid.i11 to i64
  %slot.i15 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %18 = icmp eq ptr %desc.i16, null
  br i1 %18, label %skip_dtor.i12, label %read_dtor.i17

read_dtor.i17:                                    ; preds = %lookup_desc.i13
  %dtorp.i18 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i19 = load ptr, ptr %dtorp.i18, align 8
  %19 = icmp eq ptr %dtor.i19, null
  br i1 %19, label %skip_dtor.i12, label %call_dtor.i20

call_dtor.i20:                                    ; preds = %read_dtor.i17
  tail call void %dtor.i19(ptr nonnull %6)
  br label %skip_dtor.i12

skip_dtor.i12:                                    ; preds = %call_dtor.i20, %read_dtor.i17, %lookup_desc.i13, %do_free.i9
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit21

bucle_arc_release.exit21:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i12
  %20 = load ptr, ptr @msg, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %write_cstr.exit, label %22

22:                                               ; preds = %bucle_arc_release.exit21
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !14
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit21, %22
  %25 = phi ptr [ %24, %22 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit21 ]
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %25) #13
  %putchar.i = tail call i32 @putchar(i32 10)
  %27 = load ptr, ptr @msg, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %write_cstr.exit
  %hdr.i22 = getelementptr i8, ptr %27, i64 -16
  %rc.i23 = load i64, ptr %hdr.i22, align 4
  %29 = add i64 %rc.i23, 1
  store i64 %29, ptr %hdr.i22, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %write_cstr.exit, %do_retain.i
  %30 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.13, i64 5)
  %hdr.i25 = getelementptr i8, ptr %30, i64 -16
  %rc.i26 = load i64, ptr %hdr.i25, align 4
  %31 = add i64 %rc.i26, 1
  store i64 %31, ptr %hdr.i25, align 4
  %32 = load ptr, ptr @msg, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %bucle_arc_release.exit43, label %do_release.i27

do_release.i27:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i28 = getelementptr i8, ptr %32, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %34 = icmp eq i64 %rc1.i30, 0
  br i1 %34, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %do_release.i27
  %tidp.i32 = getelementptr i8, ptr %32, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %35 = add i32 %tid.i33, -1
  %36 = icmp ult i32 %35, 63
  br i1 %36, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %37 = icmp eq ptr %desc.i38, null
  br i1 %37, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %38 = icmp eq ptr %dtor.i41, null
  br i1 %38, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %32)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_retain.exit, %do_release.i27, %skip_dtor.i34
  store ptr %30, ptr @msg, align 8
  %rc.i46 = load i64, ptr %hdr.i25, align 4
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i25, align 4
  %39 = icmp eq i64 %rc1.i47, 0
  br i1 %39, label %do_free.i48, label %bucle_arc_release.exit60

do_free.i48:                                      ; preds = %bucle_arc_release.exit43
  %tidp.i49 = getelementptr i8, ptr %30, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %40 = add i32 %tid.i50, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i52, label %skip_dtor.i51

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %42 = icmp eq ptr %desc.i55, null
  br i1 %42, label %skip_dtor.i51, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %43 = icmp eq ptr %dtor.i58, null
  br i1 %43, label %skip_dtor.i51, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %30)
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i59, %read_dtor.i56, %lookup_desc.i52, %do_free.i48
  tail call void @free(ptr %hdr.i25)
  br label %bucle_arc_release.exit60

bucle_arc_release.exit60:                         ; preds = %bucle_arc_release.exit43, %skip_dtor.i51
  %44 = load ptr, ptr @msg, align 8
  %45 = icmp eq ptr %44, null
  br i1 %45, label %write_cstr.exit61, label %46

46:                                               ; preds = %bucle_arc_release.exit60
  %47 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !14
  br label %write_cstr.exit61

write_cstr.exit61:                                ; preds = %bucle_arc_release.exit60, %46
  %49 = phi ptr [ %48, %46 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit60 ]
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %49) #13
  %putchar.i62 = tail call i32 @putchar(i32 10)
  br i1 %28, label %bucle_arc_release.exit81.critedge, label %write_cstr.exit63

write_cstr.exit63:                                ; preds = %write_cstr.exit61
  %51 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !14
  %53 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %52) #13
  %putchar.i64 = tail call i32 @putchar(i32 10)
  tail call void @strstore_final()
  %hdr.i66 = getelementptr i8, ptr %27, i64 -16
  %rc.i67 = load i64, ptr %hdr.i66, align 8
  %rc1.i68 = add i64 %rc.i67, -1
  store i64 %rc1.i68, ptr %hdr.i66, align 8
  %54 = icmp eq i64 %rc1.i68, 0
  br i1 %54, label %do_free.i69, label %bucle_arc_release.exit81

do_free.i69:                                      ; preds = %write_cstr.exit63
  %tidp.i70 = getelementptr i8, ptr %27, i64 -8
  %tid.i71 = load i32, ptr %tidp.i70, align 4
  %55 = add i32 %tid.i71, -1
  %56 = icmp ult i32 %55, 63
  br i1 %56, label %lookup_desc.i73, label %skip_dtor.i72

lookup_desc.i73:                                  ; preds = %do_free.i69
  %idx.i74 = zext nneg i32 %tid.i71 to i64
  %slot.i75 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74
  %desc.i76 = load ptr, ptr %slot.i75, align 8
  %57 = icmp eq ptr %desc.i76, null
  br i1 %57, label %skip_dtor.i72, label %read_dtor.i77

read_dtor.i77:                                    ; preds = %lookup_desc.i73
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i76, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %58 = icmp eq ptr %dtor.i79, null
  br i1 %58, label %skip_dtor.i72, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %read_dtor.i77
  tail call void %dtor.i79(ptr nonnull %27)
  br label %skip_dtor.i72

skip_dtor.i72:                                    ; preds = %call_dtor.i80, %read_dtor.i77, %lookup_desc.i73, %do_free.i69
  tail call void @free(ptr %hdr.i66)
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81.critedge:                ; preds = %write_cstr.exit61
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @kPascalEmptyStringData) #13
  %putchar.i64.c = tail call i32 @putchar(i32 10)
  tail call void @strstore_final()
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %bucle_arc_release.exit81.critedge, %write_cstr.exit63, %skip_dtor.i72
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

declare void @strstore_final() local_unnamed_addr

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
  %3 = load ptr, ptr %2, align 8, !tbaa !14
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #13
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #13
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #14
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #13
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %26, align 1, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !20
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !21
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #13
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #11 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #13
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #13
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #15
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #13
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #13
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #13
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef %1) #13
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #15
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
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind }
attributes #14 = { allocsize(0) }
attributes #15 = { cold noreturn nounwind }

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
!14 = !{!15, !17, i64 16}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!15, !16, i64 8}
!20 = !{!7, !7, i64 0}
!21 = !{!15, !16, i64 0}
