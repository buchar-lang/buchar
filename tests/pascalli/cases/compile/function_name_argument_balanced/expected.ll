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
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.16 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.17 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.20 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.30 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %putchar.i = tail call i32 @putchar(i32 10)
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.100, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %13 = add i64 %rc.i.i, 2
  store i64 %13, ptr %hdr.i.i, align 8
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %16, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.24, i64 6, i1 false)
  %17 = load ptr, ptr %15, align 8, !tbaa !16
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 6
  store i8 0, ptr %18, align 1, !tbaa !21
  store i64 6, ptr %14, align 8, !tbaa !22
  %19 = load i64, ptr %8, align 8, !tbaa !22
  %20 = add i64 %19, 6
  %21 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %20)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !16
  %24 = load ptr, ptr %15, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %23, ptr noundef nonnull align 1 dereferenceable(6) %24, i64 6, i1 false)
  %25 = load ptr, ptr %22, align 8, !tbaa !16
  %26 = load ptr, ptr %9, align 8, !tbaa !16
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 6
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %27, ptr align 1 %26, i64 %19, i1 false)
  %28 = load ptr, ptr %22, align 8, !tbaa !16
  %29 = getelementptr inbounds i8, ptr %28, i64 %20
  store i8 0, ptr %29, align 1, !tbaa !21
  store i64 %20, ptr %21, align 8, !tbaa !22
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
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i9.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.5.greet.exit

__bucle.src.5.greet.exit:                         ; preds = %bucle_arc_release.exit24.i, %skip_dtor.i31.i
  %45 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !16
  store i8 33, ptr %47, align 1
  %48 = load ptr, ptr %46, align 8, !tbaa !16
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 1
  store i8 0, ptr %49, align 1, !tbaa !21
  store i64 1, ptr %45, align 8, !tbaa !22
  %50 = load i64, ptr %21, align 8, !tbaa !22
  %51 = add i64 %50, 1
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %51)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !16
  %55 = load ptr, ptr %22, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %54, ptr align 1 %55, i64 %50, i1 false)
  %56 = load ptr, ptr %53, align 8, !tbaa !16
  %57 = load ptr, ptr %46, align 8, !tbaa !16
  %58 = getelementptr inbounds i8, ptr %56, i64 %50
  %59 = load i8, ptr %57, align 1
  store i8 %59, ptr %58, align 1
  %60 = load ptr, ptr %53, align 8, !tbaa !16
  %61 = getelementptr inbounds i8, ptr %60, i64 %51
  store i8 0, ptr %61, align 1, !tbaa !21
  store i64 %51, ptr %52, align 8, !tbaa !22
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
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i10.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.8.decorate.exit

__bucle.src.8.decorate.exit:                      ; preds = %bucle_arc_release.exit41.i, %skip_dtor.i48.i
  %82 = load ptr, ptr %53, align 8, !tbaa !16
  %83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %82) #24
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
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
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
  tail call void @bucle_pool_free(ptr %hdr.i.i)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #10

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #8 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !22
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !22
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !16
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !16
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %7) #24
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.9) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.3) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #16 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !26
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !29
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !30
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !24
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !31
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !32
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !32
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !33
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !24
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !31
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !32
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !24
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !7
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #26
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !29
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !34
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !33
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !26
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !30
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !35
  store ptr %58, ptr %9, align 8, !tbaa !24
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !34
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !26
  store ptr %27, ptr %9, align 8, !tbaa !24
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !30
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !36
  store ptr %75, ptr %74, align 8, !tbaa !26
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !30
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !35
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !35
  store ptr %82, ptr %83, align 8, !tbaa !38
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #26
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !38
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !40
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #18 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !40
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !41

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.16) #27
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !38
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !26
  store ptr %15, ptr %9, align 8, !tbaa !36
  store ptr %9, ptr %14, align 8, !tbaa !26
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !35
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !35
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !33
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !24
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !26
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !30
  store i32 0, ptr %16, align 8, !tbaa !35
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !34
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !31
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !32
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !32
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !24
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !31
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  store ptr %53, ptr %10, align 8, !tbaa !32
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !24
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !7
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !24
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !31
  store ptr %58, ptr %10, align 8, !tbaa !32
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !31
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !24
  store i32 1, ptr %31, align 8, !tbaa !34
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.30)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #20 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #28
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !40
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #10

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #21

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !40
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !41

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.17) #27
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !38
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
  %28 = load i32, ptr %27, align 4, !tbaa !33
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #23

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #23

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree nounwind }
attributes #24 = { nounwind }
attributes #25 = { cold noreturn nounwind }
attributes #26 = { allocsize(0) }
attributes #27 = { cold noreturn }
attributes #28 = { allocsize(0,1) }
attributes #29 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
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
!24 = !{!25, !25, i64 0}
!25 = !{!"p1 _ZTS8PoolPage", !20, i64 0}
!26 = !{!27, !28, i64 16}
!27 = !{!"PoolPage", !25, i64 0, !25, i64 8, !28, i64 16, !19, i64 24, !19, i64 32, !8, i64 40, !8, i64 44, !8, i64 48}
!28 = !{!"p1 _ZTS8PoolFree", !20, i64 0}
!29 = !{!27, !19, i64 32}
!30 = !{!27, !19, i64 24}
!31 = !{!27, !25, i64 8}
!32 = !{!27, !25, i64 0}
!33 = !{!27, !8, i64 44}
!34 = !{!27, !8, i64 48}
!35 = !{!27, !8, i64 40}
!36 = !{!37, !28, i64 0}
!37 = !{!"PoolFree", !28, i64 0}
!38 = !{!39, !25, i64 0}
!39 = !{!"PoolHeader", !25, i64 0, !18, i64 8}
!40 = !{!39, !18, i64 8}
!41 = !{!"branch_weights", !"expected", i32 2000, i32 1}
