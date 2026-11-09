; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.r = local_unnamed_addr global { ptr, i64 } zeroinitializer
@__bucle.src.1.a = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.1.k = local_unnamed_addr global i64 0
@.str.lit.333 = private unnamed_addr constant [6 x i8] c"size \00", align 1
@.str.lit.366 = private unnamed_addr constant [8 x i8] c"caller \00", align 1
@.str.lit.19 = private unnamed_addr constant [6 x i8] c"show \00", align 1
@.str.lit.38 = private unnamed_addr constant [6 x i8] c"peek \00", align 1
@.str.lit.68 = private unnamed_addr constant [6 x i8] c"both \00", align 1
@.str.lit.110 = private unnamed_addr constant [6 x i8] c"pair \00", align 1
@.str.lit.251 = private unnamed_addr constant [4 x i8] c"ght\00", align 1
@.str.lit.277 = private unnamed_addr constant [8 x i8] c"inside \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.18 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.19 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.20 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.31 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.32 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca [2 x ptr], align 8
  %1 = alloca [2 x ptr], align 8
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %pascal_strings_init.exit

4:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i.i, 63
  br i1 %5, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %4
  %6 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %4
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %7 = add nuw nsw i32 %count.i.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store i64 1, ptr @__bucle.src.1.k, align 8
  %.sroa.4.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %for.body1

for.body1:                                        ; preds = %pascal_strings_init.exit, %bucle_arc_release.exit204
  %storemerge394 = phi i64 [ 1, %pascal_strings_init.exit ], [ %277, %bucle_arc_release.exit204 ]
  %8 = tail call fastcc { ptr, i64 } @__bucle.src.4.make(i64 %storemerge394)
  %.fca.0.extract13 = extractvalue { ptr, i64 } %8, 0
  tail call fastcc void @__bucle.src.4.show({ ptr, i64 } %8)
  %9 = icmp eq ptr %.fca.0.extract13, null
  br i1 %9, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %for.body1
  %hdr.i = getelementptr i8, ptr %.fca.0.extract13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %10 = icmp eq i64 %rc1.i, 0
  br i1 %10, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %.fca.0.extract13, i64 -8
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
  tail call void %dtor.i(ptr nonnull %.fca.0.extract13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.body1, %do_release.i, %skip_dtor.i
  %15 = load i64, ptr @__bucle.src.1.k, align 8
  %16 = tail call fastcc { ptr, i64 } @__bucle.src.4.make(i64 %15)
  %.fca.0.extract9 = extractvalue { ptr, i64 } %16, 0
  %.fca.1.extract.i = extractvalue { ptr, i64 } %16, 1
  %17 = icmp eq ptr %.fca.0.extract9, null
  br i1 %17, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %bucle_arc_release.exit
  %hdr.i.i = getelementptr i8, ptr %.fca.0.extract9, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %18 = add i64 %rc.i.i, 1
  store i64 %18, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %bucle_arc_release.exit
  %19 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %21, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.38, i64 5, i1 false)
  %22 = load ptr, ptr %20, align 8, !tbaa !16
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 5
  store i8 0, ptr %23, align 1, !tbaa !21
  store i64 5, ptr %19, align 8, !tbaa !22
  %24 = load ptr, ptr %20, align 8, !tbaa !16
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %24) #24
  br i1 %17, label %write_cstr.exit.i, label %26

26:                                               ; preds = %bucle_arc_retain.exit.i
  %27 = getelementptr inbounds nuw i8, ptr %.fca.0.extract9, i64 16
  %28 = load ptr, ptr %27, align 8, !tbaa !16
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %26, %bucle_arc_retain.exit.i
  %29 = phi ptr [ %28, %26 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit.i ]
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %29) #24
  %31 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !16
  store i8 32, ptr %33, align 1
  %34 = load ptr, ptr %32, align 8, !tbaa !16
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  store i8 0, ptr %35, align 1, !tbaa !21
  store i64 1, ptr %31, align 8, !tbaa !22
  %36 = load ptr, ptr %32, align 8, !tbaa !16
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %36) #24
  %38 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.extract.i)
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i3.i = getelementptr i8, ptr %31, i64 -16
  %rc.i4.i = load i64, ptr %hdr.i3.i, align 8
  %rc1.i.i = add i64 %rc.i4.i, -1
  store i64 %rc1.i.i, ptr %hdr.i3.i, align 8
  %39 = icmp eq i64 %rc1.i.i, 0
  br i1 %39, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %write_cstr.exit.i
  %tidp.i.i = getelementptr i8, ptr %31, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %40 = add i32 %tid.i.i, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i18 = zext nneg i32 %tid.i.i to i64
  %slot.i.i19 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i18
  %desc.i.i = load ptr, ptr %slot.i.i19, align 8
  %42 = icmp eq ptr %desc.i.i, null
  br i1 %42, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %43 = icmp eq ptr %dtor.i.i, null
  br i1 %43, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %31)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i3.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %write_cstr.exit.i
  %hdr.i5.i = getelementptr i8, ptr %19, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i7.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i7.i, ptr %hdr.i5.i, align 4
  %44 = icmp eq i64 %rc1.i7.i, 0
  br i1 %44, label %do_free.i8.i, label %bucle_arc_release.exit20.i

do_free.i8.i:                                     ; preds = %bucle_arc_release.exit.i
  %tidp.i9.i = getelementptr i8, ptr %19, i64 -8
  %tid.i10.i = load i32, ptr %tidp.i9.i, align 4
  %45 = add i32 %tid.i10.i, -1
  %46 = icmp ult i32 %45, 63
  br i1 %46, label %lookup_desc.i12.i, label %skip_dtor.i11.i

lookup_desc.i12.i:                                ; preds = %do_free.i8.i
  %idx.i13.i = zext nneg i32 %tid.i10.i to i64
  %slot.i14.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13.i
  %desc.i15.i = load ptr, ptr %slot.i14.i, align 8
  %47 = icmp eq ptr %desc.i15.i, null
  br i1 %47, label %skip_dtor.i11.i, label %read_dtor.i16.i

read_dtor.i16.i:                                  ; preds = %lookup_desc.i12.i
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i15.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %48 = icmp eq ptr %dtor.i18.i, null
  br i1 %48, label %skip_dtor.i11.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %read_dtor.i16.i
  tail call void %dtor.i18.i(ptr nonnull %19)
  br label %skip_dtor.i11.i

skip_dtor.i11.i:                                  ; preds = %call_dtor.i19.i, %read_dtor.i16.i, %lookup_desc.i12.i, %do_free.i8.i
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit20.i

bucle_arc_release.exit20.i:                       ; preds = %skip_dtor.i11.i, %bucle_arc_release.exit.i
  br i1 %17, label %bucle_arc_release.exit36, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit20.i
  %hdr.i21.i = getelementptr i8, ptr %.fca.0.extract9, i64 -16
  %rc.i22.i = load i64, ptr %hdr.i21.i, align 4
  %rc1.i23.i = add i64 %rc.i22.i, -1
  store i64 %rc1.i23.i, ptr %hdr.i21.i, align 4
  %49 = icmp eq i64 %rc1.i23.i, 0
  br i1 %49, label %do_free.i24.i, label %do_release.i20

do_free.i24.i:                                    ; preds = %do_release.i.i
  %tidp.i25.i = getelementptr i8, ptr %.fca.0.extract9, i64 -8
  %tid.i26.i = load i32, ptr %tidp.i25.i, align 4
  %50 = add i32 %tid.i26.i, -1
  %51 = icmp ult i32 %50, 63
  br i1 %51, label %lookup_desc.i28.i, label %skip_dtor.i27.i

lookup_desc.i28.i:                                ; preds = %do_free.i24.i
  %idx.i29.i = zext nneg i32 %tid.i26.i to i64
  %slot.i30.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29.i
  %desc.i31.i = load ptr, ptr %slot.i30.i, align 8
  %52 = icmp eq ptr %desc.i31.i, null
  br i1 %52, label %skip_dtor.i27.i, label %read_dtor.i32.i

read_dtor.i32.i:                                  ; preds = %lookup_desc.i28.i
  %dtorp.i33.i = getelementptr inbounds nuw i8, ptr %desc.i31.i, i64 16
  %dtor.i34.i = load ptr, ptr %dtorp.i33.i, align 8
  %53 = icmp eq ptr %dtor.i34.i, null
  br i1 %53, label %skip_dtor.i27.i, label %call_dtor.i35.i

call_dtor.i35.i:                                  ; preds = %read_dtor.i32.i
  tail call void %dtor.i34.i(ptr nonnull %.fca.0.extract9)
  br label %skip_dtor.i27.i

skip_dtor.i27.i:                                  ; preds = %call_dtor.i35.i, %read_dtor.i32.i, %lookup_desc.i28.i, %do_free.i24.i
  tail call void @bucle_pool_free(ptr %hdr.i21.i)
  %rc.i22.pre = load i64, ptr %hdr.i21.i, align 4
  br label %do_release.i20

do_release.i20:                                   ; preds = %do_release.i.i, %skip_dtor.i27.i
  %rc.i22 = phi i64 [ %rc1.i23.i, %do_release.i.i ], [ %rc.i22.pre, %skip_dtor.i27.i ]
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21.i, align 4
  %54 = icmp eq i64 %rc1.i23, 0
  br i1 %54, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %do_release.i20
  %tidp.i25 = getelementptr i8, ptr %.fca.0.extract9, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %55 = add i32 %tid.i26, -1
  %56 = icmp ult i32 %55, 63
  br i1 %56, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %57 = icmp eq ptr %desc.i31, null
  br i1 %57, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %58 = icmp eq ptr %dtor.i34, null
  br i1 %58, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %.fca.0.extract9)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21.i)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit20.i, %do_release.i20, %skip_dtor.i27
  %59 = load i64, ptr @__bucle.src.1.k, align 8
  %60 = tail call fastcc { ptr, i64 } @__bucle.src.4.make(i64 %59)
  %.fca.0.extract5 = extractvalue { ptr, i64 } %60, 0
  %61 = load i64, ptr @__bucle.src.1.k, align 8
  %62 = add i64 %61, 10
  %63 = tail call fastcc { ptr, i64 } @__bucle.src.4.make(i64 %62)
  %.fca.0.extract1 = extractvalue { ptr, i64 } %63, 0
  %.fca.1.extract4.i = extractvalue { ptr, i64 } %60, 1
  %64 = icmp eq ptr %.fca.0.extract5, null
  br i1 %64, label %bucle_arc_retain.exit.i40, label %do_retain.i.i37

do_retain.i.i37:                                  ; preds = %bucle_arc_release.exit36
  %hdr.i.i38 = getelementptr i8, ptr %.fca.0.extract5, i64 -16
  %rc.i.i39 = load i64, ptr %hdr.i.i38, align 4
  %65 = add i64 %rc.i.i39, 1
  store i64 %65, ptr %hdr.i.i38, align 4
  br label %bucle_arc_retain.exit.i40

bucle_arc_retain.exit.i40:                        ; preds = %do_retain.i.i37, %bucle_arc_release.exit36
  %.fca.1.extract.i42 = extractvalue { ptr, i64 } %63, 1
  %66 = icmp eq ptr %.fca.0.extract1, null
  br i1 %66, label %bucle_arc_retain.exit16.i, label %do_retain.i13.i

do_retain.i13.i:                                  ; preds = %bucle_arc_retain.exit.i40
  %hdr.i10.i = getelementptr i8, ptr %.fca.0.extract1, i64 -16
  %rc.i11.i = load i64, ptr %hdr.i10.i, align 4
  %67 = add i64 %rc.i11.i, 2
  store i64 %67, ptr %hdr.i10.i, align 4
  br label %bucle_arc_retain.exit16.i

bucle_arc_retain.exit16.i:                        ; preds = %do_retain.i13.i, %bucle_arc_retain.exit.i40
  br i1 %64, label %bucle_arc_release.exit.i45, label %do_release.i.i43

do_release.i.i43:                                 ; preds = %bucle_arc_retain.exit16.i
  %hdr.i17.i = getelementptr i8, ptr %.fca.0.extract5, i64 -16
  %rc.i18.i = load i64, ptr %hdr.i17.i, align 4
  %rc1.i.i44 = add i64 %rc.i18.i, -1
  store i64 %rc1.i.i44, ptr %hdr.i17.i, align 4
  %68 = icmp eq i64 %rc1.i.i44, 0
  br i1 %68, label %do_free.i.i48, label %bucle_arc_release.exit.i45

do_free.i.i48:                                    ; preds = %do_release.i.i43
  %tidp.i.i49 = getelementptr i8, ptr %.fca.0.extract5, i64 -8
  %tid.i.i50 = load i32, ptr %tidp.i.i49, align 4
  %69 = add i32 %tid.i.i50, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i.i52, label %skip_dtor.i.i51

lookup_desc.i.i52:                                ; preds = %do_free.i.i48
  %idx.i.i53 = zext nneg i32 %tid.i.i50 to i64
  %slot.i.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i53
  %desc.i.i55 = load ptr, ptr %slot.i.i54, align 8
  %71 = icmp eq ptr %desc.i.i55, null
  br i1 %71, label %skip_dtor.i.i51, label %read_dtor.i.i56

read_dtor.i.i56:                                  ; preds = %lookup_desc.i.i52
  %dtorp.i.i57 = getelementptr inbounds nuw i8, ptr %desc.i.i55, i64 16
  %dtor.i.i58 = load ptr, ptr %dtorp.i.i57, align 8
  %72 = icmp eq ptr %dtor.i.i58, null
  br i1 %72, label %skip_dtor.i.i51, label %call_dtor.i.i59

call_dtor.i.i59:                                  ; preds = %read_dtor.i.i56
  tail call void %dtor.i.i58(ptr nonnull %.fca.0.extract5)
  br label %skip_dtor.i.i51

skip_dtor.i.i51:                                  ; preds = %call_dtor.i.i59, %read_dtor.i.i56, %lookup_desc.i.i52, %do_free.i.i48
  tail call void @bucle_pool_free(ptr %hdr.i17.i)
  br label %bucle_arc_release.exit.i45

bucle_arc_release.exit.i45:                       ; preds = %skip_dtor.i.i51, %do_release.i.i43, %bucle_arc_retain.exit16.i
  %73 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 16
  %75 = load ptr, ptr %74, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %75, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.68, i64 5, i1 false)
  %76 = load ptr, ptr %74, align 8, !tbaa !16
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 5
  store i8 0, ptr %77, align 1, !tbaa !21
  store i64 5, ptr %73, align 8, !tbaa !22
  %78 = load ptr, ptr %74, align 8, !tbaa !16
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %78) #24
  br i1 %66, label %write_cstr.exit.i46, label %80

80:                                               ; preds = %bucle_arc_release.exit.i45
  %81 = getelementptr inbounds nuw i8, ptr %.fca.0.extract1, i64 16
  %82 = load ptr, ptr %81, align 8, !tbaa !16
  br label %write_cstr.exit.i46

write_cstr.exit.i46:                              ; preds = %80, %bucle_arc_release.exit.i45
  %83 = phi ptr [ %82, %80 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit.i45 ]
  %84 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %83) #24
  %85 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !16
  store i8 32, ptr %87, align 1
  %88 = load ptr, ptr %86, align 8, !tbaa !16
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 1
  store i8 0, ptr %89, align 1, !tbaa !21
  store i64 1, ptr %85, align 8, !tbaa !22
  %90 = load ptr, ptr %86, align 8, !tbaa !16
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %90) #24
  %92 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.extract4.i)
  %93 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %95 = load ptr, ptr %94, align 8, !tbaa !16
  store i8 32, ptr %95, align 1
  %96 = load ptr, ptr %94, align 8, !tbaa !16
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 1
  store i8 0, ptr %97, align 1, !tbaa !21
  store i64 1, ptr %93, align 8, !tbaa !22
  %98 = load ptr, ptr %94, align 8, !tbaa !16
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %98) #24
  %100 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.extract.i42)
  %putchar.i.i47 = tail call i32 @putchar(i32 10)
  %hdr.i20.i = getelementptr i8, ptr %93, i64 -16
  %rc.i21.i = load i64, ptr %hdr.i20.i, align 8
  %rc1.i22.i = add i64 %rc.i21.i, -1
  store i64 %rc1.i22.i, ptr %hdr.i20.i, align 8
  %101 = icmp eq i64 %rc1.i22.i, 0
  br i1 %101, label %do_free.i23.i, label %bucle_arc_release.exit35.i

do_free.i23.i:                                    ; preds = %write_cstr.exit.i46
  %tidp.i24.i = getelementptr i8, ptr %93, i64 -8
  %tid.i25.i = load i32, ptr %tidp.i24.i, align 4
  %102 = add i32 %tid.i25.i, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i27.i, label %skip_dtor.i26.i

lookup_desc.i27.i:                                ; preds = %do_free.i23.i
  %idx.i28.i = zext nneg i32 %tid.i25.i to i64
  %slot.i29.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28.i
  %desc.i30.i = load ptr, ptr %slot.i29.i, align 8
  %104 = icmp eq ptr %desc.i30.i, null
  br i1 %104, label %skip_dtor.i26.i, label %read_dtor.i31.i

read_dtor.i31.i:                                  ; preds = %lookup_desc.i27.i
  %dtorp.i32.i = getelementptr inbounds nuw i8, ptr %desc.i30.i, i64 16
  %dtor.i33.i = load ptr, ptr %dtorp.i32.i, align 8
  %105 = icmp eq ptr %dtor.i33.i, null
  br i1 %105, label %skip_dtor.i26.i, label %call_dtor.i34.i

call_dtor.i34.i:                                  ; preds = %read_dtor.i31.i
  tail call void %dtor.i33.i(ptr nonnull %93)
  br label %skip_dtor.i26.i

skip_dtor.i26.i:                                  ; preds = %call_dtor.i34.i, %read_dtor.i31.i, %lookup_desc.i27.i, %do_free.i23.i
  tail call void @bucle_pool_free(ptr %hdr.i20.i)
  br label %bucle_arc_release.exit35.i

bucle_arc_release.exit35.i:                       ; preds = %skip_dtor.i26.i, %write_cstr.exit.i46
  %hdr.i37.i = getelementptr i8, ptr %85, i64 -16
  %rc.i38.i = load i64, ptr %hdr.i37.i, align 4
  %rc1.i39.i = add i64 %rc.i38.i, -1
  store i64 %rc1.i39.i, ptr %hdr.i37.i, align 4
  %106 = icmp eq i64 %rc1.i39.i, 0
  br i1 %106, label %do_free.i40.i, label %bucle_arc_release.exit52.i

do_free.i40.i:                                    ; preds = %bucle_arc_release.exit35.i
  %tidp.i41.i = getelementptr i8, ptr %85, i64 -8
  %tid.i42.i = load i32, ptr %tidp.i41.i, align 4
  %107 = add i32 %tid.i42.i, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i44.i, label %skip_dtor.i43.i

lookup_desc.i44.i:                                ; preds = %do_free.i40.i
  %idx.i45.i = zext nneg i32 %tid.i42.i to i64
  %slot.i46.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45.i
  %desc.i47.i = load ptr, ptr %slot.i46.i, align 8
  %109 = icmp eq ptr %desc.i47.i, null
  br i1 %109, label %skip_dtor.i43.i, label %read_dtor.i48.i

read_dtor.i48.i:                                  ; preds = %lookup_desc.i44.i
  %dtorp.i49.i = getelementptr inbounds nuw i8, ptr %desc.i47.i, i64 16
  %dtor.i50.i = load ptr, ptr %dtorp.i49.i, align 8
  %110 = icmp eq ptr %dtor.i50.i, null
  br i1 %110, label %skip_dtor.i43.i, label %call_dtor.i51.i

call_dtor.i51.i:                                  ; preds = %read_dtor.i48.i
  tail call void %dtor.i50.i(ptr nonnull %85)
  br label %skip_dtor.i43.i

skip_dtor.i43.i:                                  ; preds = %call_dtor.i51.i, %read_dtor.i48.i, %lookup_desc.i44.i, %do_free.i40.i
  tail call void @bucle_pool_free(ptr %hdr.i37.i)
  br label %bucle_arc_release.exit52.i

bucle_arc_release.exit52.i:                       ; preds = %skip_dtor.i43.i, %bucle_arc_release.exit35.i
  %hdr.i54.i = getelementptr i8, ptr %73, i64 -16
  %rc.i55.i = load i64, ptr %hdr.i54.i, align 4
  %rc1.i56.i = add i64 %rc.i55.i, -1
  store i64 %rc1.i56.i, ptr %hdr.i54.i, align 4
  %111 = icmp eq i64 %rc1.i56.i, 0
  br i1 %111, label %do_free.i57.i, label %bucle_arc_release.exit69.i

do_free.i57.i:                                    ; preds = %bucle_arc_release.exit52.i
  %tidp.i58.i = getelementptr i8, ptr %73, i64 -8
  %tid.i59.i = load i32, ptr %tidp.i58.i, align 4
  %112 = add i32 %tid.i59.i, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i61.i, label %skip_dtor.i60.i

lookup_desc.i61.i:                                ; preds = %do_free.i57.i
  %idx.i62.i = zext nneg i32 %tid.i59.i to i64
  %slot.i63.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62.i
  %desc.i64.i = load ptr, ptr %slot.i63.i, align 8
  %114 = icmp eq ptr %desc.i64.i, null
  br i1 %114, label %skip_dtor.i60.i, label %read_dtor.i65.i

read_dtor.i65.i:                                  ; preds = %lookup_desc.i61.i
  %dtorp.i66.i = getelementptr inbounds nuw i8, ptr %desc.i64.i, i64 16
  %dtor.i67.i = load ptr, ptr %dtorp.i66.i, align 8
  %115 = icmp eq ptr %dtor.i67.i, null
  br i1 %115, label %skip_dtor.i60.i, label %call_dtor.i68.i

call_dtor.i68.i:                                  ; preds = %read_dtor.i65.i
  tail call void %dtor.i67.i(ptr nonnull %73)
  br label %skip_dtor.i60.i

skip_dtor.i60.i:                                  ; preds = %call_dtor.i68.i, %read_dtor.i65.i, %lookup_desc.i61.i, %do_free.i57.i
  tail call void @bucle_pool_free(ptr %hdr.i54.i)
  br label %bucle_arc_release.exit69.i

bucle_arc_release.exit69.i:                       ; preds = %skip_dtor.i60.i, %bucle_arc_release.exit52.i
  br i1 %66, label %bucle_arc_release.exit76, label %do_release.i70.i

do_release.i70.i:                                 ; preds = %bucle_arc_release.exit69.i
  %hdr.i71.i = getelementptr i8, ptr %.fca.0.extract1, i64 -16
  %rc.i72.i = load i64, ptr %hdr.i71.i, align 4
  %rc1.i73.i = add i64 %rc.i72.i, -1
  store i64 %rc1.i73.i, ptr %hdr.i71.i, align 4
  %116 = icmp eq i64 %rc1.i73.i, 0
  br i1 %116, label %do_free.i74.i, label %do_release.i87.i

do_free.i74.i:                                    ; preds = %do_release.i70.i
  %tidp.i75.i = getelementptr i8, ptr %.fca.0.extract1, i64 -8
  %tid.i76.i = load i32, ptr %tidp.i75.i, align 4
  %117 = add i32 %tid.i76.i, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i78.i, label %skip_dtor.i77.i

lookup_desc.i78.i:                                ; preds = %do_free.i74.i
  %idx.i79.i = zext nneg i32 %tid.i76.i to i64
  %slot.i80.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i79.i
  %desc.i81.i = load ptr, ptr %slot.i80.i, align 8
  %119 = icmp eq ptr %desc.i81.i, null
  br i1 %119, label %skip_dtor.i77.i, label %read_dtor.i82.i

read_dtor.i82.i:                                  ; preds = %lookup_desc.i78.i
  %dtorp.i83.i = getelementptr inbounds nuw i8, ptr %desc.i81.i, i64 16
  %dtor.i84.i = load ptr, ptr %dtorp.i83.i, align 8
  %120 = icmp eq ptr %dtor.i84.i, null
  br i1 %120, label %skip_dtor.i77.i, label %call_dtor.i85.i

call_dtor.i85.i:                                  ; preds = %read_dtor.i82.i
  tail call void %dtor.i84.i(ptr nonnull %.fca.0.extract1)
  br label %skip_dtor.i77.i

skip_dtor.i77.i:                                  ; preds = %call_dtor.i85.i, %read_dtor.i82.i, %lookup_desc.i78.i, %do_free.i74.i
  tail call void @bucle_pool_free(ptr %hdr.i71.i)
  %rc.i89.pre.i = load i64, ptr %hdr.i71.i, align 4
  br label %do_release.i87.i

do_release.i87.i:                                 ; preds = %skip_dtor.i77.i, %do_release.i70.i
  %rc.i89.i = phi i64 [ %rc1.i73.i, %do_release.i70.i ], [ %rc.i89.pre.i, %skip_dtor.i77.i ]
  %rc1.i90.i = add i64 %rc.i89.i, -1
  store i64 %rc1.i90.i, ptr %hdr.i71.i, align 4
  %121 = icmp eq i64 %rc1.i90.i, 0
  br i1 %121, label %do_free.i91.i, label %do_release.i60

do_free.i91.i:                                    ; preds = %do_release.i87.i
  %tidp.i92.i = getelementptr i8, ptr %.fca.0.extract1, i64 -8
  %tid.i93.i = load i32, ptr %tidp.i92.i, align 4
  %122 = add i32 %tid.i93.i, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i95.i, label %skip_dtor.i94.i

lookup_desc.i95.i:                                ; preds = %do_free.i91.i
  %idx.i96.i = zext nneg i32 %tid.i93.i to i64
  %slot.i97.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96.i
  %desc.i98.i = load ptr, ptr %slot.i97.i, align 8
  %124 = icmp eq ptr %desc.i98.i, null
  br i1 %124, label %skip_dtor.i94.i, label %read_dtor.i99.i

read_dtor.i99.i:                                  ; preds = %lookup_desc.i95.i
  %dtorp.i100.i = getelementptr inbounds nuw i8, ptr %desc.i98.i, i64 16
  %dtor.i101.i = load ptr, ptr %dtorp.i100.i, align 8
  %125 = icmp eq ptr %dtor.i101.i, null
  br i1 %125, label %skip_dtor.i94.i, label %call_dtor.i102.i

call_dtor.i102.i:                                 ; preds = %read_dtor.i99.i
  tail call void %dtor.i101.i(ptr nonnull %.fca.0.extract1)
  br label %skip_dtor.i94.i

skip_dtor.i94.i:                                  ; preds = %call_dtor.i102.i, %read_dtor.i99.i, %lookup_desc.i95.i, %do_free.i91.i
  tail call void @bucle_pool_free(ptr %hdr.i71.i)
  %rc.i62.pre = load i64, ptr %hdr.i71.i, align 4
  br label %do_release.i60

do_release.i60:                                   ; preds = %do_release.i87.i, %skip_dtor.i94.i
  %rc.i62 = phi i64 [ %rc1.i90.i, %do_release.i87.i ], [ %rc.i62.pre, %skip_dtor.i94.i ]
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i71.i, align 4
  %126 = icmp eq i64 %rc1.i63, 0
  br i1 %126, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %do_release.i60
  %tidp.i65 = getelementptr i8, ptr %.fca.0.extract1, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %127 = add i32 %tid.i66, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %129 = icmp eq ptr %desc.i71, null
  br i1 %129, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %130 = icmp eq ptr %dtor.i74, null
  br i1 %130, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %.fca.0.extract1)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @bucle_pool_free(ptr %hdr.i71.i)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %bucle_arc_release.exit69.i, %do_release.i60, %skip_dtor.i67
  br i1 %64, label %bucle_arc_release.exit93, label %do_release.i77

do_release.i77:                                   ; preds = %bucle_arc_release.exit76
  %hdr.i78 = getelementptr i8, ptr %.fca.0.extract5, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 4
  %131 = icmp eq i64 %rc1.i80, 0
  br i1 %131, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %do_release.i77
  %tidp.i82 = getelementptr i8, ptr %.fca.0.extract5, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %132 = add i32 %tid.i83, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %134 = icmp eq ptr %desc.i88, null
  br i1 %134, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %135 = icmp eq ptr %dtor.i91, null
  br i1 %135, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %.fca.0.extract5)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @bucle_pool_free(ptr %hdr.i78)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %do_release.i77, %skip_dtor.i84
  %136 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %137 = getelementptr inbounds nuw i8, ptr %136, i64 16
  %138 = load ptr, ptr %137, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %138, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.333, i64 5, i1 false)
  %139 = load ptr, ptr %137, align 8, !tbaa !16
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 5
  store i8 0, ptr %140, align 1, !tbaa !21
  store i64 5, ptr %136, align 8, !tbaa !22
  %141 = load ptr, ptr %137, align 8, !tbaa !16
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %141) #24
  %143 = load i64, ptr @__bucle.src.1.k, align 8
  %144 = tail call fastcc { ptr, i64 } @__bucle.src.4.make(i64 %143)
  %.fca.0.extract = extractvalue { ptr, i64 } %144, 0
  %145 = icmp eq ptr %.fca.0.extract, null
  br i1 %145, label %bucle_arc_retain.exit.i98, label %do_retain.i.i95

do_retain.i.i95:                                  ; preds = %bucle_arc_release.exit93
  %hdr.i.i96 = getelementptr i8, ptr %.fca.0.extract, i64 -16
  %rc.i.i97 = load i64, ptr %hdr.i.i96, align 4
  %146 = add i64 %rc.i.i97, 1
  store i64 %146, ptr %hdr.i.i96, align 4
  br label %bucle_arc_retain.exit.i98

bucle_arc_retain.exit.i98:                        ; preds = %do_retain.i.i95, %bucle_arc_release.exit93
  %147 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load ptr, ptr %148, align 8, !tbaa !16
  store i16 11822, ptr %149, align 1
  %150 = load ptr, ptr %148, align 8, !tbaa !16
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 2
  store i8 0, ptr %151, align 1, !tbaa !21
  store i64 2, ptr %147, align 8, !tbaa !22
  br i1 %145, label %.thread.i, label %153

.thread.i:                                        ; preds = %bucle_arc_retain.exit.i98
  %152 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  br label %pascal_string_concat.exit.i

153:                                              ; preds = %bucle_arc_retain.exit.i98
  %154 = load i64, ptr %.fca.0.extract, align 8, !tbaa !22
  %155 = add i64 %154, 2
  %156 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %155)
  %157 = getelementptr inbounds nuw i8, ptr %.fca.0.extract, i64 16
  %158 = load ptr, ptr %157, align 8, !tbaa !16
  br label %pascal_string_concat.exit.i

pascal_string_concat.exit.i:                      ; preds = %153, %.thread.i
  %159 = phi ptr [ %156, %153 ], [ %152, %.thread.i ]
  %160 = phi i64 [ %155, %153 ], [ 2, %.thread.i ]
  %161 = phi i64 [ %154, %153 ], [ 0, %.thread.i ]
  %162 = phi ptr [ %158, %153 ], [ @kPascalEmptyStringData, %.thread.i ]
  %163 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %164 = load ptr, ptr %163, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %164, ptr align 1 %162, i64 %161, i1 false)
  %165 = load ptr, ptr %163, align 8, !tbaa !16
  %166 = load ptr, ptr %148, align 8, !tbaa !16
  %167 = getelementptr inbounds i8, ptr %165, i64 %161
  %168 = load i16, ptr %166, align 1
  store i16 %168, ptr %167, align 1
  %169 = load ptr, ptr %163, align 8, !tbaa !16
  %170 = getelementptr inbounds i8, ptr %169, i64 %160
  store i8 0, ptr %170, align 1, !tbaa !21
  store i64 %160, ptr %159, align 8, !tbaa !22
  %hdr.i6.i = getelementptr i8, ptr %159, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 8
  %171 = add i64 %rc.i7.i, 1
  store i64 %171, ptr %hdr.i6.i, align 8
  br i1 %145, label %bucle_arc_release.exit.i101, label %do_release.i.i99

do_release.i.i99:                                 ; preds = %pascal_string_concat.exit.i
  %hdr.i8.i = getelementptr i8, ptr %.fca.0.extract, i64 -16
  %rc.i9.i = load i64, ptr %hdr.i8.i, align 4
  %rc1.i.i100 = add i64 %rc.i9.i, -1
  store i64 %rc1.i.i100, ptr %hdr.i8.i, align 4
  %172 = icmp eq i64 %rc1.i.i100, 0
  br i1 %172, label %do_free.i.i103, label %bucle_arc_release.exit.i101

do_free.i.i103:                                   ; preds = %do_release.i.i99
  %tidp.i.i104 = getelementptr i8, ptr %.fca.0.extract, i64 -8
  %tid.i.i105 = load i32, ptr %tidp.i.i104, align 4
  %173 = add i32 %tid.i.i105, -1
  %174 = icmp ult i32 %173, 63
  br i1 %174, label %lookup_desc.i.i107, label %skip_dtor.i.i106

lookup_desc.i.i107:                               ; preds = %do_free.i.i103
  %idx.i.i108 = zext nneg i32 %tid.i.i105 to i64
  %slot.i.i109 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i108
  %desc.i.i110 = load ptr, ptr %slot.i.i109, align 8
  %175 = icmp eq ptr %desc.i.i110, null
  br i1 %175, label %skip_dtor.i.i106, label %read_dtor.i.i111

read_dtor.i.i111:                                 ; preds = %lookup_desc.i.i107
  %dtorp.i.i112 = getelementptr inbounds nuw i8, ptr %desc.i.i110, i64 16
  %dtor.i.i113 = load ptr, ptr %dtorp.i.i112, align 8
  %176 = icmp eq ptr %dtor.i.i113, null
  br i1 %176, label %skip_dtor.i.i106, label %call_dtor.i.i114

call_dtor.i.i114:                                 ; preds = %read_dtor.i.i111
  tail call void %dtor.i.i113(ptr nonnull %.fca.0.extract)
  br label %skip_dtor.i.i106

skip_dtor.i.i106:                                 ; preds = %call_dtor.i.i114, %read_dtor.i.i111, %lookup_desc.i.i107, %do_free.i.i103
  tail call void @bucle_pool_free(ptr %hdr.i8.i)
  br label %bucle_arc_release.exit.i101

bucle_arc_release.exit.i101:                      ; preds = %skip_dtor.i.i106, %do_release.i.i99, %pascal_string_concat.exit.i
  %rc.i12.i = load i64, ptr %hdr.i6.i, align 4
  %rc1.i13.i = add i64 %rc.i12.i, -1
  store i64 %rc1.i13.i, ptr %hdr.i6.i, align 4
  %177 = icmp eq i64 %rc1.i13.i, 0
  br i1 %177, label %do_free.i14.i, label %bucle_arc_release.exit26.i

do_free.i14.i:                                    ; preds = %bucle_arc_release.exit.i101
  %tidp.i15.i = getelementptr i8, ptr %159, i64 -8
  %tid.i16.i = load i32, ptr %tidp.i15.i, align 4
  %178 = add i32 %tid.i16.i, -1
  %179 = icmp ult i32 %178, 63
  br i1 %179, label %lookup_desc.i18.i, label %skip_dtor.i17.i

lookup_desc.i18.i:                                ; preds = %do_free.i14.i
  %idx.i19.i = zext nneg i32 %tid.i16.i to i64
  %slot.i20.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i19.i
  %desc.i21.i = load ptr, ptr %slot.i20.i, align 8
  %180 = icmp eq ptr %desc.i21.i, null
  br i1 %180, label %skip_dtor.i17.i, label %read_dtor.i22.i

read_dtor.i22.i:                                  ; preds = %lookup_desc.i18.i
  %dtorp.i23.i = getelementptr inbounds nuw i8, ptr %desc.i21.i, i64 16
  %dtor.i24.i = load ptr, ptr %dtorp.i23.i, align 8
  %181 = icmp eq ptr %dtor.i24.i, null
  br i1 %181, label %skip_dtor.i17.i, label %call_dtor.i25.i

call_dtor.i25.i:                                  ; preds = %read_dtor.i22.i
  tail call void %dtor.i24.i(ptr nonnull %159)
  br label %skip_dtor.i17.i

skip_dtor.i17.i:                                  ; preds = %call_dtor.i25.i, %read_dtor.i22.i, %lookup_desc.i18.i, %do_free.i14.i
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit26.i

bucle_arc_release.exit26.i:                       ; preds = %skip_dtor.i17.i, %bucle_arc_release.exit.i101
  %hdr.i28.i = getelementptr i8, ptr %147, i64 -16
  %rc.i29.i = load i64, ptr %hdr.i28.i, align 4
  %rc1.i30.i = add i64 %rc.i29.i, -1
  store i64 %rc1.i30.i, ptr %hdr.i28.i, align 4
  %182 = icmp eq i64 %rc1.i30.i, 0
  br i1 %182, label %do_free.i31.i, label %bucle_arc_release.exit43.i

do_free.i31.i:                                    ; preds = %bucle_arc_release.exit26.i
  %tidp.i32.i = getelementptr i8, ptr %147, i64 -8
  %tid.i33.i = load i32, ptr %tidp.i32.i, align 4
  %183 = add i32 %tid.i33.i, -1
  %184 = icmp ult i32 %183, 63
  br i1 %184, label %lookup_desc.i35.i, label %skip_dtor.i34.i

lookup_desc.i35.i:                                ; preds = %do_free.i31.i
  %idx.i36.i = zext nneg i32 %tid.i33.i to i64
  %slot.i37.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36.i
  %desc.i38.i = load ptr, ptr %slot.i37.i, align 8
  %185 = icmp eq ptr %desc.i38.i, null
  br i1 %185, label %skip_dtor.i34.i, label %read_dtor.i39.i

read_dtor.i39.i:                                  ; preds = %lookup_desc.i35.i
  %dtorp.i40.i = getelementptr inbounds nuw i8, ptr %desc.i38.i, i64 16
  %dtor.i41.i = load ptr, ptr %dtorp.i40.i, align 8
  %186 = icmp eq ptr %dtor.i41.i, null
  br i1 %186, label %skip_dtor.i34.i, label %call_dtor.i42.i

call_dtor.i42.i:                                  ; preds = %read_dtor.i39.i
  tail call void %dtor.i41.i(ptr nonnull %147)
  br label %skip_dtor.i34.i

skip_dtor.i34.i:                                  ; preds = %call_dtor.i42.i, %read_dtor.i39.i, %lookup_desc.i35.i, %do_free.i31.i
  tail call void @bucle_pool_free(ptr %hdr.i28.i)
  br label %bucle_arc_release.exit43.i

bucle_arc_release.exit43.i:                       ; preds = %skip_dtor.i34.i, %bucle_arc_release.exit26.i
  %187 = load i64, ptr %159, align 8, !tbaa !22
  %rc.i46.i = load i64, ptr %hdr.i6.i, align 8
  %rc1.i47.i = add i64 %rc.i46.i, -1
  store i64 %rc1.i47.i, ptr %hdr.i6.i, align 8
  %188 = icmp eq i64 %rc1.i47.i, 0
  br i1 %188, label %do_free.i48.i, label %__bucle.src.4.size.exit

do_free.i48.i:                                    ; preds = %bucle_arc_release.exit43.i
  %tidp.i49.i = getelementptr i8, ptr %159, i64 -8
  %tid.i50.i = load i32, ptr %tidp.i49.i, align 4
  %189 = add i32 %tid.i50.i, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i52.i, label %skip_dtor.i51.i

lookup_desc.i52.i:                                ; preds = %do_free.i48.i
  %idx.i53.i = zext nneg i32 %tid.i50.i to i64
  %slot.i54.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53.i
  %desc.i55.i = load ptr, ptr %slot.i54.i, align 8
  %191 = icmp eq ptr %desc.i55.i, null
  br i1 %191, label %skip_dtor.i51.i, label %read_dtor.i56.i

read_dtor.i56.i:                                  ; preds = %lookup_desc.i52.i
  %dtorp.i57.i = getelementptr inbounds nuw i8, ptr %desc.i55.i, i64 16
  %dtor.i58.i = load ptr, ptr %dtorp.i57.i, align 8
  %192 = icmp eq ptr %dtor.i58.i, null
  br i1 %192, label %skip_dtor.i51.i, label %call_dtor.i59.i

call_dtor.i59.i:                                  ; preds = %read_dtor.i56.i
  tail call void %dtor.i58.i(ptr nonnull %159)
  br label %skip_dtor.i51.i

skip_dtor.i51.i:                                  ; preds = %call_dtor.i59.i, %read_dtor.i56.i, %lookup_desc.i52.i, %do_free.i48.i
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %__bucle.src.4.size.exit

__bucle.src.4.size.exit:                          ; preds = %bucle_arc_release.exit43.i, %skip_dtor.i51.i
  %.fca.1.extract.i102 = extractvalue { ptr, i64 } %144, 1
  %193 = add i64 %187, %.fca.1.extract.i102
  %194 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %193)
  %putchar.i = tail call i32 @putchar(i32 10)
  br i1 %145, label %bucle_arc_release.exit131, label %do_release.i115

do_release.i115:                                  ; preds = %__bucle.src.4.size.exit
  %hdr.i116 = getelementptr i8, ptr %.fca.0.extract, i64 -16
  %rc.i117 = load i64, ptr %hdr.i116, align 4
  %rc1.i118 = add i64 %rc.i117, -1
  store i64 %rc1.i118, ptr %hdr.i116, align 4
  %195 = icmp eq i64 %rc1.i118, 0
  br i1 %195, label %do_free.i119, label %bucle_arc_release.exit131

do_free.i119:                                     ; preds = %do_release.i115
  %tidp.i120 = getelementptr i8, ptr %.fca.0.extract, i64 -8
  %tid.i121 = load i32, ptr %tidp.i120, align 4
  %196 = add i32 %tid.i121, -1
  %197 = icmp ult i32 %196, 63
  br i1 %197, label %lookup_desc.i123, label %skip_dtor.i122

lookup_desc.i123:                                 ; preds = %do_free.i119
  %idx.i124 = zext nneg i32 %tid.i121 to i64
  %slot.i125 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i124
  %desc.i126 = load ptr, ptr %slot.i125, align 8
  %198 = icmp eq ptr %desc.i126, null
  br i1 %198, label %skip_dtor.i122, label %read_dtor.i127

read_dtor.i127:                                   ; preds = %lookup_desc.i123
  %dtorp.i128 = getelementptr inbounds nuw i8, ptr %desc.i126, i64 16
  %dtor.i129 = load ptr, ptr %dtorp.i128, align 8
  %199 = icmp eq ptr %dtor.i129, null
  br i1 %199, label %skip_dtor.i122, label %call_dtor.i130

call_dtor.i130:                                   ; preds = %read_dtor.i127
  tail call void %dtor.i129(ptr nonnull %.fca.0.extract)
  br label %skip_dtor.i122

skip_dtor.i122:                                   ; preds = %call_dtor.i130, %read_dtor.i127, %lookup_desc.i123, %do_free.i119
  tail call void @bucle_pool_free(ptr %hdr.i116)
  br label %bucle_arc_release.exit131

bucle_arc_release.exit131:                        ; preds = %__bucle.src.4.size.exit, %do_release.i115, %skip_dtor.i122
  %hdr.i133 = getelementptr i8, ptr %136, i64 -16
  %rc.i134 = load i64, ptr %hdr.i133, align 4
  %rc1.i135 = add i64 %rc.i134, -1
  store i64 %rc1.i135, ptr %hdr.i133, align 4
  %200 = icmp eq i64 %rc1.i135, 0
  br i1 %200, label %do_free.i136, label %bucle_arc_release.exit148

do_free.i136:                                     ; preds = %bucle_arc_release.exit131
  %tidp.i137 = getelementptr i8, ptr %136, i64 -8
  %tid.i138 = load i32, ptr %tidp.i137, align 4
  %201 = add i32 %tid.i138, -1
  %202 = icmp ult i32 %201, 63
  br i1 %202, label %lookup_desc.i140, label %skip_dtor.i139

lookup_desc.i140:                                 ; preds = %do_free.i136
  %idx.i141 = zext nneg i32 %tid.i138 to i64
  %slot.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141
  %desc.i143 = load ptr, ptr %slot.i142, align 8
  %203 = icmp eq ptr %desc.i143, null
  br i1 %203, label %skip_dtor.i139, label %read_dtor.i144

read_dtor.i144:                                   ; preds = %lookup_desc.i140
  %dtorp.i145 = getelementptr inbounds nuw i8, ptr %desc.i143, i64 16
  %dtor.i146 = load ptr, ptr %dtorp.i145, align 8
  %204 = icmp eq ptr %dtor.i146, null
  br i1 %204, label %skip_dtor.i139, label %call_dtor.i147

call_dtor.i147:                                   ; preds = %read_dtor.i144
  tail call void %dtor.i146(ptr nonnull %136)
  br label %skip_dtor.i139

skip_dtor.i139:                                   ; preds = %call_dtor.i147, %read_dtor.i144, %lookup_desc.i140, %do_free.i136
  tail call void @bucle_pool_free(ptr %hdr.i133)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148:                        ; preds = %bucle_arc_release.exit131, %skip_dtor.i139
  call fastcc void @__bucle.src.4.pair(ptr %0)
  %.sroa.0.0.copyload.i = load ptr, ptr %0, align 8
  %.sroa.4.0.copyload.i = load ptr, ptr %.sroa.4.0..sroa_idx.i, align 8
  %205 = icmp eq ptr %.sroa.0.0.copyload.i, null
  br i1 %205, label %bucle_arc_retain.exit.i152, label %do_retain.i.i149

do_retain.i.i149:                                 ; preds = %bucle_arc_release.exit148
  %hdr.i.i150 = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -16
  %rc.i.i151 = load i64, ptr %hdr.i.i150, align 4
  %206 = add i64 %rc.i.i151, 1
  store i64 %206, ptr %hdr.i.i150, align 4
  br label %bucle_arc_retain.exit.i152

bucle_arc_retain.exit.i152:                       ; preds = %do_retain.i.i149, %bucle_arc_release.exit148
  %207 = icmp eq ptr %.sroa.4.0.copyload.i, null
  br i1 %207, label %bucle_arc_retain.exit9.i, label %do_retain.i6.i

do_retain.i6.i:                                   ; preds = %bucle_arc_retain.exit.i152
  %hdr.i7.i = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -16
  %rc.i8.i = load i64, ptr %hdr.i7.i, align 4
  %208 = add i64 %rc.i8.i, 1
  store i64 %208, ptr %hdr.i7.i, align 4
  br label %bucle_arc_retain.exit9.i

bucle_arc_retain.exit9.i:                         ; preds = %do_retain.i6.i, %bucle_arc_retain.exit.i152
  %209 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %210 = getelementptr inbounds nuw i8, ptr %209, i64 16
  %211 = load ptr, ptr %210, align 8, !tbaa !16
  store i8 122, ptr %211, align 1
  %212 = load ptr, ptr %210, align 8, !tbaa !16
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 1
  store i8 0, ptr %213, align 1, !tbaa !21
  store i64 1, ptr %209, align 8, !tbaa !22
  %hdr.i11.i = getelementptr i8, ptr %209, i64 -16
  %rc.i12.i153 = load i64, ptr %hdr.i11.i, align 8
  %214 = add i64 %rc.i12.i153, 1
  store i64 %214, ptr %hdr.i11.i, align 8
  br i1 %207, label %bucle_arc_release.exit.i156, label %do_release.i.i154

do_release.i.i154:                                ; preds = %bucle_arc_retain.exit9.i
  %hdr.i13.i = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -16
  %rc.i14.i = load i64, ptr %hdr.i13.i, align 4
  %rc1.i.i155 = add i64 %rc.i14.i, -1
  store i64 %rc1.i.i155, ptr %hdr.i13.i, align 4
  %215 = icmp eq i64 %rc1.i.i155, 0
  br i1 %215, label %do_free.i.i159, label %bucle_arc_release.exit.i156

do_free.i.i159:                                   ; preds = %do_release.i.i154
  %tidp.i.i160 = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -8
  %tid.i.i161 = load i32, ptr %tidp.i.i160, align 4
  %216 = add i32 %tid.i.i161, -1
  %217 = icmp ult i32 %216, 63
  br i1 %217, label %lookup_desc.i.i163, label %skip_dtor.i.i162

lookup_desc.i.i163:                               ; preds = %do_free.i.i159
  %idx.i.i164 = zext nneg i32 %tid.i.i161 to i64
  %slot.i.i165 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i164
  %desc.i.i166 = load ptr, ptr %slot.i.i165, align 8
  %218 = icmp eq ptr %desc.i.i166, null
  br i1 %218, label %skip_dtor.i.i162, label %read_dtor.i.i167

read_dtor.i.i167:                                 ; preds = %lookup_desc.i.i163
  %dtorp.i.i168 = getelementptr inbounds nuw i8, ptr %desc.i.i166, i64 16
  %dtor.i.i169 = load ptr, ptr %dtorp.i.i168, align 8
  %219 = icmp eq ptr %dtor.i.i169, null
  br i1 %219, label %skip_dtor.i.i162, label %call_dtor.i.i170

call_dtor.i.i170:                                 ; preds = %read_dtor.i.i167
  tail call void %dtor.i.i169(ptr nonnull %.sroa.4.0.copyload.i)
  br label %skip_dtor.i.i162

skip_dtor.i.i162:                                 ; preds = %call_dtor.i.i170, %read_dtor.i.i167, %lookup_desc.i.i163, %do_free.i.i159
  tail call void @bucle_pool_free(ptr %hdr.i13.i)
  br label %bucle_arc_release.exit.i156

bucle_arc_release.exit.i156:                      ; preds = %skip_dtor.i.i162, %do_release.i.i154, %bucle_arc_retain.exit9.i
  %rc.i17.i = load i64, ptr %hdr.i11.i, align 4
  %rc1.i18.i = add i64 %rc.i17.i, -1
  store i64 %rc1.i18.i, ptr %hdr.i11.i, align 4
  %220 = icmp eq i64 %rc1.i18.i, 0
  br i1 %220, label %do_free.i19.i, label %bucle_arc_release.exit31.i

do_free.i19.i:                                    ; preds = %bucle_arc_release.exit.i156
  %tidp.i20.i = getelementptr i8, ptr %209, i64 -8
  %tid.i21.i = load i32, ptr %tidp.i20.i, align 4
  %221 = add i32 %tid.i21.i, -1
  %222 = icmp ult i32 %221, 63
  br i1 %222, label %lookup_desc.i23.i, label %skip_dtor.i22.i

lookup_desc.i23.i:                                ; preds = %do_free.i19.i
  %idx.i24.i = zext nneg i32 %tid.i21.i to i64
  %slot.i25.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i24.i
  %desc.i26.i = load ptr, ptr %slot.i25.i, align 8
  %223 = icmp eq ptr %desc.i26.i, null
  br i1 %223, label %skip_dtor.i22.i, label %read_dtor.i27.i

read_dtor.i27.i:                                  ; preds = %lookup_desc.i23.i
  %dtorp.i28.i = getelementptr inbounds nuw i8, ptr %desc.i26.i, i64 16
  %dtor.i29.i = load ptr, ptr %dtorp.i28.i, align 8
  %224 = icmp eq ptr %dtor.i29.i, null
  br i1 %224, label %skip_dtor.i22.i, label %call_dtor.i30.i

call_dtor.i30.i:                                  ; preds = %read_dtor.i27.i
  tail call void %dtor.i29.i(ptr nonnull %209)
  br label %skip_dtor.i22.i

skip_dtor.i22.i:                                  ; preds = %call_dtor.i30.i, %read_dtor.i27.i, %lookup_desc.i23.i, %do_free.i19.i
  tail call void @bucle_pool_free(ptr %hdr.i11.i)
  br label %bucle_arc_release.exit31.i

bucle_arc_release.exit31.i:                       ; preds = %skip_dtor.i22.i, %bucle_arc_release.exit.i156
  %225 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 16
  %227 = load ptr, ptr %226, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %227, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.110, i64 5, i1 false)
  %228 = load ptr, ptr %226, align 8, !tbaa !16
  %229 = getelementptr inbounds nuw i8, ptr %228, i64 5
  store i8 0, ptr %229, align 1, !tbaa !21
  store i64 5, ptr %225, align 8, !tbaa !22
  %230 = load ptr, ptr %226, align 8, !tbaa !16
  %231 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %230) #24
  br i1 %205, label %write_cstr.exit.i157, label %232

232:                                              ; preds = %bucle_arc_release.exit31.i
  %233 = getelementptr inbounds nuw i8, ptr %.sroa.0.0.copyload.i, i64 16
  %234 = load ptr, ptr %233, align 8, !tbaa !16
  br label %write_cstr.exit.i157

write_cstr.exit.i157:                             ; preds = %232, %bucle_arc_release.exit31.i
  %235 = phi ptr [ %234, %232 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit31.i ]
  %236 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %235) #24
  %237 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %238 = getelementptr inbounds nuw i8, ptr %237, i64 16
  %239 = load ptr, ptr %238, align 8, !tbaa !16
  store i8 32, ptr %239, align 1
  %240 = load ptr, ptr %238, align 8, !tbaa !16
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 1
  store i8 0, ptr %241, align 1, !tbaa !21
  store i64 1, ptr %237, align 8, !tbaa !22
  %242 = load ptr, ptr %238, align 8, !tbaa !16
  %243 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %242) #24
  %244 = load ptr, ptr %210, align 8, !tbaa !16
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %244) #24
  %putchar.i.i158 = tail call i32 @putchar(i32 10)
  %hdr.i33.i = getelementptr i8, ptr %237, i64 -16
  %rc.i34.i = load i64, ptr %hdr.i33.i, align 8
  %rc1.i35.i = add i64 %rc.i34.i, -1
  store i64 %rc1.i35.i, ptr %hdr.i33.i, align 8
  %246 = icmp eq i64 %rc1.i35.i, 0
  br i1 %246, label %do_free.i36.i, label %bucle_arc_release.exit48.i

do_free.i36.i:                                    ; preds = %write_cstr.exit.i157
  %tidp.i37.i = getelementptr i8, ptr %237, i64 -8
  %tid.i38.i = load i32, ptr %tidp.i37.i, align 4
  %247 = add i32 %tid.i38.i, -1
  %248 = icmp ult i32 %247, 63
  br i1 %248, label %lookup_desc.i40.i, label %skip_dtor.i39.i

lookup_desc.i40.i:                                ; preds = %do_free.i36.i
  %idx.i41.i = zext nneg i32 %tid.i38.i to i64
  %slot.i42.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41.i
  %desc.i43.i = load ptr, ptr %slot.i42.i, align 8
  %249 = icmp eq ptr %desc.i43.i, null
  br i1 %249, label %skip_dtor.i39.i, label %read_dtor.i44.i

read_dtor.i44.i:                                  ; preds = %lookup_desc.i40.i
  %dtorp.i45.i = getelementptr inbounds nuw i8, ptr %desc.i43.i, i64 16
  %dtor.i46.i = load ptr, ptr %dtorp.i45.i, align 8
  %250 = icmp eq ptr %dtor.i46.i, null
  br i1 %250, label %skip_dtor.i39.i, label %call_dtor.i47.i

call_dtor.i47.i:                                  ; preds = %read_dtor.i44.i
  tail call void %dtor.i46.i(ptr nonnull %237)
  br label %skip_dtor.i39.i

skip_dtor.i39.i:                                  ; preds = %call_dtor.i47.i, %read_dtor.i44.i, %lookup_desc.i40.i, %do_free.i36.i
  tail call void @bucle_pool_free(ptr %hdr.i33.i)
  br label %bucle_arc_release.exit48.i

bucle_arc_release.exit48.i:                       ; preds = %skip_dtor.i39.i, %write_cstr.exit.i157
  %hdr.i50.i = getelementptr i8, ptr %225, i64 -16
  %rc.i51.i = load i64, ptr %hdr.i50.i, align 4
  %rc1.i52.i = add i64 %rc.i51.i, -1
  store i64 %rc1.i52.i, ptr %hdr.i50.i, align 4
  %251 = icmp eq i64 %rc1.i52.i, 0
  br i1 %251, label %do_free.i53.i, label %bucle_arc_release.exit65.i

do_free.i53.i:                                    ; preds = %bucle_arc_release.exit48.i
  %tidp.i54.i = getelementptr i8, ptr %225, i64 -8
  %tid.i55.i = load i32, ptr %tidp.i54.i, align 4
  %252 = add i32 %tid.i55.i, -1
  %253 = icmp ult i32 %252, 63
  br i1 %253, label %lookup_desc.i57.i, label %skip_dtor.i56.i

lookup_desc.i57.i:                                ; preds = %do_free.i53.i
  %idx.i58.i = zext nneg i32 %tid.i55.i to i64
  %slot.i59.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i58.i
  %desc.i60.i = load ptr, ptr %slot.i59.i, align 8
  %254 = icmp eq ptr %desc.i60.i, null
  br i1 %254, label %skip_dtor.i56.i, label %read_dtor.i61.i

read_dtor.i61.i:                                  ; preds = %lookup_desc.i57.i
  %dtorp.i62.i = getelementptr inbounds nuw i8, ptr %desc.i60.i, i64 16
  %dtor.i63.i = load ptr, ptr %dtorp.i62.i, align 8
  %255 = icmp eq ptr %dtor.i63.i, null
  br i1 %255, label %skip_dtor.i56.i, label %call_dtor.i64.i

call_dtor.i64.i:                                  ; preds = %read_dtor.i61.i
  tail call void %dtor.i63.i(ptr nonnull %225)
  br label %skip_dtor.i56.i

skip_dtor.i56.i:                                  ; preds = %call_dtor.i64.i, %read_dtor.i61.i, %lookup_desc.i57.i, %do_free.i53.i
  tail call void @bucle_pool_free(ptr %hdr.i50.i)
  br label %bucle_arc_release.exit65.i

bucle_arc_release.exit65.i:                       ; preds = %skip_dtor.i56.i, %bucle_arc_release.exit48.i
  br i1 %205, label %bucle_arc_release.exit82.i, label %do_release.i66.i

do_release.i66.i:                                 ; preds = %bucle_arc_release.exit65.i
  %hdr.i67.i = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -16
  %rc.i68.i = load i64, ptr %hdr.i67.i, align 4
  %rc1.i69.i = add i64 %rc.i68.i, -1
  store i64 %rc1.i69.i, ptr %hdr.i67.i, align 4
  %256 = icmp eq i64 %rc1.i69.i, 0
  br i1 %256, label %do_free.i70.i, label %bucle_arc_release.exit82.i

do_free.i70.i:                                    ; preds = %do_release.i66.i
  %tidp.i71.i = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -8
  %tid.i72.i = load i32, ptr %tidp.i71.i, align 4
  %257 = add i32 %tid.i72.i, -1
  %258 = icmp ult i32 %257, 63
  br i1 %258, label %lookup_desc.i74.i, label %skip_dtor.i73.i

lookup_desc.i74.i:                                ; preds = %do_free.i70.i
  %idx.i75.i = zext nneg i32 %tid.i72.i to i64
  %slot.i76.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i75.i
  %desc.i77.i = load ptr, ptr %slot.i76.i, align 8
  %259 = icmp eq ptr %desc.i77.i, null
  br i1 %259, label %skip_dtor.i73.i, label %read_dtor.i78.i

read_dtor.i78.i:                                  ; preds = %lookup_desc.i74.i
  %dtorp.i79.i = getelementptr inbounds nuw i8, ptr %desc.i77.i, i64 16
  %dtor.i80.i = load ptr, ptr %dtorp.i79.i, align 8
  %260 = icmp eq ptr %dtor.i80.i, null
  br i1 %260, label %skip_dtor.i73.i, label %call_dtor.i81.i

call_dtor.i81.i:                                  ; preds = %read_dtor.i78.i
  tail call void %dtor.i80.i(ptr nonnull %.sroa.0.0.copyload.i)
  br label %skip_dtor.i73.i

skip_dtor.i73.i:                                  ; preds = %call_dtor.i81.i, %read_dtor.i78.i, %lookup_desc.i74.i, %do_free.i70.i
  tail call void @bucle_pool_free(ptr %hdr.i67.i)
  br label %bucle_arc_release.exit82.i

bucle_arc_release.exit82.i:                       ; preds = %skip_dtor.i73.i, %do_release.i66.i, %bucle_arc_release.exit65.i
  %rc.i85.i = load i64, ptr %hdr.i11.i, align 4
  %rc1.i86.i = add i64 %rc.i85.i, -1
  store i64 %rc1.i86.i, ptr %hdr.i11.i, align 4
  %261 = icmp eq i64 %rc1.i86.i, 0
  br i1 %261, label %do_free.i87.i, label %__bucle.src.8.showpair.exit

do_free.i87.i:                                    ; preds = %bucle_arc_release.exit82.i
  %tidp.i88.i = getelementptr i8, ptr %209, i64 -8
  %tid.i89.i = load i32, ptr %tidp.i88.i, align 4
  %262 = add i32 %tid.i89.i, -1
  %263 = icmp ult i32 %262, 63
  br i1 %263, label %lookup_desc.i91.i, label %skip_dtor.i90.i

lookup_desc.i91.i:                                ; preds = %do_free.i87.i
  %idx.i92.i = zext nneg i32 %tid.i89.i to i64
  %slot.i93.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i92.i
  %desc.i94.i = load ptr, ptr %slot.i93.i, align 8
  %264 = icmp eq ptr %desc.i94.i, null
  br i1 %264, label %skip_dtor.i90.i, label %read_dtor.i95.i

read_dtor.i95.i:                                  ; preds = %lookup_desc.i91.i
  %dtorp.i96.i = getelementptr inbounds nuw i8, ptr %desc.i94.i, i64 16
  %dtor.i97.i = load ptr, ptr %dtorp.i96.i, align 8
  %265 = icmp eq ptr %dtor.i97.i, null
  br i1 %265, label %skip_dtor.i90.i, label %call_dtor.i98.i

call_dtor.i98.i:                                  ; preds = %read_dtor.i95.i
  tail call void %dtor.i97.i(ptr nonnull %209)
  br label %skip_dtor.i90.i

skip_dtor.i90.i:                                  ; preds = %call_dtor.i98.i, %read_dtor.i95.i, %lookup_desc.i91.i, %do_free.i87.i
  tail call void @bucle_pool_free(ptr %hdr.i11.i)
  br label %__bucle.src.8.showpair.exit

__bucle.src.8.showpair.exit:                      ; preds = %bucle_arc_release.exit82.i, %skip_dtor.i90.i
  br i1 %205, label %bucle_arc_release.exit187, label %do_release.i171

do_release.i171:                                  ; preds = %__bucle.src.8.showpair.exit
  %hdr.i172 = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -16
  %rc.i173 = load i64, ptr %hdr.i172, align 4
  %rc1.i174 = add i64 %rc.i173, -1
  store i64 %rc1.i174, ptr %hdr.i172, align 4
  %266 = icmp eq i64 %rc1.i174, 0
  br i1 %266, label %do_free.i175, label %bucle_arc_release.exit187

do_free.i175:                                     ; preds = %do_release.i171
  %tidp.i176 = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -8
  %tid.i177 = load i32, ptr %tidp.i176, align 4
  %267 = add i32 %tid.i177, -1
  %268 = icmp ult i32 %267, 63
  br i1 %268, label %lookup_desc.i179, label %skip_dtor.i178

lookup_desc.i179:                                 ; preds = %do_free.i175
  %idx.i180 = zext nneg i32 %tid.i177 to i64
  %slot.i181 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i180
  %desc.i182 = load ptr, ptr %slot.i181, align 8
  %269 = icmp eq ptr %desc.i182, null
  br i1 %269, label %skip_dtor.i178, label %read_dtor.i183

read_dtor.i183:                                   ; preds = %lookup_desc.i179
  %dtorp.i184 = getelementptr inbounds nuw i8, ptr %desc.i182, i64 16
  %dtor.i185 = load ptr, ptr %dtorp.i184, align 8
  %270 = icmp eq ptr %dtor.i185, null
  br i1 %270, label %skip_dtor.i178, label %call_dtor.i186

call_dtor.i186:                                   ; preds = %read_dtor.i183
  tail call void %dtor.i185(ptr nonnull %.sroa.0.0.copyload.i)
  br label %skip_dtor.i178

skip_dtor.i178:                                   ; preds = %call_dtor.i186, %read_dtor.i183, %lookup_desc.i179, %do_free.i175
  tail call void @bucle_pool_free(ptr %hdr.i172)
  br label %bucle_arc_release.exit187

bucle_arc_release.exit187:                        ; preds = %__bucle.src.8.showpair.exit, %do_release.i171, %skip_dtor.i178
  br i1 %207, label %bucle_arc_release.exit204, label %do_release.i188

do_release.i188:                                  ; preds = %bucle_arc_release.exit187
  %hdr.i189 = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -16
  %rc.i190 = load i64, ptr %hdr.i189, align 4
  %rc1.i191 = add i64 %rc.i190, -1
  store i64 %rc1.i191, ptr %hdr.i189, align 4
  %271 = icmp eq i64 %rc1.i191, 0
  br i1 %271, label %do_free.i192, label %bucle_arc_release.exit204

do_free.i192:                                     ; preds = %do_release.i188
  %tidp.i193 = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -8
  %tid.i194 = load i32, ptr %tidp.i193, align 4
  %272 = add i32 %tid.i194, -1
  %273 = icmp ult i32 %272, 63
  br i1 %273, label %lookup_desc.i196, label %skip_dtor.i195

lookup_desc.i196:                                 ; preds = %do_free.i192
  %idx.i197 = zext nneg i32 %tid.i194 to i64
  %slot.i198 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i197
  %desc.i199 = load ptr, ptr %slot.i198, align 8
  %274 = icmp eq ptr %desc.i199, null
  br i1 %274, label %skip_dtor.i195, label %read_dtor.i200

read_dtor.i200:                                   ; preds = %lookup_desc.i196
  %dtorp.i201 = getelementptr inbounds nuw i8, ptr %desc.i199, i64 16
  %dtor.i202 = load ptr, ptr %dtorp.i201, align 8
  %275 = icmp eq ptr %dtor.i202, null
  br i1 %275, label %skip_dtor.i195, label %call_dtor.i203

call_dtor.i203:                                   ; preds = %read_dtor.i200
  tail call void %dtor.i202(ptr nonnull %.sroa.4.0.copyload.i)
  br label %skip_dtor.i195

skip_dtor.i195:                                   ; preds = %call_dtor.i203, %read_dtor.i200, %lookup_desc.i196, %do_free.i192
  tail call void @bucle_pool_free(ptr %hdr.i189)
  br label %bucle_arc_release.exit204

bucle_arc_release.exit204:                        ; preds = %bucle_arc_release.exit187, %do_release.i188, %skip_dtor.i195
  %276 = load i64, ptr @__bucle.src.1.k, align 8
  %277 = add i64 %276, 1
  store i64 %277, ptr @__bucle.src.1.k, align 8
  %278 = icmp slt i64 %277, 3
  br i1 %278, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %bucle_arc_release.exit204
  %279 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 16
  %281 = load ptr, ptr %280, align 8, !tbaa !16
  store i16 25963, ptr %281, align 1
  %282 = load ptr, ptr %280, align 8, !tbaa !16
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 2
  store i8 0, ptr %283, align 1, !tbaa !21
  store i64 2, ptr %279, align 8, !tbaa !22
  %284 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 16
  %286 = load ptr, ptr %285, align 8, !tbaa !16
  store i16 29808, ptr %286, align 1
  %287 = load ptr, ptr %285, align 8, !tbaa !16
  %288 = getelementptr inbounds nuw i8, ptr %287, i64 2
  store i8 0, ptr %288, align 1, !tbaa !21
  store i64 2, ptr %284, align 8, !tbaa !22
  %289 = load i64, ptr %279, align 8, !tbaa !22
  %290 = add i64 %289, 2
  %291 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %290)
  %292 = getelementptr inbounds nuw i8, ptr %291, i64 16
  %293 = load ptr, ptr %292, align 8, !tbaa !16
  %294 = load ptr, ptr %280, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %293, ptr align 1 %294, i64 %289, i1 false)
  %295 = load ptr, ptr %292, align 8, !tbaa !16
  %296 = load ptr, ptr %285, align 8, !tbaa !16
  %297 = getelementptr inbounds i8, ptr %295, i64 %289
  %298 = load i16, ptr %296, align 1
  store i16 %298, ptr %297, align 1
  %299 = load ptr, ptr %292, align 8, !tbaa !16
  %300 = getelementptr inbounds i8, ptr %299, i64 %290
  store i8 0, ptr %300, align 1, !tbaa !21
  store i64 %290, ptr %291, align 8, !tbaa !22
  %hdr.i.i205 = getelementptr i8, ptr %291, i64 -16
  %rc.i.i206 = load i64, ptr %hdr.i.i205, align 8
  %301 = icmp eq i64 %rc.i.i206, 0
  br i1 %301, label %do_free.i.i209, label %bucle_arc_release.exit.i207

do_free.i.i209:                                   ; preds = %for.exit3
  %tidp.i.i210 = getelementptr i8, ptr %291, i64 -8
  %tid.i.i211 = load i32, ptr %tidp.i.i210, align 4
  %302 = add i32 %tid.i.i211, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i.i213, label %skip_dtor.i.i212

lookup_desc.i.i213:                               ; preds = %do_free.i.i209
  %idx.i.i214 = zext nneg i32 %tid.i.i211 to i64
  %slot.i.i215 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i214
  %desc.i.i216 = load ptr, ptr %slot.i.i215, align 8
  %304 = icmp eq ptr %desc.i.i216, null
  br i1 %304, label %skip_dtor.i.i212, label %read_dtor.i.i217

read_dtor.i.i217:                                 ; preds = %lookup_desc.i.i213
  %dtorp.i.i218 = getelementptr inbounds nuw i8, ptr %desc.i.i216, i64 16
  %dtor.i.i219 = load ptr, ptr %dtorp.i.i218, align 8
  %305 = icmp eq ptr %dtor.i.i219, null
  br i1 %305, label %skip_dtor.i.i212, label %call_dtor.i.i220

call_dtor.i.i220:                                 ; preds = %read_dtor.i.i217
  tail call void %dtor.i.i219(ptr nonnull %291)
  br label %skip_dtor.i.i212

skip_dtor.i.i212:                                 ; preds = %call_dtor.i.i220, %read_dtor.i.i217, %lookup_desc.i.i213, %do_free.i.i209
  tail call void @bucle_pool_free(ptr %hdr.i.i205)
  br label %bucle_arc_release.exit.i207

bucle_arc_release.exit.i207:                      ; preds = %skip_dtor.i.i212, %for.exit3
  %hdr.i44.i = getelementptr i8, ptr %284, i64 -16
  %rc.i45.i = load i64, ptr %hdr.i44.i, align 4
  %rc1.i46.i = add i64 %rc.i45.i, -1
  store i64 %rc1.i46.i, ptr %hdr.i44.i, align 4
  %306 = icmp eq i64 %rc1.i46.i, 0
  br i1 %306, label %do_free.i47.i, label %bucle_arc_release.exit59.i

do_free.i47.i:                                    ; preds = %bucle_arc_release.exit.i207
  %tidp.i48.i = getelementptr i8, ptr %284, i64 -8
  %tid.i49.i = load i32, ptr %tidp.i48.i, align 4
  %307 = add i32 %tid.i49.i, -1
  %308 = icmp ult i32 %307, 63
  br i1 %308, label %lookup_desc.i51.i, label %skip_dtor.i50.i

lookup_desc.i51.i:                                ; preds = %do_free.i47.i
  %idx.i52.i = zext nneg i32 %tid.i49.i to i64
  %slot.i53.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52.i
  %desc.i54.i = load ptr, ptr %slot.i53.i, align 8
  %309 = icmp eq ptr %desc.i54.i, null
  br i1 %309, label %skip_dtor.i50.i, label %read_dtor.i55.i

read_dtor.i55.i:                                  ; preds = %lookup_desc.i51.i
  %dtorp.i56.i = getelementptr inbounds nuw i8, ptr %desc.i54.i, i64 16
  %dtor.i57.i = load ptr, ptr %dtorp.i56.i, align 8
  %310 = icmp eq ptr %dtor.i57.i, null
  br i1 %310, label %skip_dtor.i50.i, label %call_dtor.i58.i

call_dtor.i58.i:                                  ; preds = %read_dtor.i55.i
  tail call void %dtor.i57.i(ptr nonnull %284)
  br label %skip_dtor.i50.i

skip_dtor.i50.i:                                  ; preds = %call_dtor.i58.i, %read_dtor.i55.i, %lookup_desc.i51.i, %do_free.i47.i
  tail call void @bucle_pool_free(ptr %hdr.i44.i)
  br label %bucle_arc_release.exit59.i

bucle_arc_release.exit59.i:                       ; preds = %skip_dtor.i50.i, %bucle_arc_release.exit.i207
  %hdr.i60.i = getelementptr i8, ptr %279, i64 -16
  %rc.i61.i = load i64, ptr %hdr.i60.i, align 4
  %rc1.i62.i = add i64 %rc.i61.i, -1
  store i64 %rc1.i62.i, ptr %hdr.i60.i, align 4
  %311 = icmp eq i64 %rc1.i62.i, 0
  br i1 %311, label %do_free.i63.i, label %bucle_arc_release.exit75.i

do_free.i63.i:                                    ; preds = %bucle_arc_release.exit59.i
  %tidp.i64.i = getelementptr i8, ptr %279, i64 -8
  %tid.i65.i = load i32, ptr %tidp.i64.i, align 4
  %312 = add i32 %tid.i65.i, -1
  %313 = icmp ult i32 %312, 63
  br i1 %313, label %lookup_desc.i67.i, label %skip_dtor.i66.i

lookup_desc.i67.i:                                ; preds = %do_free.i63.i
  %idx.i68.i = zext nneg i32 %tid.i65.i to i64
  %slot.i69.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68.i
  %desc.i70.i = load ptr, ptr %slot.i69.i, align 8
  %314 = icmp eq ptr %desc.i70.i, null
  br i1 %314, label %skip_dtor.i66.i, label %read_dtor.i71.i

read_dtor.i71.i:                                  ; preds = %lookup_desc.i67.i
  %dtorp.i72.i = getelementptr inbounds nuw i8, ptr %desc.i70.i, i64 16
  %dtor.i73.i = load ptr, ptr %dtorp.i72.i, align 8
  %315 = icmp eq ptr %dtor.i73.i, null
  br i1 %315, label %skip_dtor.i66.i, label %call_dtor.i74.i

call_dtor.i74.i:                                  ; preds = %read_dtor.i71.i
  tail call void %dtor.i73.i(ptr nonnull %279)
  br label %skip_dtor.i66.i

skip_dtor.i66.i:                                  ; preds = %call_dtor.i74.i, %read_dtor.i71.i, %lookup_desc.i67.i, %do_free.i63.i
  tail call void @bucle_pool_free(ptr %hdr.i60.i)
  br label %bucle_arc_release.exit75.i

bucle_arc_release.exit75.i:                       ; preds = %skip_dtor.i66.i, %bucle_arc_release.exit59.i
  %.fca.0.insert6.i = insertvalue { ptr, i64 } poison, ptr %291, 0
  %rc.i77.i = load i64, ptr %hdr.i.i205, align 4
  %316 = add i64 %rc.i77.i, 1
  store i64 %316, ptr %hdr.i.i205, align 4
  %.fca.1.insert21.i = insertvalue { ptr, i64 } %.fca.0.insert6.i, i64 5, 1
  tail call fastcc void @__bucle.src.4.show({ ptr, i64 } %.fca.1.insert21.i)
  %317 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %319, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.277, i64 7, i1 false)
  %320 = load ptr, ptr %318, align 8, !tbaa !16
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 7
  store i8 0, ptr %321, align 1, !tbaa !21
  store i64 7, ptr %317, align 8, !tbaa !22
  %322 = load ptr, ptr %318, align 8, !tbaa !16
  %323 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %322) #24
  %324 = load ptr, ptr %292, align 8, !tbaa !16
  %325 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %324) #24
  %326 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load ptr, ptr %327, align 8, !tbaa !16
  store i8 32, ptr %328, align 1
  %329 = load ptr, ptr %327, align 8, !tbaa !16
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 1
  store i8 0, ptr %330, align 1, !tbaa !21
  store i64 1, ptr %326, align 8, !tbaa !22
  %331 = load ptr, ptr %327, align 8, !tbaa !16
  %332 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %331) #24
  %333 = load ptr, ptr %292, align 8, !tbaa !16
  %334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %333) #24
  %putchar.i.i208 = tail call i32 @putchar(i32 10)
  %hdr.i78.i = getelementptr i8, ptr %326, i64 -16
  %rc.i79.i = load i64, ptr %hdr.i78.i, align 8
  %rc1.i80.i = add i64 %rc.i79.i, -1
  store i64 %rc1.i80.i, ptr %hdr.i78.i, align 8
  %335 = icmp eq i64 %rc1.i80.i, 0
  br i1 %335, label %do_free.i81.i, label %bucle_arc_release.exit93.i

do_free.i81.i:                                    ; preds = %bucle_arc_release.exit75.i
  %tidp.i82.i = getelementptr i8, ptr %326, i64 -8
  %tid.i83.i = load i32, ptr %tidp.i82.i, align 4
  %336 = add i32 %tid.i83.i, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i85.i, label %skip_dtor.i84.i

lookup_desc.i85.i:                                ; preds = %do_free.i81.i
  %idx.i86.i = zext nneg i32 %tid.i83.i to i64
  %slot.i87.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86.i
  %desc.i88.i = load ptr, ptr %slot.i87.i, align 8
  %338 = icmp eq ptr %desc.i88.i, null
  br i1 %338, label %skip_dtor.i84.i, label %read_dtor.i89.i

read_dtor.i89.i:                                  ; preds = %lookup_desc.i85.i
  %dtorp.i90.i = getelementptr inbounds nuw i8, ptr %desc.i88.i, i64 16
  %dtor.i91.i = load ptr, ptr %dtorp.i90.i, align 8
  %339 = icmp eq ptr %dtor.i91.i, null
  br i1 %339, label %skip_dtor.i84.i, label %call_dtor.i92.i

call_dtor.i92.i:                                  ; preds = %read_dtor.i89.i
  tail call void %dtor.i91.i(ptr nonnull %326)
  br label %skip_dtor.i84.i

skip_dtor.i84.i:                                  ; preds = %call_dtor.i92.i, %read_dtor.i89.i, %lookup_desc.i85.i, %do_free.i81.i
  tail call void @bucle_pool_free(ptr %hdr.i78.i)
  br label %bucle_arc_release.exit93.i

bucle_arc_release.exit93.i:                       ; preds = %skip_dtor.i84.i, %bucle_arc_release.exit75.i
  %hdr.i94.i = getelementptr i8, ptr %317, i64 -16
  %rc.i95.i = load i64, ptr %hdr.i94.i, align 4
  %rc1.i96.i = add i64 %rc.i95.i, -1
  store i64 %rc1.i96.i, ptr %hdr.i94.i, align 4
  %340 = icmp eq i64 %rc1.i96.i, 0
  br i1 %340, label %do_free.i97.i, label %bucle_arc_release.exit109.i

do_free.i97.i:                                    ; preds = %bucle_arc_release.exit93.i
  %tidp.i98.i = getelementptr i8, ptr %317, i64 -8
  %tid.i99.i = load i32, ptr %tidp.i98.i, align 4
  %341 = add i32 %tid.i99.i, -1
  %342 = icmp ult i32 %341, 63
  br i1 %342, label %lookup_desc.i101.i, label %skip_dtor.i100.i

lookup_desc.i101.i:                               ; preds = %do_free.i97.i
  %idx.i102.i = zext nneg i32 %tid.i99.i to i64
  %slot.i103.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i102.i
  %desc.i104.i = load ptr, ptr %slot.i103.i, align 8
  %343 = icmp eq ptr %desc.i104.i, null
  br i1 %343, label %skip_dtor.i100.i, label %read_dtor.i105.i

read_dtor.i105.i:                                 ; preds = %lookup_desc.i101.i
  %dtorp.i106.i = getelementptr inbounds nuw i8, ptr %desc.i104.i, i64 16
  %dtor.i107.i = load ptr, ptr %dtorp.i106.i, align 8
  %344 = icmp eq ptr %dtor.i107.i, null
  br i1 %344, label %skip_dtor.i100.i, label %call_dtor.i108.i

call_dtor.i108.i:                                 ; preds = %read_dtor.i105.i
  tail call void %dtor.i107.i(ptr nonnull %317)
  br label %skip_dtor.i100.i

skip_dtor.i100.i:                                 ; preds = %call_dtor.i108.i, %read_dtor.i105.i, %lookup_desc.i101.i, %do_free.i97.i
  tail call void @bucle_pool_free(ptr %hdr.i94.i)
  br label %bucle_arc_release.exit109.i

bucle_arc_release.exit109.i:                      ; preds = %skip_dtor.i100.i, %bucle_arc_release.exit93.i
  %rc.i111.i = load i64, ptr %hdr.i.i205, align 4
  %rc1.i112.i = add i64 %rc.i111.i, -1
  store i64 %rc1.i112.i, ptr %hdr.i.i205, align 4
  %345 = icmp eq i64 %rc1.i112.i, 0
  br i1 %345, label %do_free.i113.i, label %__bucle.src.4.kept.exit

do_free.i113.i:                                   ; preds = %bucle_arc_release.exit109.i
  %tidp.i114.i = getelementptr i8, ptr %291, i64 -8
  %tid.i115.i = load i32, ptr %tidp.i114.i, align 4
  %346 = add i32 %tid.i115.i, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i117.i, label %skip_dtor.i116.i

lookup_desc.i117.i:                               ; preds = %do_free.i113.i
  %idx.i118.i = zext nneg i32 %tid.i115.i to i64
  %slot.i119.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118.i
  %desc.i120.i = load ptr, ptr %slot.i119.i, align 8
  %348 = icmp eq ptr %desc.i120.i, null
  br i1 %348, label %skip_dtor.i116.i, label %read_dtor.i121.i

read_dtor.i121.i:                                 ; preds = %lookup_desc.i117.i
  %dtorp.i122.i = getelementptr inbounds nuw i8, ptr %desc.i120.i, i64 16
  %dtor.i123.i = load ptr, ptr %dtorp.i122.i, align 8
  %349 = icmp eq ptr %dtor.i123.i, null
  br i1 %349, label %skip_dtor.i116.i, label %call_dtor.i124.i

call_dtor.i124.i:                                 ; preds = %read_dtor.i121.i
  tail call void %dtor.i123.i(ptr nonnull %291)
  br label %skip_dtor.i116.i

skip_dtor.i116.i:                                 ; preds = %call_dtor.i124.i, %read_dtor.i121.i, %lookup_desc.i117.i, %do_free.i113.i
  tail call void @bucle_pool_free(ptr %hdr.i.i205)
  br label %__bucle.src.4.kept.exit

__bucle.src.4.kept.exit:                          ; preds = %bucle_arc_release.exit109.i, %skip_dtor.i116.i
  %350 = load ptr, ptr @__bucle.src.1.r, align 8
  %351 = icmp eq ptr %350, null
  br i1 %351, label %bucle_arc_release.exit237, label %do_release.i221

do_release.i221:                                  ; preds = %__bucle.src.4.kept.exit
  %hdr.i222 = getelementptr i8, ptr %350, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 4
  %rc1.i224 = add i64 %rc.i223, -1
  store i64 %rc1.i224, ptr %hdr.i222, align 4
  %352 = icmp eq i64 %rc1.i224, 0
  br i1 %352, label %do_free.i225, label %bucle_arc_release.exit237

do_free.i225:                                     ; preds = %do_release.i221
  %tidp.i226 = getelementptr i8, ptr %350, i64 -8
  %tid.i227 = load i32, ptr %tidp.i226, align 4
  %353 = add i32 %tid.i227, -1
  %354 = icmp ult i32 %353, 63
  br i1 %354, label %lookup_desc.i229, label %skip_dtor.i228

lookup_desc.i229:                                 ; preds = %do_free.i225
  %idx.i230 = zext nneg i32 %tid.i227 to i64
  %slot.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i230
  %desc.i232 = load ptr, ptr %slot.i231, align 8
  %355 = icmp eq ptr %desc.i232, null
  br i1 %355, label %skip_dtor.i228, label %read_dtor.i233

read_dtor.i233:                                   ; preds = %lookup_desc.i229
  %dtorp.i234 = getelementptr inbounds nuw i8, ptr %desc.i232, i64 16
  %dtor.i235 = load ptr, ptr %dtorp.i234, align 8
  %356 = icmp eq ptr %dtor.i235, null
  br i1 %356, label %skip_dtor.i228, label %call_dtor.i236

call_dtor.i236:                                   ; preds = %read_dtor.i233
  tail call void %dtor.i235(ptr nonnull %350)
  br label %skip_dtor.i228

skip_dtor.i228:                                   ; preds = %call_dtor.i236, %read_dtor.i233, %lookup_desc.i229, %do_free.i225
  tail call void @bucle_pool_free(ptr %hdr.i222)
  br label %bucle_arc_release.exit237

bucle_arc_release.exit237:                        ; preds = %__bucle.src.4.kept.exit, %do_release.i221, %skip_dtor.i228
  store ptr %291, ptr @__bucle.src.1.r, align 8
  store i64 5, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  call fastcc void @__bucle.src.4.pair(ptr %1)
  %357 = load ptr, ptr @__bucle.src.1.a, align 8
  %358 = icmp eq ptr %357, null
  br i1 %358, label %bucle_arc_release.exit254, label %do_release.i238

do_release.i238:                                  ; preds = %bucle_arc_release.exit237
  %hdr.i239 = getelementptr i8, ptr %357, i64 -16
  %rc.i240 = load i64, ptr %hdr.i239, align 4
  %rc1.i241 = add i64 %rc.i240, -1
  store i64 %rc1.i241, ptr %hdr.i239, align 4
  %359 = icmp eq i64 %rc1.i241, 0
  br i1 %359, label %do_free.i242, label %bucle_arc_release.exit254

do_free.i242:                                     ; preds = %do_release.i238
  %tidp.i243 = getelementptr i8, ptr %357, i64 -8
  %tid.i244 = load i32, ptr %tidp.i243, align 4
  %360 = add i32 %tid.i244, -1
  %361 = icmp ult i32 %360, 63
  br i1 %361, label %lookup_desc.i246, label %skip_dtor.i245

lookup_desc.i246:                                 ; preds = %do_free.i242
  %idx.i247 = zext nneg i32 %tid.i244 to i64
  %slot.i248 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i247
  %desc.i249 = load ptr, ptr %slot.i248, align 8
  %362 = icmp eq ptr %desc.i249, null
  br i1 %362, label %skip_dtor.i245, label %read_dtor.i250

read_dtor.i250:                                   ; preds = %lookup_desc.i246
  %dtorp.i251 = getelementptr inbounds nuw i8, ptr %desc.i249, i64 16
  %dtor.i252 = load ptr, ptr %dtorp.i251, align 8
  %363 = icmp eq ptr %dtor.i252, null
  br i1 %363, label %skip_dtor.i245, label %call_dtor.i253

call_dtor.i253:                                   ; preds = %read_dtor.i250
  tail call void %dtor.i252(ptr nonnull %357)
  br label %skip_dtor.i245

skip_dtor.i245:                                   ; preds = %call_dtor.i253, %read_dtor.i250, %lookup_desc.i246, %do_free.i242
  tail call void @bucle_pool_free(ptr %hdr.i239)
  br label %bucle_arc_release.exit254

bucle_arc_release.exit254:                        ; preds = %bucle_arc_release.exit237, %do_release.i238, %skip_dtor.i245
  %364 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %365 = icmp eq ptr %364, null
  br i1 %365, label %bucle_arc_release.exit271, label %do_release.i255

do_release.i255:                                  ; preds = %bucle_arc_release.exit254
  %hdr.i256 = getelementptr i8, ptr %364, i64 -16
  %rc.i257 = load i64, ptr %hdr.i256, align 4
  %rc1.i258 = add i64 %rc.i257, -1
  store i64 %rc1.i258, ptr %hdr.i256, align 4
  %366 = icmp eq i64 %rc1.i258, 0
  br i1 %366, label %do_free.i259, label %bucle_arc_release.exit271

do_free.i259:                                     ; preds = %do_release.i255
  %tidp.i260 = getelementptr i8, ptr %364, i64 -8
  %tid.i261 = load i32, ptr %tidp.i260, align 4
  %367 = add i32 %tid.i261, -1
  %368 = icmp ult i32 %367, 63
  br i1 %368, label %lookup_desc.i263, label %skip_dtor.i262

lookup_desc.i263:                                 ; preds = %do_free.i259
  %idx.i264 = zext nneg i32 %tid.i261 to i64
  %slot.i265 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i264
  %desc.i266 = load ptr, ptr %slot.i265, align 8
  %369 = icmp eq ptr %desc.i266, null
  br i1 %369, label %skip_dtor.i262, label %read_dtor.i267

read_dtor.i267:                                   ; preds = %lookup_desc.i263
  %dtorp.i268 = getelementptr inbounds nuw i8, ptr %desc.i266, i64 16
  %dtor.i269 = load ptr, ptr %dtorp.i268, align 8
  %370 = icmp eq ptr %dtor.i269, null
  br i1 %370, label %skip_dtor.i262, label %call_dtor.i270

call_dtor.i270:                                   ; preds = %read_dtor.i267
  tail call void %dtor.i269(ptr nonnull %364)
  br label %skip_dtor.i262

skip_dtor.i262:                                   ; preds = %call_dtor.i270, %read_dtor.i267, %lookup_desc.i263, %do_free.i259
  tail call void @bucle_pool_free(ptr %hdr.i256)
  br label %bucle_arc_release.exit271

bucle_arc_release.exit271:                        ; preds = %bucle_arc_release.exit254, %do_release.i255, %skip_dtor.i262
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.a, ptr noundef nonnull align 8 dereferenceable(16) %1, i64 16, i1 false)
  %371 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %372 = getelementptr inbounds nuw i8, ptr %371, i64 16
  %373 = load ptr, ptr %372, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %373, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.366, i64 7, i1 false)
  %374 = load ptr, ptr %372, align 8, !tbaa !16
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 7
  store i8 0, ptr %375, align 1, !tbaa !21
  store i64 7, ptr %371, align 8, !tbaa !22
  %376 = load ptr, ptr %372, align 8, !tbaa !16
  %377 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %376) #24
  %378 = load ptr, ptr @__bucle.src.1.r, align 8
  %379 = icmp eq ptr %378, null
  br i1 %379, label %write_cstr.exit, label %380

380:                                              ; preds = %bucle_arc_release.exit271
  %381 = getelementptr inbounds nuw i8, ptr %378, i64 16
  %382 = load ptr, ptr %381, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit271, %380
  %383 = phi ptr [ %382, %380 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit271 ]
  %384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %383) #24
  %385 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 16
  %387 = load ptr, ptr %386, align 8, !tbaa !16
  store i8 32, ptr %387, align 1
  %388 = load ptr, ptr %386, align 8, !tbaa !16
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 1
  store i8 0, ptr %389, align 1, !tbaa !21
  store i64 1, ptr %385, align 8, !tbaa !22
  %390 = load ptr, ptr %386, align 8, !tbaa !16
  %391 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %390) #24
  %392 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %393 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %392)
  %394 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %395 = getelementptr inbounds nuw i8, ptr %394, i64 16
  %396 = load ptr, ptr %395, align 8, !tbaa !16
  store i8 32, ptr %396, align 1
  %397 = load ptr, ptr %395, align 8, !tbaa !16
  %398 = getelementptr inbounds nuw i8, ptr %397, i64 1
  store i8 0, ptr %398, align 1, !tbaa !21
  store i64 1, ptr %394, align 8, !tbaa !22
  %399 = load ptr, ptr %395, align 8, !tbaa !16
  %400 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %399) #24
  %401 = load ptr, ptr @__bucle.src.1.a, align 8
  %402 = icmp eq ptr %401, null
  br i1 %402, label %write_cstr.exit272, label %403

403:                                              ; preds = %write_cstr.exit
  %404 = getelementptr inbounds nuw i8, ptr %401, i64 16
  %405 = load ptr, ptr %404, align 8, !tbaa !16
  br label %write_cstr.exit272

write_cstr.exit272:                               ; preds = %write_cstr.exit, %403
  %406 = phi ptr [ %405, %403 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %407 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %406) #24
  %408 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %409 = getelementptr inbounds nuw i8, ptr %408, i64 16
  %410 = load ptr, ptr %409, align 8, !tbaa !16
  store i8 32, ptr %410, align 1
  %411 = load ptr, ptr %409, align 8, !tbaa !16
  %412 = getelementptr inbounds nuw i8, ptr %411, i64 1
  store i8 0, ptr %412, align 1, !tbaa !21
  store i64 1, ptr %408, align 8, !tbaa !22
  %413 = load ptr, ptr %409, align 8, !tbaa !16
  %414 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %413) #24
  %415 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %416 = icmp eq ptr %415, null
  br i1 %416, label %write_cstr.exit273, label %417

417:                                              ; preds = %write_cstr.exit272
  %418 = getelementptr inbounds nuw i8, ptr %415, i64 16
  %419 = load ptr, ptr %418, align 8, !tbaa !16
  br label %write_cstr.exit273

write_cstr.exit273:                               ; preds = %write_cstr.exit272, %417
  %420 = phi ptr [ %419, %417 ], [ @kPascalEmptyStringData, %write_cstr.exit272 ]
  %421 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %420) #24
  %putchar.i274 = tail call i32 @putchar(i32 10)
  %hdr.i276 = getelementptr i8, ptr %408, i64 -16
  %rc.i277 = load i64, ptr %hdr.i276, align 4
  %rc1.i278 = add i64 %rc.i277, -1
  store i64 %rc1.i278, ptr %hdr.i276, align 4
  %422 = icmp eq i64 %rc1.i278, 0
  br i1 %422, label %do_free.i279, label %bucle_arc_release.exit291

do_free.i279:                                     ; preds = %write_cstr.exit273
  %tidp.i280 = getelementptr i8, ptr %408, i64 -8
  %tid.i281 = load i32, ptr %tidp.i280, align 4
  %423 = add i32 %tid.i281, -1
  %424 = icmp ult i32 %423, 63
  br i1 %424, label %lookup_desc.i283, label %skip_dtor.i282

lookup_desc.i283:                                 ; preds = %do_free.i279
  %idx.i284 = zext nneg i32 %tid.i281 to i64
  %slot.i285 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i284
  %desc.i286 = load ptr, ptr %slot.i285, align 8
  %425 = icmp eq ptr %desc.i286, null
  br i1 %425, label %skip_dtor.i282, label %read_dtor.i287

read_dtor.i287:                                   ; preds = %lookup_desc.i283
  %dtorp.i288 = getelementptr inbounds nuw i8, ptr %desc.i286, i64 16
  %dtor.i289 = load ptr, ptr %dtorp.i288, align 8
  %426 = icmp eq ptr %dtor.i289, null
  br i1 %426, label %skip_dtor.i282, label %call_dtor.i290

call_dtor.i290:                                   ; preds = %read_dtor.i287
  tail call void %dtor.i289(ptr nonnull %408)
  br label %skip_dtor.i282

skip_dtor.i282:                                   ; preds = %call_dtor.i290, %read_dtor.i287, %lookup_desc.i283, %do_free.i279
  tail call void @bucle_pool_free(ptr %hdr.i276)
  br label %bucle_arc_release.exit291

bucle_arc_release.exit291:                        ; preds = %write_cstr.exit273, %skip_dtor.i282
  %hdr.i293 = getelementptr i8, ptr %394, i64 -16
  %rc.i294 = load i64, ptr %hdr.i293, align 4
  %rc1.i295 = add i64 %rc.i294, -1
  store i64 %rc1.i295, ptr %hdr.i293, align 4
  %427 = icmp eq i64 %rc1.i295, 0
  br i1 %427, label %do_free.i296, label %bucle_arc_release.exit308

do_free.i296:                                     ; preds = %bucle_arc_release.exit291
  %tidp.i297 = getelementptr i8, ptr %394, i64 -8
  %tid.i298 = load i32, ptr %tidp.i297, align 4
  %428 = add i32 %tid.i298, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i300, label %skip_dtor.i299

lookup_desc.i300:                                 ; preds = %do_free.i296
  %idx.i301 = zext nneg i32 %tid.i298 to i64
  %slot.i302 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i301
  %desc.i303 = load ptr, ptr %slot.i302, align 8
  %430 = icmp eq ptr %desc.i303, null
  br i1 %430, label %skip_dtor.i299, label %read_dtor.i304

read_dtor.i304:                                   ; preds = %lookup_desc.i300
  %dtorp.i305 = getelementptr inbounds nuw i8, ptr %desc.i303, i64 16
  %dtor.i306 = load ptr, ptr %dtorp.i305, align 8
  %431 = icmp eq ptr %dtor.i306, null
  br i1 %431, label %skip_dtor.i299, label %call_dtor.i307

call_dtor.i307:                                   ; preds = %read_dtor.i304
  tail call void %dtor.i306(ptr nonnull %394)
  br label %skip_dtor.i299

skip_dtor.i299:                                   ; preds = %call_dtor.i307, %read_dtor.i304, %lookup_desc.i300, %do_free.i296
  tail call void @bucle_pool_free(ptr %hdr.i293)
  br label %bucle_arc_release.exit308

bucle_arc_release.exit308:                        ; preds = %bucle_arc_release.exit291, %skip_dtor.i299
  %hdr.i310 = getelementptr i8, ptr %385, i64 -16
  %rc.i311 = load i64, ptr %hdr.i310, align 4
  %rc1.i312 = add i64 %rc.i311, -1
  store i64 %rc1.i312, ptr %hdr.i310, align 4
  %432 = icmp eq i64 %rc1.i312, 0
  br i1 %432, label %do_free.i313, label %bucle_arc_release.exit325

do_free.i313:                                     ; preds = %bucle_arc_release.exit308
  %tidp.i314 = getelementptr i8, ptr %385, i64 -8
  %tid.i315 = load i32, ptr %tidp.i314, align 4
  %433 = add i32 %tid.i315, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i317, label %skip_dtor.i316

lookup_desc.i317:                                 ; preds = %do_free.i313
  %idx.i318 = zext nneg i32 %tid.i315 to i64
  %slot.i319 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i318
  %desc.i320 = load ptr, ptr %slot.i319, align 8
  %435 = icmp eq ptr %desc.i320, null
  br i1 %435, label %skip_dtor.i316, label %read_dtor.i321

read_dtor.i321:                                   ; preds = %lookup_desc.i317
  %dtorp.i322 = getelementptr inbounds nuw i8, ptr %desc.i320, i64 16
  %dtor.i323 = load ptr, ptr %dtorp.i322, align 8
  %436 = icmp eq ptr %dtor.i323, null
  br i1 %436, label %skip_dtor.i316, label %call_dtor.i324

call_dtor.i324:                                   ; preds = %read_dtor.i321
  tail call void %dtor.i323(ptr nonnull %385)
  br label %skip_dtor.i316

skip_dtor.i316:                                   ; preds = %call_dtor.i324, %read_dtor.i321, %lookup_desc.i317, %do_free.i313
  tail call void @bucle_pool_free(ptr %hdr.i310)
  br label %bucle_arc_release.exit325

bucle_arc_release.exit325:                        ; preds = %bucle_arc_release.exit308, %skip_dtor.i316
  %hdr.i327 = getelementptr i8, ptr %371, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %437 = icmp eq i64 %rc1.i329, 0
  br i1 %437, label %do_free.i330, label %bucle_arc_release.exit342

do_free.i330:                                     ; preds = %bucle_arc_release.exit325
  %tidp.i331 = getelementptr i8, ptr %371, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %438 = add i32 %tid.i332, -1
  %439 = icmp ult i32 %438, 63
  br i1 %439, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %440 = icmp eq ptr %desc.i337, null
  br i1 %440, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %441 = icmp eq ptr %dtor.i340, null
  br i1 %441, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %371)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @bucle_pool_free(ptr %hdr.i327)
  br label %bucle_arc_release.exit342

bucle_arc_release.exit342:                        ; preds = %bucle_arc_release.exit325, %skip_dtor.i333
  %442 = load ptr, ptr @__bucle.src.1.r, align 8
  %443 = icmp eq ptr %442, null
  br i1 %443, label %bucle_arc_release.exit359, label %do_release.i343

do_release.i343:                                  ; preds = %bucle_arc_release.exit342
  %hdr.i344 = getelementptr i8, ptr %442, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %444 = icmp eq i64 %rc1.i346, 0
  br i1 %444, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %do_release.i343
  %tidp.i348 = getelementptr i8, ptr %442, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %445 = add i32 %tid.i349, -1
  %446 = icmp ult i32 %445, 63
  br i1 %446, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %447 = icmp eq ptr %desc.i354, null
  br i1 %447, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %448 = icmp eq ptr %dtor.i357, null
  br i1 %448, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %442)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @bucle_pool_free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_release.exit342, %do_release.i343, %skip_dtor.i350
  %449 = load ptr, ptr @__bucle.src.1.a, align 8
  %450 = icmp eq ptr %449, null
  br i1 %450, label %bucle_arc_release.exit376, label %do_release.i360

do_release.i360:                                  ; preds = %bucle_arc_release.exit359
  %hdr.i361 = getelementptr i8, ptr %449, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %451 = icmp eq i64 %rc1.i363, 0
  br i1 %451, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %do_release.i360
  %tidp.i365 = getelementptr i8, ptr %449, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %452 = add i32 %tid.i366, -1
  %453 = icmp ult i32 %452, 63
  br i1 %453, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %454 = icmp eq ptr %desc.i371, null
  br i1 %454, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %455 = icmp eq ptr %dtor.i374, null
  br i1 %455, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %449)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %do_release.i360, %skip_dtor.i367
  %456 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %457 = icmp eq ptr %456, null
  br i1 %457, label %bucle_arc_release.exit393, label %do_release.i377

do_release.i377:                                  ; preds = %bucle_arc_release.exit376
  %hdr.i378 = getelementptr i8, ptr %456, i64 -16
  %rc.i379 = load i64, ptr %hdr.i378, align 4
  %rc1.i380 = add i64 %rc.i379, -1
  store i64 %rc1.i380, ptr %hdr.i378, align 4
  %458 = icmp eq i64 %rc1.i380, 0
  br i1 %458, label %do_free.i381, label %bucle_arc_release.exit393

do_free.i381:                                     ; preds = %do_release.i377
  %tidp.i382 = getelementptr i8, ptr %456, i64 -8
  %tid.i383 = load i32, ptr %tidp.i382, align 4
  %459 = add i32 %tid.i383, -1
  %460 = icmp ult i32 %459, 63
  br i1 %460, label %lookup_desc.i385, label %skip_dtor.i384

lookup_desc.i385:                                 ; preds = %do_free.i381
  %idx.i386 = zext nneg i32 %tid.i383 to i64
  %slot.i387 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i386
  %desc.i388 = load ptr, ptr %slot.i387, align 8
  %461 = icmp eq ptr %desc.i388, null
  br i1 %461, label %skip_dtor.i384, label %read_dtor.i389

read_dtor.i389:                                   ; preds = %lookup_desc.i385
  %dtorp.i390 = getelementptr inbounds nuw i8, ptr %desc.i388, i64 16
  %dtor.i391 = load ptr, ptr %dtorp.i390, align 8
  %462 = icmp eq ptr %dtor.i391, null
  br i1 %462, label %skip_dtor.i384, label %call_dtor.i392

call_dtor.i392:                                   ; preds = %read_dtor.i389
  tail call void %dtor.i391(ptr nonnull %456)
  br label %skip_dtor.i384

skip_dtor.i384:                                   ; preds = %call_dtor.i392, %read_dtor.i389, %lookup_desc.i385, %do_free.i381
  tail call void @bucle_pool_free(ptr %hdr.i378)
  br label %bucle_arc_release.exit393

bucle_arc_release.exit393:                        ; preds = %bucle_arc_release.exit376, %do_release.i377, %skip_dtor.i384
  ret i32 0
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.4.show({ ptr, i64 } %0) unnamed_addr #0 {
entry:
  %.fca.0.extract = extractvalue { ptr, i64 } %0, 0
  %.fca.1.extract = extractvalue { ptr, i64 } %0, 1
  %1 = icmp eq ptr %.fca.0.extract, null
  br i1 %1, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %.fca.0.extract, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  store i8 33, ptr %5, align 1
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 1, ptr %3, align 8, !tbaa !22
  br i1 %1, label %.thread, label %9

.thread:                                          ; preds = %bucle_arc_retain.exit
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

9:                                                ; preds = %bucle_arc_retain.exit
  %10 = load i64, ptr %.fca.0.extract, align 8, !tbaa !22
  %11 = add i64 %10, 1
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %11)
  %13 = getelementptr inbounds nuw i8, ptr %.fca.0.extract, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %9
  %15 = phi ptr [ %12, %9 ], [ %8, %.thread ]
  %16 = phi i64 [ %11, %9 ], [ 1, %.thread ]
  %17 = phi i64 [ %10, %9 ], [ 0, %.thread ]
  %18 = phi ptr [ %14, %9 ], [ @kPascalEmptyStringData, %.thread ]
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr align 1 %18, i64 %17, i1 false)
  %21 = load ptr, ptr %19, align 8, !tbaa !16
  %22 = load ptr, ptr %4, align 8, !tbaa !16
  %23 = getelementptr inbounds i8, ptr %21, i64 %17
  %24 = load i8, ptr %22, align 1
  store i8 %24, ptr %23, align 1
  %25 = load ptr, ptr %19, align 8, !tbaa !16
  %26 = getelementptr inbounds i8, ptr %25, i64 %16
  store i8 0, ptr %26, align 1, !tbaa !21
  store i64 %16, ptr %15, align 8, !tbaa !22
  %hdr.i6 = getelementptr i8, ptr %15, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 8
  %27 = add i64 %rc.i7, 1
  store i64 %27, ptr %hdr.i6, align 8
  br i1 %1, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_string_concat.exit
  %hdr.i8 = getelementptr i8, ptr %.fca.0.extract, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i = add i64 %rc.i9, -1
  store i64 %rc1.i, ptr %hdr.i8, align 4
  %28 = icmp eq i64 %rc1.i, 0
  br i1 %28, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %.fca.0.extract, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %29 = add i32 %tid.i, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %31 = icmp eq ptr %desc.i, null
  br i1 %31, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %32 = icmp eq ptr %dtor.i, null
  br i1 %32, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %.fca.0.extract)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_concat.exit, %do_release.i, %skip_dtor.i
  %rc.i12 = load i64, ptr %hdr.i6, align 4
  %rc1.i13 = add i64 %rc.i12, -1
  store i64 %rc1.i13, ptr %hdr.i6, align 4
  %33 = icmp eq i64 %rc1.i13, 0
  br i1 %33, label %do_free.i14, label %bucle_arc_release.exit26

do_free.i14:                                      ; preds = %bucle_arc_release.exit
  %tidp.i15 = getelementptr i8, ptr %15, i64 -8
  %tid.i16 = load i32, ptr %tidp.i15, align 4
  %34 = add i32 %tid.i16, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i18, label %skip_dtor.i17

lookup_desc.i18:                                  ; preds = %do_free.i14
  %idx.i19 = zext nneg i32 %tid.i16 to i64
  %slot.i20 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i19
  %desc.i21 = load ptr, ptr %slot.i20, align 8
  %36 = icmp eq ptr %desc.i21, null
  br i1 %36, label %skip_dtor.i17, label %read_dtor.i22

read_dtor.i22:                                    ; preds = %lookup_desc.i18
  %dtorp.i23 = getelementptr inbounds nuw i8, ptr %desc.i21, i64 16
  %dtor.i24 = load ptr, ptr %dtorp.i23, align 8
  %37 = icmp eq ptr %dtor.i24, null
  br i1 %37, label %skip_dtor.i17, label %call_dtor.i25

call_dtor.i25:                                    ; preds = %read_dtor.i22
  tail call void %dtor.i24(ptr nonnull %15)
  br label %skip_dtor.i17

skip_dtor.i17:                                    ; preds = %call_dtor.i25, %read_dtor.i22, %lookup_desc.i18, %do_free.i14
  tail call void @bucle_pool_free(ptr %hdr.i6)
  br label %bucle_arc_release.exit26

bucle_arc_release.exit26:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i17
  %hdr.i28 = getelementptr i8, ptr %3, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %38 = icmp eq i64 %rc1.i30, 0
  br i1 %38, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %bucle_arc_release.exit26
  %tidp.i32 = getelementptr i8, ptr %3, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %39 = add i32 %tid.i33, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %41 = icmp eq ptr %desc.i38, null
  br i1 %41, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %42 = icmp eq ptr %dtor.i41, null
  br i1 %42, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %3)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @bucle_pool_free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_release.exit26, %skip_dtor.i34
  %43 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %45, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.19, i64 5, i1 false)
  %46 = load ptr, ptr %44, align 8, !tbaa !16
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 5
  store i8 0, ptr %47, align 1, !tbaa !21
  store i64 5, ptr %43, align 8, !tbaa !22
  %48 = load ptr, ptr %44, align 8, !tbaa !16
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %48) #24
  %50 = load ptr, ptr %19, align 8, !tbaa !16
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %50) #24
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !16
  store i8 32, ptr %54, align 1
  %55 = load ptr, ptr %53, align 8, !tbaa !16
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 1
  store i8 0, ptr %56, align 1, !tbaa !21
  store i64 1, ptr %52, align 8, !tbaa !22
  %57 = load ptr, ptr %53, align 8, !tbaa !16
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %57) #24
  %59 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.extract)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i45 = getelementptr i8, ptr %52, i64 -16
  %rc.i46 = load i64, ptr %hdr.i45, align 8
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i45, align 8
  %60 = icmp eq i64 %rc1.i47, 0
  br i1 %60, label %do_free.i48, label %bucle_arc_release.exit60

do_free.i48:                                      ; preds = %bucle_arc_release.exit43
  %tidp.i49 = getelementptr i8, ptr %52, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %61 = add i32 %tid.i50, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i52, label %skip_dtor.i51

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %63 = icmp eq ptr %desc.i55, null
  br i1 %63, label %skip_dtor.i51, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %64 = icmp eq ptr %dtor.i58, null
  br i1 %64, label %skip_dtor.i51, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %52)
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i59, %read_dtor.i56, %lookup_desc.i52, %do_free.i48
  tail call void @bucle_pool_free(ptr %hdr.i45)
  br label %bucle_arc_release.exit60

bucle_arc_release.exit60:                         ; preds = %bucle_arc_release.exit43, %skip_dtor.i51
  %hdr.i62 = getelementptr i8, ptr %43, i64 -16
  %rc.i63 = load i64, ptr %hdr.i62, align 4
  %rc1.i64 = add i64 %rc.i63, -1
  store i64 %rc1.i64, ptr %hdr.i62, align 4
  %65 = icmp eq i64 %rc1.i64, 0
  br i1 %65, label %do_free.i65, label %bucle_arc_release.exit77

do_free.i65:                                      ; preds = %bucle_arc_release.exit60
  %tidp.i66 = getelementptr i8, ptr %43, i64 -8
  %tid.i67 = load i32, ptr %tidp.i66, align 4
  %66 = add i32 %tid.i67, -1
  %67 = icmp ult i32 %66, 63
  br i1 %67, label %lookup_desc.i69, label %skip_dtor.i68

lookup_desc.i69:                                  ; preds = %do_free.i65
  %idx.i70 = zext nneg i32 %tid.i67 to i64
  %slot.i71 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i70
  %desc.i72 = load ptr, ptr %slot.i71, align 8
  %68 = icmp eq ptr %desc.i72, null
  br i1 %68, label %skip_dtor.i68, label %read_dtor.i73

read_dtor.i73:                                    ; preds = %lookup_desc.i69
  %dtorp.i74 = getelementptr inbounds nuw i8, ptr %desc.i72, i64 16
  %dtor.i75 = load ptr, ptr %dtorp.i74, align 8
  %69 = icmp eq ptr %dtor.i75, null
  br i1 %69, label %skip_dtor.i68, label %call_dtor.i76

call_dtor.i76:                                    ; preds = %read_dtor.i73
  tail call void %dtor.i75(ptr nonnull %43)
  br label %skip_dtor.i68

skip_dtor.i68:                                    ; preds = %call_dtor.i76, %read_dtor.i73, %lookup_desc.i69, %do_free.i65
  tail call void @bucle_pool_free(ptr %hdr.i62)
  br label %bucle_arc_release.exit77

bucle_arc_release.exit77:                         ; preds = %bucle_arc_release.exit60, %skip_dtor.i68
  %rc.i80 = load i64, ptr %hdr.i6, align 4
  %rc1.i81 = add i64 %rc.i80, -1
  store i64 %rc1.i81, ptr %hdr.i6, align 4
  %70 = icmp eq i64 %rc1.i81, 0
  br i1 %70, label %do_free.i82, label %bucle_arc_release.exit94

do_free.i82:                                      ; preds = %bucle_arc_release.exit77
  %tidp.i83 = getelementptr i8, ptr %15, i64 -8
  %tid.i84 = load i32, ptr %tidp.i83, align 4
  %71 = add i32 %tid.i84, -1
  %72 = icmp ult i32 %71, 63
  br i1 %72, label %lookup_desc.i86, label %skip_dtor.i85

lookup_desc.i86:                                  ; preds = %do_free.i82
  %idx.i87 = zext nneg i32 %tid.i84 to i64
  %slot.i88 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87
  %desc.i89 = load ptr, ptr %slot.i88, align 8
  %73 = icmp eq ptr %desc.i89, null
  br i1 %73, label %skip_dtor.i85, label %read_dtor.i90

read_dtor.i90:                                    ; preds = %lookup_desc.i86
  %dtorp.i91 = getelementptr inbounds nuw i8, ptr %desc.i89, i64 16
  %dtor.i92 = load ptr, ptr %dtorp.i91, align 8
  %74 = icmp eq ptr %dtor.i92, null
  br i1 %74, label %skip_dtor.i85, label %call_dtor.i93

call_dtor.i93:                                    ; preds = %read_dtor.i90
  tail call void %dtor.i92(ptr nonnull %15)
  br label %skip_dtor.i85

skip_dtor.i85:                                    ; preds = %call_dtor.i93, %read_dtor.i90, %lookup_desc.i86, %do_free.i82
  tail call void @bucle_pool_free(ptr %hdr.i6)
  br label %bucle_arc_release.exit94

bucle_arc_release.exit94:                         ; preds = %bucle_arc_release.exit77, %skip_dtor.i85
  ret void
}

; Function Attrs: uwtable
define internal fastcc { ptr, i64 } @__bucle.src.4.make(i64 %0) unnamed_addr #0 {
entry:
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  store i16 27501, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !16
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i8 0, ptr %5, align 1, !tbaa !21
  store i64 2, ptr %1, align 8, !tbaa !22
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  store i8 120, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 1
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 1, ptr %6, align 8, !tbaa !22
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, 1
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %11, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !16
  %18 = load ptr, ptr %7, align 8, !tbaa !16
  %19 = getelementptr inbounds i8, ptr %17, i64 %11
  %20 = load i8, ptr %18, align 1
  store i8 %20, ptr %19, align 1
  %21 = load ptr, ptr %14, align 8, !tbaa !16
  %22 = getelementptr inbounds i8, ptr %21, i64 %12
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %23 = icmp eq i64 %rc.i, 0
  br i1 %23, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %13, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %24 = add i32 %tid.i, -1
  %25 = icmp ult i32 %24, 63
  br i1 %25, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %26 = icmp eq ptr %desc.i, null
  br i1 %26, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %27 = icmp eq ptr %dtor.i, null
  br i1 %27, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %hdr.i17 = getelementptr i8, ptr %6, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 4
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 4
  %28 = icmp eq i64 %rc1.i19, 0
  br i1 %28, label %do_free.i20, label %bucle_arc_release.exit32

do_free.i20:                                      ; preds = %bucle_arc_release.exit
  %tidp.i21 = getelementptr i8, ptr %6, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %29 = add i32 %tid.i22, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i24, label %skip_dtor.i23

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %31 = icmp eq ptr %desc.i27, null
  br i1 %31, label %skip_dtor.i23, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %32 = icmp eq ptr %dtor.i30, null
  br i1 %32, label %skip_dtor.i23, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %6)
  br label %skip_dtor.i23

skip_dtor.i23:                                    ; preds = %call_dtor.i31, %read_dtor.i28, %lookup_desc.i24, %do_free.i20
  tail call void @bucle_pool_free(ptr %hdr.i17)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i23
  %hdr.i33 = getelementptr i8, ptr %1, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 4
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 4
  %33 = icmp eq i64 %rc1.i35, 0
  br i1 %33, label %do_free.i36, label %bucle_arc_release.exit48

do_free.i36:                                      ; preds = %bucle_arc_release.exit32
  %tidp.i37 = getelementptr i8, ptr %1, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %34 = add i32 %tid.i38, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i40, label %skip_dtor.i39

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %36 = icmp eq ptr %desc.i43, null
  br i1 %36, label %skip_dtor.i39, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %37 = icmp eq ptr %dtor.i46, null
  br i1 %37, label %skip_dtor.i39, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %1)
  br label %skip_dtor.i39

skip_dtor.i39:                                    ; preds = %call_dtor.i47, %read_dtor.i44, %lookup_desc.i40, %do_free.i36
  tail call void @bucle_pool_free(ptr %hdr.i33)
  br label %bucle_arc_release.exit48

bucle_arc_release.exit48:                         ; preds = %bucle_arc_release.exit32, %skip_dtor.i39
  %.fca.0.insert3 = insertvalue { ptr, i64 } poison, ptr %13, 0
  %.fca.1.insert12 = insertvalue { ptr, i64 } %.fca.0.insert3, i64 %0, 1
  ret { ptr, i64 } %.fca.1.insert12
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.4.pair(ptr nonnull captures(none) initializes((0, 16)) %0) unnamed_addr #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  store i16 25964, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !16
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i8 0, ptr %5, align 1, !tbaa !21
  store i64 2, ptr %1, align 8, !tbaa !22
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  store i16 29798, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 2, ptr %6, align 8, !tbaa !22
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, 2
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %11, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !16
  %18 = load ptr, ptr %7, align 8, !tbaa !16
  %19 = getelementptr inbounds i8, ptr %17, i64 %11
  %20 = load i16, ptr %18, align 1
  store i16 %20, ptr %19, align 1
  %21 = load ptr, ptr %14, align 8, !tbaa !16
  %22 = getelementptr inbounds i8, ptr %21, i64 %12
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %23 = add i64 %rc.i, 1
  store i64 %23, ptr %hdr.i, align 8
  %24 = load ptr, ptr %0, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %24, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %26 = icmp eq i64 %rc1.i, 0
  br i1 %26, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %24, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %27 = add i32 %tid.i, -1
  %28 = icmp ult i32 %27, 63
  br i1 %28, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %29 = icmp eq ptr %desc.i, null
  br i1 %29, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %30 = icmp eq ptr %dtor.i, null
  br i1 %30, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %24)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %13, ptr %0, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %31 = icmp eq i64 %rc1.i6, 0
  br i1 %31, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %13, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %32 = add i32 %tid.i9, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %34 = icmp eq ptr %desc.i14, null
  br i1 %34, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %35 = icmp eq ptr %dtor.i17, null
  br i1 %35, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %13)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %6, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %36 = icmp eq i64 %rc1.i23, 0
  br i1 %36, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %6, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %37 = add i32 %tid.i26, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %39 = icmp eq ptr %desc.i31, null
  br i1 %39, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %40 = icmp eq ptr %dtor.i34, null
  br i1 %40, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %6)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %1, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %41 = icmp eq i64 %rc1.i40, 0
  br i1 %41, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %1, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %42 = add i32 %tid.i43, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %44 = icmp eq ptr %desc.i48, null
  br i1 %44, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %45 = icmp eq ptr %dtor.i51, null
  br i1 %45, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %1)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %46 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !16
  store i16 26994, ptr %48, align 1
  %49 = load ptr, ptr %47, align 8, !tbaa !16
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 2
  store i8 0, ptr %50, align 1, !tbaa !21
  store i64 2, ptr %46, align 8, !tbaa !22
  %51 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %53, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.251, i64 3, i1 false)
  %54 = load ptr, ptr %52, align 8, !tbaa !16
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 3
  store i8 0, ptr %55, align 1, !tbaa !21
  store i64 3, ptr %51, align 8, !tbaa !22
  %56 = load i64, ptr %46, align 8, !tbaa !22
  %57 = add i64 %56, 3
  %58 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %57)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !16
  %61 = load ptr, ptr %47, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr align 1 %61, i64 %56, i1 false)
  %62 = load ptr, ptr %59, align 8, !tbaa !16
  %63 = load ptr, ptr %52, align 8, !tbaa !16
  %64 = getelementptr inbounds i8, ptr %62, i64 %56
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %64, ptr noundef nonnull align 1 dereferenceable(3) %63, i64 3, i1 false)
  %65 = load ptr, ptr %59, align 8, !tbaa !16
  %66 = getelementptr inbounds i8, ptr %65, i64 %57
  store i8 0, ptr %66, align 1, !tbaa !21
  store i64 %57, ptr %58, align 8, !tbaa !22
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %hdr.i54 = getelementptr i8, ptr %58, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %68 = add i64 %rc.i55, 1
  store i64 %68, ptr %hdr.i54, align 8
  %69 = load ptr, ptr %67, align 8
  %70 = icmp eq ptr %69, null
  br i1 %70, label %bucle_arc_release.exit72, label %do_release.i56

do_release.i56:                                   ; preds = %bucle_arc_release.exit53
  %hdr.i57 = getelementptr i8, ptr %69, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %71 = icmp eq i64 %rc1.i59, 0
  br i1 %71, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %do_release.i56
  %tidp.i61 = getelementptr i8, ptr %69, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %72 = add i32 %tid.i62, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %74 = icmp eq ptr %desc.i67, null
  br i1 %74, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %75 = icmp eq ptr %dtor.i70, null
  br i1 %75, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %69)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit53, %do_release.i56, %skip_dtor.i63
  store ptr %58, ptr %67, align 8
  %rc.i75 = load i64, ptr %hdr.i54, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i54, align 4
  %76 = icmp eq i64 %rc1.i76, 0
  br i1 %76, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %58, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %77 = add i32 %tid.i79, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %79 = icmp eq ptr %desc.i84, null
  br i1 %79, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %80 = icmp eq ptr %dtor.i87, null
  br i1 %80, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %58)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %51, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %81 = icmp eq i64 %rc1.i93, 0
  br i1 %81, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %51, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %82 = add i32 %tid.i96, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %84 = icmp eq ptr %desc.i101, null
  br i1 %84, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %85 = icmp eq ptr %dtor.i104, null
  br i1 %85, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %51)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %46, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %86 = icmp eq i64 %rc1.i110, 0
  br i1 %86, label %do_free.i111, label %bucle_arc_release.exit157

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %46, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %87 = add i32 %tid.i113, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %89 = icmp eq ptr %desc.i118, null
  br i1 %89, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %90 = icmp eq ptr %dtor.i121, null
  br i1 %90, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %46)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit157

bucle_arc_release.exit157:                        ; preds = %bucle_arc_release.exit106, %skip_dtor.i114
  %.sroa.0.0.copyload = load ptr, ptr %0, align 1
  %.sroa.5.0.copyload = load ptr, ptr %67, align 1
  %91 = icmp eq ptr %.sroa.0.0.copyload, null
  br i1 %91, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit157
  %hdr.i158 = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -16
  %rc.i159 = load i64, ptr %hdr.i158, align 4
  %92 = add i64 %rc.i159, 1
  store i64 %92, ptr %hdr.i158, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit157, %do_retain.i
  %93 = icmp eq ptr %.sroa.5.0.copyload, null
  br i1 %93, label %bucle_arc_retain.exit163, label %do_retain.i160

do_retain.i160:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i161 = getelementptr i8, ptr %.sroa.5.0.copyload, i64 -16
  %rc.i162 = load i64, ptr %hdr.i161, align 4
  %94 = add i64 %rc.i162, 1
  store i64 %94, ptr %hdr.i161, align 4
  br label %bucle_arc_retain.exit163

bucle_arc_retain.exit163:                         ; preds = %bucle_arc_retain.exit, %do_retain.i160
  %95 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 16
  %97 = load ptr, ptr %96, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %97, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.277, i64 7, i1 false)
  %98 = load ptr, ptr %96, align 8, !tbaa !16
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 7
  store i8 0, ptr %99, align 1, !tbaa !21
  store i64 7, ptr %95, align 8, !tbaa !22
  %100 = load ptr, ptr %96, align 8, !tbaa !16
  %101 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %100) #24
  br i1 %91, label %write_cstr.exit, label %102

102:                                              ; preds = %bucle_arc_retain.exit163
  %103 = getelementptr inbounds nuw i8, ptr %.sroa.0.0.copyload, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_retain.exit163, %102
  %105 = phi ptr [ %104, %102 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit163 ]
  %106 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %105) #24
  %107 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 16
  %109 = load ptr, ptr %108, align 8, !tbaa !16
  store i8 32, ptr %109, align 1
  %110 = load ptr, ptr %108, align 8, !tbaa !16
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 1
  store i8 0, ptr %111, align 1, !tbaa !21
  store i64 1, ptr %107, align 8, !tbaa !22
  %112 = load ptr, ptr %108, align 8, !tbaa !16
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %112) #24
  %114 = load ptr, ptr %67, align 8
  %115 = icmp eq ptr %114, null
  br i1 %115, label %write_cstr.exit164, label %116

116:                                              ; preds = %write_cstr.exit
  %117 = getelementptr inbounds nuw i8, ptr %114, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !16
  br label %write_cstr.exit164

write_cstr.exit164:                               ; preds = %write_cstr.exit, %116
  %119 = phi ptr [ %118, %116 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %119) #24
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i166 = getelementptr i8, ptr %107, i64 -16
  %rc.i167 = load i64, ptr %hdr.i166, align 4
  %rc1.i168 = add i64 %rc.i167, -1
  store i64 %rc1.i168, ptr %hdr.i166, align 4
  %121 = icmp eq i64 %rc1.i168, 0
  br i1 %121, label %do_free.i169, label %bucle_arc_release.exit181

do_free.i169:                                     ; preds = %write_cstr.exit164
  %tidp.i170 = getelementptr i8, ptr %107, i64 -8
  %tid.i171 = load i32, ptr %tidp.i170, align 4
  %122 = add i32 %tid.i171, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i173, label %skip_dtor.i172

lookup_desc.i173:                                 ; preds = %do_free.i169
  %idx.i174 = zext nneg i32 %tid.i171 to i64
  %slot.i175 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i174
  %desc.i176 = load ptr, ptr %slot.i175, align 8
  %124 = icmp eq ptr %desc.i176, null
  br i1 %124, label %skip_dtor.i172, label %read_dtor.i177

read_dtor.i177:                                   ; preds = %lookup_desc.i173
  %dtorp.i178 = getelementptr inbounds nuw i8, ptr %desc.i176, i64 16
  %dtor.i179 = load ptr, ptr %dtorp.i178, align 8
  %125 = icmp eq ptr %dtor.i179, null
  br i1 %125, label %skip_dtor.i172, label %call_dtor.i180

call_dtor.i180:                                   ; preds = %read_dtor.i177
  tail call void %dtor.i179(ptr nonnull %107)
  br label %skip_dtor.i172

skip_dtor.i172:                                   ; preds = %call_dtor.i180, %read_dtor.i177, %lookup_desc.i173, %do_free.i169
  tail call void @bucle_pool_free(ptr %hdr.i166)
  br label %bucle_arc_release.exit181

bucle_arc_release.exit181:                        ; preds = %write_cstr.exit164, %skip_dtor.i172
  %hdr.i183 = getelementptr i8, ptr %95, i64 -16
  %rc.i184 = load i64, ptr %hdr.i183, align 4
  %rc1.i185 = add i64 %rc.i184, -1
  store i64 %rc1.i185, ptr %hdr.i183, align 4
  %126 = icmp eq i64 %rc1.i185, 0
  br i1 %126, label %do_free.i186, label %bucle_arc_release.exit198

do_free.i186:                                     ; preds = %bucle_arc_release.exit181
  %tidp.i187 = getelementptr i8, ptr %95, i64 -8
  %tid.i188 = load i32, ptr %tidp.i187, align 4
  %127 = add i32 %tid.i188, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i190, label %skip_dtor.i189

lookup_desc.i190:                                 ; preds = %do_free.i186
  %idx.i191 = zext nneg i32 %tid.i188 to i64
  %slot.i192 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i191
  %desc.i193 = load ptr, ptr %slot.i192, align 8
  %129 = icmp eq ptr %desc.i193, null
  br i1 %129, label %skip_dtor.i189, label %read_dtor.i194

read_dtor.i194:                                   ; preds = %lookup_desc.i190
  %dtorp.i195 = getelementptr inbounds nuw i8, ptr %desc.i193, i64 16
  %dtor.i196 = load ptr, ptr %dtorp.i195, align 8
  %130 = icmp eq ptr %dtor.i196, null
  br i1 %130, label %skip_dtor.i189, label %call_dtor.i197

call_dtor.i197:                                   ; preds = %read_dtor.i194
  tail call void %dtor.i196(ptr nonnull %95)
  br label %skip_dtor.i189

skip_dtor.i189:                                   ; preds = %call_dtor.i197, %read_dtor.i194, %lookup_desc.i190, %do_free.i186
  tail call void @bucle_pool_free(ptr %hdr.i183)
  br label %bucle_arc_release.exit198

bucle_arc_release.exit198:                        ; preds = %bucle_arc_release.exit181, %skip_dtor.i189
  br i1 %91, label %bucle_arc_release.exit215, label %do_release.i199

do_release.i199:                                  ; preds = %bucle_arc_release.exit198
  %hdr.i200 = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -16
  %rc.i201 = load i64, ptr %hdr.i200, align 4
  %rc1.i202 = add i64 %rc.i201, -1
  store i64 %rc1.i202, ptr %hdr.i200, align 4
  %131 = icmp eq i64 %rc1.i202, 0
  br i1 %131, label %do_free.i203, label %bucle_arc_release.exit215

do_free.i203:                                     ; preds = %do_release.i199
  %tidp.i204 = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -8
  %tid.i205 = load i32, ptr %tidp.i204, align 4
  %132 = add i32 %tid.i205, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i207, label %skip_dtor.i206

lookup_desc.i207:                                 ; preds = %do_free.i203
  %idx.i208 = zext nneg i32 %tid.i205 to i64
  %slot.i209 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i208
  %desc.i210 = load ptr, ptr %slot.i209, align 8
  %134 = icmp eq ptr %desc.i210, null
  br i1 %134, label %skip_dtor.i206, label %read_dtor.i211

read_dtor.i211:                                   ; preds = %lookup_desc.i207
  %dtorp.i212 = getelementptr inbounds nuw i8, ptr %desc.i210, i64 16
  %dtor.i213 = load ptr, ptr %dtorp.i212, align 8
  %135 = icmp eq ptr %dtor.i213, null
  br i1 %135, label %skip_dtor.i206, label %call_dtor.i214

call_dtor.i214:                                   ; preds = %read_dtor.i211
  tail call void %dtor.i213(ptr nonnull %.sroa.0.0.copyload)
  br label %skip_dtor.i206

skip_dtor.i206:                                   ; preds = %call_dtor.i214, %read_dtor.i211, %lookup_desc.i207, %do_free.i203
  tail call void @bucle_pool_free(ptr %hdr.i200)
  br label %bucle_arc_release.exit215

bucle_arc_release.exit215:                        ; preds = %bucle_arc_release.exit198, %do_release.i199, %skip_dtor.i206
  br i1 %93, label %bucle_arc_release.exit232, label %do_release.i216

do_release.i216:                                  ; preds = %bucle_arc_release.exit215
  %hdr.i217 = getelementptr i8, ptr %.sroa.5.0.copyload, i64 -16
  %rc.i218 = load i64, ptr %hdr.i217, align 4
  %rc1.i219 = add i64 %rc.i218, -1
  store i64 %rc1.i219, ptr %hdr.i217, align 4
  %136 = icmp eq i64 %rc1.i219, 0
  br i1 %136, label %do_free.i220, label %bucle_arc_release.exit232

do_free.i220:                                     ; preds = %do_release.i216
  %tidp.i221 = getelementptr i8, ptr %.sroa.5.0.copyload, i64 -8
  %tid.i222 = load i32, ptr %tidp.i221, align 4
  %137 = add i32 %tid.i222, -1
  %138 = icmp ult i32 %137, 63
  br i1 %138, label %lookup_desc.i224, label %skip_dtor.i223

lookup_desc.i224:                                 ; preds = %do_free.i220
  %idx.i225 = zext nneg i32 %tid.i222 to i64
  %slot.i226 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i225
  %desc.i227 = load ptr, ptr %slot.i226, align 8
  %139 = icmp eq ptr %desc.i227, null
  br i1 %139, label %skip_dtor.i223, label %read_dtor.i228

read_dtor.i228:                                   ; preds = %lookup_desc.i224
  %dtorp.i229 = getelementptr inbounds nuw i8, ptr %desc.i227, i64 16
  %dtor.i230 = load ptr, ptr %dtorp.i229, align 8
  %140 = icmp eq ptr %dtor.i230, null
  br i1 %140, label %skip_dtor.i223, label %call_dtor.i231

call_dtor.i231:                                   ; preds = %read_dtor.i228
  tail call void %dtor.i230(ptr nonnull %.sroa.5.0.copyload)
  br label %skip_dtor.i223

skip_dtor.i223:                                   ; preds = %call_dtor.i231, %read_dtor.i228, %lookup_desc.i224, %do_free.i220
  tail call void @bucle_pool_free(ptr %hdr.i217)
  br label %bucle_arc_release.exit232

bucle_arc_release.exit232:                        ; preds = %bucle_arc_release.exit215, %do_release.i216, %skip_dtor.i223
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #5 {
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #7 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #7 {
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #8 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #9 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %7) #24
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.11) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #16

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.3) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.31)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #17 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.18) #27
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.32)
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.19) #27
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
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
