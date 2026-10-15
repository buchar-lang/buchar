; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.exact = global { i32, [4 x i8] } zeroinitializer
@__bucle.src.3.one = global { i32, [2 x i8] } zeroinitializer
@__bucle.src.8.oneempty = local_unnamed_addr global { i32, [2 x i8] } zeroinitializer
@__bucle.src.4.grow = global { i32, [6 x i8] } zeroinitializer
@.str.lit.21 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.31 = private unnamed_addr constant [3 x i8] c"de\00", align 1
@.str.lit.39 = private unnamed_addr constant [6 x i8] c"fghij\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.17 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.19 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.20 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.28 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.21, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 3, ptr %6, align 8, !tbaa !22
  store i32 6513249, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.exact, i64 4), align 4
  store i32 3, ptr @__bucle.src.5.exact, align 8, !tbaa !7
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %11 = icmp eq i64 %rc1.i, 0
  br i1 %11, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %12 = add i32 %tid.i, -1
  %13 = icmp ult i32 %12, 63
  br i1 %13, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.5.exact, i64 4)) #20
  %putchar.i = tail call i32 @putchar(i32 10)
  %17 = load i32, ptr @__bucle.src.5.exact, align 8, !tbaa !7
  %18 = zext i32 %17 to i64
  %19 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %18)
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %20 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !16
  store i8 120, ptr %22, align 1
  %23 = load ptr, ptr %21, align 8, !tbaa !16
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 1
  store i8 0, ptr %24, align 1, !tbaa !21
  store i64 1, ptr %20, align 8, !tbaa !22
  store i16 120, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.one, i64 4), align 4
  store i32 1, ptr @__bucle.src.3.one, align 8, !tbaa !7
  %hdr.i2 = getelementptr i8, ptr %20, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 8
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 8
  %25 = icmp eq i64 %rc1.i4, 0
  br i1 %25, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %bucle_arc_release.exit
  %tidp.i6 = getelementptr i8, ptr %20, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %26 = add i32 %tid.i7, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %28 = icmp eq ptr %desc.i12, null
  br i1 %28, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %29 = icmp eq ptr %dtor.i15, null
  br i1 %29, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  tail call void %dtor.i15(ptr nonnull %20)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i8
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.3.one, i64 4)) #20
  %putchar.i18 = tail call i32 @putchar(i32 10)
  %31 = load i32, ptr @__bucle.src.8.oneempty, align 8, !tbaa !7
  %32 = zext i32 %31 to i64
  %33 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %32)
  %putchar.i19 = tail call i32 @putchar(i32 10)
  %34 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %36, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.21, i64 3, i1 false)
  %37 = load ptr, ptr %35, align 8, !tbaa !16
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 3
  store i8 0, ptr %38, align 1, !tbaa !21
  store i64 3, ptr %34, align 8, !tbaa !22
  store i32 6513249, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.grow, i64 4), align 4
  store i32 3, ptr @__bucle.src.4.grow, align 8, !tbaa !7
  %hdr.i20 = getelementptr i8, ptr %34, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 8
  %39 = icmp eq i64 %rc1.i22, 0
  br i1 %39, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit17
  %tidp.i24 = getelementptr i8, ptr %34, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %40 = add i32 %tid.i25, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %42 = icmp eq ptr %desc.i30, null
  br i1 %42, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %43 = icmp eq ptr %dtor.i33, null
  br i1 %43, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %34)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit17, %skip_dtor.i26
  %44 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !16
  store i16 25956, ptr %46, align 1
  %47 = load ptr, ptr %45, align 8, !tbaa !16
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 2
  store i8 0, ptr %48, align 1, !tbaa !21
  store i64 2, ptr %44, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.4.grow, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.31, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.4.grow, align 8, !tbaa !7
  %hdr.i36 = getelementptr i8, ptr %44, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 8
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 8
  %49 = icmp eq i64 %rc1.i38, 0
  br i1 %49, label %do_free.i39, label %bucle_arc_release.exit51

do_free.i39:                                      ; preds = %bucle_arc_release.exit35
  %tidp.i40 = getelementptr i8, ptr %44, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %50 = add i32 %tid.i41, -1
  %51 = icmp ult i32 %50, 63
  br i1 %51, label %lookup_desc.i43, label %skip_dtor.i42

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %52 = icmp eq ptr %desc.i46, null
  br i1 %52, label %skip_dtor.i42, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %53 = icmp eq ptr %dtor.i49, null
  br i1 %53, label %skip_dtor.i42, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  tail call void %dtor.i49(ptr nonnull %44)
  br label %skip_dtor.i42

skip_dtor.i42:                                    ; preds = %call_dtor.i50, %read_dtor.i47, %lookup_desc.i43, %do_free.i39
  tail call void @free(ptr %hdr.i36)
  br label %bucle_arc_release.exit51

bucle_arc_release.exit51:                         ; preds = %bucle_arc_release.exit35, %skip_dtor.i42
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.4.grow, i64 4)) #20
  %putchar.i52 = tail call i32 @putchar(i32 10)
  %55 = load i32, ptr @__bucle.src.4.grow, align 8, !tbaa !7
  %56 = zext i32 %55 to i64
  %57 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %56)
  %putchar.i53 = tail call i32 @putchar(i32 10)
  %58 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %60, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.39, i64 5, i1 false)
  %61 = load ptr, ptr %59, align 8, !tbaa !16
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 5
  store i8 0, ptr %62, align 1, !tbaa !21
  store i64 5, ptr %58, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @__bucle.src.4.grow, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.39, i64 6, i1 false)
  store i32 5, ptr @__bucle.src.4.grow, align 8, !tbaa !7
  %hdr.i54 = getelementptr i8, ptr %58, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %rc1.i56 = add i64 %rc.i55, -1
  store i64 %rc1.i56, ptr %hdr.i54, align 8
  %63 = icmp eq i64 %rc1.i56, 0
  br i1 %63, label %do_free.i57, label %bucle_arc_release.exit69

do_free.i57:                                      ; preds = %bucle_arc_release.exit51
  %tidp.i58 = getelementptr i8, ptr %58, i64 -8
  %tid.i59 = load i32, ptr %tidp.i58, align 4
  %64 = add i32 %tid.i59, -1
  %65 = icmp ult i32 %64, 63
  br i1 %65, label %lookup_desc.i61, label %skip_dtor.i60

lookup_desc.i61:                                  ; preds = %do_free.i57
  %idx.i62 = zext nneg i32 %tid.i59 to i64
  %slot.i63 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62
  %desc.i64 = load ptr, ptr %slot.i63, align 8
  %66 = icmp eq ptr %desc.i64, null
  br i1 %66, label %skip_dtor.i60, label %read_dtor.i65

read_dtor.i65:                                    ; preds = %lookup_desc.i61
  %dtorp.i66 = getelementptr inbounds nuw i8, ptr %desc.i64, i64 16
  %dtor.i67 = load ptr, ptr %dtorp.i66, align 8
  %67 = icmp eq ptr %dtor.i67, null
  br i1 %67, label %skip_dtor.i60, label %call_dtor.i68

call_dtor.i68:                                    ; preds = %read_dtor.i65
  tail call void %dtor.i67(ptr nonnull %58)
  br label %skip_dtor.i60

skip_dtor.i60:                                    ; preds = %call_dtor.i68, %read_dtor.i65, %lookup_desc.i61, %do_free.i57
  tail call void @free(ptr %hdr.i54)
  br label %bucle_arc_release.exit69

bucle_arc_release.exit69:                         ; preds = %bucle_arc_release.exit51, %skip_dtor.i60
  %68 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.4.grow, i64 4)) #20
  %putchar.i70 = tail call i32 @putchar(i32 10)
  %69 = load i32, ptr @__bucle.src.4.grow, align 8, !tbaa !7
  %70 = zext i32 %69 to i64
  %71 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %70)
  %putchar.i71 = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #4 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  %hdr.i = tail call ptr @malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #20
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #20
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #21
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #20
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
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
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !23
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !23
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = add i64 %1, 1
  %9 = icmp slt i64 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #20
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !16
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #22
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #20
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !16
  store i64 %1, ptr %3, align 8, !tbaa !23
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #8 {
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
  store i32 %10, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.3) #20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #20
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.4) #20
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #20
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #18 {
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
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull %2) #20
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.17) #20
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %0) #20
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.28)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.2.19) #20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %0) #20
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.3.20) #20
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #20
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #19

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #19

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree nounwind }
attributes #20 = { nounwind }
attributes #21 = { allocsize(0) }
attributes #22 = { allocsize(1) }
attributes #23 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = !{!"clang version 22.1.8"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{!17, !19, i64 16}
!17 = !{!"BucleString", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !9, i64 0}
!19 = !{!"p1 omnipotent char", !20, i64 0}
!20 = !{!"any pointer", !9, i64 0}
!21 = !{!9, !9, i64 0}
!22 = !{!17, !18, i64 0}
!23 = !{!17, !18, i64 8}
