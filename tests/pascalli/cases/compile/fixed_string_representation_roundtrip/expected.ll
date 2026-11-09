; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.12.literalvalue = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@__bucle.src.5.wider = local_unnamed_addr global { i32, [17 x i8] } zeroinitializer
@__bucle.src.12.arcfromfixed = local_unnamed_addr global ptr null
@__bucle.src.9.arcsource = local_unnamed_addr global ptr null
@__bucle.src.12.fixedfromarc = local_unnamed_addr global { i32, [5 x i8] } zeroinitializer
@__bucle.src.9.roundtrip = local_unnamed_addr global ptr null
@__bucle.src.8.assigned = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@__bucle.src.10.emptyvalue = local_unnamed_addr global { i32, [4 x i8] } zeroinitializer
@__bucle.src.8.emptyarc = local_unnamed_addr global ptr null
@.str.lit.10 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.34 = private unnamed_addr constant [5 x i8] c"seed\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.19 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.22 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.25 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.30 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.31 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.32 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.34 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.43 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.44 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.45 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.10, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 3, ptr %6, align 8, !tbaa !24
  store i32 6513249, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.literalvalue, i64 4), align 4
  store i32 3, ptr @__bucle.src.12.literalvalue, align 8, !tbaa !9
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
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %16 = load i32, ptr @__bucle.src.12.literalvalue, align 8, !tbaa !9
  %17 = zext i32 %16 to i64
  %18 = icmp ugt i32 %16, 16
  br i1 %18, label %19, label %bucle_fixed_string_copy.exit

19:                                               ; preds = %bucle_arc_release.exit
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %17, i64 noundef 16)
  unreachable

bucle_fixed_string_copy.exit:                     ; preds = %bucle_arc_release.exit
  %20 = add nuw nsw i64 %17, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.wider, i64 4), ptr noundef nonnull readonly align 4 dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.12.literalvalue, i64 4), i64 %20, i1 false)
  store i32 %16, ptr @__bucle.src.5.wider, align 16, !tbaa !9
  %21 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %17)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.wider, i64 4), i64 %17, i1 false)
  %24 = load ptr, ptr %22, align 8, !tbaa !18
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %17
  store i8 0, ptr %25, align 1, !tbaa !23
  store i64 %17, ptr %21, align 8, !tbaa !24
  %26 = load ptr, ptr @__bucle.src.12.arcfromfixed, align 8
  %27 = icmp eq ptr %26, null
  br i1 %27, label %bucle_arc_release.exit16, label %do_release.i

do_release.i:                                     ; preds = %bucle_fixed_string_copy.exit
  %hdr.i1 = getelementptr i8, ptr %26, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i3 = add i64 %rc.i2, -1
  store i64 %rc1.i3, ptr %hdr.i1, align 4
  %28 = icmp eq i64 %rc1.i3, 0
  br i1 %28, label %do_free.i4, label %bucle_arc_release.exit16

do_free.i4:                                       ; preds = %do_release.i
  %tidp.i5 = getelementptr i8, ptr %26, i64 -8
  %tid.i6 = load i32, ptr %tidp.i5, align 4
  %29 = add i32 %tid.i6, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i8, label %skip_dtor.i7

lookup_desc.i8:                                   ; preds = %do_free.i4
  %idx.i9 = zext nneg i32 %tid.i6 to i64
  %slot.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i11 = load ptr, ptr %slot.i10, align 8
  %31 = icmp eq ptr %desc.i11, null
  br i1 %31, label %skip_dtor.i7, label %read_dtor.i12

read_dtor.i12:                                    ; preds = %lookup_desc.i8
  %dtorp.i13 = getelementptr inbounds nuw i8, ptr %desc.i11, i64 16
  %dtor.i14 = load ptr, ptr %dtorp.i13, align 8
  %32 = icmp eq ptr %dtor.i14, null
  br i1 %32, label %skip_dtor.i7, label %call_dtor.i15

call_dtor.i15:                                    ; preds = %read_dtor.i12
  tail call void %dtor.i14(ptr nonnull %26)
  br label %skip_dtor.i7

skip_dtor.i7:                                     ; preds = %call_dtor.i15, %read_dtor.i12, %lookup_desc.i8, %do_free.i4
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit16

bucle_arc_release.exit16:                         ; preds = %bucle_fixed_string_copy.exit, %do_release.i, %skip_dtor.i7
  store ptr %21, ptr @__bucle.src.12.arcfromfixed, align 8
  %33 = load ptr, ptr %22, align 8, !tbaa !18
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %33) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %35 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load ptr, ptr %36, align 8, !tbaa !18
  store i16 31096, ptr %37, align 1
  %38 = load ptr, ptr %36, align 8, !tbaa !18
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 2
  store i8 0, ptr %39, align 1, !tbaa !23
  store i64 2, ptr %35, align 8, !tbaa !24
  %hdr.i17 = getelementptr i8, ptr %35, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 8
  %40 = add i64 %rc.i18, 1
  store i64 %40, ptr %hdr.i17, align 8
  %41 = load ptr, ptr @__bucle.src.9.arcsource, align 8
  %42 = icmp eq ptr %41, null
  br i1 %42, label %bucle_arc_release.exit35, label %do_release.i19

do_release.i19:                                   ; preds = %bucle_arc_release.exit16
  %hdr.i20 = getelementptr i8, ptr %41, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 4
  %43 = icmp eq i64 %rc1.i22, 0
  br i1 %43, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %do_release.i19
  %tidp.i24 = getelementptr i8, ptr %41, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %44 = add i32 %tid.i25, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %46 = icmp eq ptr %desc.i30, null
  br i1 %46, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %47 = icmp eq ptr %dtor.i33, null
  br i1 %47, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %41)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit16, %do_release.i19, %skip_dtor.i26
  store ptr %35, ptr @__bucle.src.9.arcsource, align 8
  %rc.i38 = load i64, ptr %hdr.i17, align 4
  %rc1.i39 = add i64 %rc.i38, -1
  store i64 %rc1.i39, ptr %hdr.i17, align 4
  %48 = icmp eq i64 %rc1.i39, 0
  br i1 %48, label %do_free.i40, label %bucle_arc_release.exit52

do_free.i40:                                      ; preds = %bucle_arc_release.exit35
  %tidp.i41 = getelementptr i8, ptr %35, i64 -8
  %tid.i42 = load i32, ptr %tidp.i41, align 4
  %49 = add i32 %tid.i42, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i44, label %skip_dtor.i43

lookup_desc.i44:                                  ; preds = %do_free.i40
  %idx.i45 = zext nneg i32 %tid.i42 to i64
  %slot.i46 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45
  %desc.i47 = load ptr, ptr %slot.i46, align 8
  %51 = icmp eq ptr %desc.i47, null
  br i1 %51, label %skip_dtor.i43, label %read_dtor.i48

read_dtor.i48:                                    ; preds = %lookup_desc.i44
  %dtorp.i49 = getelementptr inbounds nuw i8, ptr %desc.i47, i64 16
  %dtor.i50 = load ptr, ptr %dtorp.i49, align 8
  %52 = icmp eq ptr %dtor.i50, null
  br i1 %52, label %skip_dtor.i43, label %call_dtor.i51

call_dtor.i51:                                    ; preds = %read_dtor.i48
  tail call void %dtor.i50(ptr nonnull %35)
  br label %skip_dtor.i43

skip_dtor.i43:                                    ; preds = %call_dtor.i51, %read_dtor.i48, %lookup_desc.i44, %do_free.i40
  tail call void @bucle_pool_free(ptr %hdr.i17)
  br label %bucle_arc_release.exit52

bucle_arc_release.exit52:                         ; preds = %bucle_arc_release.exit35, %skip_dtor.i43
  %53 = load ptr, ptr @__bucle.src.9.arcsource, align 8
  %54 = icmp eq ptr %53, null
  br i1 %54, label %bucle_fixed_string_from_arc.exit, label %bucle_string_arc_length.exit.thread.i

bucle_string_arc_length.exit.thread.i:            ; preds = %bucle_arc_release.exit52
  %55 = load i64, ptr %53, align 8, !tbaa !24
  %56 = icmp sgt i64 %55, 4
  br i1 %56, label %57, label %58

57:                                               ; preds = %bucle_string_arc_length.exit.thread.i
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %55, i64 noundef 4)
  unreachable

58:                                               ; preds = %bucle_string_arc_length.exit.thread.i
  %59 = getelementptr inbounds nuw i8, ptr %53, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !18
  br label %bucle_fixed_string_from_arc.exit

bucle_fixed_string_from_arc.exit:                 ; preds = %bucle_arc_release.exit52, %58
  %61 = phi i64 [ %55, %58 ], [ 0, %bucle_arc_release.exit52 ]
  %62 = phi ptr [ %60, %58 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit52 ]
  %63 = add nsw i64 %61, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.12.fixedfromarc, i64 4), ptr align 1 %62, i64 %63, i1 false)
  %64 = trunc i64 %61 to i32
  store i32 %64, ptr @__bucle.src.12.fixedfromarc, align 8, !tbaa !9
  %65 = and i64 %61, 4294967295
  %66 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %65)
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %68, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.12.fixedfromarc, i64 4), i64 %65, i1 false)
  %69 = load ptr, ptr %67, align 8, !tbaa !18
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 %65
  store i8 0, ptr %70, align 1, !tbaa !23
  store i64 %65, ptr %66, align 8, !tbaa !24
  %71 = load ptr, ptr @__bucle.src.9.roundtrip, align 8
  %72 = icmp eq ptr %71, null
  br i1 %72, label %bucle_arc_release.exit69, label %do_release.i53

do_release.i53:                                   ; preds = %bucle_fixed_string_from_arc.exit
  %hdr.i54 = getelementptr i8, ptr %71, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 4
  %rc1.i56 = add i64 %rc.i55, -1
  store i64 %rc1.i56, ptr %hdr.i54, align 4
  %73 = icmp eq i64 %rc1.i56, 0
  br i1 %73, label %do_free.i57, label %bucle_arc_release.exit69

do_free.i57:                                      ; preds = %do_release.i53
  %tidp.i58 = getelementptr i8, ptr %71, i64 -8
  %tid.i59 = load i32, ptr %tidp.i58, align 4
  %74 = add i32 %tid.i59, -1
  %75 = icmp ult i32 %74, 63
  br i1 %75, label %lookup_desc.i61, label %skip_dtor.i60

lookup_desc.i61:                                  ; preds = %do_free.i57
  %idx.i62 = zext nneg i32 %tid.i59 to i64
  %slot.i63 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62
  %desc.i64 = load ptr, ptr %slot.i63, align 8
  %76 = icmp eq ptr %desc.i64, null
  br i1 %76, label %skip_dtor.i60, label %read_dtor.i65

read_dtor.i65:                                    ; preds = %lookup_desc.i61
  %dtorp.i66 = getelementptr inbounds nuw i8, ptr %desc.i64, i64 16
  %dtor.i67 = load ptr, ptr %dtorp.i66, align 8
  %77 = icmp eq ptr %dtor.i67, null
  br i1 %77, label %skip_dtor.i60, label %call_dtor.i68

call_dtor.i68:                                    ; preds = %read_dtor.i65
  tail call void %dtor.i67(ptr nonnull %71)
  br label %skip_dtor.i60

skip_dtor.i60:                                    ; preds = %call_dtor.i68, %read_dtor.i65, %lookup_desc.i61, %do_free.i57
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit69

bucle_arc_release.exit69:                         ; preds = %bucle_fixed_string_from_arc.exit, %do_release.i53, %skip_dtor.i60
  store ptr %66, ptr @__bucle.src.9.roundtrip, align 8
  %78 = load ptr, ptr %67, align 8, !tbaa !18
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %78) #27
  %putchar.i70 = tail call i32 @putchar(i32 10)
  %80 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %82 = load ptr, ptr %81, align 8, !tbaa !18
  store i32 1684366707, ptr %82, align 1
  %83 = load ptr, ptr %81, align 8, !tbaa !18
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 4
  store i8 0, ptr %84, align 1, !tbaa !23
  store i64 4, ptr %80, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.8.assigned, i64 4), ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.34, i64 5, i1 false)
  store i32 4, ptr @__bucle.src.8.assigned, align 8, !tbaa !9
  %hdr.i72 = getelementptr i8, ptr %80, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 8
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 8
  %85 = icmp eq i64 %rc1.i74, 0
  br i1 %85, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %bucle_arc_release.exit69
  %tidp.i76 = getelementptr i8, ptr %80, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %86 = add i32 %tid.i77, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %88 = icmp eq ptr %desc.i82, null
  br i1 %88, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %89 = icmp eq ptr %dtor.i85, null
  br i1 %89, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %80)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @bucle_pool_free(ptr %hdr.i72)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %bucle_arc_release.exit69, %skip_dtor.i78
  %90 = load ptr, ptr @__bucle.src.9.arcsource, align 8
  %91 = icmp eq ptr %90, null
  br i1 %91, label %bucle_fixed_string_from_arc.exit90.thread, label %bucle_string_arc_length.exit.thread.i88

bucle_fixed_string_from_arc.exit90.thread:        ; preds = %bucle_arc_release.exit87
  %92 = load i8, ptr @kPascalEmptyStringData, align 1
  store i8 %92, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.assigned, i64 4), align 4
  store i32 0, ptr @__bucle.src.8.assigned, align 8, !tbaa !9
  br label %bucle_fixed_string_copy.exit91

bucle_string_arc_length.exit.thread.i88:          ; preds = %bucle_arc_release.exit87
  %93 = load i64, ptr %90, align 8, !tbaa !24
  %94 = icmp sgt i64 %93, 8
  br i1 %94, label %95, label %bucle_fixed_string_from_arc.exit90

95:                                               ; preds = %bucle_string_arc_length.exit.thread.i88
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %93, i64 noundef 8)
  unreachable

bucle_fixed_string_from_arc.exit90:               ; preds = %bucle_string_arc_length.exit.thread.i88
  %96 = getelementptr inbounds nuw i8, ptr %90, i64 16
  %97 = load ptr, ptr %96, align 8, !tbaa !18
  %98 = add nsw i64 %93, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.8.assigned, i64 4), ptr align 1 %97, i64 %98, i1 false)
  %99 = trunc i64 %93 to i32
  store i32 %99, ptr @__bucle.src.8.assigned, align 8, !tbaa !9
  %100 = and i64 %93, 4294967295
  %101 = icmp samesign ugt i64 %100, 16
  br i1 %101, label %102, label %bucle_fixed_string_copy.exit91

102:                                              ; preds = %bucle_fixed_string_from_arc.exit90
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %100, i64 noundef 16)
  unreachable

bucle_fixed_string_copy.exit91:                   ; preds = %bucle_fixed_string_from_arc.exit90.thread, %bucle_fixed_string_from_arc.exit90
  %103 = phi i64 [ 0, %bucle_fixed_string_from_arc.exit90.thread ], [ %100, %bucle_fixed_string_from_arc.exit90 ]
  %104 = phi i32 [ 0, %bucle_fixed_string_from_arc.exit90.thread ], [ %99, %bucle_fixed_string_from_arc.exit90 ]
  %105 = add nuw nsw i64 %103, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.wider, i64 4), ptr noundef nonnull readonly align 4 dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.8.assigned, i64 4), i64 %105, i1 false)
  store i32 %104, ptr @__bucle.src.5.wider, align 16, !tbaa !9
  %106 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %103)
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %108, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.wider, i64 4), i64 %103, i1 false)
  %109 = load ptr, ptr %107, align 8, !tbaa !18
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 %103
  store i8 0, ptr %110, align 1, !tbaa !23
  store i64 %103, ptr %106, align 8, !tbaa !24
  %111 = load ptr, ptr @__bucle.src.12.arcfromfixed, align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %bucle_arc_release.exit108, label %do_release.i92

do_release.i92:                                   ; preds = %bucle_fixed_string_copy.exit91
  %hdr.i93 = getelementptr i8, ptr %111, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 4
  %113 = icmp eq i64 %rc1.i95, 0
  br i1 %113, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %do_release.i92
  %tidp.i97 = getelementptr i8, ptr %111, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %114 = add i32 %tid.i98, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %116 = icmp eq ptr %desc.i103, null
  br i1 %116, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %117 = icmp eq ptr %dtor.i106, null
  br i1 %117, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  tail call void %dtor.i106(ptr nonnull %111)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  tail call void @bucle_pool_free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %bucle_fixed_string_copy.exit91, %do_release.i92, %skip_dtor.i99
  store ptr %106, ptr @__bucle.src.12.arcfromfixed, align 8
  %118 = load ptr, ptr %107, align 8, !tbaa !18
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %118) #27
  %putchar.i109 = tail call i32 @putchar(i32 10)
  %120 = load i32, ptr @__bucle.src.10.emptyvalue, align 8, !tbaa !9
  %121 = zext i32 %120 to i64
  %122 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %121)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %124, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.10.emptyvalue, i64 4), i64 %121, i1 false)
  %125 = load ptr, ptr %123, align 8, !tbaa !18
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 %121
  store i8 0, ptr %126, align 1, !tbaa !23
  store i64 %121, ptr %122, align 8, !tbaa !24
  %127 = load ptr, ptr @__bucle.src.8.emptyarc, align 8
  %128 = icmp eq ptr %127, null
  br i1 %128, label %bucle_arc_release.exit126, label %do_release.i110

do_release.i110:                                  ; preds = %bucle_arc_release.exit108
  %hdr.i111 = getelementptr i8, ptr %127, i64 -16
  %rc.i112 = load i64, ptr %hdr.i111, align 4
  %rc1.i113 = add i64 %rc.i112, -1
  store i64 %rc1.i113, ptr %hdr.i111, align 4
  %129 = icmp eq i64 %rc1.i113, 0
  br i1 %129, label %do_free.i114, label %bucle_arc_release.exit126

do_free.i114:                                     ; preds = %do_release.i110
  %tidp.i115 = getelementptr i8, ptr %127, i64 -8
  %tid.i116 = load i32, ptr %tidp.i115, align 4
  %130 = add i32 %tid.i116, -1
  %131 = icmp ult i32 %130, 63
  br i1 %131, label %lookup_desc.i118, label %skip_dtor.i117

lookup_desc.i118:                                 ; preds = %do_free.i114
  %idx.i119 = zext nneg i32 %tid.i116 to i64
  %slot.i120 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i119
  %desc.i121 = load ptr, ptr %slot.i120, align 8
  %132 = icmp eq ptr %desc.i121, null
  br i1 %132, label %skip_dtor.i117, label %read_dtor.i122

read_dtor.i122:                                   ; preds = %lookup_desc.i118
  %dtorp.i123 = getelementptr inbounds nuw i8, ptr %desc.i121, i64 16
  %dtor.i124 = load ptr, ptr %dtorp.i123, align 8
  %133 = icmp eq ptr %dtor.i124, null
  br i1 %133, label %skip_dtor.i117, label %call_dtor.i125

call_dtor.i125:                                   ; preds = %read_dtor.i122
  tail call void %dtor.i124(ptr nonnull %127)
  br label %skip_dtor.i117

skip_dtor.i117:                                   ; preds = %call_dtor.i125, %read_dtor.i122, %lookup_desc.i118, %do_free.i114
  tail call void @bucle_pool_free(ptr %hdr.i111)
  br label %bucle_arc_release.exit126

bucle_arc_release.exit126:                        ; preds = %bucle_arc_release.exit108, %do_release.i110, %skip_dtor.i117
  store ptr %122, ptr @__bucle.src.8.emptyarc, align 8
  %134 = load ptr, ptr %123, align 8, !tbaa !18
  %135 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %134) #27
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %136 = load ptr, ptr @__bucle.src.12.arcfromfixed, align 8
  %137 = icmp eq ptr %136, null
  br i1 %137, label %bucle_arc_release.exit144, label %do_release.i128

do_release.i128:                                  ; preds = %bucle_arc_release.exit126
  %hdr.i129 = getelementptr i8, ptr %136, i64 -16
  %rc.i130 = load i64, ptr %hdr.i129, align 4
  %rc1.i131 = add i64 %rc.i130, -1
  store i64 %rc1.i131, ptr %hdr.i129, align 4
  %138 = icmp eq i64 %rc1.i131, 0
  br i1 %138, label %do_free.i132, label %bucle_arc_release.exit144

do_free.i132:                                     ; preds = %do_release.i128
  %tidp.i133 = getelementptr i8, ptr %136, i64 -8
  %tid.i134 = load i32, ptr %tidp.i133, align 4
  %139 = add i32 %tid.i134, -1
  %140 = icmp ult i32 %139, 63
  br i1 %140, label %lookup_desc.i136, label %skip_dtor.i135

lookup_desc.i136:                                 ; preds = %do_free.i132
  %idx.i137 = zext nneg i32 %tid.i134 to i64
  %slot.i138 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i137
  %desc.i139 = load ptr, ptr %slot.i138, align 8
  %141 = icmp eq ptr %desc.i139, null
  br i1 %141, label %skip_dtor.i135, label %read_dtor.i140

read_dtor.i140:                                   ; preds = %lookup_desc.i136
  %dtorp.i141 = getelementptr inbounds nuw i8, ptr %desc.i139, i64 16
  %dtor.i142 = load ptr, ptr %dtorp.i141, align 8
  %142 = icmp eq ptr %dtor.i142, null
  br i1 %142, label %skip_dtor.i135, label %call_dtor.i143

call_dtor.i143:                                   ; preds = %read_dtor.i140
  tail call void %dtor.i142(ptr nonnull %136)
  br label %skip_dtor.i135

skip_dtor.i135:                                   ; preds = %call_dtor.i143, %read_dtor.i140, %lookup_desc.i136, %do_free.i132
  tail call void @bucle_pool_free(ptr %hdr.i129)
  br label %bucle_arc_release.exit144

bucle_arc_release.exit144:                        ; preds = %bucle_arc_release.exit126, %do_release.i128, %skip_dtor.i135
  %143 = load ptr, ptr @__bucle.src.9.arcsource, align 8
  %144 = icmp eq ptr %143, null
  br i1 %144, label %bucle_arc_release.exit161, label %do_release.i145

do_release.i145:                                  ; preds = %bucle_arc_release.exit144
  %hdr.i146 = getelementptr i8, ptr %143, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 4
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 4
  %145 = icmp eq i64 %rc1.i148, 0
  br i1 %145, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %do_release.i145
  %tidp.i150 = getelementptr i8, ptr %143, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %146 = add i32 %tid.i151, -1
  %147 = icmp ult i32 %146, 63
  br i1 %147, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %148 = icmp eq ptr %desc.i156, null
  br i1 %148, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %149 = icmp eq ptr %dtor.i159, null
  br i1 %149, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %143)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  tail call void @bucle_pool_free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %bucle_arc_release.exit144, %do_release.i145, %skip_dtor.i152
  %150 = load ptr, ptr @__bucle.src.9.roundtrip, align 8
  %151 = icmp eq ptr %150, null
  br i1 %151, label %bucle_arc_release.exit178, label %do_release.i162

do_release.i162:                                  ; preds = %bucle_arc_release.exit161
  %hdr.i163 = getelementptr i8, ptr %150, i64 -16
  %rc.i164 = load i64, ptr %hdr.i163, align 4
  %rc1.i165 = add i64 %rc.i164, -1
  store i64 %rc1.i165, ptr %hdr.i163, align 4
  %152 = icmp eq i64 %rc1.i165, 0
  br i1 %152, label %do_free.i166, label %bucle_arc_release.exit178

do_free.i166:                                     ; preds = %do_release.i162
  %tidp.i167 = getelementptr i8, ptr %150, i64 -8
  %tid.i168 = load i32, ptr %tidp.i167, align 4
  %153 = add i32 %tid.i168, -1
  %154 = icmp ult i32 %153, 63
  br i1 %154, label %lookup_desc.i170, label %skip_dtor.i169

lookup_desc.i170:                                 ; preds = %do_free.i166
  %idx.i171 = zext nneg i32 %tid.i168 to i64
  %slot.i172 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i171
  %desc.i173 = load ptr, ptr %slot.i172, align 8
  %155 = icmp eq ptr %desc.i173, null
  br i1 %155, label %skip_dtor.i169, label %read_dtor.i174

read_dtor.i174:                                   ; preds = %lookup_desc.i170
  %dtorp.i175 = getelementptr inbounds nuw i8, ptr %desc.i173, i64 16
  %dtor.i176 = load ptr, ptr %dtorp.i175, align 8
  %156 = icmp eq ptr %dtor.i176, null
  br i1 %156, label %skip_dtor.i169, label %call_dtor.i177

call_dtor.i177:                                   ; preds = %read_dtor.i174
  tail call void %dtor.i176(ptr nonnull %150)
  br label %skip_dtor.i169

skip_dtor.i169:                                   ; preds = %call_dtor.i177, %read_dtor.i174, %lookup_desc.i170, %do_free.i166
  tail call void @bucle_pool_free(ptr %hdr.i163)
  br label %bucle_arc_release.exit178

bucle_arc_release.exit178:                        ; preds = %bucle_arc_release.exit161, %do_release.i162, %skip_dtor.i169
  %157 = load ptr, ptr @__bucle.src.8.emptyarc, align 8
  %158 = icmp eq ptr %157, null
  br i1 %158, label %bucle_arc_release.exit195, label %do_release.i179

do_release.i179:                                  ; preds = %bucle_arc_release.exit178
  %hdr.i180 = getelementptr i8, ptr %157, i64 -16
  %rc.i181 = load i64, ptr %hdr.i180, align 4
  %rc1.i182 = add i64 %rc.i181, -1
  store i64 %rc1.i182, ptr %hdr.i180, align 4
  %159 = icmp eq i64 %rc1.i182, 0
  br i1 %159, label %do_free.i183, label %bucle_arc_release.exit195

do_free.i183:                                     ; preds = %do_release.i179
  %tidp.i184 = getelementptr i8, ptr %157, i64 -8
  %tid.i185 = load i32, ptr %tidp.i184, align 4
  %160 = add i32 %tid.i185, -1
  %161 = icmp ult i32 %160, 63
  br i1 %161, label %lookup_desc.i187, label %skip_dtor.i186

lookup_desc.i187:                                 ; preds = %do_free.i183
  %idx.i188 = zext nneg i32 %tid.i185 to i64
  %slot.i189 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i188
  %desc.i190 = load ptr, ptr %slot.i189, align 8
  %162 = icmp eq ptr %desc.i190, null
  br i1 %162, label %skip_dtor.i186, label %read_dtor.i191

read_dtor.i191:                                   ; preds = %lookup_desc.i187
  %dtorp.i192 = getelementptr inbounds nuw i8, ptr %desc.i190, i64 16
  %dtor.i193 = load ptr, ptr %dtorp.i192, align 8
  %163 = icmp eq ptr %dtor.i193, null
  br i1 %163, label %skip_dtor.i186, label %call_dtor.i194

call_dtor.i194:                                   ; preds = %read_dtor.i191
  tail call void %dtor.i193(ptr nonnull %157)
  br label %skip_dtor.i186

skip_dtor.i186:                                   ; preds = %call_dtor.i194, %read_dtor.i191, %lookup_desc.i187, %do_free.i183
  tail call void @bucle_pool_free(ptr %hdr.i180)
  br label %bucle_arc_release.exit195

bucle_arc_release.exit195:                        ; preds = %bucle_arc_release.exit178, %do_release.i179, %skip_dtor.i186
  ret i32 0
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !18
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind uwtable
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #5 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !24
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !25
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !23
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #10 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !25
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #27
  unreachable

9:                                                ; preds = %6
  %10 = and i64 %1, 9223372036854775792
  %11 = add nuw nsw i64 %10, 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !18
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %9
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #28
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #29
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %12, align 8, !tbaa !18
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !25
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %7) #27
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #7 {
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
  store i32 %10, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.3) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.25, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.4) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.25, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_copy(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #7 {
  %4 = load i32, ptr %2, align 4, !tbaa !9
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %5, i64 noundef %1)
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %11 = add nuw nsw i64 %5, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %9, ptr noundef nonnull align 1 dereferenceable(1) %10, i64 %11, i1 false)
  store i32 %4, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #7 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %bucle_string_arc_length.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit:                     ; preds = %3
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %8, label %bucle_string_arc_data.exit

bucle_string_arc_length.exit.thread:              ; preds = %3
  %6 = load i64, ptr %2, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %bucle_string_arc_length.exit.thread, %bucle_string_arc_length.exit
  %9 = phi i64 [ %6, %bucle_string_arc_length.exit.thread ], [ 0, %bucle_string_arc_length.exit ]
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %1)
  unreachable

10:                                               ; preds = %bucle_string_arc_length.exit.thread
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !18
  br label %bucle_string_arc_data.exit

bucle_string_arc_data.exit:                       ; preds = %bucle_string_arc_length.exit, %10
  %13 = phi i64 [ %6, %10 ], [ 0, %bucle_string_arc_length.exit ]
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %16 = add i64 %13, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %14, i64 %16, i1 false)
  %17 = trunc i64 %13 to i32
  store i32 %17, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !9
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !18
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !23
  store i64 %4, ptr %5, align 8, !tbaa !24
  ret ptr %5
}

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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.19) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.2.32) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.3.22) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.25, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.44)
  tail call void @exit(i32 noundef 1) #30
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
  %10 = load ptr, ptr %9, align 8, !tbaa !26
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !28
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !31
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !32
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !26
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !33
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !34
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !34
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !35
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !26
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !33
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !34
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !26
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !31
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !36
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !35
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !28
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !32
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !37
  store ptr %58, ptr %9, align 8, !tbaa !26
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !36
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !28
  store ptr %27, ptr %9, align 8, !tbaa !26
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !32
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !38
  store ptr %75, ptr %74, align 8, !tbaa !28
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !32
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !37
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !37
  store ptr %82, ptr %83, align 8, !tbaa !40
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
  store ptr null, ptr %91, align 8, !tbaa !40
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !42
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #20

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.30) #31
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !40
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !28
  store ptr %15, ptr %9, align 8, !tbaa !38
  store ptr %9, ptr %14, align 8, !tbaa !28
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !37
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !37
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !35
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !26
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !28
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !32
  store i32 0, ptr %16, align 8, !tbaa !37
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !36
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !33
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !34
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !34
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !26
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !33
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !36
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  store ptr %53, ptr %10, align 8, !tbaa !34
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !26
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !26
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !33
  store ptr %58, ptr %10, align 8, !tbaa !34
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !33
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !26
  store i32 1, ptr %31, align 8, !tbaa !36
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef nonnull @.str.2.32) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.34, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.45)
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !42
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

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
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.31) #31
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !40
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
  %28 = load i32, ptr %27, align 4, !tbaa !35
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
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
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

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!8 = !{!"clang version 22.1.8"}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 2}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{i32 1, !"MaxTLSAlign", i32 65536}
!18 = !{!19, !21, i64 16}
!19 = !{!"BucleString", !20, i64 0, !20, i64 8, !21, i64 16}
!20 = !{!"long long", !11, i64 0}
!21 = !{!"p1 omnipotent char", !22, i64 0}
!22 = !{!"any pointer", !11, i64 0}
!23 = !{!11, !11, i64 0}
!24 = !{!19, !20, i64 0}
!25 = !{!19, !20, i64 8}
!26 = !{!27, !27, i64 0}
!27 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!28 = !{!29, !30, i64 16}
!29 = !{!"PoolPage", !27, i64 0, !27, i64 8, !30, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!30 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!31 = !{!29, !21, i64 32}
!32 = !{!29, !21, i64 24}
!33 = !{!29, !27, i64 8}
!34 = !{!29, !27, i64 0}
!35 = !{!29, !10, i64 44}
!36 = !{!29, !10, i64 48}
!37 = !{!29, !10, i64 40}
!38 = !{!39, !30, i64 0}
!39 = !{!"PoolFree", !30, i64 0}
!40 = !{!41, !27, i64 0}
!41 = !{!"PoolHeader", !27, i64 0, !20, i64 8}
!42 = !{!41, !20, i64 8}
!43 = !{!"branch_weights", !"expected", i32 2000, i32 1}
