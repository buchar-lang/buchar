; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.g = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.n = local_unnamed_addr global i64 0
@.str.lit.7 = private unnamed_addr constant [4 x i8] c"hel\00", align 1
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
  store ptr @__bucle.src.8.greeting, ptr @__bucle.src.1.g, align 8
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body1

for.body1:                                        ; preds = %pascal_strings_init.exit, %bucle_arc_release.exit317
  %6 = tail call ptr @__bucle.src.8.greeting()
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %7 = add i64 %rc.i, 1
  store i64 %7, ptr %hdr.i, align 4
  %8 = load ptr, ptr @__bucle.src.1.t, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %for.body1
  %hdr.i1 = getelementptr i8, ptr %8, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.body1, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.t, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %15 = icmp eq i64 %rc1.i6, 0
  br i1 %15, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %6, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %16 = add i32 %tid.i9, -1
  %17 = icmp ult i32 %16, 63
  br i1 %17, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %18 = icmp eq ptr %desc.i14, null
  br i1 %18, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %19 = icmp eq ptr %dtor.i17, null
  br i1 %19, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %6)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %20 = load ptr, ptr @__bucle.src.1.t, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %write_cstr.exit, label %22

22:                                               ; preds = %bucle_arc_release.exit19
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit19, %22
  %25 = phi ptr [ %24, %22 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit19 ]
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %25) #24
  %putchar.i = tail call i32 @putchar(i32 10)
  %27 = tail call ptr @__bucle.src.8.greeting()
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !16
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %29) #24
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %hdr.i22 = getelementptr i8, ptr %27, i64 -16
  %rc.i23 = load i64, ptr %hdr.i22, align 8
  %rc1.i24 = add i64 %rc.i23, -1
  store i64 %rc1.i24, ptr %hdr.i22, align 8
  %31 = icmp eq i64 %rc1.i24, 0
  br i1 %31, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %write_cstr.exit
  %tidp.i26 = getelementptr i8, ptr %27, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %32 = add i32 %tid.i27, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %34 = icmp eq ptr %desc.i32, null
  br i1 %34, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %35 = icmp eq ptr %dtor.i35, null
  br i1 %35, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  tail call void %dtor.i35(ptr nonnull %27)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  tail call void @bucle_pool_free(ptr %hdr.i22)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %write_cstr.exit, %skip_dtor.i28
  %36 = tail call ptr @__bucle.src.8.greeting()
  %37 = load i64, ptr %36, align 8, !tbaa !21
  store i64 %37, ptr @__bucle.src.1.n, align 8
  %hdr.i39 = getelementptr i8, ptr %36, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 8
  %rc1.i41 = add i64 %rc.i40, -1
  store i64 %rc1.i41, ptr %hdr.i39, align 8
  %38 = icmp eq i64 %rc1.i41, 0
  br i1 %38, label %do_free.i42, label %bucle_arc_release.exit54

do_free.i42:                                      ; preds = %bucle_arc_release.exit37
  %tidp.i43 = getelementptr i8, ptr %36, i64 -8
  %tid.i44 = load i32, ptr %tidp.i43, align 4
  %39 = add i32 %tid.i44, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i46, label %skip_dtor.i45

lookup_desc.i46:                                  ; preds = %do_free.i42
  %idx.i47 = zext nneg i32 %tid.i44 to i64
  %slot.i48 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i47
  %desc.i49 = load ptr, ptr %slot.i48, align 8
  %41 = icmp eq ptr %desc.i49, null
  br i1 %41, label %skip_dtor.i45, label %read_dtor.i50

read_dtor.i50:                                    ; preds = %lookup_desc.i46
  %dtorp.i51 = getelementptr inbounds nuw i8, ptr %desc.i49, i64 16
  %dtor.i52 = load ptr, ptr %dtorp.i51, align 8
  %42 = icmp eq ptr %dtor.i52, null
  br i1 %42, label %skip_dtor.i45, label %call_dtor.i53

call_dtor.i53:                                    ; preds = %read_dtor.i50
  tail call void %dtor.i52(ptr nonnull %36)
  br label %skip_dtor.i45

skip_dtor.i45:                                    ; preds = %call_dtor.i53, %read_dtor.i50, %lookup_desc.i46, %do_free.i42
  tail call void @bucle_pool_free(ptr %hdr.i39)
  br label %bucle_arc_release.exit54

bucle_arc_release.exit54:                         ; preds = %bucle_arc_release.exit37, %skip_dtor.i45
  %43 = tail call ptr @__bucle.src.8.greeting()
  %44 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !16
  store i8 33, ptr %46, align 1
  %47 = load ptr, ptr %45, align 8, !tbaa !16
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 1
  store i8 0, ptr %48, align 1, !tbaa !22
  store i64 1, ptr %44, align 8, !tbaa !21
  %49 = load i64, ptr %43, align 8, !tbaa !21
  %50 = add i64 %49, 1
  %51 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %50)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !16
  %54 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %53, ptr align 1 %55, i64 %49, i1 false)
  %56 = load ptr, ptr %52, align 8, !tbaa !16
  %57 = load ptr, ptr %45, align 8, !tbaa !16
  %58 = getelementptr inbounds i8, ptr %56, i64 %49
  %59 = load i8, ptr %57, align 1
  store i8 %59, ptr %58, align 1
  %60 = load ptr, ptr %52, align 8, !tbaa !16
  %61 = getelementptr inbounds i8, ptr %60, i64 %50
  store i8 0, ptr %61, align 1, !tbaa !22
  store i64 %50, ptr %51, align 8, !tbaa !21
  %62 = load ptr, ptr %52, align 8, !tbaa !16
  %63 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %62) #24
  %64 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !16
  store i8 32, ptr %66, align 1
  %67 = load ptr, ptr %65, align 8, !tbaa !16
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 1
  store i8 0, ptr %68, align 1, !tbaa !22
  store i64 1, ptr %64, align 8, !tbaa !21
  %69 = load ptr, ptr %65, align 8, !tbaa !16
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %69) #24
  %71 = load i64, ptr @__bucle.src.1.n, align 8
  %72 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %71)
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i57 = getelementptr i8, ptr %64, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 8
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 8
  %73 = icmp eq i64 %rc1.i59, 0
  br i1 %73, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %bucle_arc_release.exit54
  %tidp.i61 = getelementptr i8, ptr %64, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %74 = add i32 %tid.i62, -1
  %75 = icmp ult i32 %74, 63
  br i1 %75, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %76 = icmp eq ptr %desc.i67, null
  br i1 %76, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %77 = icmp eq ptr %dtor.i70, null
  br i1 %77, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %64)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit54, %skip_dtor.i63
  %hdr.i74 = getelementptr i8, ptr %51, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i74, align 4
  %78 = icmp eq i64 %rc1.i76, 0
  br i1 %78, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %51, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %79 = add i32 %tid.i79, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %81 = icmp eq ptr %desc.i84, null
  br i1 %81, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %82 = icmp eq ptr %dtor.i87, null
  br i1 %82, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %51)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i74)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %44, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %83 = icmp eq i64 %rc1.i93, 0
  br i1 %83, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %44, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %84 = add i32 %tid.i96, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %86 = icmp eq ptr %desc.i101, null
  br i1 %86, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %87 = icmp eq ptr %dtor.i104, null
  br i1 %87, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %44)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %43, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %88 = icmp eq i64 %rc1.i110, 0
  br i1 %88, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %43, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %89 = add i32 %tid.i113, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %91 = icmp eq ptr %desc.i118, null
  br i1 %91, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %92 = icmp eq ptr %dtor.i121, null
  br i1 %92, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %43)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit106, %skip_dtor.i114
  %93 = tail call ptr @__bucle.src.8.greeting()
  %94 = tail call ptr @__bucle.src.8.greeting()
  %95 = load i64, ptr %93, align 8, !tbaa !21
  %96 = load i64, ptr %94, align 8, !tbaa !21
  %97 = add i64 %96, %95
  %98 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %97)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !16
  %101 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %102 = load ptr, ptr %101, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %100, ptr align 1 %102, i64 %95, i1 false)
  %103 = load ptr, ptr %99, align 8, !tbaa !16
  %104 = getelementptr inbounds nuw i8, ptr %94, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !16
  %106 = getelementptr inbounds i8, ptr %103, i64 %95
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %106, ptr align 1 %105, i64 %96, i1 false)
  %107 = load ptr, ptr %99, align 8, !tbaa !16
  %108 = getelementptr inbounds i8, ptr %107, i64 %97
  store i8 0, ptr %108, align 1, !tbaa !22
  store i64 %97, ptr %98, align 8, !tbaa !21
  %hdr.i.i = getelementptr i8, ptr %98, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %109 = icmp eq i64 %rc.i.i, 0
  br i1 %109, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %bucle_arc_release.exit123
  %tidp.i.i = getelementptr i8, ptr %98, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %110 = add i32 %tid.i.i, -1
  %111 = icmp ult i32 %110, 63
  br i1 %111, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i124 = zext nneg i32 %tid.i.i to i64
  %slot.i.i125 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i124
  %desc.i.i = load ptr, ptr %slot.i.i125, align 8
  %112 = icmp eq ptr %desc.i.i, null
  br i1 %112, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %113 = icmp eq ptr %dtor.i.i, null
  br i1 %113, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %98)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %bucle_arc_release.exit123
  %hdr.i4.i = getelementptr i8, ptr %94, i64 -16
  %rc.i5.i = load i64, ptr %hdr.i4.i, align 4
  %rc1.i6.i = add i64 %rc.i5.i, -1
  store i64 %rc1.i6.i, ptr %hdr.i4.i, align 4
  %114 = icmp eq i64 %rc1.i6.i, 0
  br i1 %114, label %do_free.i7.i, label %bucle_arc_release.exit19.i

do_free.i7.i:                                     ; preds = %bucle_arc_release.exit.i
  %tidp.i8.i = getelementptr i8, ptr %94, i64 -8
  %tid.i9.i = load i32, ptr %tidp.i8.i, align 4
  %115 = add i32 %tid.i9.i, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i11.i, label %skip_dtor.i10.i

lookup_desc.i11.i:                                ; preds = %do_free.i7.i
  %idx.i12.i = zext nneg i32 %tid.i9.i to i64
  %slot.i13.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12.i
  %desc.i14.i = load ptr, ptr %slot.i13.i, align 8
  %117 = icmp eq ptr %desc.i14.i, null
  br i1 %117, label %skip_dtor.i10.i, label %read_dtor.i15.i

read_dtor.i15.i:                                  ; preds = %lookup_desc.i11.i
  %dtorp.i16.i = getelementptr inbounds nuw i8, ptr %desc.i14.i, i64 16
  %dtor.i17.i = load ptr, ptr %dtorp.i16.i, align 8
  %118 = icmp eq ptr %dtor.i17.i, null
  br i1 %118, label %skip_dtor.i10.i, label %call_dtor.i18.i

call_dtor.i18.i:                                  ; preds = %read_dtor.i15.i
  tail call void %dtor.i17.i(ptr nonnull %94)
  br label %skip_dtor.i10.i

skip_dtor.i10.i:                                  ; preds = %call_dtor.i18.i, %read_dtor.i15.i, %lookup_desc.i11.i, %do_free.i7.i
  tail call void @bucle_pool_free(ptr %hdr.i4.i)
  br label %bucle_arc_release.exit19.i

bucle_arc_release.exit19.i:                       ; preds = %skip_dtor.i10.i, %bucle_arc_release.exit.i
  %hdr.i20.i = getelementptr i8, ptr %93, i64 -16
  %rc.i21.i = load i64, ptr %hdr.i20.i, align 4
  %rc1.i22.i = add i64 %rc.i21.i, -1
  store i64 %rc1.i22.i, ptr %hdr.i20.i, align 4
  %119 = icmp eq i64 %rc1.i22.i, 0
  br i1 %119, label %do_free.i23.i, label %__bucle.src.5.twice.exit

do_free.i23.i:                                    ; preds = %bucle_arc_release.exit19.i
  %tidp.i24.i = getelementptr i8, ptr %93, i64 -8
  %tid.i25.i = load i32, ptr %tidp.i24.i, align 4
  %120 = add i32 %tid.i25.i, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i27.i, label %skip_dtor.i26.i

lookup_desc.i27.i:                                ; preds = %do_free.i23.i
  %idx.i28.i = zext nneg i32 %tid.i25.i to i64
  %slot.i29.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28.i
  %desc.i30.i = load ptr, ptr %slot.i29.i, align 8
  %122 = icmp eq ptr %desc.i30.i, null
  br i1 %122, label %skip_dtor.i26.i, label %read_dtor.i31.i

read_dtor.i31.i:                                  ; preds = %lookup_desc.i27.i
  %dtorp.i32.i = getelementptr inbounds nuw i8, ptr %desc.i30.i, i64 16
  %dtor.i33.i = load ptr, ptr %dtorp.i32.i, align 8
  %123 = icmp eq ptr %dtor.i33.i, null
  br i1 %123, label %skip_dtor.i26.i, label %call_dtor.i34.i

call_dtor.i34.i:                                  ; preds = %read_dtor.i31.i
  tail call void %dtor.i33.i(ptr nonnull %93)
  br label %skip_dtor.i26.i

skip_dtor.i26.i:                                  ; preds = %call_dtor.i34.i, %read_dtor.i31.i, %lookup_desc.i27.i, %do_free.i23.i
  tail call void @bucle_pool_free(ptr %hdr.i20.i)
  br label %__bucle.src.5.twice.exit

__bucle.src.5.twice.exit:                         ; preds = %bucle_arc_release.exit19.i, %skip_dtor.i26.i
  %124 = load ptr, ptr %99, align 8, !tbaa !16
  %125 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %124) #24
  %putchar.i126 = tail call i32 @putchar(i32 10)
  %rc.i129 = load i64, ptr %hdr.i.i, align 8
  %rc1.i130 = add i64 %rc.i129, -1
  store i64 %rc1.i130, ptr %hdr.i.i, align 8
  %126 = icmp eq i64 %rc1.i130, 0
  br i1 %126, label %do_free.i131, label %bucle_arc_release.exit143

do_free.i131:                                     ; preds = %__bucle.src.5.twice.exit
  %tidp.i132 = getelementptr i8, ptr %98, i64 -8
  %tid.i133 = load i32, ptr %tidp.i132, align 4
  %127 = add i32 %tid.i133, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i135, label %skip_dtor.i134

lookup_desc.i135:                                 ; preds = %do_free.i131
  %idx.i136 = zext nneg i32 %tid.i133 to i64
  %slot.i137 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i136
  %desc.i138 = load ptr, ptr %slot.i137, align 8
  %129 = icmp eq ptr %desc.i138, null
  br i1 %129, label %skip_dtor.i134, label %read_dtor.i139

read_dtor.i139:                                   ; preds = %lookup_desc.i135
  %dtorp.i140 = getelementptr inbounds nuw i8, ptr %desc.i138, i64 16
  %dtor.i141 = load ptr, ptr %dtorp.i140, align 8
  %130 = icmp eq ptr %dtor.i141, null
  br i1 %130, label %skip_dtor.i134, label %call_dtor.i142

call_dtor.i142:                                   ; preds = %read_dtor.i139
  tail call void %dtor.i141(ptr nonnull %98)
  br label %skip_dtor.i134

skip_dtor.i134:                                   ; preds = %call_dtor.i142, %read_dtor.i139, %lookup_desc.i135, %do_free.i131
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit143

bucle_arc_release.exit143:                        ; preds = %__bucle.src.5.twice.exit, %skip_dtor.i134
  %131 = tail call ptr @__bucle.src.8.greeting()
  %hdr.i.i144 = getelementptr i8, ptr %131, i64 -16
  %rc.i.i145 = load i64, ptr %hdr.i.i144, align 4
  %132 = icmp eq i64 %rc.i.i145, 0
  br i1 %132, label %do_free.i.i147, label %bucle_arc_release.exit.i146

do_free.i.i147:                                   ; preds = %bucle_arc_release.exit143
  %tidp.i.i148 = getelementptr i8, ptr %131, i64 -8
  %tid.i.i149 = load i32, ptr %tidp.i.i148, align 4
  %133 = add i32 %tid.i.i149, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i.i151, label %skip_dtor.i.i150

lookup_desc.i.i151:                               ; preds = %do_free.i.i147
  %idx.i.i152 = zext nneg i32 %tid.i.i149 to i64
  %slot.i.i153 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i152
  %desc.i.i154 = load ptr, ptr %slot.i.i153, align 8
  %135 = icmp eq ptr %desc.i.i154, null
  br i1 %135, label %skip_dtor.i.i150, label %read_dtor.i.i155

read_dtor.i.i155:                                 ; preds = %lookup_desc.i.i151
  %dtorp.i.i156 = getelementptr inbounds nuw i8, ptr %desc.i.i154, i64 16
  %dtor.i.i157 = load ptr, ptr %dtorp.i.i156, align 8
  %136 = icmp eq ptr %dtor.i.i157, null
  br i1 %136, label %skip_dtor.i.i150, label %call_dtor.i.i158

call_dtor.i.i158:                                 ; preds = %read_dtor.i.i155
  tail call void %dtor.i.i157(ptr nonnull %131)
  br label %skip_dtor.i.i150

skip_dtor.i.i150:                                 ; preds = %call_dtor.i.i158, %read_dtor.i.i155, %lookup_desc.i.i151, %do_free.i.i147
  tail call void @bucle_pool_free(ptr %hdr.i.i144)
  br label %bucle_arc_release.exit.i146

bucle_arc_release.exit.i146:                      ; preds = %skip_dtor.i.i150, %bucle_arc_release.exit143
  %137 = getelementptr inbounds nuw i8, ptr %131, i64 16
  %138 = load ptr, ptr %137, align 8, !tbaa !16
  %139 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %138) #24
  %140 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !16
  store i8 32, ptr %142, align 1
  %143 = load ptr, ptr %141, align 8, !tbaa !16
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 1
  store i8 0, ptr %144, align 1, !tbaa !22
  store i64 1, ptr %140, align 8, !tbaa !21
  %145 = load ptr, ptr %141, align 8, !tbaa !16
  %146 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %145) #24
  %147 = tail call ptr @__bucle.src.8.greeting()
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load ptr, ptr %148, align 8, !tbaa !16
  %150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %149) #24
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i5.i = getelementptr i8, ptr %147, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 8
  %rc1.i7.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i7.i, ptr %hdr.i5.i, align 8
  %151 = icmp eq i64 %rc1.i7.i, 0
  br i1 %151, label %do_free.i8.i, label %bucle_arc_release.exit20.i

do_free.i8.i:                                     ; preds = %bucle_arc_release.exit.i146
  %tidp.i9.i = getelementptr i8, ptr %147, i64 -8
  %tid.i10.i = load i32, ptr %tidp.i9.i, align 4
  %152 = add i32 %tid.i10.i, -1
  %153 = icmp ult i32 %152, 63
  br i1 %153, label %lookup_desc.i12.i, label %skip_dtor.i11.i

lookup_desc.i12.i:                                ; preds = %do_free.i8.i
  %idx.i13.i = zext nneg i32 %tid.i10.i to i64
  %slot.i14.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13.i
  %desc.i15.i = load ptr, ptr %slot.i14.i, align 8
  %154 = icmp eq ptr %desc.i15.i, null
  br i1 %154, label %skip_dtor.i11.i, label %read_dtor.i16.i

read_dtor.i16.i:                                  ; preds = %lookup_desc.i12.i
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i15.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %155 = icmp eq ptr %dtor.i18.i, null
  br i1 %155, label %skip_dtor.i11.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %read_dtor.i16.i
  tail call void %dtor.i18.i(ptr nonnull %147)
  br label %skip_dtor.i11.i

skip_dtor.i11.i:                                  ; preds = %call_dtor.i19.i, %read_dtor.i16.i, %lookup_desc.i12.i, %do_free.i8.i
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit20.i

bucle_arc_release.exit20.i:                       ; preds = %skip_dtor.i11.i, %bucle_arc_release.exit.i146
  %hdr.i21.i = getelementptr i8, ptr %140, i64 -16
  %rc.i22.i = load i64, ptr %hdr.i21.i, align 4
  %rc1.i23.i = add i64 %rc.i22.i, -1
  store i64 %rc1.i23.i, ptr %hdr.i21.i, align 4
  %156 = icmp eq i64 %rc1.i23.i, 0
  br i1 %156, label %do_free.i24.i, label %bucle_arc_release.exit36.i

do_free.i24.i:                                    ; preds = %bucle_arc_release.exit20.i
  %tidp.i25.i = getelementptr i8, ptr %140, i64 -8
  %tid.i26.i = load i32, ptr %tidp.i25.i, align 4
  %157 = add i32 %tid.i26.i, -1
  %158 = icmp ult i32 %157, 63
  br i1 %158, label %lookup_desc.i28.i, label %skip_dtor.i27.i

lookup_desc.i28.i:                                ; preds = %do_free.i24.i
  %idx.i29.i = zext nneg i32 %tid.i26.i to i64
  %slot.i30.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29.i
  %desc.i31.i = load ptr, ptr %slot.i30.i, align 8
  %159 = icmp eq ptr %desc.i31.i, null
  br i1 %159, label %skip_dtor.i27.i, label %read_dtor.i32.i

read_dtor.i32.i:                                  ; preds = %lookup_desc.i28.i
  %dtorp.i33.i = getelementptr inbounds nuw i8, ptr %desc.i31.i, i64 16
  %dtor.i34.i = load ptr, ptr %dtorp.i33.i, align 8
  %160 = icmp eq ptr %dtor.i34.i, null
  br i1 %160, label %skip_dtor.i27.i, label %call_dtor.i35.i

call_dtor.i35.i:                                  ; preds = %read_dtor.i32.i
  tail call void %dtor.i34.i(ptr nonnull %140)
  br label %skip_dtor.i27.i

skip_dtor.i27.i:                                  ; preds = %call_dtor.i35.i, %read_dtor.i32.i, %lookup_desc.i28.i, %do_free.i24.i
  tail call void @bucle_pool_free(ptr %hdr.i21.i)
  br label %bucle_arc_release.exit36.i

bucle_arc_release.exit36.i:                       ; preds = %skip_dtor.i27.i, %bucle_arc_release.exit20.i
  %rc.i38.i = load i64, ptr %hdr.i.i144, align 4
  %rc1.i39.i = add i64 %rc.i38.i, -1
  store i64 %rc1.i39.i, ptr %hdr.i.i144, align 4
  %161 = icmp eq i64 %rc1.i39.i, 0
  br i1 %161, label %do_free.i40.i, label %__bucle.src.5.local.exit

do_free.i40.i:                                    ; preds = %bucle_arc_release.exit36.i
  %tidp.i41.i = getelementptr i8, ptr %131, i64 -8
  %tid.i42.i = load i32, ptr %tidp.i41.i, align 4
  %162 = add i32 %tid.i42.i, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i44.i, label %skip_dtor.i43.i

lookup_desc.i44.i:                                ; preds = %do_free.i40.i
  %idx.i45.i = zext nneg i32 %tid.i42.i to i64
  %slot.i46.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45.i
  %desc.i47.i = load ptr, ptr %slot.i46.i, align 8
  %164 = icmp eq ptr %desc.i47.i, null
  br i1 %164, label %skip_dtor.i43.i, label %read_dtor.i48.i

read_dtor.i48.i:                                  ; preds = %lookup_desc.i44.i
  %dtorp.i49.i = getelementptr inbounds nuw i8, ptr %desc.i47.i, i64 16
  %dtor.i50.i = load ptr, ptr %dtorp.i49.i, align 8
  %165 = icmp eq ptr %dtor.i50.i, null
  br i1 %165, label %skip_dtor.i43.i, label %call_dtor.i51.i

call_dtor.i51.i:                                  ; preds = %read_dtor.i48.i
  tail call void %dtor.i50.i(ptr nonnull %131)
  br label %skip_dtor.i43.i

skip_dtor.i43.i:                                  ; preds = %call_dtor.i51.i, %read_dtor.i48.i, %lookup_desc.i44.i, %do_free.i40.i
  tail call void @bucle_pool_free(ptr %hdr.i.i144)
  br label %__bucle.src.5.local.exit

__bucle.src.5.local.exit:                         ; preds = %bucle_arc_release.exit36.i, %skip_dtor.i43.i
  %166 = load ptr, ptr @__bucle.src.1.g, align 8
  %167 = tail call ptr %166()
  %168 = icmp eq ptr %167, null
  br i1 %168, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %__bucle.src.5.local.exit
  %hdr.i159 = getelementptr i8, ptr %167, i64 -16
  %rc.i160 = load i64, ptr %hdr.i159, align 4
  %169 = add i64 %rc.i160, 1
  store i64 %169, ptr %hdr.i159, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %__bucle.src.5.local.exit, %do_retain.i
  %170 = load ptr, ptr @__bucle.src.1.t, align 8
  %171 = icmp eq ptr %170, null
  br i1 %171, label %bucle_arc_release.exit177, label %do_release.i161

do_release.i161:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i162 = getelementptr i8, ptr %170, i64 -16
  %rc.i163 = load i64, ptr %hdr.i162, align 4
  %rc1.i164 = add i64 %rc.i163, -1
  store i64 %rc1.i164, ptr %hdr.i162, align 4
  %172 = icmp eq i64 %rc1.i164, 0
  br i1 %172, label %do_free.i165, label %bucle_arc_release.exit177

do_free.i165:                                     ; preds = %do_release.i161
  %tidp.i166 = getelementptr i8, ptr %170, i64 -8
  %tid.i167 = load i32, ptr %tidp.i166, align 4
  %173 = add i32 %tid.i167, -1
  %174 = icmp ult i32 %173, 63
  br i1 %174, label %lookup_desc.i169, label %skip_dtor.i168

lookup_desc.i169:                                 ; preds = %do_free.i165
  %idx.i170 = zext nneg i32 %tid.i167 to i64
  %slot.i171 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i170
  %desc.i172 = load ptr, ptr %slot.i171, align 8
  %175 = icmp eq ptr %desc.i172, null
  br i1 %175, label %skip_dtor.i168, label %read_dtor.i173

read_dtor.i173:                                   ; preds = %lookup_desc.i169
  %dtorp.i174 = getelementptr inbounds nuw i8, ptr %desc.i172, i64 16
  %dtor.i175 = load ptr, ptr %dtorp.i174, align 8
  %176 = icmp eq ptr %dtor.i175, null
  br i1 %176, label %skip_dtor.i168, label %call_dtor.i176

call_dtor.i176:                                   ; preds = %read_dtor.i173
  tail call void %dtor.i175(ptr nonnull %170)
  br label %skip_dtor.i168

skip_dtor.i168:                                   ; preds = %call_dtor.i176, %read_dtor.i173, %lookup_desc.i169, %do_free.i165
  tail call void @bucle_pool_free(ptr %hdr.i162)
  br label %bucle_arc_release.exit177

bucle_arc_release.exit177:                        ; preds = %bucle_arc_retain.exit, %do_release.i161, %skip_dtor.i168
  store ptr %167, ptr @__bucle.src.1.t, align 8
  br i1 %168, label %write_cstr.exit195, label %do_release.i178

do_release.i178:                                  ; preds = %bucle_arc_release.exit177
  %hdr.i179 = getelementptr i8, ptr %167, i64 -16
  %rc.i180 = load i64, ptr %hdr.i179, align 4
  %rc1.i181 = add i64 %rc.i180, -1
  store i64 %rc1.i181, ptr %hdr.i179, align 4
  %177 = icmp eq i64 %rc1.i181, 0
  br i1 %177, label %do_free.i182, label %bucle_arc_release.exit194

do_free.i182:                                     ; preds = %do_release.i178
  %tidp.i183 = getelementptr i8, ptr %167, i64 -8
  %tid.i184 = load i32, ptr %tidp.i183, align 4
  %178 = add i32 %tid.i184, -1
  %179 = icmp ult i32 %178, 63
  br i1 %179, label %lookup_desc.i186, label %skip_dtor.i185

lookup_desc.i186:                                 ; preds = %do_free.i182
  %idx.i187 = zext nneg i32 %tid.i184 to i64
  %slot.i188 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i187
  %desc.i189 = load ptr, ptr %slot.i188, align 8
  %180 = icmp eq ptr %desc.i189, null
  br i1 %180, label %skip_dtor.i185, label %read_dtor.i190

read_dtor.i190:                                   ; preds = %lookup_desc.i186
  %dtorp.i191 = getelementptr inbounds nuw i8, ptr %desc.i189, i64 16
  %dtor.i192 = load ptr, ptr %dtorp.i191, align 8
  %181 = icmp eq ptr %dtor.i192, null
  br i1 %181, label %skip_dtor.i185, label %call_dtor.i193

call_dtor.i193:                                   ; preds = %read_dtor.i190
  tail call void %dtor.i192(ptr nonnull %167)
  br label %skip_dtor.i185

skip_dtor.i185:                                   ; preds = %call_dtor.i193, %read_dtor.i190, %lookup_desc.i186, %do_free.i182
  tail call void @bucle_pool_free(ptr %hdr.i179)
  br label %bucle_arc_release.exit194

bucle_arc_release.exit194:                        ; preds = %do_release.i178, %skip_dtor.i185
  %.pr = load ptr, ptr @__bucle.src.1.t, align 8
  %182 = icmp eq ptr %.pr, null
  br i1 %182, label %write_cstr.exit195, label %183

183:                                              ; preds = %bucle_arc_release.exit194
  %184 = getelementptr inbounds nuw i8, ptr %.pr, i64 16
  %185 = load ptr, ptr %184, align 8, !tbaa !16
  br label %write_cstr.exit195

write_cstr.exit195:                               ; preds = %bucle_arc_release.exit177, %bucle_arc_release.exit194, %183
  %186 = phi ptr [ %185, %183 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit194 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit177 ]
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %186) #24
  %188 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 16
  %190 = load ptr, ptr %189, align 8, !tbaa !16
  store i8 32, ptr %190, align 1
  %191 = load ptr, ptr %189, align 8, !tbaa !16
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 1
  store i8 0, ptr %192, align 1, !tbaa !22
  store i64 1, ptr %188, align 8, !tbaa !21
  %193 = load ptr, ptr %189, align 8, !tbaa !16
  %194 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %193) #24
  %195 = load ptr, ptr @__bucle.src.1.g, align 8
  %196 = tail call ptr %195()
  %197 = icmp eq ptr %196, null
  br i1 %197, label %bucle_arc_release.exit214.critedge, label %write_cstr.exit196

write_cstr.exit196:                               ; preds = %write_cstr.exit195
  %198 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !16
  %200 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %199) #24
  %putchar.i197 = tail call i32 @putchar(i32 10)
  %hdr.i199 = getelementptr i8, ptr %196, i64 -16
  %rc.i200 = load i64, ptr %hdr.i199, align 8
  %rc1.i201 = add i64 %rc.i200, -1
  store i64 %rc1.i201, ptr %hdr.i199, align 8
  %201 = icmp eq i64 %rc1.i201, 0
  br i1 %201, label %do_free.i202, label %bucle_arc_release.exit214

do_free.i202:                                     ; preds = %write_cstr.exit196
  %tidp.i203 = getelementptr i8, ptr %196, i64 -8
  %tid.i204 = load i32, ptr %tidp.i203, align 4
  %202 = add i32 %tid.i204, -1
  %203 = icmp ult i32 %202, 63
  br i1 %203, label %lookup_desc.i206, label %skip_dtor.i205

lookup_desc.i206:                                 ; preds = %do_free.i202
  %idx.i207 = zext nneg i32 %tid.i204 to i64
  %slot.i208 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i207
  %desc.i209 = load ptr, ptr %slot.i208, align 8
  %204 = icmp eq ptr %desc.i209, null
  br i1 %204, label %skip_dtor.i205, label %read_dtor.i210

read_dtor.i210:                                   ; preds = %lookup_desc.i206
  %dtorp.i211 = getelementptr inbounds nuw i8, ptr %desc.i209, i64 16
  %dtor.i212 = load ptr, ptr %dtorp.i211, align 8
  %205 = icmp eq ptr %dtor.i212, null
  br i1 %205, label %skip_dtor.i205, label %call_dtor.i213

call_dtor.i213:                                   ; preds = %read_dtor.i210
  tail call void %dtor.i212(ptr nonnull %196)
  br label %skip_dtor.i205

skip_dtor.i205:                                   ; preds = %call_dtor.i213, %read_dtor.i210, %lookup_desc.i206, %do_free.i202
  tail call void @bucle_pool_free(ptr %hdr.i199)
  br label %bucle_arc_release.exit214

bucle_arc_release.exit214.critedge:               ; preds = %write_cstr.exit195
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @kPascalEmptyStringData) #24
  %putchar.i197.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit214

bucle_arc_release.exit214:                        ; preds = %bucle_arc_release.exit214.critedge, %write_cstr.exit196, %skip_dtor.i205
  %hdr.i216 = getelementptr i8, ptr %188, i64 -16
  %rc.i217 = load i64, ptr %hdr.i216, align 4
  %rc1.i218 = add i64 %rc.i217, -1
  store i64 %rc1.i218, ptr %hdr.i216, align 4
  %207 = icmp eq i64 %rc1.i218, 0
  br i1 %207, label %do_free.i219, label %bucle_arc_release.exit231

do_free.i219:                                     ; preds = %bucle_arc_release.exit214
  %tidp.i220 = getelementptr i8, ptr %188, i64 -8
  %tid.i221 = load i32, ptr %tidp.i220, align 4
  %208 = add i32 %tid.i221, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i223, label %skip_dtor.i222

lookup_desc.i223:                                 ; preds = %do_free.i219
  %idx.i224 = zext nneg i32 %tid.i221 to i64
  %slot.i225 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i224
  %desc.i226 = load ptr, ptr %slot.i225, align 8
  %210 = icmp eq ptr %desc.i226, null
  br i1 %210, label %skip_dtor.i222, label %read_dtor.i227

read_dtor.i227:                                   ; preds = %lookup_desc.i223
  %dtorp.i228 = getelementptr inbounds nuw i8, ptr %desc.i226, i64 16
  %dtor.i229 = load ptr, ptr %dtorp.i228, align 8
  %211 = icmp eq ptr %dtor.i229, null
  br i1 %211, label %skip_dtor.i222, label %call_dtor.i230

call_dtor.i230:                                   ; preds = %read_dtor.i227
  tail call void %dtor.i229(ptr nonnull %188)
  br label %skip_dtor.i222

skip_dtor.i222:                                   ; preds = %call_dtor.i230, %read_dtor.i227, %lookup_desc.i223, %do_free.i219
  tail call void @bucle_pool_free(ptr %hdr.i216)
  br label %bucle_arc_release.exit231

bucle_arc_release.exit231:                        ; preds = %bucle_arc_release.exit214, %skip_dtor.i222
  %212 = load ptr, ptr @__bucle.src.1.g, align 8
  %213 = tail call ptr %212()
  %214 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 16
  %216 = load ptr, ptr %215, align 8, !tbaa !16
  store i8 63, ptr %216, align 1
  %217 = load ptr, ptr %215, align 8, !tbaa !16
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 1
  store i8 0, ptr %218, align 1, !tbaa !22
  store i64 1, ptr %214, align 8, !tbaa !21
  %219 = icmp eq ptr %213, null
  br i1 %219, label %.thread, label %221

.thread:                                          ; preds = %bucle_arc_release.exit231
  %220 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

221:                                              ; preds = %bucle_arc_release.exit231
  %222 = load i64, ptr %213, align 8, !tbaa !21
  %223 = add i64 %222, 1
  %224 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %223)
  %225 = getelementptr inbounds nuw i8, ptr %213, i64 16
  %226 = load ptr, ptr %225, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %221
  %227 = phi ptr [ %224, %221 ], [ %220, %.thread ]
  %228 = phi i64 [ %223, %221 ], [ 1, %.thread ]
  %229 = phi i64 [ %222, %221 ], [ 0, %.thread ]
  %230 = phi ptr [ %226, %221 ], [ @kPascalEmptyStringData, %.thread ]
  %231 = getelementptr inbounds nuw i8, ptr %227, i64 16
  %232 = load ptr, ptr %231, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %232, ptr align 1 %230, i64 %229, i1 false)
  %233 = load ptr, ptr %231, align 8, !tbaa !16
  %234 = load ptr, ptr %215, align 8, !tbaa !16
  %235 = getelementptr inbounds i8, ptr %233, i64 %229
  %236 = load i8, ptr %234, align 1
  store i8 %236, ptr %235, align 1
  %237 = load ptr, ptr %231, align 8, !tbaa !16
  %238 = getelementptr inbounds i8, ptr %237, i64 %228
  store i8 0, ptr %238, align 1, !tbaa !22
  store i64 %228, ptr %227, align 8, !tbaa !21
  %239 = load ptr, ptr %231, align 8, !tbaa !16
  %240 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %239) #24
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !16
  store i8 32, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !16
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 1
  store i8 0, ptr %245, align 1, !tbaa !22
  store i64 1, ptr %241, align 8, !tbaa !21
  %246 = load ptr, ptr %242, align 8, !tbaa !16
  %247 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %246) #24
  %248 = load ptr, ptr @__bucle.src.1.g, align 8
  %249 = tail call ptr %248()
  %250 = icmp eq ptr %249, null
  br i1 %250, label %bucle_arc_release.exit249.critedge, label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %pascal_string_concat.exit
  %251 = load i64, ptr %249, align 8, !tbaa !21
  %252 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %251)
  %putchar.i232 = tail call i32 @putchar(i32 10)
  %hdr.i234 = getelementptr i8, ptr %249, i64 -16
  %rc.i235 = load i64, ptr %hdr.i234, align 8
  %rc1.i236 = add i64 %rc.i235, -1
  store i64 %rc1.i236, ptr %hdr.i234, align 8
  %253 = icmp eq i64 %rc1.i236, 0
  br i1 %253, label %do_free.i237, label %bucle_arc_release.exit249

do_free.i237:                                     ; preds = %pascal_string_length.exit
  %tidp.i238 = getelementptr i8, ptr %249, i64 -8
  %tid.i239 = load i32, ptr %tidp.i238, align 4
  %254 = add i32 %tid.i239, -1
  %255 = icmp ult i32 %254, 63
  br i1 %255, label %lookup_desc.i241, label %skip_dtor.i240

lookup_desc.i241:                                 ; preds = %do_free.i237
  %idx.i242 = zext nneg i32 %tid.i239 to i64
  %slot.i243 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i242
  %desc.i244 = load ptr, ptr %slot.i243, align 8
  %256 = icmp eq ptr %desc.i244, null
  br i1 %256, label %skip_dtor.i240, label %read_dtor.i245

read_dtor.i245:                                   ; preds = %lookup_desc.i241
  %dtorp.i246 = getelementptr inbounds nuw i8, ptr %desc.i244, i64 16
  %dtor.i247 = load ptr, ptr %dtorp.i246, align 8
  %257 = icmp eq ptr %dtor.i247, null
  br i1 %257, label %skip_dtor.i240, label %call_dtor.i248

call_dtor.i248:                                   ; preds = %read_dtor.i245
  tail call void %dtor.i247(ptr nonnull %249)
  br label %skip_dtor.i240

skip_dtor.i240:                                   ; preds = %call_dtor.i248, %read_dtor.i245, %lookup_desc.i241, %do_free.i237
  tail call void @bucle_pool_free(ptr %hdr.i234)
  br label %bucle_arc_release.exit249

bucle_arc_release.exit249.critedge:               ; preds = %pascal_string_concat.exit
  %258 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 0)
  %putchar.i232.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit249

bucle_arc_release.exit249:                        ; preds = %bucle_arc_release.exit249.critedge, %pascal_string_length.exit, %skip_dtor.i240
  %hdr.i251 = getelementptr i8, ptr %241, i64 -16
  %rc.i252 = load i64, ptr %hdr.i251, align 4
  %rc1.i253 = add i64 %rc.i252, -1
  store i64 %rc1.i253, ptr %hdr.i251, align 4
  %259 = icmp eq i64 %rc1.i253, 0
  br i1 %259, label %do_free.i254, label %bucle_arc_release.exit266

do_free.i254:                                     ; preds = %bucle_arc_release.exit249
  %tidp.i255 = getelementptr i8, ptr %241, i64 -8
  %tid.i256 = load i32, ptr %tidp.i255, align 4
  %260 = add i32 %tid.i256, -1
  %261 = icmp ult i32 %260, 63
  br i1 %261, label %lookup_desc.i258, label %skip_dtor.i257

lookup_desc.i258:                                 ; preds = %do_free.i254
  %idx.i259 = zext nneg i32 %tid.i256 to i64
  %slot.i260 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i259
  %desc.i261 = load ptr, ptr %slot.i260, align 8
  %262 = icmp eq ptr %desc.i261, null
  br i1 %262, label %skip_dtor.i257, label %read_dtor.i262

read_dtor.i262:                                   ; preds = %lookup_desc.i258
  %dtorp.i263 = getelementptr inbounds nuw i8, ptr %desc.i261, i64 16
  %dtor.i264 = load ptr, ptr %dtorp.i263, align 8
  %263 = icmp eq ptr %dtor.i264, null
  br i1 %263, label %skip_dtor.i257, label %call_dtor.i265

call_dtor.i265:                                   ; preds = %read_dtor.i262
  tail call void %dtor.i264(ptr nonnull %241)
  br label %skip_dtor.i257

skip_dtor.i257:                                   ; preds = %call_dtor.i265, %read_dtor.i262, %lookup_desc.i258, %do_free.i254
  tail call void @bucle_pool_free(ptr %hdr.i251)
  br label %bucle_arc_release.exit266

bucle_arc_release.exit266:                        ; preds = %bucle_arc_release.exit249, %skip_dtor.i257
  %hdr.i268 = getelementptr i8, ptr %227, i64 -16
  %rc.i269 = load i64, ptr %hdr.i268, align 4
  %rc1.i270 = add i64 %rc.i269, -1
  store i64 %rc1.i270, ptr %hdr.i268, align 4
  %264 = icmp eq i64 %rc1.i270, 0
  br i1 %264, label %do_free.i271, label %bucle_arc_release.exit283

do_free.i271:                                     ; preds = %bucle_arc_release.exit266
  %tidp.i272 = getelementptr i8, ptr %227, i64 -8
  %tid.i273 = load i32, ptr %tidp.i272, align 4
  %265 = add i32 %tid.i273, -1
  %266 = icmp ult i32 %265, 63
  br i1 %266, label %lookup_desc.i275, label %skip_dtor.i274

lookup_desc.i275:                                 ; preds = %do_free.i271
  %idx.i276 = zext nneg i32 %tid.i273 to i64
  %slot.i277 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i276
  %desc.i278 = load ptr, ptr %slot.i277, align 8
  %267 = icmp eq ptr %desc.i278, null
  br i1 %267, label %skip_dtor.i274, label %read_dtor.i279

read_dtor.i279:                                   ; preds = %lookup_desc.i275
  %dtorp.i280 = getelementptr inbounds nuw i8, ptr %desc.i278, i64 16
  %dtor.i281 = load ptr, ptr %dtorp.i280, align 8
  %268 = icmp eq ptr %dtor.i281, null
  br i1 %268, label %skip_dtor.i274, label %call_dtor.i282

call_dtor.i282:                                   ; preds = %read_dtor.i279
  tail call void %dtor.i281(ptr nonnull %227)
  br label %skip_dtor.i274

skip_dtor.i274:                                   ; preds = %call_dtor.i282, %read_dtor.i279, %lookup_desc.i275, %do_free.i271
  tail call void @bucle_pool_free(ptr %hdr.i268)
  br label %bucle_arc_release.exit283

bucle_arc_release.exit283:                        ; preds = %bucle_arc_release.exit266, %skip_dtor.i274
  %hdr.i285 = getelementptr i8, ptr %214, i64 -16
  %rc.i286 = load i64, ptr %hdr.i285, align 4
  %rc1.i287 = add i64 %rc.i286, -1
  store i64 %rc1.i287, ptr %hdr.i285, align 4
  %269 = icmp eq i64 %rc1.i287, 0
  br i1 %269, label %do_free.i288, label %bucle_arc_release.exit300

do_free.i288:                                     ; preds = %bucle_arc_release.exit283
  %tidp.i289 = getelementptr i8, ptr %214, i64 -8
  %tid.i290 = load i32, ptr %tidp.i289, align 4
  %270 = add i32 %tid.i290, -1
  %271 = icmp ult i32 %270, 63
  br i1 %271, label %lookup_desc.i292, label %skip_dtor.i291

lookup_desc.i292:                                 ; preds = %do_free.i288
  %idx.i293 = zext nneg i32 %tid.i290 to i64
  %slot.i294 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i293
  %desc.i295 = load ptr, ptr %slot.i294, align 8
  %272 = icmp eq ptr %desc.i295, null
  br i1 %272, label %skip_dtor.i291, label %read_dtor.i296

read_dtor.i296:                                   ; preds = %lookup_desc.i292
  %dtorp.i297 = getelementptr inbounds nuw i8, ptr %desc.i295, i64 16
  %dtor.i298 = load ptr, ptr %dtorp.i297, align 8
  %273 = icmp eq ptr %dtor.i298, null
  br i1 %273, label %skip_dtor.i291, label %call_dtor.i299

call_dtor.i299:                                   ; preds = %read_dtor.i296
  tail call void %dtor.i298(ptr nonnull %214)
  br label %skip_dtor.i291

skip_dtor.i291:                                   ; preds = %call_dtor.i299, %read_dtor.i296, %lookup_desc.i292, %do_free.i288
  tail call void @bucle_pool_free(ptr %hdr.i285)
  br label %bucle_arc_release.exit300

bucle_arc_release.exit300:                        ; preds = %bucle_arc_release.exit283, %skip_dtor.i291
  br i1 %219, label %bucle_arc_release.exit317, label %do_release.i301

do_release.i301:                                  ; preds = %bucle_arc_release.exit300
  %hdr.i302 = getelementptr i8, ptr %213, i64 -16
  %rc.i303 = load i64, ptr %hdr.i302, align 4
  %rc1.i304 = add i64 %rc.i303, -1
  store i64 %rc1.i304, ptr %hdr.i302, align 4
  %274 = icmp eq i64 %rc1.i304, 0
  br i1 %274, label %do_free.i305, label %bucle_arc_release.exit317

do_free.i305:                                     ; preds = %do_release.i301
  %tidp.i306 = getelementptr i8, ptr %213, i64 -8
  %tid.i307 = load i32, ptr %tidp.i306, align 4
  %275 = add i32 %tid.i307, -1
  %276 = icmp ult i32 %275, 63
  br i1 %276, label %lookup_desc.i309, label %skip_dtor.i308

lookup_desc.i309:                                 ; preds = %do_free.i305
  %idx.i310 = zext nneg i32 %tid.i307 to i64
  %slot.i311 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i310
  %desc.i312 = load ptr, ptr %slot.i311, align 8
  %277 = icmp eq ptr %desc.i312, null
  br i1 %277, label %skip_dtor.i308, label %read_dtor.i313

read_dtor.i313:                                   ; preds = %lookup_desc.i309
  %dtorp.i314 = getelementptr inbounds nuw i8, ptr %desc.i312, i64 16
  %dtor.i315 = load ptr, ptr %dtorp.i314, align 8
  %278 = icmp eq ptr %dtor.i315, null
  br i1 %278, label %skip_dtor.i308, label %call_dtor.i316

call_dtor.i316:                                   ; preds = %read_dtor.i313
  tail call void %dtor.i315(ptr nonnull %213)
  br label %skip_dtor.i308

skip_dtor.i308:                                   ; preds = %call_dtor.i316, %read_dtor.i313, %lookup_desc.i309, %do_free.i305
  tail call void @bucle_pool_free(ptr %hdr.i302)
  br label %bucle_arc_release.exit317

bucle_arc_release.exit317:                        ; preds = %bucle_arc_release.exit300, %do_release.i301, %skip_dtor.i308
  %279 = load i64, ptr @__bucle.src.1.i, align 8
  %280 = add i64 %279, 1
  store i64 %280, ptr @__bucle.src.1.i, align 8
  %281 = icmp slt i64 %280, 4
  br i1 %281, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %bucle_arc_release.exit317
  %282 = load ptr, ptr @__bucle.src.1.t, align 8
  %283 = icmp eq ptr %282, null
  br i1 %283, label %bucle_arc_release.exit334, label %do_release.i318

do_release.i318:                                  ; preds = %for.exit3
  %hdr.i319 = getelementptr i8, ptr %282, i64 -16
  %rc.i320 = load i64, ptr %hdr.i319, align 4
  %rc1.i321 = add i64 %rc.i320, -1
  store i64 %rc1.i321, ptr %hdr.i319, align 4
  %284 = icmp eq i64 %rc1.i321, 0
  br i1 %284, label %do_free.i322, label %bucle_arc_release.exit334

do_free.i322:                                     ; preds = %do_release.i318
  %tidp.i323 = getelementptr i8, ptr %282, i64 -8
  %tid.i324 = load i32, ptr %tidp.i323, align 4
  %285 = add i32 %tid.i324, -1
  %286 = icmp ult i32 %285, 63
  br i1 %286, label %lookup_desc.i326, label %skip_dtor.i325

lookup_desc.i326:                                 ; preds = %do_free.i322
  %idx.i327 = zext nneg i32 %tid.i324 to i64
  %slot.i328 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i327
  %desc.i329 = load ptr, ptr %slot.i328, align 8
  %287 = icmp eq ptr %desc.i329, null
  br i1 %287, label %skip_dtor.i325, label %read_dtor.i330

read_dtor.i330:                                   ; preds = %lookup_desc.i326
  %dtorp.i331 = getelementptr inbounds nuw i8, ptr %desc.i329, i64 16
  %dtor.i332 = load ptr, ptr %dtorp.i331, align 8
  %288 = icmp eq ptr %dtor.i332, null
  br i1 %288, label %skip_dtor.i325, label %call_dtor.i333

call_dtor.i333:                                   ; preds = %read_dtor.i330
  tail call void %dtor.i332(ptr nonnull %282)
  br label %skip_dtor.i325

skip_dtor.i325:                                   ; preds = %call_dtor.i333, %read_dtor.i330, %lookup_desc.i326, %do_free.i322
  tail call void @bucle_pool_free(ptr %hdr.i319)
  br label %bucle_arc_release.exit334

bucle_arc_release.exit334:                        ; preds = %for.exit3, %do_release.i318, %skip_dtor.i325
  ret i32 0
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.8.greeting() #0 {
entry:
  %0 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %2, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.7, i64 3, i1 false)
  %3 = load ptr, ptr %1, align 8, !tbaa !16
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 3
  store i8 0, ptr %4, align 1, !tbaa !22
  store i64 3, ptr %0, align 8, !tbaa !21
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  store i16 28524, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 2
  store i8 0, ptr %9, align 1, !tbaa !22
  store i64 2, ptr %5, align 8, !tbaa !21
  %10 = load i64, ptr %0, align 8, !tbaa !21
  %11 = add i64 %10, 2
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %11)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  %15 = load ptr, ptr %1, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr align 1 %15, i64 %10, i1 false)
  %16 = load ptr, ptr %13, align 8, !tbaa !16
  %17 = load ptr, ptr %6, align 8, !tbaa !16
  %18 = getelementptr inbounds i8, ptr %16, i64 %10
  %19 = load i16, ptr %17, align 1
  store i16 %19, ptr %18, align 1
  %20 = load ptr, ptr %13, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %11
  store i8 0, ptr %21, align 1, !tbaa !22
  store i64 %11, ptr %12, align 8, !tbaa !21
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %22 = icmp eq i64 %rc.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %23 = add i32 %tid.i, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %25 = icmp eq ptr %desc.i, null
  br i1 %25, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %26 = icmp eq ptr %dtor.i, null
  br i1 %26, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %hdr.i4 = getelementptr i8, ptr %5, i64 -16
  %rc.i5 = load i64, ptr %hdr.i4, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i4, align 4
  %27 = icmp eq i64 %rc1.i6, 0
  br i1 %27, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %5, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %28 = add i32 %tid.i9, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %30 = icmp eq ptr %desc.i14, null
  br i1 %30, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %31 = icmp eq ptr %dtor.i17, null
  br i1 %31, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %5)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i4)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i20 = getelementptr i8, ptr %0, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 4
  %32 = icmp eq i64 %rc1.i22, 0
  br i1 %32, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i24 = getelementptr i8, ptr %0, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %33 = add i32 %tid.i25, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %35 = icmp eq ptr %desc.i30, null
  br i1 %35, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %36 = icmp eq ptr %dtor.i33, null
  br i1 %36, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %0)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i26
  ret ptr %12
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #3 {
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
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
  store i64 0, ptr %payload.i, align 8, !tbaa !21
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !22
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
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !22
  store i64 %1, ptr %3, align 8, !tbaa !21
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !21
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #10

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #7 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !21
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !21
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
  store i8 0, ptr %30, align 1, !tbaa !22
  store i64 %13, ptr %14, align 8, !tbaa !21
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.11) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.3) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.31)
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
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!21 = !{!17, !18, i64 0}
!22 = !{!9, !9, i64 0}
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
