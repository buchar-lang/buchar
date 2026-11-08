; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.calls = local_unnamed_addr global i64 0
@__bucle.src.1.g = local_unnamed_addr global ptr null
@.str.lit.100 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.24 = private unnamed_addr constant [7 x i8] c"hello \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.11 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.16 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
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
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %putchar.i = tail call i32 @putchar(i32 10)
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.100, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !14
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !19
  store i64 5, ptr %8, align 8, !tbaa !20
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %13 = add i64 %rc.i.i, 2
  store i64 %13, ptr %hdr.i.i, align 8
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %16, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.24, i64 6, i1 false)
  %17 = load ptr, ptr %15, align 8, !tbaa !14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 6
  store i8 0, ptr %18, align 1, !tbaa !19
  store i64 6, ptr %14, align 8, !tbaa !20
  %19 = load i64, ptr %8, align 8, !tbaa !20
  %20 = add i64 %19, 6
  %21 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %20)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !14
  %24 = load ptr, ptr %15, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %23, ptr noundef nonnull align 1 dereferenceable(6) %24, i64 6, i1 false)
  %25 = load ptr, ptr %22, align 8, !tbaa !14
  %26 = load ptr, ptr %9, align 8, !tbaa !14
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 6
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %27, ptr align 1 %26, i64 %19, i1 false)
  %28 = load ptr, ptr %22, align 8, !tbaa !14
  %29 = getelementptr inbounds i8, ptr %28, i64 %20
  store i8 0, ptr %29, align 1, !tbaa !19
  store i64 %20, ptr %21, align 8, !tbaa !20
  %hdr.i5.i = getelementptr i8, ptr %21, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 8
  %30 = icmp eq i64 %rc.i6.i, 0
  br i1 %30, label %do_free.i.i28, label %bucle_arc_release.exit.i27

do_free.i.i28:                                    ; preds = %pascal_strings_init.exit
  %tidp.i.i29 = getelementptr i8, ptr %21, i64 -8
  %tid.i.i30 = load i32, ptr %tidp.i.i29, align 4
  %31 = add i32 %tid.i.i30, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i.i32, label %skip_dtor.i.i31

lookup_desc.i.i32:                                ; preds = %do_free.i.i28
  %idx.i.i33 = zext nneg i32 %tid.i.i30 to i64
  %slot.i.i34 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i33
  %desc.i.i35 = load ptr, ptr %slot.i.i34, align 8
  %33 = icmp eq ptr %desc.i.i35, null
  br i1 %33, label %skip_dtor.i.i31, label %read_dtor.i.i36

read_dtor.i.i36:                                  ; preds = %lookup_desc.i.i32
  %dtorp.i.i37 = getelementptr inbounds nuw i8, ptr %desc.i.i35, i64 16
  %dtor.i.i38 = load ptr, ptr %dtorp.i.i37, align 8
  %34 = icmp eq ptr %dtor.i.i38, null
  br i1 %34, label %skip_dtor.i.i31, label %call_dtor.i.i39

call_dtor.i.i39:                                  ; preds = %read_dtor.i.i36
  tail call void %dtor.i.i38(ptr nonnull %21)
  br label %skip_dtor.i.i31

skip_dtor.i.i31:                                  ; preds = %call_dtor.i.i39, %read_dtor.i.i36, %lookup_desc.i.i32, %do_free.i.i28
  tail call void @free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit.i27

bucle_arc_release.exit.i27:                       ; preds = %skip_dtor.i.i31, %pascal_strings_init.exit
  %hdr.i9.i = getelementptr i8, ptr %14, i64 -16
  %rc.i10.i = load i64, ptr %hdr.i9.i, align 4
  %rc1.i11.i = add i64 %rc.i10.i, -1
  store i64 %rc1.i11.i, ptr %hdr.i9.i, align 4
  %35 = icmp eq i64 %rc1.i11.i, 0
  br i1 %35, label %do_free.i12.i, label %bucle_arc_release.exit24.i

do_free.i12.i:                                    ; preds = %bucle_arc_release.exit.i27
  %tidp.i13.i = getelementptr i8, ptr %14, i64 -8
  %tid.i14.i = load i32, ptr %tidp.i13.i, align 4
  %36 = add i32 %tid.i14.i, -1
  %37 = icmp ult i32 %36, 63
  br i1 %37, label %lookup_desc.i16.i, label %skip_dtor.i15.i

lookup_desc.i16.i:                                ; preds = %do_free.i12.i
  %idx.i17.i = zext nneg i32 %tid.i14.i to i64
  %slot.i18.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i17.i
  %desc.i19.i = load ptr, ptr %slot.i18.i, align 8
  %38 = icmp eq ptr %desc.i19.i, null
  br i1 %38, label %skip_dtor.i15.i, label %read_dtor.i20.i

read_dtor.i20.i:                                  ; preds = %lookup_desc.i16.i
  %dtorp.i21.i = getelementptr inbounds nuw i8, ptr %desc.i19.i, i64 16
  %dtor.i22.i = load ptr, ptr %dtorp.i21.i, align 8
  %39 = icmp eq ptr %dtor.i22.i, null
  br i1 %39, label %skip_dtor.i15.i, label %call_dtor.i23.i

call_dtor.i23.i:                                  ; preds = %read_dtor.i20.i
  tail call void %dtor.i22.i(ptr nonnull %14)
  br label %skip_dtor.i15.i

skip_dtor.i15.i:                                  ; preds = %call_dtor.i23.i, %read_dtor.i20.i, %lookup_desc.i16.i, %do_free.i12.i
  tail call void @free(ptr %hdr.i9.i)
  br label %bucle_arc_release.exit24.i

bucle_arc_release.exit24.i:                       ; preds = %skip_dtor.i15.i, %bucle_arc_release.exit.i27
  %rc.i26.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i27.i = add i64 %rc.i26.i, -1
  store i64 %rc1.i27.i, ptr %hdr.i.i, align 4
  %40 = icmp eq i64 %rc1.i27.i, 0
  br i1 %40, label %do_free.i28.i, label %__bucle.src.5.greet.exit

do_free.i28.i:                                    ; preds = %bucle_arc_release.exit24.i
  %tidp.i29.i = getelementptr i8, ptr %8, i64 -8
  %tid.i30.i = load i32, ptr %tidp.i29.i, align 4
  %41 = add i32 %tid.i30.i, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i32.i, label %skip_dtor.i31.i

lookup_desc.i32.i:                                ; preds = %do_free.i28.i
  %idx.i33.i = zext nneg i32 %tid.i30.i to i64
  %slot.i34.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i33.i
  %desc.i35.i = load ptr, ptr %slot.i34.i, align 8
  %43 = icmp eq ptr %desc.i35.i, null
  br i1 %43, label %skip_dtor.i31.i, label %read_dtor.i36.i

read_dtor.i36.i:                                  ; preds = %lookup_desc.i32.i
  %dtorp.i37.i = getelementptr inbounds nuw i8, ptr %desc.i35.i, i64 16
  %dtor.i38.i = load ptr, ptr %dtorp.i37.i, align 8
  %44 = icmp eq ptr %dtor.i38.i, null
  br i1 %44, label %skip_dtor.i31.i, label %call_dtor.i39.i

call_dtor.i39.i:                                  ; preds = %read_dtor.i36.i
  tail call void %dtor.i38.i(ptr nonnull %8)
  br label %skip_dtor.i31.i

skip_dtor.i31.i:                                  ; preds = %call_dtor.i39.i, %read_dtor.i36.i, %lookup_desc.i32.i, %do_free.i28.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.5.greet.exit

__bucle.src.5.greet.exit:                         ; preds = %bucle_arc_release.exit24.i, %skip_dtor.i31.i
  %45 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !14
  store i8 33, ptr %47, align 1
  %48 = load ptr, ptr %46, align 8, !tbaa !14
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 1
  store i8 0, ptr %49, align 1, !tbaa !19
  store i64 1, ptr %45, align 8, !tbaa !20
  %50 = load i64, ptr %21, align 8, !tbaa !20
  %51 = add i64 %50, 1
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %51)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !14
  %55 = load ptr, ptr %22, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr align 1 %55, i64 %50, i1 false)
  %56 = load ptr, ptr %53, align 8, !tbaa !14
  %57 = load ptr, ptr %46, align 8, !tbaa !14
  %58 = getelementptr inbounds i8, ptr %56, i64 %50
  %59 = load i8, ptr %57, align 1
  store i8 %59, ptr %58, align 1
  %60 = load ptr, ptr %53, align 8, !tbaa !14
  %61 = getelementptr inbounds i8, ptr %60, i64 %51
  store i8 0, ptr %61, align 1, !tbaa !19
  store i64 %51, ptr %52, align 8, !tbaa !20
  %hdr.i6.i = getelementptr i8, ptr %52, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 8
  %62 = icmp eq i64 %rc.i7.i, 0
  br i1 %62, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %__bucle.src.5.greet.exit
  %tidp.i.i = getelementptr i8, ptr %52, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %63 = add i32 %tid.i.i, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i2 = zext nneg i32 %tid.i.i to i64
  %slot.i.i3 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i2
  %desc.i.i = load ptr, ptr %slot.i.i3, align 8
  %65 = icmp eq ptr %desc.i.i, null
  br i1 %65, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %66 = icmp eq ptr %dtor.i.i, null
  br i1 %66, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %52)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %__bucle.src.5.greet.exit
  %hdr.i10.i = getelementptr i8, ptr %45, i64 -16
  %rc.i11.i = load i64, ptr %hdr.i10.i, align 4
  %rc1.i12.i = add i64 %rc.i11.i, -1
  store i64 %rc1.i12.i, ptr %hdr.i10.i, align 4
  %67 = icmp eq i64 %rc1.i12.i, 0
  br i1 %67, label %do_free.i13.i, label %bucle_arc_release.exit25.i

do_free.i13.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i14.i = getelementptr i8, ptr %45, i64 -8
  %tid.i15.i = load i32, ptr %tidp.i14.i, align 4
  %68 = add i32 %tid.i15.i, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i17.i, label %skip_dtor.i16.i

lookup_desc.i17.i:                                ; preds = %do_free.i13.i
  %idx.i18.i = zext nneg i32 %tid.i15.i to i64
  %slot.i19.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i18.i
  %desc.i20.i = load ptr, ptr %slot.i19.i, align 8
  %70 = icmp eq ptr %desc.i20.i, null
  br i1 %70, label %skip_dtor.i16.i, label %read_dtor.i21.i

read_dtor.i21.i:                                  ; preds = %lookup_desc.i17.i
  %dtorp.i22.i = getelementptr inbounds nuw i8, ptr %desc.i20.i, i64 16
  %dtor.i23.i = load ptr, ptr %dtorp.i22.i, align 8
  %71 = icmp eq ptr %dtor.i23.i, null
  br i1 %71, label %skip_dtor.i16.i, label %call_dtor.i24.i

call_dtor.i24.i:                                  ; preds = %read_dtor.i21.i
  tail call void %dtor.i23.i(ptr nonnull %45)
  br label %skip_dtor.i16.i

skip_dtor.i16.i:                                  ; preds = %call_dtor.i24.i, %read_dtor.i21.i, %lookup_desc.i17.i, %do_free.i13.i
  tail call void @free(ptr %hdr.i10.i)
  br label %bucle_arc_release.exit25.i

bucle_arc_release.exit25.i:                       ; preds = %skip_dtor.i16.i, %bucle_arc_release.exit.i
  %rc.i27.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i28.i = add i64 %rc.i27.i, -1
  store i64 %rc1.i28.i, ptr %hdr.i5.i, align 4
  %72 = icmp eq i64 %rc1.i28.i, 0
  br i1 %72, label %do_free.i29.i, label %bucle_arc_release.exit41.i

do_free.i29.i:                                    ; preds = %bucle_arc_release.exit25.i
  %tidp.i30.i = getelementptr i8, ptr %21, i64 -8
  %tid.i31.i = load i32, ptr %tidp.i30.i, align 4
  %73 = add i32 %tid.i31.i, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i33.i, label %skip_dtor.i32.i

lookup_desc.i33.i:                                ; preds = %do_free.i29.i
  %idx.i34.i = zext nneg i32 %tid.i31.i to i64
  %slot.i35.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34.i
  %desc.i36.i = load ptr, ptr %slot.i35.i, align 8
  %75 = icmp eq ptr %desc.i36.i, null
  br i1 %75, label %skip_dtor.i32.i, label %read_dtor.i37.i

read_dtor.i37.i:                                  ; preds = %lookup_desc.i33.i
  %dtorp.i38.i = getelementptr inbounds nuw i8, ptr %desc.i36.i, i64 16
  %dtor.i39.i = load ptr, ptr %dtorp.i38.i, align 8
  %76 = icmp eq ptr %dtor.i39.i, null
  br i1 %76, label %skip_dtor.i32.i, label %call_dtor.i40.i

call_dtor.i40.i:                                  ; preds = %read_dtor.i37.i
  tail call void %dtor.i39.i(ptr nonnull %21)
  br label %skip_dtor.i32.i

skip_dtor.i32.i:                                  ; preds = %call_dtor.i40.i, %read_dtor.i37.i, %lookup_desc.i33.i, %do_free.i29.i
  tail call void @free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit41.i

bucle_arc_release.exit41.i:                       ; preds = %skip_dtor.i32.i, %bucle_arc_release.exit25.i
  %rc.i43.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i44.i = add i64 %rc.i43.i, -1
  store i64 %rc1.i44.i, ptr %hdr.i.i, align 4
  %77 = icmp eq i64 %rc1.i44.i, 0
  br i1 %77, label %do_free.i45.i, label %__bucle.src.8.decorate.exit

do_free.i45.i:                                    ; preds = %bucle_arc_release.exit41.i
  %tidp.i46.i = getelementptr i8, ptr %8, i64 -8
  %tid.i47.i = load i32, ptr %tidp.i46.i, align 4
  %78 = add i32 %tid.i47.i, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i49.i, label %skip_dtor.i48.i

lookup_desc.i49.i:                                ; preds = %do_free.i45.i
  %idx.i50.i = zext nneg i32 %tid.i47.i to i64
  %slot.i51.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50.i
  %desc.i52.i = load ptr, ptr %slot.i51.i, align 8
  %80 = icmp eq ptr %desc.i52.i, null
  br i1 %80, label %skip_dtor.i48.i, label %read_dtor.i53.i

read_dtor.i53.i:                                  ; preds = %lookup_desc.i49.i
  %dtorp.i54.i = getelementptr inbounds nuw i8, ptr %desc.i52.i, i64 16
  %dtor.i55.i = load ptr, ptr %dtorp.i54.i, align 8
  %81 = icmp eq ptr %dtor.i55.i, null
  br i1 %81, label %skip_dtor.i48.i, label %call_dtor.i56.i

call_dtor.i56.i:                                  ; preds = %read_dtor.i53.i
  tail call void %dtor.i55.i(ptr nonnull %8)
  br label %skip_dtor.i48.i

skip_dtor.i48.i:                                  ; preds = %call_dtor.i56.i, %read_dtor.i53.i, %lookup_desc.i49.i, %do_free.i45.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.8.decorate.exit

__bucle.src.8.decorate.exit:                      ; preds = %bucle_arc_release.exit41.i, %skip_dtor.i48.i
  %82 = load ptr, ptr %53, align 8, !tbaa !14
  %83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %82) #16
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %rc.i = load i64, ptr %hdr.i6.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i6.i, align 8
  %84 = icmp eq i64 %rc1.i, 0
  br i1 %84, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %__bucle.src.8.decorate.exit
  %tidp.i = getelementptr i8, ptr %52, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %85 = add i32 %tid.i, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %87 = icmp eq ptr %desc.i, null
  br i1 %87, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %88 = icmp eq ptr %dtor.i, null
  br i1 %88, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %52)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %__bucle.src.8.decorate.exit, %skip_dtor.i
  %rc.i6 = load i64, ptr %hdr.i.i, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i.i, align 4
  %89 = icmp eq i64 %rc1.i7, 0
  br i1 %89, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %bucle_arc_release.exit
  %tidp.i9 = getelementptr i8, ptr %8, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %90 = add i32 %tid.i10, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %92 = icmp eq ptr %desc.i15, null
  br i1 %92, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %93 = icmp eq ptr %dtor.i18, null
  br i1 %93, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %8)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i11
  store i64 1, ptr @__bucle.src.5.calls, align 8
  %94 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 8)
  %putchar.i21 = tail call i32 @putchar(i32 10)
  %95 = load i64, ptr @__bucle.src.5.calls, align 8
  %96 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %95)
  %putchar.i22 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.5.seven, ptr @__bucle.src.1.g, align 8
  %97 = load i64, ptr @__bucle.src.5.calls, align 8
  %98 = add i64 %97, 1
  store i64 %98, ptr @__bucle.src.5.calls, align 8
  %99 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 8)
  %putchar.i23 = tail call i32 @putchar(i32 10)
  %100 = load i64, ptr @__bucle.src.5.calls, align 8
  %101 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %100)
  %putchar.i24 = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal noundef i64 @__bucle.src.5.seven() #1 {
entry:
  %0 = load i64, ptr @__bucle.src.5.calls, align 8
  %1 = add i64 %0, 1
  store i64 %1, ptr @__bucle.src.5.calls, align 8
  ret i64 7
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #6 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !20
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !21
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #16
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #17
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #7 {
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
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !14
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !19
  store i64 %1, ptr %3, align 8, !tbaa !20
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !20
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !14
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !14
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !19
  store i64 %13, ptr %14, align 8, !tbaa !20
  ret ptr %14
}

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.9) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.11) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.16)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #15

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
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
!19 = !{!7, !7, i64 0}
!20 = !{!15, !16, i64 0}
!21 = !{!15, !16, i64 8}
