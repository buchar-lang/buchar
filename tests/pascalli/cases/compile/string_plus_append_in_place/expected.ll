; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.u = local_unnamed_addr global ptr null
@__bucle.src.1.d = local_unnamed_addr global ptr null
@__bucle.src.4.line = local_unnamed_addr global ptr null
@__bucle.src.1.f = global { i32, [9 x i8] } zeroinitializer
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.47 = private unnamed_addr constant [6 x i8] c"start\00", align 1
@.str.lit.56 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.64 = private unnamed_addr constant [4 x i8] c"def\00", align 1
@.str.lit.155 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.18 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.34 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.37 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.45 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.46 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.47 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.49 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.58 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.59 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.60 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca [2 x i8], align 1
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %pascal_strings_init.exit

3:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %4 = icmp ugt i32 %count.i.i, 63
  br i1 %4, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %3
  %5 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %5)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %3
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %6 = add nuw nsw i32 %count.i.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %9, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.47, i64 5, i1 false)
  %10 = load ptr, ptr %8, align 8, !tbaa !18
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 5
  store i8 0, ptr %11, align 1, !tbaa !23
  store i64 5, ptr %7, align 8, !tbaa !24
  %12 = load ptr, ptr %8, align 8, !tbaa !18
  %13 = load ptr, ptr @__bucle.src.1.d, align 8
  %14 = tail call ptr @bucle_string_arc_append(ptr %13, ptr %12, i64 5)
  store ptr %14, ptr @__bucle.src.1.d, align 8
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %15 = icmp eq i64 %rc1.i, 0
  br i1 %15, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %7, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %16 = add i32 %tid.i, -1
  %17 = icmp ult i32 %16, 63
  br i1 %17, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %19 = icmp eq ptr %dtor.i, null
  br i1 %19, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %7)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %20 = load ptr, ptr @__bucle.src.1.d, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %write_cstr.exit, label %22

22:                                               ; preds = %bucle_arc_release.exit
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit, %22
  %25 = phi ptr [ %24, %22 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit ]
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %25) #28
  %putchar.i = tail call i32 @putchar(i32 10)
  %27 = load ptr, ptr @__bucle.src.1.d, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %write_cstr.exit
  %hdr.i.i = getelementptr i8, ptr %27, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %29 = add i64 %rc.i.i, 1
  store i64 %29, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %write_cstr.exit
  %30 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !18
  store i8 33, ptr %32, align 1
  %33 = load ptr, ptr %31, align 8, !tbaa !18
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 1
  store i8 0, ptr %34, align 1, !tbaa !23
  store i64 1, ptr %30, align 8, !tbaa !24
  %35 = load ptr, ptr %31, align 8, !tbaa !18
  %36 = load ptr, ptr @__bucle.src.1.d, align 8
  %37 = tail call ptr @bucle_string_arc_append(ptr %36, ptr %35, i64 1)
  store ptr %37, ptr @__bucle.src.1.d, align 8
  %hdr.i2.i = getelementptr i8, ptr %30, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 8
  %rc1.i.i = add i64 %rc.i3.i, -1
  store i64 %rc1.i.i, ptr %hdr.i2.i, align 8
  %38 = icmp eq i64 %rc1.i.i, 0
  br i1 %38, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %bucle_arc_retain.exit.i
  %tidp.i.i = getelementptr i8, ptr %30, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %39 = add i32 %tid.i.i, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i1 = zext nneg i32 %tid.i.i to i64
  %slot.i.i2 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i1
  %desc.i.i = load ptr, ptr %slot.i.i2, align 8
  %41 = icmp eq ptr %desc.i.i, null
  br i1 %41, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %42 = icmp eq ptr %dtor.i.i, null
  br i1 %42, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %30)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i2.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %bucle_arc_retain.exit.i
  br i1 %28, label %write_cstr.exit.i, label %43

43:                                               ; preds = %bucle_arc_release.exit.i
  %44 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !18
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %43, %bucle_arc_release.exit.i
  %46 = phi ptr [ %45, %43 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit.i ]
  %47 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %46) #28
  %48 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !18
  store i8 32, ptr %50, align 1
  %51 = load ptr, ptr %49, align 8, !tbaa !18
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 0, ptr %52, align 1, !tbaa !23
  store i64 1, ptr %48, align 8, !tbaa !24
  %53 = load ptr, ptr %49, align 8, !tbaa !18
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %53) #28
  %55 = load ptr, ptr @__bucle.src.1.d, align 8
  %56 = icmp eq ptr %55, null
  br i1 %56, label %write_cstr.exit4.i, label %57

57:                                               ; preds = %write_cstr.exit.i
  %58 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !18
  br label %write_cstr.exit4.i

write_cstr.exit4.i:                               ; preds = %57, %write_cstr.exit.i
  %60 = phi ptr [ %59, %57 ], [ @kPascalEmptyStringData, %write_cstr.exit.i ]
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %60) #28
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i5.i = getelementptr i8, ptr %48, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i7.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i7.i, ptr %hdr.i5.i, align 4
  %62 = icmp eq i64 %rc1.i7.i, 0
  br i1 %62, label %do_free.i8.i, label %bucle_arc_release.exit20.i

do_free.i8.i:                                     ; preds = %write_cstr.exit4.i
  %tidp.i9.i = getelementptr i8, ptr %48, i64 -8
  %tid.i10.i = load i32, ptr %tidp.i9.i, align 4
  %63 = add i32 %tid.i10.i, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i12.i, label %skip_dtor.i11.i

lookup_desc.i12.i:                                ; preds = %do_free.i8.i
  %idx.i13.i = zext nneg i32 %tid.i10.i to i64
  %slot.i14.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13.i
  %desc.i15.i = load ptr, ptr %slot.i14.i, align 8
  %65 = icmp eq ptr %desc.i15.i, null
  br i1 %65, label %skip_dtor.i11.i, label %read_dtor.i16.i

read_dtor.i16.i:                                  ; preds = %lookup_desc.i12.i
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i15.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %66 = icmp eq ptr %dtor.i18.i, null
  br i1 %66, label %skip_dtor.i11.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %read_dtor.i16.i
  tail call void %dtor.i18.i(ptr nonnull %48)
  br label %skip_dtor.i11.i

skip_dtor.i11.i:                                  ; preds = %call_dtor.i19.i, %read_dtor.i16.i, %lookup_desc.i12.i, %do_free.i8.i
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit20.i

bucle_arc_release.exit20.i:                       ; preds = %skip_dtor.i11.i, %write_cstr.exit4.i
  br i1 %28, label %__bucle.src.4.show.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit20.i
  %hdr.i21.i = getelementptr i8, ptr %27, i64 -16
  %rc.i22.i = load i64, ptr %hdr.i21.i, align 4
  %rc1.i23.i = add i64 %rc.i22.i, -1
  store i64 %rc1.i23.i, ptr %hdr.i21.i, align 4
  %67 = icmp eq i64 %rc1.i23.i, 0
  br i1 %67, label %do_free.i24.i, label %__bucle.src.4.show.exit

do_free.i24.i:                                    ; preds = %do_release.i.i
  %tidp.i25.i = getelementptr i8, ptr %27, i64 -8
  %tid.i26.i = load i32, ptr %tidp.i25.i, align 4
  %68 = add i32 %tid.i26.i, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i28.i, label %skip_dtor.i27.i

lookup_desc.i28.i:                                ; preds = %do_free.i24.i
  %idx.i29.i = zext nneg i32 %tid.i26.i to i64
  %slot.i30.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29.i
  %desc.i31.i = load ptr, ptr %slot.i30.i, align 8
  %70 = icmp eq ptr %desc.i31.i, null
  br i1 %70, label %skip_dtor.i27.i, label %read_dtor.i32.i

read_dtor.i32.i:                                  ; preds = %lookup_desc.i28.i
  %dtorp.i33.i = getelementptr inbounds nuw i8, ptr %desc.i31.i, i64 16
  %dtor.i34.i = load ptr, ptr %dtorp.i33.i, align 8
  %71 = icmp eq ptr %dtor.i34.i, null
  br i1 %71, label %skip_dtor.i27.i, label %call_dtor.i35.i

call_dtor.i35.i:                                  ; preds = %read_dtor.i32.i
  tail call void %dtor.i34.i(ptr nonnull %27)
  br label %skip_dtor.i27.i

skip_dtor.i27.i:                                  ; preds = %call_dtor.i35.i, %read_dtor.i32.i, %lookup_desc.i28.i, %do_free.i24.i
  tail call void @bucle_pool_free(ptr %hdr.i21.i)
  br label %__bucle.src.4.show.exit

__bucle.src.4.show.exit:                          ; preds = %bucle_arc_release.exit20.i, %do_release.i.i, %skip_dtor.i27.i
  %72 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %74 = load ptr, ptr %73, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %74, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.56, i64 3, i1 false)
  %75 = load ptr, ptr %73, align 8, !tbaa !18
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 3
  store i8 0, ptr %76, align 1, !tbaa !23
  store i64 3, ptr %72, align 8, !tbaa !24
  %hdr.i3 = getelementptr i8, ptr %72, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 8
  %77 = add i64 %rc.i4, 1
  store i64 %77, ptr %hdr.i3, align 8
  %78 = load ptr, ptr @__bucle.src.1.s, align 8
  %79 = icmp eq ptr %78, null
  br i1 %79, label %bucle_arc_release.exit20, label %do_release.i

do_release.i:                                     ; preds = %__bucle.src.4.show.exit
  %hdr.i5 = getelementptr i8, ptr %78, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i5, align 4
  %80 = icmp eq i64 %rc1.i7, 0
  br i1 %80, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %do_release.i
  %tidp.i9 = getelementptr i8, ptr %78, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %81 = add i32 %tid.i10, -1
  %82 = icmp ult i32 %81, 63
  br i1 %82, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %83 = icmp eq ptr %desc.i15, null
  br i1 %83, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %84 = icmp eq ptr %dtor.i18, null
  br i1 %84, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %78)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %__bucle.src.4.show.exit, %do_release.i, %skip_dtor.i11
  store ptr %72, ptr @__bucle.src.1.s, align 8
  %rc.i23 = load i64, ptr %hdr.i3, align 4
  %rc1.i24 = add i64 %rc.i23, -1
  store i64 %rc1.i24, ptr %hdr.i3, align 4
  %85 = icmp eq i64 %rc1.i24, 0
  br i1 %85, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %bucle_arc_release.exit20
  %tidp.i26 = getelementptr i8, ptr %72, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %86 = add i32 %tid.i27, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %88 = icmp eq ptr %desc.i32, null
  br i1 %88, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %89 = icmp eq ptr %dtor.i35, null
  br i1 %89, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  tail call void %dtor.i35(ptr nonnull %72)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  tail call void @bucle_pool_free(ptr %hdr.i3)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %bucle_arc_release.exit20, %skip_dtor.i28
  %90 = load ptr, ptr @__bucle.src.1.s, align 8
  %91 = icmp eq ptr %90, null
  br i1 %91, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit37
  %hdr.i38 = getelementptr i8, ptr %90, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %92 = add i64 %rc.i39, 1
  store i64 %92, ptr %hdr.i38, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit37, %do_retain.i
  %93 = load ptr, ptr @__bucle.src.1.t, align 8
  %94 = icmp eq ptr %93, null
  br i1 %94, label %bucle_arc_release.exit56, label %do_release.i40

do_release.i40:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i41 = getelementptr i8, ptr %93, i64 -16
  %rc.i42 = load i64, ptr %hdr.i41, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i41, align 4
  %95 = icmp eq i64 %rc1.i43, 0
  br i1 %95, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %do_release.i40
  %tidp.i45 = getelementptr i8, ptr %93, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %96 = add i32 %tid.i46, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %98 = icmp eq ptr %desc.i51, null
  br i1 %98, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %99 = icmp eq ptr %dtor.i54, null
  br i1 %99, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %93)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @bucle_pool_free(ptr %hdr.i41)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %bucle_arc_retain.exit, %do_release.i40, %skip_dtor.i47
  store ptr %90, ptr @__bucle.src.1.t, align 8
  %100 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load ptr, ptr %101, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %102, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.64, i64 3, i1 false)
  %103 = load ptr, ptr %101, align 8, !tbaa !18
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 3
  store i8 0, ptr %104, align 1, !tbaa !23
  store i64 3, ptr %100, align 8, !tbaa !24
  %105 = load ptr, ptr %101, align 8, !tbaa !18
  %106 = load ptr, ptr @__bucle.src.1.s, align 8
  %107 = tail call ptr @bucle_string_arc_append(ptr %106, ptr %105, i64 3)
  store ptr %107, ptr @__bucle.src.1.s, align 8
  %hdr.i58 = getelementptr i8, ptr %100, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 8
  %rc1.i60 = add i64 %rc.i59, -1
  store i64 %rc1.i60, ptr %hdr.i58, align 8
  %108 = icmp eq i64 %rc1.i60, 0
  br i1 %108, label %do_free.i61, label %bucle_arc_release.exit73

do_free.i61:                                      ; preds = %bucle_arc_release.exit56
  %tidp.i62 = getelementptr i8, ptr %100, i64 -8
  %tid.i63 = load i32, ptr %tidp.i62, align 4
  %109 = add i32 %tid.i63, -1
  %110 = icmp ult i32 %109, 63
  br i1 %110, label %lookup_desc.i65, label %skip_dtor.i64

lookup_desc.i65:                                  ; preds = %do_free.i61
  %idx.i66 = zext nneg i32 %tid.i63 to i64
  %slot.i67 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i66
  %desc.i68 = load ptr, ptr %slot.i67, align 8
  %111 = icmp eq ptr %desc.i68, null
  br i1 %111, label %skip_dtor.i64, label %read_dtor.i69

read_dtor.i69:                                    ; preds = %lookup_desc.i65
  %dtorp.i70 = getelementptr inbounds nuw i8, ptr %desc.i68, i64 16
  %dtor.i71 = load ptr, ptr %dtorp.i70, align 8
  %112 = icmp eq ptr %dtor.i71, null
  br i1 %112, label %skip_dtor.i64, label %call_dtor.i72

call_dtor.i72:                                    ; preds = %read_dtor.i69
  tail call void %dtor.i71(ptr nonnull %100)
  br label %skip_dtor.i64

skip_dtor.i64:                                    ; preds = %call_dtor.i72, %read_dtor.i69, %lookup_desc.i65, %do_free.i61
  tail call void @bucle_pool_free(ptr %hdr.i58)
  br label %bucle_arc_release.exit73

bucle_arc_release.exit73:                         ; preds = %bucle_arc_release.exit56, %skip_dtor.i64
  %113 = load ptr, ptr @__bucle.src.1.s, align 8
  %114 = icmp eq ptr %113, null
  br i1 %114, label %write_cstr.exit74, label %115

115:                                              ; preds = %bucle_arc_release.exit73
  %116 = getelementptr inbounds nuw i8, ptr %113, i64 16
  %117 = load ptr, ptr %116, align 8, !tbaa !18
  br label %write_cstr.exit74

write_cstr.exit74:                                ; preds = %bucle_arc_release.exit73, %115
  %118 = phi ptr [ %117, %115 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit73 ]
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %118) #28
  %120 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %122 = load ptr, ptr %121, align 8, !tbaa !18
  store i8 32, ptr %122, align 1
  %123 = load ptr, ptr %121, align 8, !tbaa !18
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 1
  store i8 0, ptr %124, align 1, !tbaa !23
  store i64 1, ptr %120, align 8, !tbaa !24
  %125 = load ptr, ptr %121, align 8, !tbaa !18
  %126 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %125) #28
  %127 = load ptr, ptr @__bucle.src.1.t, align 8
  %128 = icmp eq ptr %127, null
  br i1 %128, label %write_cstr.exit75, label %129

129:                                              ; preds = %write_cstr.exit74
  %130 = getelementptr inbounds nuw i8, ptr %127, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !18
  br label %write_cstr.exit75

write_cstr.exit75:                                ; preds = %write_cstr.exit74, %129
  %132 = phi ptr [ %131, %129 ], [ @kPascalEmptyStringData, %write_cstr.exit74 ]
  %133 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %132) #28
  %putchar.i76 = tail call i32 @putchar(i32 10)
  %hdr.i78 = getelementptr i8, ptr %120, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 4
  %134 = icmp eq i64 %rc1.i80, 0
  br i1 %134, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %write_cstr.exit75
  %tidp.i82 = getelementptr i8, ptr %120, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %135 = add i32 %tid.i83, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %137 = icmp eq ptr %desc.i88, null
  br i1 %137, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %138 = icmp eq ptr %dtor.i91, null
  br i1 %138, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %120)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @bucle_pool_free(ptr %hdr.i78)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %write_cstr.exit75, %skip_dtor.i84
  %139 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load ptr, ptr %140, align 8, !tbaa !18
  store i8 33, ptr %141, align 1
  %142 = load ptr, ptr %140, align 8, !tbaa !18
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 1
  store i8 0, ptr %143, align 1, !tbaa !23
  store i64 1, ptr %139, align 8, !tbaa !24
  %144 = load ptr, ptr %140, align 8, !tbaa !18
  %145 = load ptr, ptr @__bucle.src.1.t, align 8
  %146 = tail call ptr @bucle_string_arc_append(ptr %145, ptr %144, i64 1)
  store ptr %146, ptr @__bucle.src.1.t, align 8
  %hdr.i95 = getelementptr i8, ptr %139, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 8
  %rc1.i97 = add i64 %rc.i96, -1
  store i64 %rc1.i97, ptr %hdr.i95, align 8
  %147 = icmp eq i64 %rc1.i97, 0
  br i1 %147, label %do_free.i98, label %bucle_arc_release.exit110

do_free.i98:                                      ; preds = %bucle_arc_release.exit93
  %tidp.i99 = getelementptr i8, ptr %139, i64 -8
  %tid.i100 = load i32, ptr %tidp.i99, align 4
  %148 = add i32 %tid.i100, -1
  %149 = icmp ult i32 %148, 63
  br i1 %149, label %lookup_desc.i102, label %skip_dtor.i101

lookup_desc.i102:                                 ; preds = %do_free.i98
  %idx.i103 = zext nneg i32 %tid.i100 to i64
  %slot.i104 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i103
  %desc.i105 = load ptr, ptr %slot.i104, align 8
  %150 = icmp eq ptr %desc.i105, null
  br i1 %150, label %skip_dtor.i101, label %read_dtor.i106

read_dtor.i106:                                   ; preds = %lookup_desc.i102
  %dtorp.i107 = getelementptr inbounds nuw i8, ptr %desc.i105, i64 16
  %dtor.i108 = load ptr, ptr %dtorp.i107, align 8
  %151 = icmp eq ptr %dtor.i108, null
  br i1 %151, label %skip_dtor.i101, label %call_dtor.i109

call_dtor.i109:                                   ; preds = %read_dtor.i106
  tail call void %dtor.i108(ptr nonnull %139)
  br label %skip_dtor.i101

skip_dtor.i101:                                   ; preds = %call_dtor.i109, %read_dtor.i106, %lookup_desc.i102, %do_free.i98
  tail call void @bucle_pool_free(ptr %hdr.i95)
  br label %bucle_arc_release.exit110

bucle_arc_release.exit110:                        ; preds = %bucle_arc_release.exit93, %skip_dtor.i101
  %152 = load ptr, ptr @__bucle.src.1.s, align 8
  %153 = icmp eq ptr %152, null
  br i1 %153, label %write_cstr.exit111, label %154

154:                                              ; preds = %bucle_arc_release.exit110
  %155 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %156 = load ptr, ptr %155, align 8, !tbaa !18
  br label %write_cstr.exit111

write_cstr.exit111:                               ; preds = %bucle_arc_release.exit110, %154
  %157 = phi ptr [ %156, %154 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit110 ]
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %157) #28
  %159 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %161 = load ptr, ptr %160, align 8, !tbaa !18
  store i8 32, ptr %161, align 1
  %162 = load ptr, ptr %160, align 8, !tbaa !18
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 1
  store i8 0, ptr %163, align 1, !tbaa !23
  store i64 1, ptr %159, align 8, !tbaa !24
  %164 = load ptr, ptr %160, align 8, !tbaa !18
  %165 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %164) #28
  %166 = load ptr, ptr @__bucle.src.1.t, align 8
  %167 = icmp eq ptr %166, null
  br i1 %167, label %write_cstr.exit112, label %168

168:                                              ; preds = %write_cstr.exit111
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !18
  br label %write_cstr.exit112

write_cstr.exit112:                               ; preds = %write_cstr.exit111, %168
  %171 = phi ptr [ %170, %168 ], [ @kPascalEmptyStringData, %write_cstr.exit111 ]
  %172 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %171) #28
  %putchar.i113 = tail call i32 @putchar(i32 10)
  %hdr.i115 = getelementptr i8, ptr %159, i64 -16
  %rc.i116 = load i64, ptr %hdr.i115, align 4
  %rc1.i117 = add i64 %rc.i116, -1
  store i64 %rc1.i117, ptr %hdr.i115, align 4
  %173 = icmp eq i64 %rc1.i117, 0
  br i1 %173, label %do_free.i118, label %bucle_arc_release.exit130

do_free.i118:                                     ; preds = %write_cstr.exit112
  %tidp.i119 = getelementptr i8, ptr %159, i64 -8
  %tid.i120 = load i32, ptr %tidp.i119, align 4
  %174 = add i32 %tid.i120, -1
  %175 = icmp ult i32 %174, 63
  br i1 %175, label %lookup_desc.i122, label %skip_dtor.i121

lookup_desc.i122:                                 ; preds = %do_free.i118
  %idx.i123 = zext nneg i32 %tid.i120 to i64
  %slot.i124 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i123
  %desc.i125 = load ptr, ptr %slot.i124, align 8
  %176 = icmp eq ptr %desc.i125, null
  br i1 %176, label %skip_dtor.i121, label %read_dtor.i126

read_dtor.i126:                                   ; preds = %lookup_desc.i122
  %dtorp.i127 = getelementptr inbounds nuw i8, ptr %desc.i125, i64 16
  %dtor.i128 = load ptr, ptr %dtorp.i127, align 8
  %177 = icmp eq ptr %dtor.i128, null
  br i1 %177, label %skip_dtor.i121, label %call_dtor.i129

call_dtor.i129:                                   ; preds = %read_dtor.i126
  tail call void %dtor.i128(ptr nonnull %159)
  br label %skip_dtor.i121

skip_dtor.i121:                                   ; preds = %call_dtor.i129, %read_dtor.i126, %lookup_desc.i122, %do_free.i118
  tail call void @bucle_pool_free(ptr %hdr.i115)
  br label %bucle_arc_release.exit130

bucle_arc_release.exit130:                        ; preds = %write_cstr.exit112, %skip_dtor.i121
  %178 = load ptr, ptr @__bucle.src.1.s, align 8
  %179 = icmp eq ptr %178, null
  br i1 %179, label %bucle_arc_retain.exit134, label %do_retain.i131

do_retain.i131:                                   ; preds = %bucle_arc_release.exit130
  %hdr.i132 = getelementptr i8, ptr %178, i64 -16
  %rc.i133 = load i64, ptr %hdr.i132, align 4
  %180 = add i64 %rc.i133, 1
  store i64 %180, ptr %hdr.i132, align 4
  br label %bucle_arc_retain.exit134

bucle_arc_retain.exit134:                         ; preds = %bucle_arc_release.exit130, %do_retain.i131
  %181 = load ptr, ptr @__bucle.src.1.u, align 8
  %182 = icmp eq ptr %181, null
  br i1 %182, label %bucle_arc_release.exit151, label %do_release.i135

do_release.i135:                                  ; preds = %bucle_arc_retain.exit134
  %hdr.i136 = getelementptr i8, ptr %181, i64 -16
  %rc.i137 = load i64, ptr %hdr.i136, align 4
  %rc1.i138 = add i64 %rc.i137, -1
  store i64 %rc1.i138, ptr %hdr.i136, align 4
  %183 = icmp eq i64 %rc1.i138, 0
  br i1 %183, label %do_free.i139, label %bucle_arc_release.exit151

do_free.i139:                                     ; preds = %do_release.i135
  %tidp.i140 = getelementptr i8, ptr %181, i64 -8
  %tid.i141 = load i32, ptr %tidp.i140, align 4
  %184 = add i32 %tid.i141, -1
  %185 = icmp ult i32 %184, 63
  br i1 %185, label %lookup_desc.i143, label %skip_dtor.i142

lookup_desc.i143:                                 ; preds = %do_free.i139
  %idx.i144 = zext nneg i32 %tid.i141 to i64
  %slot.i145 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i144
  %desc.i146 = load ptr, ptr %slot.i145, align 8
  %186 = icmp eq ptr %desc.i146, null
  br i1 %186, label %skip_dtor.i142, label %read_dtor.i147

read_dtor.i147:                                   ; preds = %lookup_desc.i143
  %dtorp.i148 = getelementptr inbounds nuw i8, ptr %desc.i146, i64 16
  %dtor.i149 = load ptr, ptr %dtorp.i148, align 8
  %187 = icmp eq ptr %dtor.i149, null
  br i1 %187, label %skip_dtor.i142, label %call_dtor.i150

call_dtor.i150:                                   ; preds = %read_dtor.i147
  tail call void %dtor.i149(ptr nonnull %181)
  br label %skip_dtor.i142

skip_dtor.i142:                                   ; preds = %call_dtor.i150, %read_dtor.i147, %lookup_desc.i143, %do_free.i139
  tail call void @bucle_pool_free(ptr %hdr.i136)
  br label %bucle_arc_release.exit151

bucle_arc_release.exit151:                        ; preds = %bucle_arc_retain.exit134, %do_release.i135, %skip_dtor.i142
  store ptr %178, ptr @__bucle.src.1.u, align 8
  %188 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 16
  %190 = load ptr, ptr %189, align 8, !tbaa !18
  store i8 62, ptr %190, align 1
  %191 = load ptr, ptr %189, align 8, !tbaa !18
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 1
  store i8 0, ptr %192, align 1, !tbaa !23
  store i64 1, ptr %188, align 8, !tbaa !24
  %193 = load ptr, ptr %189, align 8, !tbaa !18
  %194 = load ptr, ptr @__bucle.src.1.s, align 8
  %195 = tail call ptr @bucle_string_arc_append(ptr %194, ptr %193, i64 1)
  store ptr %195, ptr @__bucle.src.1.s, align 8
  %hdr.i.i152 = getelementptr i8, ptr %188, i64 -16
  %rc.i.i153 = load i64, ptr %hdr.i.i152, align 8
  %rc1.i.i154 = add i64 %rc.i.i153, -1
  store i64 %rc1.i.i154, ptr %hdr.i.i152, align 8
  %196 = icmp eq i64 %rc1.i.i154, 0
  br i1 %196, label %do_free.i.i156, label %__bucle.src.4.grow.exit

do_free.i.i156:                                   ; preds = %bucle_arc_release.exit151
  %tidp.i.i157 = getelementptr i8, ptr %188, i64 -8
  %tid.i.i158 = load i32, ptr %tidp.i.i157, align 4
  %197 = add i32 %tid.i.i158, -1
  %198 = icmp ult i32 %197, 63
  br i1 %198, label %lookup_desc.i.i160, label %skip_dtor.i.i159

lookup_desc.i.i160:                               ; preds = %do_free.i.i156
  %idx.i.i161 = zext nneg i32 %tid.i.i158 to i64
  %slot.i.i162 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i161
  %desc.i.i163 = load ptr, ptr %slot.i.i162, align 8
  %199 = icmp eq ptr %desc.i.i163, null
  br i1 %199, label %skip_dtor.i.i159, label %read_dtor.i.i164

read_dtor.i.i164:                                 ; preds = %lookup_desc.i.i160
  %dtorp.i.i165 = getelementptr inbounds nuw i8, ptr %desc.i.i163, i64 16
  %dtor.i.i166 = load ptr, ptr %dtorp.i.i165, align 8
  %200 = icmp eq ptr %dtor.i.i166, null
  br i1 %200, label %skip_dtor.i.i159, label %call_dtor.i.i167

call_dtor.i.i167:                                 ; preds = %read_dtor.i.i164
  tail call void %dtor.i.i166(ptr nonnull %188)
  br label %skip_dtor.i.i159

skip_dtor.i.i159:                                 ; preds = %call_dtor.i.i167, %read_dtor.i.i164, %lookup_desc.i.i160, %do_free.i.i156
  tail call void @bucle_pool_free(ptr %hdr.i.i152)
  br label %__bucle.src.4.grow.exit

__bucle.src.4.grow.exit:                          ; preds = %bucle_arc_release.exit151, %skip_dtor.i.i159
  %201 = load ptr, ptr @__bucle.src.1.s, align 8
  %202 = icmp eq ptr %201, null
  br i1 %202, label %write_cstr.exit168, label %203

203:                                              ; preds = %__bucle.src.4.grow.exit
  %204 = getelementptr inbounds nuw i8, ptr %201, i64 16
  %205 = load ptr, ptr %204, align 8, !tbaa !18
  br label %write_cstr.exit168

write_cstr.exit168:                               ; preds = %__bucle.src.4.grow.exit, %203
  %206 = phi ptr [ %205, %203 ], [ @kPascalEmptyStringData, %__bucle.src.4.grow.exit ]
  %207 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %206) #28
  %208 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 16
  %210 = load ptr, ptr %209, align 8, !tbaa !18
  store i8 32, ptr %210, align 1
  %211 = load ptr, ptr %209, align 8, !tbaa !18
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 1
  store i8 0, ptr %212, align 1, !tbaa !23
  store i64 1, ptr %208, align 8, !tbaa !24
  %213 = load ptr, ptr %209, align 8, !tbaa !18
  %214 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %213) #28
  %215 = load ptr, ptr @__bucle.src.1.u, align 8
  %216 = icmp eq ptr %215, null
  br i1 %216, label %write_cstr.exit169, label %217

217:                                              ; preds = %write_cstr.exit168
  %218 = getelementptr inbounds nuw i8, ptr %215, i64 16
  %219 = load ptr, ptr %218, align 8, !tbaa !18
  br label %write_cstr.exit169

write_cstr.exit169:                               ; preds = %write_cstr.exit168, %217
  %220 = phi ptr [ %219, %217 ], [ @kPascalEmptyStringData, %write_cstr.exit168 ]
  %221 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %220) #28
  %putchar.i170 = tail call i32 @putchar(i32 10)
  %hdr.i172 = getelementptr i8, ptr %208, i64 -16
  %rc.i173 = load i64, ptr %hdr.i172, align 4
  %rc1.i174 = add i64 %rc.i173, -1
  store i64 %rc1.i174, ptr %hdr.i172, align 4
  %222 = icmp eq i64 %rc1.i174, 0
  br i1 %222, label %do_free.i175, label %bucle_arc_release.exit187

do_free.i175:                                     ; preds = %write_cstr.exit169
  %tidp.i176 = getelementptr i8, ptr %208, i64 -8
  %tid.i177 = load i32, ptr %tidp.i176, align 4
  %223 = add i32 %tid.i177, -1
  %224 = icmp ult i32 %223, 63
  br i1 %224, label %lookup_desc.i179, label %skip_dtor.i178

lookup_desc.i179:                                 ; preds = %do_free.i175
  %idx.i180 = zext nneg i32 %tid.i177 to i64
  %slot.i181 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i180
  %desc.i182 = load ptr, ptr %slot.i181, align 8
  %225 = icmp eq ptr %desc.i182, null
  br i1 %225, label %skip_dtor.i178, label %read_dtor.i183

read_dtor.i183:                                   ; preds = %lookup_desc.i179
  %dtorp.i184 = getelementptr inbounds nuw i8, ptr %desc.i182, i64 16
  %dtor.i185 = load ptr, ptr %dtorp.i184, align 8
  %226 = icmp eq ptr %dtor.i185, null
  br i1 %226, label %skip_dtor.i178, label %call_dtor.i186

call_dtor.i186:                                   ; preds = %read_dtor.i183
  tail call void %dtor.i185(ptr nonnull %208)
  br label %skip_dtor.i178

skip_dtor.i178:                                   ; preds = %call_dtor.i186, %read_dtor.i183, %lookup_desc.i179, %do_free.i175
  tail call void @bucle_pool_free(ptr %hdr.i172)
  br label %bucle_arc_release.exit187

bucle_arc_release.exit187:                        ; preds = %write_cstr.exit169, %skip_dtor.i178
  store i64 120, ptr @__bucle.src.1.c, align 8
  %227 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 16
  %229 = load ptr, ptr %228, align 8, !tbaa !18
  store i8 0, ptr %229, align 1, !tbaa !23
  store i64 0, ptr %227, align 8, !tbaa !24
  %hdr.i189 = getelementptr i8, ptr %227, i64 -16
  %rc.i190 = load i64, ptr %hdr.i189, align 8
  %230 = add i64 %rc.i190, 1
  store i64 %230, ptr %hdr.i189, align 8
  %231 = load ptr, ptr @__bucle.src.4.line, align 8
  %232 = icmp eq ptr %231, null
  br i1 %232, label %bucle_arc_release.exit207, label %do_release.i191

do_release.i191:                                  ; preds = %bucle_arc_release.exit187
  %hdr.i192 = getelementptr i8, ptr %231, i64 -16
  %rc.i193 = load i64, ptr %hdr.i192, align 4
  %rc1.i194 = add i64 %rc.i193, -1
  store i64 %rc1.i194, ptr %hdr.i192, align 4
  %233 = icmp eq i64 %rc1.i194, 0
  br i1 %233, label %do_free.i195, label %bucle_arc_release.exit207

do_free.i195:                                     ; preds = %do_release.i191
  %tidp.i196 = getelementptr i8, ptr %231, i64 -8
  %tid.i197 = load i32, ptr %tidp.i196, align 4
  %234 = add i32 %tid.i197, -1
  %235 = icmp ult i32 %234, 63
  br i1 %235, label %lookup_desc.i199, label %skip_dtor.i198

lookup_desc.i199:                                 ; preds = %do_free.i195
  %idx.i200 = zext nneg i32 %tid.i197 to i64
  %slot.i201 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i200
  %desc.i202 = load ptr, ptr %slot.i201, align 8
  %236 = icmp eq ptr %desc.i202, null
  br i1 %236, label %skip_dtor.i198, label %read_dtor.i203

read_dtor.i203:                                   ; preds = %lookup_desc.i199
  %dtorp.i204 = getelementptr inbounds nuw i8, ptr %desc.i202, i64 16
  %dtor.i205 = load ptr, ptr %dtorp.i204, align 8
  %237 = icmp eq ptr %dtor.i205, null
  br i1 %237, label %skip_dtor.i198, label %call_dtor.i206

call_dtor.i206:                                   ; preds = %read_dtor.i203
  tail call void %dtor.i205(ptr nonnull %231)
  br label %skip_dtor.i198

skip_dtor.i198:                                   ; preds = %call_dtor.i206, %read_dtor.i203, %lookup_desc.i199, %do_free.i195
  tail call void @bucle_pool_free(ptr %hdr.i192)
  br label %bucle_arc_release.exit207

bucle_arc_release.exit207:                        ; preds = %bucle_arc_release.exit187, %do_release.i191, %skip_dtor.i198
  store ptr %227, ptr @__bucle.src.4.line, align 8
  %rc.i210 = load i64, ptr %hdr.i189, align 4
  %rc1.i211 = add i64 %rc.i210, -1
  store i64 %rc1.i211, ptr %hdr.i189, align 4
  %238 = icmp eq i64 %rc1.i211, 0
  br i1 %238, label %do_free.i212, label %bucle_arc_release.exit224

do_free.i212:                                     ; preds = %bucle_arc_release.exit207
  %tidp.i213 = getelementptr i8, ptr %227, i64 -8
  %tid.i214 = load i32, ptr %tidp.i213, align 4
  %239 = add i32 %tid.i214, -1
  %240 = icmp ult i32 %239, 63
  br i1 %240, label %lookup_desc.i216, label %skip_dtor.i215

lookup_desc.i216:                                 ; preds = %do_free.i212
  %idx.i217 = zext nneg i32 %tid.i214 to i64
  %slot.i218 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i217
  %desc.i219 = load ptr, ptr %slot.i218, align 8
  %241 = icmp eq ptr %desc.i219, null
  br i1 %241, label %skip_dtor.i215, label %read_dtor.i220

read_dtor.i220:                                   ; preds = %lookup_desc.i216
  %dtorp.i221 = getelementptr inbounds nuw i8, ptr %desc.i219, i64 16
  %dtor.i222 = load ptr, ptr %dtorp.i221, align 8
  %242 = icmp eq ptr %dtor.i222, null
  br i1 %242, label %skip_dtor.i215, label %call_dtor.i223

call_dtor.i223:                                   ; preds = %read_dtor.i220
  tail call void %dtor.i222(ptr nonnull %227)
  br label %skip_dtor.i215

skip_dtor.i215:                                   ; preds = %call_dtor.i223, %read_dtor.i220, %lookup_desc.i216, %do_free.i212
  tail call void @bucle_pool_free(ptr %hdr.i189)
  br label %bucle_arc_release.exit224

bucle_arc_release.exit224:                        ; preds = %bucle_arc_release.exit207, %skip_dtor.i215
  store i64 1, ptr @__bucle.src.1.i, align 8
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %.pre = load ptr, ptr @__bucle.src.4.line, align 8
  br label %for.body1

for.body1:                                        ; preds = %bucle_arc_release.exit224, %for.body1
  %244 = phi ptr [ %.pre, %bucle_arc_release.exit224 ], [ %247, %for.body1 ]
  %245 = load i64, ptr @__bucle.src.1.c, align 8
  %246 = trunc i64 %245 to i8
  store i8 %246, ptr %0, align 1
  store i8 0, ptr %243, align 1
  %247 = call ptr @bucle_string_arc_append(ptr %244, ptr nonnull %0, i64 1)
  store ptr %247, ptr @__bucle.src.4.line, align 8
  %248 = load i64, ptr @__bucle.src.1.i, align 8
  %249 = add i64 %248, 1
  store i64 %249, ptr @__bucle.src.1.i, align 8
  %250 = icmp slt i64 %249, 6
  br i1 %250, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %for.body1
  %251 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !18
  %253 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %252) #28
  %254 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !18
  store i8 32, ptr %256, align 1
  %257 = load ptr, ptr %255, align 8, !tbaa !18
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 1
  store i8 0, ptr %258, align 1, !tbaa !23
  store i64 1, ptr %254, align 8, !tbaa !24
  %259 = load ptr, ptr %255, align 8, !tbaa !18
  %260 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %259) #28
  %261 = load ptr, ptr @__bucle.src.4.line, align 8
  %262 = icmp eq ptr %261, null
  br i1 %262, label %pascal_string_length.exit, label %263

263:                                              ; preds = %for.exit3
  %264 = load i64, ptr %261, align 8, !tbaa !24
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %for.exit3, %263
  %265 = phi i64 [ %264, %263 ], [ 0, %for.exit3 ]
  %266 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %265)
  %putchar.i226 = call i32 @putchar(i32 10)
  %hdr.i228 = getelementptr i8, ptr %254, i64 -16
  %rc.i229 = load i64, ptr %hdr.i228, align 4
  %rc1.i230 = add i64 %rc.i229, -1
  store i64 %rc1.i230, ptr %hdr.i228, align 4
  %267 = icmp eq i64 %rc1.i230, 0
  br i1 %267, label %do_free.i231, label %bucle_arc_release.exit243

do_free.i231:                                     ; preds = %pascal_string_length.exit
  %tidp.i232 = getelementptr i8, ptr %254, i64 -8
  %tid.i233 = load i32, ptr %tidp.i232, align 4
  %268 = add i32 %tid.i233, -1
  %269 = icmp ult i32 %268, 63
  br i1 %269, label %lookup_desc.i235, label %skip_dtor.i234

lookup_desc.i235:                                 ; preds = %do_free.i231
  %idx.i236 = zext nneg i32 %tid.i233 to i64
  %slot.i237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i236
  %desc.i238 = load ptr, ptr %slot.i237, align 8
  %270 = icmp eq ptr %desc.i238, null
  br i1 %270, label %skip_dtor.i234, label %read_dtor.i239

read_dtor.i239:                                   ; preds = %lookup_desc.i235
  %dtorp.i240 = getelementptr inbounds nuw i8, ptr %desc.i238, i64 16
  %dtor.i241 = load ptr, ptr %dtorp.i240, align 8
  %271 = icmp eq ptr %dtor.i241, null
  br i1 %271, label %skip_dtor.i234, label %call_dtor.i242

call_dtor.i242:                                   ; preds = %read_dtor.i239
  call void %dtor.i241(ptr nonnull %254)
  br label %skip_dtor.i234

skip_dtor.i234:                                   ; preds = %call_dtor.i242, %read_dtor.i239, %lookup_desc.i235, %do_free.i231
  call void @bucle_pool_free(ptr %hdr.i228)
  br label %bucle_arc_release.exit243

bucle_arc_release.exit243:                        ; preds = %pascal_string_length.exit, %skip_dtor.i234
  %272 = load ptr, ptr @__bucle.src.1.s, align 8
  %273 = icmp eq ptr %272, null
  br i1 %273, label %bucle_string_arc_length.exit, label %274

274:                                              ; preds = %bucle_arc_release.exit243
  %275 = getelementptr inbounds nuw i8, ptr %272, i64 16
  %276 = load ptr, ptr %275, align 8, !tbaa !18
  %277 = load i64, ptr %272, align 8, !tbaa !24
  br label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit243, %274
  %278 = phi ptr [ %276, %274 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit243 ]
  %279 = phi i64 [ %277, %274 ], [ 0, %bucle_arc_release.exit243 ]
  %280 = call ptr @bucle_string_arc_append(ptr %272, ptr %278, i64 %279)
  store ptr %280, ptr @__bucle.src.1.s, align 8
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 16
  %282 = load ptr, ptr %281, align 8, !tbaa !18
  %283 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %282) #28
  %putchar.i244 = call i32 @putchar(i32 10)
  %284 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 16
  %286 = load ptr, ptr %285, align 8, !tbaa !18
  store i16 8511, ptr %286, align 1
  %287 = load ptr, ptr %285, align 8, !tbaa !18
  %288 = getelementptr inbounds nuw i8, ptr %287, i64 2
  store i8 0, ptr %288, align 1, !tbaa !23
  store i64 2, ptr %284, align 8, !tbaa !24
  %289 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %290 = getelementptr inbounds nuw i8, ptr %289, i64 16
  %291 = load ptr, ptr %290, align 8, !tbaa !18
  %292 = load ptr, ptr %285, align 8, !tbaa !18
  %293 = load i8, ptr %292, align 1
  store i8 %293, ptr %291, align 1
  %294 = load ptr, ptr %290, align 8, !tbaa !18
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 1
  store i8 0, ptr %295, align 1, !tbaa !23
  store i64 1, ptr %289, align 8, !tbaa !24
  %hdr.i.i245 = getelementptr i8, ptr %289, i64 -16
  %rc.i.i246 = load i64, ptr %hdr.i.i245, align 8
  %296 = icmp eq i64 %rc.i.i246, 0
  br i1 %296, label %do_free.i.i248, label %bucle_arc_release.exit.i247

do_free.i.i248:                                   ; preds = %bucle_string_arc_length.exit
  %tidp.i.i249 = getelementptr i8, ptr %289, i64 -8
  %tid.i.i250 = load i32, ptr %tidp.i.i249, align 4
  %297 = add i32 %tid.i.i250, -1
  %298 = icmp ult i32 %297, 63
  br i1 %298, label %lookup_desc.i.i252, label %skip_dtor.i.i251

lookup_desc.i.i252:                               ; preds = %do_free.i.i248
  %idx.i.i253 = zext nneg i32 %tid.i.i250 to i64
  %slot.i.i254 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i253
  %desc.i.i255 = load ptr, ptr %slot.i.i254, align 8
  %299 = icmp eq ptr %desc.i.i255, null
  br i1 %299, label %skip_dtor.i.i251, label %read_dtor.i.i256

read_dtor.i.i256:                                 ; preds = %lookup_desc.i.i252
  %dtorp.i.i257 = getelementptr inbounds nuw i8, ptr %desc.i.i255, i64 16
  %dtor.i.i258 = load ptr, ptr %dtorp.i.i257, align 8
  %300 = icmp eq ptr %dtor.i.i258, null
  br i1 %300, label %skip_dtor.i.i251, label %call_dtor.i.i259

call_dtor.i.i259:                                 ; preds = %read_dtor.i.i256
  call void %dtor.i.i258(ptr nonnull %289)
  br label %skip_dtor.i.i251

skip_dtor.i.i251:                                 ; preds = %call_dtor.i.i259, %read_dtor.i.i256, %lookup_desc.i.i252, %do_free.i.i248
  call void @bucle_pool_free(ptr %hdr.i.i245)
  br label %bucle_arc_release.exit.i247

bucle_arc_release.exit.i247:                      ; preds = %skip_dtor.i.i251, %bucle_string_arc_length.exit
  %hdr.i4.i = getelementptr i8, ptr %284, i64 -16
  %rc.i5.i = load i64, ptr %hdr.i4.i, align 4
  %rc1.i6.i = add i64 %rc.i5.i, -1
  store i64 %rc1.i6.i, ptr %hdr.i4.i, align 4
  %301 = icmp eq i64 %rc1.i6.i, 0
  br i1 %301, label %do_free.i7.i, label %__bucle.src.6.suffix.exit

do_free.i7.i:                                     ; preds = %bucle_arc_release.exit.i247
  %tidp.i8.i = getelementptr i8, ptr %284, i64 -8
  %tid.i9.i = load i32, ptr %tidp.i8.i, align 4
  %302 = add i32 %tid.i9.i, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i11.i, label %skip_dtor.i10.i

lookup_desc.i11.i:                                ; preds = %do_free.i7.i
  %idx.i12.i = zext nneg i32 %tid.i9.i to i64
  %slot.i13.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12.i
  %desc.i14.i = load ptr, ptr %slot.i13.i, align 8
  %304 = icmp eq ptr %desc.i14.i, null
  br i1 %304, label %skip_dtor.i10.i, label %read_dtor.i15.i

read_dtor.i15.i:                                  ; preds = %lookup_desc.i11.i
  %dtorp.i16.i = getelementptr inbounds nuw i8, ptr %desc.i14.i, i64 16
  %dtor.i17.i = load ptr, ptr %dtorp.i16.i, align 8
  %305 = icmp eq ptr %dtor.i17.i, null
  br i1 %305, label %skip_dtor.i10.i, label %call_dtor.i18.i

call_dtor.i18.i:                                  ; preds = %read_dtor.i15.i
  call void %dtor.i17.i(ptr nonnull %284)
  br label %skip_dtor.i10.i

skip_dtor.i10.i:                                  ; preds = %call_dtor.i18.i, %read_dtor.i15.i, %lookup_desc.i11.i, %do_free.i7.i
  call void @bucle_pool_free(ptr %hdr.i4.i)
  br label %__bucle.src.6.suffix.exit

__bucle.src.6.suffix.exit:                        ; preds = %bucle_arc_release.exit.i247, %skip_dtor.i10.i
  %306 = load ptr, ptr %290, align 8, !tbaa !18
  %307 = load i64, ptr %289, align 8, !tbaa !24
  %308 = load ptr, ptr @__bucle.src.1.t, align 8
  %309 = call ptr @bucle_string_arc_append(ptr %308, ptr %306, i64 %307)
  store ptr %309, ptr @__bucle.src.1.t, align 8
  %rc.i262 = load i64, ptr %hdr.i.i245, align 8
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i.i245, align 8
  %310 = icmp eq i64 %rc1.i263, 0
  br i1 %310, label %do_free.i264, label %bucle_arc_release.exit276

do_free.i264:                                     ; preds = %__bucle.src.6.suffix.exit
  %tidp.i265 = getelementptr i8, ptr %289, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %311 = add i32 %tid.i266, -1
  %312 = icmp ult i32 %311, 63
  br i1 %312, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %313 = icmp eq ptr %desc.i271, null
  br i1 %313, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %314 = icmp eq ptr %dtor.i274, null
  br i1 %314, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  call void %dtor.i274(ptr nonnull %289)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  call void @bucle_pool_free(ptr %hdr.i.i245)
  br label %bucle_arc_release.exit276

bucle_arc_release.exit276:                        ; preds = %__bucle.src.6.suffix.exit, %skip_dtor.i267
  %315 = load ptr, ptr @__bucle.src.1.t, align 8
  %316 = icmp eq ptr %315, null
  br i1 %316, label %write_cstr.exit277, label %317

317:                                              ; preds = %bucle_arc_release.exit276
  %318 = getelementptr inbounds nuw i8, ptr %315, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !18
  br label %write_cstr.exit277

write_cstr.exit277:                               ; preds = %bucle_arc_release.exit276, %317
  %320 = phi ptr [ %319, %317 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit276 ]
  %321 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %320) #28
  %putchar.i278 = call i32 @putchar(i32 10)
  %322 = load ptr, ptr @__bucle.src.1.t, align 8
  %323 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 16
  %325 = load ptr, ptr %324, align 8, !tbaa !18
  store i8 45, ptr %325, align 1
  %326 = load ptr, ptr %324, align 8, !tbaa !18
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 1
  store i8 0, ptr %327, align 1, !tbaa !23
  store i64 1, ptr %323, align 8, !tbaa !24
  %328 = icmp eq ptr %322, null
  br i1 %328, label %.thread, label %330

.thread:                                          ; preds = %write_cstr.exit277
  %329 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

330:                                              ; preds = %write_cstr.exit277
  %331 = load i64, ptr %322, align 8, !tbaa !24
  %332 = add i64 %331, 1
  %333 = call fastcc ptr @pascal_string_alloc(i64 noundef %332)
  %334 = getelementptr inbounds nuw i8, ptr %322, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !18
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %330
  %336 = phi ptr [ %333, %330 ], [ %329, %.thread ]
  %337 = phi i64 [ %332, %330 ], [ 1, %.thread ]
  %338 = phi i64 [ %331, %330 ], [ 0, %.thread ]
  %339 = phi ptr [ %335, %330 ], [ @kPascalEmptyStringData, %.thread ]
  %340 = getelementptr inbounds nuw i8, ptr %336, i64 16
  %341 = load ptr, ptr %340, align 8, !tbaa !18
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %341, ptr align 1 %339, i64 %338, i1 false)
  %342 = load ptr, ptr %340, align 8, !tbaa !18
  %343 = load ptr, ptr %324, align 8, !tbaa !18
  %344 = getelementptr inbounds i8, ptr %342, i64 %338
  %345 = load i8, ptr %343, align 1
  store i8 %345, ptr %344, align 1
  %346 = load ptr, ptr %340, align 8, !tbaa !18
  %347 = getelementptr inbounds i8, ptr %346, i64 %337
  store i8 0, ptr %347, align 1, !tbaa !23
  store i64 %337, ptr %336, align 8, !tbaa !24
  %348 = load ptr, ptr @__bucle.src.1.t, align 8
  %349 = icmp eq ptr %348, null
  br i1 %349, label %352, label %350

350:                                              ; preds = %pascal_string_concat.exit
  %351 = load i64, ptr %348, align 8, !tbaa !24
  br label %352

352:                                              ; preds = %350, %pascal_string_concat.exit
  %353 = phi i64 [ %351, %350 ], [ 0, %pascal_string_concat.exit ]
  %354 = add i64 %353, %337
  %355 = call fastcc ptr @pascal_string_alloc(i64 noundef %354)
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 16
  %357 = load ptr, ptr %356, align 8, !tbaa !18
  %358 = load ptr, ptr %340, align 8, !tbaa !18
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %357, ptr align 1 %358, i64 %337, i1 false)
  %359 = load ptr, ptr %356, align 8, !tbaa !18
  br i1 %349, label %pascal_string_concat.exit279, label %360

360:                                              ; preds = %352
  %361 = getelementptr inbounds nuw i8, ptr %348, i64 16
  %362 = load ptr, ptr %361, align 8, !tbaa !18
  br label %pascal_string_concat.exit279

pascal_string_concat.exit279:                     ; preds = %352, %360
  %363 = phi ptr [ %362, %360 ], [ @kPascalEmptyStringData, %352 ]
  %364 = getelementptr inbounds i8, ptr %359, i64 %337
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %364, ptr align 1 %363, i64 %353, i1 false)
  %365 = load ptr, ptr %356, align 8, !tbaa !18
  %366 = getelementptr inbounds i8, ptr %365, i64 %354
  store i8 0, ptr %366, align 1, !tbaa !23
  store i64 %354, ptr %355, align 8, !tbaa !24
  %hdr.i281 = getelementptr i8, ptr %355, i64 -16
  %rc.i282 = load i64, ptr %hdr.i281, align 8
  %367 = add i64 %rc.i282, 1
  store i64 %367, ptr %hdr.i281, align 8
  %368 = load ptr, ptr @__bucle.src.1.t, align 8
  %369 = icmp eq ptr %368, null
  br i1 %369, label %bucle_arc_release.exit299, label %do_release.i283

do_release.i283:                                  ; preds = %pascal_string_concat.exit279
  %hdr.i284 = getelementptr i8, ptr %368, i64 -16
  %rc.i285 = load i64, ptr %hdr.i284, align 4
  %rc1.i286 = add i64 %rc.i285, -1
  store i64 %rc1.i286, ptr %hdr.i284, align 4
  %370 = icmp eq i64 %rc1.i286, 0
  br i1 %370, label %do_free.i287, label %bucle_arc_release.exit299

do_free.i287:                                     ; preds = %do_release.i283
  %tidp.i288 = getelementptr i8, ptr %368, i64 -8
  %tid.i289 = load i32, ptr %tidp.i288, align 4
  %371 = add i32 %tid.i289, -1
  %372 = icmp ult i32 %371, 63
  br i1 %372, label %lookup_desc.i291, label %skip_dtor.i290

lookup_desc.i291:                                 ; preds = %do_free.i287
  %idx.i292 = zext nneg i32 %tid.i289 to i64
  %slot.i293 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i292
  %desc.i294 = load ptr, ptr %slot.i293, align 8
  %373 = icmp eq ptr %desc.i294, null
  br i1 %373, label %skip_dtor.i290, label %read_dtor.i295

read_dtor.i295:                                   ; preds = %lookup_desc.i291
  %dtorp.i296 = getelementptr inbounds nuw i8, ptr %desc.i294, i64 16
  %dtor.i297 = load ptr, ptr %dtorp.i296, align 8
  %374 = icmp eq ptr %dtor.i297, null
  br i1 %374, label %skip_dtor.i290, label %call_dtor.i298

call_dtor.i298:                                   ; preds = %read_dtor.i295
  call void %dtor.i297(ptr nonnull %368)
  br label %skip_dtor.i290

skip_dtor.i290:                                   ; preds = %call_dtor.i298, %read_dtor.i295, %lookup_desc.i291, %do_free.i287
  call void @bucle_pool_free(ptr %hdr.i284)
  br label %bucle_arc_release.exit299

bucle_arc_release.exit299:                        ; preds = %pascal_string_concat.exit279, %do_release.i283, %skip_dtor.i290
  store ptr %355, ptr @__bucle.src.1.t, align 8
  %rc.i302 = load i64, ptr %hdr.i281, align 4
  %rc1.i303 = add i64 %rc.i302, -1
  store i64 %rc1.i303, ptr %hdr.i281, align 4
  %375 = icmp eq i64 %rc1.i303, 0
  br i1 %375, label %do_free.i304, label %bucle_arc_release.exit316

do_free.i304:                                     ; preds = %bucle_arc_release.exit299
  %tidp.i305 = getelementptr i8, ptr %355, i64 -8
  %tid.i306 = load i32, ptr %tidp.i305, align 4
  %376 = add i32 %tid.i306, -1
  %377 = icmp ult i32 %376, 63
  br i1 %377, label %lookup_desc.i308, label %skip_dtor.i307

lookup_desc.i308:                                 ; preds = %do_free.i304
  %idx.i309 = zext nneg i32 %tid.i306 to i64
  %slot.i310 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i309
  %desc.i311 = load ptr, ptr %slot.i310, align 8
  %378 = icmp eq ptr %desc.i311, null
  br i1 %378, label %skip_dtor.i307, label %read_dtor.i312

read_dtor.i312:                                   ; preds = %lookup_desc.i308
  %dtorp.i313 = getelementptr inbounds nuw i8, ptr %desc.i311, i64 16
  %dtor.i314 = load ptr, ptr %dtorp.i313, align 8
  %379 = icmp eq ptr %dtor.i314, null
  br i1 %379, label %skip_dtor.i307, label %call_dtor.i315

call_dtor.i315:                                   ; preds = %read_dtor.i312
  call void %dtor.i314(ptr nonnull %355)
  br label %skip_dtor.i307

skip_dtor.i307:                                   ; preds = %call_dtor.i315, %read_dtor.i312, %lookup_desc.i308, %do_free.i304
  call void @bucle_pool_free(ptr %hdr.i281)
  br label %bucle_arc_release.exit316

bucle_arc_release.exit316:                        ; preds = %bucle_arc_release.exit299, %skip_dtor.i307
  %hdr.i318 = getelementptr i8, ptr %336, i64 -16
  %rc.i319 = load i64, ptr %hdr.i318, align 4
  %rc1.i320 = add i64 %rc.i319, -1
  store i64 %rc1.i320, ptr %hdr.i318, align 4
  %380 = icmp eq i64 %rc1.i320, 0
  br i1 %380, label %do_free.i321, label %bucle_arc_release.exit333

do_free.i321:                                     ; preds = %bucle_arc_release.exit316
  %tidp.i322 = getelementptr i8, ptr %336, i64 -8
  %tid.i323 = load i32, ptr %tidp.i322, align 4
  %381 = add i32 %tid.i323, -1
  %382 = icmp ult i32 %381, 63
  br i1 %382, label %lookup_desc.i325, label %skip_dtor.i324

lookup_desc.i325:                                 ; preds = %do_free.i321
  %idx.i326 = zext nneg i32 %tid.i323 to i64
  %slot.i327 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i326
  %desc.i328 = load ptr, ptr %slot.i327, align 8
  %383 = icmp eq ptr %desc.i328, null
  br i1 %383, label %skip_dtor.i324, label %read_dtor.i329

read_dtor.i329:                                   ; preds = %lookup_desc.i325
  %dtorp.i330 = getelementptr inbounds nuw i8, ptr %desc.i328, i64 16
  %dtor.i331 = load ptr, ptr %dtorp.i330, align 8
  %384 = icmp eq ptr %dtor.i331, null
  br i1 %384, label %skip_dtor.i324, label %call_dtor.i332

call_dtor.i332:                                   ; preds = %read_dtor.i329
  call void %dtor.i331(ptr nonnull %336)
  br label %skip_dtor.i324

skip_dtor.i324:                                   ; preds = %call_dtor.i332, %read_dtor.i329, %lookup_desc.i325, %do_free.i321
  call void @bucle_pool_free(ptr %hdr.i318)
  br label %bucle_arc_release.exit333

bucle_arc_release.exit333:                        ; preds = %bucle_arc_release.exit316, %skip_dtor.i324
  %hdr.i335 = getelementptr i8, ptr %323, i64 -16
  %rc.i336 = load i64, ptr %hdr.i335, align 4
  %rc1.i337 = add i64 %rc.i336, -1
  store i64 %rc1.i337, ptr %hdr.i335, align 4
  %385 = icmp eq i64 %rc1.i337, 0
  br i1 %385, label %do_free.i338, label %bucle_arc_release.exit350

do_free.i338:                                     ; preds = %bucle_arc_release.exit333
  %tidp.i339 = getelementptr i8, ptr %323, i64 -8
  %tid.i340 = load i32, ptr %tidp.i339, align 4
  %386 = add i32 %tid.i340, -1
  %387 = icmp ult i32 %386, 63
  br i1 %387, label %lookup_desc.i342, label %skip_dtor.i341

lookup_desc.i342:                                 ; preds = %do_free.i338
  %idx.i343 = zext nneg i32 %tid.i340 to i64
  %slot.i344 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i343
  %desc.i345 = load ptr, ptr %slot.i344, align 8
  %388 = icmp eq ptr %desc.i345, null
  br i1 %388, label %skip_dtor.i341, label %read_dtor.i346

read_dtor.i346:                                   ; preds = %lookup_desc.i342
  %dtorp.i347 = getelementptr inbounds nuw i8, ptr %desc.i345, i64 16
  %dtor.i348 = load ptr, ptr %dtorp.i347, align 8
  %389 = icmp eq ptr %dtor.i348, null
  br i1 %389, label %skip_dtor.i341, label %call_dtor.i349

call_dtor.i349:                                   ; preds = %read_dtor.i346
  call void %dtor.i348(ptr nonnull %323)
  br label %skip_dtor.i341

skip_dtor.i341:                                   ; preds = %call_dtor.i349, %read_dtor.i346, %lookup_desc.i342, %do_free.i338
  call void @bucle_pool_free(ptr %hdr.i335)
  br label %bucle_arc_release.exit350

bucle_arc_release.exit350:                        ; preds = %bucle_arc_release.exit333, %skip_dtor.i341
  %390 = load ptr, ptr @__bucle.src.1.t, align 8
  %391 = icmp eq ptr %390, null
  br i1 %391, label %write_cstr.exit351, label %392

392:                                              ; preds = %bucle_arc_release.exit350
  %393 = getelementptr inbounds nuw i8, ptr %390, i64 16
  %394 = load ptr, ptr %393, align 8, !tbaa !18
  br label %write_cstr.exit351

write_cstr.exit351:                               ; preds = %bucle_arc_release.exit350, %392
  %395 = phi ptr [ %394, %392 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit350 ]
  %396 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %395) #28
  %putchar.i352 = call i32 @putchar(i32 10)
  %397 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %398 = getelementptr inbounds nuw i8, ptr %397, i64 16
  %399 = load ptr, ptr %398, align 8, !tbaa !18
  store i16 25185, ptr %399, align 1
  %400 = load ptr, ptr %398, align 8, !tbaa !18
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 2
  store i8 0, ptr %401, align 1, !tbaa !23
  store i64 2, ptr %397, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.155, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i354 = getelementptr i8, ptr %397, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 8
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 8
  %402 = icmp eq i64 %rc1.i356, 0
  br i1 %402, label %do_free.i357, label %407

do_free.i357:                                     ; preds = %write_cstr.exit351
  %tidp.i358 = getelementptr i8, ptr %397, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %403 = add i32 %tid.i359, -1
  %404 = icmp ult i32 %403, 63
  br i1 %404, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %405 = icmp eq ptr %desc.i364, null
  br i1 %405, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %406 = icmp eq ptr %dtor.i367, null
  br i1 %406, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  call void %dtor.i367(ptr nonnull %397)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  call void @bucle_pool_free(ptr %hdr.i354)
  br label %407

407:                                              ; preds = %skip_dtor.i360, %write_cstr.exit351
  %408 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %409 = getelementptr inbounds nuw i8, ptr %408, i64 16
  %410 = load ptr, ptr %409, align 8, !tbaa !18
  store i16 25699, ptr %410, align 1
  %411 = load ptr, ptr %409, align 8, !tbaa !18
  %412 = getelementptr inbounds nuw i8, ptr %411, i64 2
  store i8 0, ptr %412, align 1, !tbaa !23
  store i64 2, ptr %408, align 8, !tbaa !24
  %413 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %414 = zext i32 %413 to i64
  %415 = load ptr, ptr %409, align 8, !tbaa !18
  %416 = add nuw nsw i64 %414, 3
  %417 = call ptr @bucle_pool_malloc(i64 noundef %416) #29
  %418 = icmp eq ptr %417, null
  br i1 %418, label %419, label %bucle_string_view_concat.exit

419:                                              ; preds = %407
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #28
  unreachable

bucle_string_view_concat.exit:                    ; preds = %407
  %420 = add nuw nsw i64 %414, 2
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %417, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %414, i1 false)
  %421 = getelementptr inbounds nuw i8, ptr %417, i64 %414
  %422 = load i16, ptr %415, align 1
  store i16 %422, ptr %421, align 1
  %423 = getelementptr inbounds nuw i8, ptr %417, i64 %420
  store i8 0, ptr %423, align 1, !tbaa !23
  %424 = call fastcc ptr @pascal_string_alloc(i64 noundef %420)
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 16
  %426 = load ptr, ptr %425, align 8, !tbaa !18
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %426, ptr noundef nonnull readonly align 1 dereferenceable(1) %417, i64 %420, i1 false)
  %427 = load ptr, ptr %425, align 8, !tbaa !18
  %428 = getelementptr inbounds nuw i8, ptr %427, i64 %420
  store i8 0, ptr %428, align 1, !tbaa !23
  store i64 %420, ptr %424, align 8, !tbaa !24
  call void @bucle_pool_free(ptr noundef nonnull %417)
  %429 = load i64, ptr %424, align 8, !tbaa !24
  %430 = icmp sgt i64 %429, 8
  br i1 %430, label %431, label %bucle_fixed_string_from_arc.exit

431:                                              ; preds = %bucle_string_view_concat.exit
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %429, i64 noundef 8)
  unreachable

bucle_fixed_string_from_arc.exit:                 ; preds = %bucle_string_view_concat.exit
  %432 = load ptr, ptr %425, align 8, !tbaa !18
  %433 = add nsw i64 %429, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr align 1 %432, i64 %433, i1 false)
  %434 = trunc i64 %429 to i32
  store i32 %434, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i371 = getelementptr i8, ptr %424, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 8
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 8
  %435 = icmp eq i64 %rc1.i373, 0
  br i1 %435, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %bucle_fixed_string_from_arc.exit
  %tidp.i375 = getelementptr i8, ptr %424, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %436 = add i32 %tid.i376, -1
  %437 = icmp ult i32 %436, 63
  br i1 %437, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %438 = icmp eq ptr %desc.i381, null
  br i1 %438, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %439 = icmp eq ptr %dtor.i384, null
  br i1 %439, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  call void %dtor.i384(ptr nonnull %424)
  br label %skip_dtor.i377

skip_dtor.i377:                                   ; preds = %call_dtor.i385, %read_dtor.i382, %lookup_desc.i378, %do_free.i374
  call void @bucle_pool_free(ptr %hdr.i371)
  br label %bucle_arc_release.exit386

bucle_arc_release.exit386:                        ; preds = %bucle_fixed_string_from_arc.exit, %skip_dtor.i377
  %hdr.i388 = getelementptr i8, ptr %408, i64 -16
  %rc.i389 = load i64, ptr %hdr.i388, align 4
  %rc1.i390 = add i64 %rc.i389, -1
  store i64 %rc1.i390, ptr %hdr.i388, align 4
  %440 = icmp eq i64 %rc1.i390, 0
  br i1 %440, label %do_free.i391, label %bucle_arc_release.exit403

do_free.i391:                                     ; preds = %bucle_arc_release.exit386
  %tidp.i392 = getelementptr i8, ptr %408, i64 -8
  %tid.i393 = load i32, ptr %tidp.i392, align 4
  %441 = add i32 %tid.i393, -1
  %442 = icmp ult i32 %441, 63
  br i1 %442, label %lookup_desc.i395, label %skip_dtor.i394

lookup_desc.i395:                                 ; preds = %do_free.i391
  %idx.i396 = zext nneg i32 %tid.i393 to i64
  %slot.i397 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i396
  %desc.i398 = load ptr, ptr %slot.i397, align 8
  %443 = icmp eq ptr %desc.i398, null
  br i1 %443, label %skip_dtor.i394, label %read_dtor.i399

read_dtor.i399:                                   ; preds = %lookup_desc.i395
  %dtorp.i400 = getelementptr inbounds nuw i8, ptr %desc.i398, i64 16
  %dtor.i401 = load ptr, ptr %dtorp.i400, align 8
  %444 = icmp eq ptr %dtor.i401, null
  br i1 %444, label %skip_dtor.i394, label %call_dtor.i402

call_dtor.i402:                                   ; preds = %read_dtor.i399
  call void %dtor.i401(ptr nonnull %408)
  br label %skip_dtor.i394

skip_dtor.i394:                                   ; preds = %call_dtor.i402, %read_dtor.i399, %lookup_desc.i395, %do_free.i391
  call void @bucle_pool_free(ptr %hdr.i388)
  br label %bucle_arc_release.exit403

bucle_arc_release.exit403:                        ; preds = %bucle_arc_release.exit386, %skip_dtor.i394
  %445 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #28
  %putchar.i404 = call i32 @putchar(i32 10)
  %446 = load ptr, ptr @__bucle.src.1.s, align 8
  %447 = icmp eq ptr %446, null
  br i1 %447, label %bucle_arc_release.exit421, label %do_release.i405

do_release.i405:                                  ; preds = %bucle_arc_release.exit403
  %hdr.i406 = getelementptr i8, ptr %446, i64 -16
  %rc.i407 = load i64, ptr %hdr.i406, align 4
  %rc1.i408 = add i64 %rc.i407, -1
  store i64 %rc1.i408, ptr %hdr.i406, align 4
  %448 = icmp eq i64 %rc1.i408, 0
  br i1 %448, label %do_free.i409, label %bucle_arc_release.exit421

do_free.i409:                                     ; preds = %do_release.i405
  %tidp.i410 = getelementptr i8, ptr %446, i64 -8
  %tid.i411 = load i32, ptr %tidp.i410, align 4
  %449 = add i32 %tid.i411, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i413, label %skip_dtor.i412

lookup_desc.i413:                                 ; preds = %do_free.i409
  %idx.i414 = zext nneg i32 %tid.i411 to i64
  %slot.i415 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i414
  %desc.i416 = load ptr, ptr %slot.i415, align 8
  %451 = icmp eq ptr %desc.i416, null
  br i1 %451, label %skip_dtor.i412, label %read_dtor.i417

read_dtor.i417:                                   ; preds = %lookup_desc.i413
  %dtorp.i418 = getelementptr inbounds nuw i8, ptr %desc.i416, i64 16
  %dtor.i419 = load ptr, ptr %dtorp.i418, align 8
  %452 = icmp eq ptr %dtor.i419, null
  br i1 %452, label %skip_dtor.i412, label %call_dtor.i420

call_dtor.i420:                                   ; preds = %read_dtor.i417
  call void %dtor.i419(ptr nonnull %446)
  br label %skip_dtor.i412

skip_dtor.i412:                                   ; preds = %call_dtor.i420, %read_dtor.i417, %lookup_desc.i413, %do_free.i409
  call void @bucle_pool_free(ptr %hdr.i406)
  br label %bucle_arc_release.exit421

bucle_arc_release.exit421:                        ; preds = %bucle_arc_release.exit403, %do_release.i405, %skip_dtor.i412
  %453 = load ptr, ptr @__bucle.src.1.t, align 8
  %454 = icmp eq ptr %453, null
  br i1 %454, label %bucle_arc_release.exit438, label %do_release.i422

do_release.i422:                                  ; preds = %bucle_arc_release.exit421
  %hdr.i423 = getelementptr i8, ptr %453, i64 -16
  %rc.i424 = load i64, ptr %hdr.i423, align 4
  %rc1.i425 = add i64 %rc.i424, -1
  store i64 %rc1.i425, ptr %hdr.i423, align 4
  %455 = icmp eq i64 %rc1.i425, 0
  br i1 %455, label %do_free.i426, label %bucle_arc_release.exit438

do_free.i426:                                     ; preds = %do_release.i422
  %tidp.i427 = getelementptr i8, ptr %453, i64 -8
  %tid.i428 = load i32, ptr %tidp.i427, align 4
  %456 = add i32 %tid.i428, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i430, label %skip_dtor.i429

lookup_desc.i430:                                 ; preds = %do_free.i426
  %idx.i431 = zext nneg i32 %tid.i428 to i64
  %slot.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i431
  %desc.i433 = load ptr, ptr %slot.i432, align 8
  %458 = icmp eq ptr %desc.i433, null
  br i1 %458, label %skip_dtor.i429, label %read_dtor.i434

read_dtor.i434:                                   ; preds = %lookup_desc.i430
  %dtorp.i435 = getelementptr inbounds nuw i8, ptr %desc.i433, i64 16
  %dtor.i436 = load ptr, ptr %dtorp.i435, align 8
  %459 = icmp eq ptr %dtor.i436, null
  br i1 %459, label %skip_dtor.i429, label %call_dtor.i437

call_dtor.i437:                                   ; preds = %read_dtor.i434
  call void %dtor.i436(ptr nonnull %453)
  br label %skip_dtor.i429

skip_dtor.i429:                                   ; preds = %call_dtor.i437, %read_dtor.i434, %lookup_desc.i430, %do_free.i426
  call void @bucle_pool_free(ptr %hdr.i423)
  br label %bucle_arc_release.exit438

bucle_arc_release.exit438:                        ; preds = %bucle_arc_release.exit421, %do_release.i422, %skip_dtor.i429
  %460 = load ptr, ptr @__bucle.src.1.u, align 8
  %461 = icmp eq ptr %460, null
  br i1 %461, label %bucle_arc_release.exit455, label %do_release.i439

do_release.i439:                                  ; preds = %bucle_arc_release.exit438
  %hdr.i440 = getelementptr i8, ptr %460, i64 -16
  %rc.i441 = load i64, ptr %hdr.i440, align 4
  %rc1.i442 = add i64 %rc.i441, -1
  store i64 %rc1.i442, ptr %hdr.i440, align 4
  %462 = icmp eq i64 %rc1.i442, 0
  br i1 %462, label %do_free.i443, label %bucle_arc_release.exit455

do_free.i443:                                     ; preds = %do_release.i439
  %tidp.i444 = getelementptr i8, ptr %460, i64 -8
  %tid.i445 = load i32, ptr %tidp.i444, align 4
  %463 = add i32 %tid.i445, -1
  %464 = icmp ult i32 %463, 63
  br i1 %464, label %lookup_desc.i447, label %skip_dtor.i446

lookup_desc.i447:                                 ; preds = %do_free.i443
  %idx.i448 = zext nneg i32 %tid.i445 to i64
  %slot.i449 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i448
  %desc.i450 = load ptr, ptr %slot.i449, align 8
  %465 = icmp eq ptr %desc.i450, null
  br i1 %465, label %skip_dtor.i446, label %read_dtor.i451

read_dtor.i451:                                   ; preds = %lookup_desc.i447
  %dtorp.i452 = getelementptr inbounds nuw i8, ptr %desc.i450, i64 16
  %dtor.i453 = load ptr, ptr %dtorp.i452, align 8
  %466 = icmp eq ptr %dtor.i453, null
  br i1 %466, label %skip_dtor.i446, label %call_dtor.i454

call_dtor.i454:                                   ; preds = %read_dtor.i451
  call void %dtor.i453(ptr nonnull %460)
  br label %skip_dtor.i446

skip_dtor.i446:                                   ; preds = %call_dtor.i454, %read_dtor.i451, %lookup_desc.i447, %do_free.i443
  call void @bucle_pool_free(ptr %hdr.i440)
  br label %bucle_arc_release.exit455

bucle_arc_release.exit455:                        ; preds = %bucle_arc_release.exit438, %do_release.i439, %skip_dtor.i446
  %467 = load ptr, ptr @__bucle.src.1.d, align 8
  %468 = icmp eq ptr %467, null
  br i1 %468, label %bucle_arc_release.exit472, label %do_release.i456

do_release.i456:                                  ; preds = %bucle_arc_release.exit455
  %hdr.i457 = getelementptr i8, ptr %467, i64 -16
  %rc.i458 = load i64, ptr %hdr.i457, align 4
  %rc1.i459 = add i64 %rc.i458, -1
  store i64 %rc1.i459, ptr %hdr.i457, align 4
  %469 = icmp eq i64 %rc1.i459, 0
  br i1 %469, label %do_free.i460, label %bucle_arc_release.exit472

do_free.i460:                                     ; preds = %do_release.i456
  %tidp.i461 = getelementptr i8, ptr %467, i64 -8
  %tid.i462 = load i32, ptr %tidp.i461, align 4
  %470 = add i32 %tid.i462, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i464, label %skip_dtor.i463

lookup_desc.i464:                                 ; preds = %do_free.i460
  %idx.i465 = zext nneg i32 %tid.i462 to i64
  %slot.i466 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i465
  %desc.i467 = load ptr, ptr %slot.i466, align 8
  %472 = icmp eq ptr %desc.i467, null
  br i1 %472, label %skip_dtor.i463, label %read_dtor.i468

read_dtor.i468:                                   ; preds = %lookup_desc.i464
  %dtorp.i469 = getelementptr inbounds nuw i8, ptr %desc.i467, i64 16
  %dtor.i470 = load ptr, ptr %dtorp.i469, align 8
  %473 = icmp eq ptr %dtor.i470, null
  br i1 %473, label %skip_dtor.i463, label %call_dtor.i471

call_dtor.i471:                                   ; preds = %read_dtor.i468
  call void %dtor.i470(ptr nonnull %467)
  br label %skip_dtor.i463

skip_dtor.i463:                                   ; preds = %call_dtor.i471, %read_dtor.i468, %lookup_desc.i464, %do_free.i460
  call void @bucle_pool_free(ptr %hdr.i457)
  br label %bucle_arc_release.exit472

bucle_arc_release.exit472:                        ; preds = %bucle_arc_release.exit455, %do_release.i456, %skip_dtor.i463
  %474 = load ptr, ptr @__bucle.src.4.line, align 8
  %475 = icmp eq ptr %474, null
  br i1 %475, label %bucle_arc_release.exit489, label %do_release.i473

do_release.i473:                                  ; preds = %bucle_arc_release.exit472
  %hdr.i474 = getelementptr i8, ptr %474, i64 -16
  %rc.i475 = load i64, ptr %hdr.i474, align 4
  %rc1.i476 = add i64 %rc.i475, -1
  store i64 %rc1.i476, ptr %hdr.i474, align 4
  %476 = icmp eq i64 %rc1.i476, 0
  br i1 %476, label %do_free.i477, label %bucle_arc_release.exit489

do_free.i477:                                     ; preds = %do_release.i473
  %tidp.i478 = getelementptr i8, ptr %474, i64 -8
  %tid.i479 = load i32, ptr %tidp.i478, align 4
  %477 = add i32 %tid.i479, -1
  %478 = icmp ult i32 %477, 63
  br i1 %478, label %lookup_desc.i481, label %skip_dtor.i480

lookup_desc.i481:                                 ; preds = %do_free.i477
  %idx.i482 = zext nneg i32 %tid.i479 to i64
  %slot.i483 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i482
  %desc.i484 = load ptr, ptr %slot.i483, align 8
  %479 = icmp eq ptr %desc.i484, null
  br i1 %479, label %skip_dtor.i480, label %read_dtor.i485

read_dtor.i485:                                   ; preds = %lookup_desc.i481
  %dtorp.i486 = getelementptr inbounds nuw i8, ptr %desc.i484, i64 16
  %dtor.i487 = load ptr, ptr %dtorp.i486, align 8
  %480 = icmp eq ptr %dtor.i487, null
  br i1 %480, label %skip_dtor.i480, label %call_dtor.i488

call_dtor.i488:                                   ; preds = %read_dtor.i485
  call void %dtor.i487(ptr nonnull %474)
  br label %skip_dtor.i480

skip_dtor.i480:                                   ; preds = %call_dtor.i488, %read_dtor.i485, %lookup_desc.i481, %do_free.i477
  call void @bucle_pool_free(ptr %hdr.i474)
  br label %bucle_arc_release.exit489

bucle_arc_release.exit489:                        ; preds = %bucle_arc_release.exit472, %do_release.i473, %skip_dtor.i480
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #28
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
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
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #28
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
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #29
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #30
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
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
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #7 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !24
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !24
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !18
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !18
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_copy(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 1)
  %5 = add nsw i64 %4, -1
  %6 = icmp eq ptr %0, null
  br i1 %6, label %9, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !24
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi i64 [ %8, %7 ], [ 0, %3 ]
  %11 = sub i64 %10, %5
  %12 = tail call i64 @llvm.smin.i64(i64 %2, i64 %11)
  %13 = tail call i64 @llvm.smax.i64(i64 %12, i64 0)
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %6, label %20, label %17

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %9, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %22, i64 %13, i1 false)
  %23 = load ptr, ptr %15, align 8, !tbaa !18
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #8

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %7) #28
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #10 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = load i32, ptr %0, align 4, !tbaa !9
  %3 = zext i32 %2 to i64
  ret i64 %3
}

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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.3) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.4) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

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

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #11 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #28
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #29
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #28
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !23
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !18
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !23
  store i64 %5, ptr %17, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @bucle_string_arc_append(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %10, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %3
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %5 = load i64, ptr %hdr.i, align 4
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %bucle_string_arc_capacity.exit, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_refcount.exit
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  %9 = load i64, ptr %0, align 8, !tbaa !24
  br label %10

10:                                               ; preds = %3, %bucle_string_arc_length.exit
  %11 = phi ptr [ %8, %bucle_string_arc_length.exit ], [ @.str.1.18, %3 ]
  %12 = phi i64 [ %9, %bucle_string_arc_length.exit ], [ 0, %3 ]
  %13 = add i64 %12, %2
  %14 = add i64 %13, 1
  %15 = icmp slt i64 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %14) #28
  unreachable

17:                                               ; preds = %10
  %18 = tail call i64 @llvm.umax.i64(i64 %14, i64 1)
  %19 = tail call ptr @bucle_pool_malloc(i64 noundef %18) #29
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #28
  unreachable

22:                                               ; preds = %17
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr readonly align 1 %11, i64 %12, i1 false)
  %23 = getelementptr inbounds i8, ptr %19, i64 %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %1, i64 %2, i1 false)
  %24 = getelementptr inbounds i8, ptr %19, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !23
  %25 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %13, i1 false)
  %28 = load ptr, ptr %26, align 8, !tbaa !18
  %29 = getelementptr inbounds i8, ptr %28, i64 %13
  store i8 0, ptr %29, align 1, !tbaa !23
  store i64 %13, ptr %25, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %19)
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %22
  %hdr.i7 = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i7, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i7, align 4
  %30 = icmp eq i64 %rc1.i, 0
  br i1 %30, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %31 = add i32 %tid.i, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %33 = icmp eq ptr %desc.i, null
  br i1 %33, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %34 = icmp eq ptr %dtor.i, null
  br i1 %34, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #28
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i7)
  br label %bucle_arc_release.exit

bucle_string_arc_capacity.exit:                   ; preds = %bucle_arc_refcount.exit
  %35 = load i64, ptr %0, align 8, !tbaa !24
  %36 = add i64 %35, %2
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !25
  %39 = icmp sgt i64 %36, %38
  br i1 %39, label %bucle_string_arc_data.exit9, label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit9:                      ; preds = %bucle_string_arc_capacity.exit
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !18
  %42 = ptrtoint ptr %1 to i64
  %43 = ptrtoint ptr %41 to i64
  %44 = sub i64 %42, %43
  %45 = icmp ugt i64 %44, %38
  %46 = icmp sgt i64 %38, 4611686018427387903
  %47 = shl i64 %38, 1
  %48 = tail call i64 @llvm.smax.i64(i64 %47, i64 %36)
  %49 = select i1 %46, i64 %36, i64 %48
  tail call void @bucle_string_arc_reserve(ptr noundef nonnull %0, i64 noundef %49) #28
  br i1 %45, label %bucle_string_arc_data.exit11, label %bucle_string_arc_data.exit10

bucle_string_arc_data.exit10:                     ; preds = %bucle_string_arc_data.exit9
  %50 = load ptr, ptr %40, align 8, !tbaa !18
  %51 = getelementptr inbounds i8, ptr %50, i64 %44
  br label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit11:                     ; preds = %bucle_string_arc_data.exit9, %bucle_string_arc_data.exit10, %bucle_string_arc_capacity.exit
  %52 = phi ptr [ %1, %bucle_string_arc_capacity.exit ], [ %51, %bucle_string_arc_data.exit10 ], [ %1, %bucle_string_arc_data.exit9 ]
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !18
  %55 = getelementptr inbounds i8, ptr %54, i64 %35
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %55, ptr align 1 %52, i64 %2, i1 false)
  %56 = getelementptr inbounds i8, ptr %54, i64 %36
  store i8 0, ptr %56, align 1, !tbaa !23
  store i64 %36, ptr %0, align 8, !tbaa !26
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %22, %bucle_string_arc_data.exit11
  %57 = phi ptr [ %0, %bucle_string_arc_data.exit11 ], [ %25, %22 ], [ %25, %do_release.i ], [ %25, %skip_dtor.i ]
  ret ptr %57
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
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull %2) #28
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.34) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.58)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.2.47) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.3.37) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.59)
  tail call void @exit(i32 noundef 1) #31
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
  %10 = load ptr, ptr %9, align 8, !tbaa !27
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !29
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !32
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !33
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !27
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !34
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !35
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !35
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !36
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !27
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !34
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !27
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !35
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !27
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !32
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !37
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !36
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !29
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !33
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !38
  store ptr %58, ptr %9, align 8, !tbaa !27
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !37
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !29
  store ptr %27, ptr %9, align 8, !tbaa !27
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !33
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !39
  store ptr %75, ptr %74, align 8, !tbaa !29
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !33
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !38
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !38
  store ptr %82, ptr %83, align 8, !tbaa !41
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #29
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !41
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !43
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #21

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !43
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !44

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.45) #32
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !41
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !29
  store ptr %15, ptr %9, align 8, !tbaa !39
  store ptr %9, ptr %14, align 8, !tbaa !29
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !38
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !38
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !36
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !27
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !29
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !33
  store i32 0, ptr %16, align 8, !tbaa !38
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !37
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !34
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !35
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !35
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !27
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !34
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !37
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !27
  store ptr %53, ptr %10, align 8, !tbaa !35
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !27
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !27
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !34
  store ptr %58, ptr %10, align 8, !tbaa !35
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !34
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !27
  store i32 1, ptr %31, align 8, !tbaa !37
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.2.47) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.60)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !43
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #25

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !43
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !44

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.46) #32
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !41
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #30
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !36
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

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
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { allocsize(0) }
attributes #30 = { allocsize(1) }
attributes #31 = { cold noreturn nounwind }
attributes #32 = { cold noreturn }
attributes #33 = { allocsize(0,1) }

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
!26 = !{!20, !20, i64 0}
!27 = !{!28, !28, i64 0}
!28 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!29 = !{!30, !31, i64 16}
!30 = !{!"PoolPage", !28, i64 0, !28, i64 8, !31, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!31 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!32 = !{!30, !21, i64 32}
!33 = !{!30, !21, i64 24}
!34 = !{!30, !28, i64 8}
!35 = !{!30, !28, i64 0}
!36 = !{!30, !10, i64 44}
!37 = !{!30, !10, i64 48}
!38 = !{!30, !10, i64 40}
!39 = !{!40, !31, i64 0}
!40 = !{!"PoolFree", !31, i64 0}
!41 = !{!42, !28, i64 0}
!42 = !{!"PoolHeader", !28, i64 0, !20, i64 8}
!43 = !{!42, !20, i64 8}
!44 = !{!"branch_weights", !"expected", i32 2000, i32 1}
