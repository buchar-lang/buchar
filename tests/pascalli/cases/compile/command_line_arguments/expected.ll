; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.5.total = local_unnamed_addr global i64 0
@__bucle.src.1.s = local_unnamed_addr global ptr null
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.1.15 = private unnamed_addr constant [9 x i8] c"argument\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.21 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.22 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.23 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.25 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.34 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.35 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #28
  %8 = tail call ptr @GetCommandLineW() #28
  %9 = call fastcc i64 @scan_command_line(ptr noundef %8, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %10 = add i64 %9, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #28
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %10)
  %putchar.i = tail call i32 @putchar(i32 10)
  %12 = tail call ptr @bucle_args_get(i64 1)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !18
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %14) #28
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %21 = tail call ptr @bucle_args_get(i64 2)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !18
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %23) #28
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %hdr.i3 = getelementptr i8, ptr %21, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 8
  %rc1.i5 = add i64 %rc.i4, -1
  store i64 %rc1.i5, ptr %hdr.i3, align 8
  %25 = icmp eq i64 %rc1.i5, 0
  br i1 %25, label %do_free.i6, label %bucle_arc_release.exit18

do_free.i6:                                       ; preds = %bucle_arc_release.exit
  %tidp.i7 = getelementptr i8, ptr %21, i64 -8
  %tid.i8 = load i32, ptr %tidp.i7, align 4
  %26 = add i32 %tid.i8, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i10, label %skip_dtor.i9

lookup_desc.i10:                                  ; preds = %do_free.i6
  %idx.i11 = zext nneg i32 %tid.i8 to i64
  %slot.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i11
  %desc.i13 = load ptr, ptr %slot.i12, align 8
  %28 = icmp eq ptr %desc.i13, null
  br i1 %28, label %skip_dtor.i9, label %read_dtor.i14

read_dtor.i14:                                    ; preds = %lookup_desc.i10
  %dtorp.i15 = getelementptr inbounds nuw i8, ptr %desc.i13, i64 16
  %dtor.i16 = load ptr, ptr %dtorp.i15, align 8
  %29 = icmp eq ptr %dtor.i16, null
  br i1 %29, label %skip_dtor.i9, label %call_dtor.i17

call_dtor.i17:                                    ; preds = %read_dtor.i14
  tail call void %dtor.i16(ptr nonnull %21)
  br label %skip_dtor.i9

skip_dtor.i9:                                     ; preds = %call_dtor.i17, %read_dtor.i14, %lookup_desc.i10, %do_free.i6
  tail call void @bucle_pool_free(ptr %hdr.i3)
  br label %bucle_arc_release.exit18

bucle_arc_release.exit18:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i9
  %30 = tail call ptr @bucle_args_get(i64 3)
  %31 = load i64, ptr %30, align 8, !tbaa !23
  %32 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %31)
  %putchar.i19 = tail call i32 @putchar(i32 10)
  %hdr.i20 = getelementptr i8, ptr %30, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 8
  %33 = icmp eq i64 %rc1.i22, 0
  br i1 %33, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit18
  %tidp.i24 = getelementptr i8, ptr %30, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %34 = add i32 %tid.i25, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %36 = icmp eq ptr %desc.i30, null
  br i1 %36, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %37 = icmp eq ptr %dtor.i33, null
  br i1 %37, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %30)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit18, %skip_dtor.i26
  %38 = tail call ptr @bucle_args_get(i64 4)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !18
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %40) #28
  %putchar.i36 = tail call i32 @putchar(i32 10)
  %hdr.i37 = getelementptr i8, ptr %38, i64 -16
  %rc.i38 = load i64, ptr %hdr.i37, align 8
  %rc1.i39 = add i64 %rc.i38, -1
  store i64 %rc1.i39, ptr %hdr.i37, align 8
  %42 = icmp eq i64 %rc1.i39, 0
  br i1 %42, label %do_free.i40, label %bucle_arc_release.exit52

do_free.i40:                                      ; preds = %bucle_arc_release.exit35
  %tidp.i41 = getelementptr i8, ptr %38, i64 -8
  %tid.i42 = load i32, ptr %tidp.i41, align 4
  %43 = add i32 %tid.i42, -1
  %44 = icmp ult i32 %43, 63
  br i1 %44, label %lookup_desc.i44, label %skip_dtor.i43

lookup_desc.i44:                                  ; preds = %do_free.i40
  %idx.i45 = zext nneg i32 %tid.i42 to i64
  %slot.i46 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45
  %desc.i47 = load ptr, ptr %slot.i46, align 8
  %45 = icmp eq ptr %desc.i47, null
  br i1 %45, label %skip_dtor.i43, label %read_dtor.i48

read_dtor.i48:                                    ; preds = %lookup_desc.i44
  %dtorp.i49 = getelementptr inbounds nuw i8, ptr %desc.i47, i64 16
  %dtor.i50 = load ptr, ptr %dtorp.i49, align 8
  %46 = icmp eq ptr %dtor.i50, null
  br i1 %46, label %skip_dtor.i43, label %call_dtor.i51

call_dtor.i51:                                    ; preds = %read_dtor.i48
  tail call void %dtor.i50(ptr nonnull %38)
  br label %skip_dtor.i43

skip_dtor.i43:                                    ; preds = %call_dtor.i51, %read_dtor.i48, %lookup_desc.i44, %do_free.i40
  tail call void @bucle_pool_free(ptr %hdr.i37)
  br label %bucle_arc_release.exit52

bucle_arc_release.exit52:                         ; preds = %bucle_arc_release.exit35, %skip_dtor.i43
  %47 = tail call ptr @bucle_args_get(i64 5)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !18
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %49) #28
  %putchar.i53 = tail call i32 @putchar(i32 10)
  %hdr.i54 = getelementptr i8, ptr %47, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %rc1.i56 = add i64 %rc.i55, -1
  store i64 %rc1.i56, ptr %hdr.i54, align 8
  %51 = icmp eq i64 %rc1.i56, 0
  br i1 %51, label %do_free.i57, label %bucle_arc_release.exit69

do_free.i57:                                      ; preds = %bucle_arc_release.exit52
  %tidp.i58 = getelementptr i8, ptr %47, i64 -8
  %tid.i59 = load i32, ptr %tidp.i58, align 4
  %52 = add i32 %tid.i59, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i61, label %skip_dtor.i60

lookup_desc.i61:                                  ; preds = %do_free.i57
  %idx.i62 = zext nneg i32 %tid.i59 to i64
  %slot.i63 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62
  %desc.i64 = load ptr, ptr %slot.i63, align 8
  %54 = icmp eq ptr %desc.i64, null
  br i1 %54, label %skip_dtor.i60, label %read_dtor.i65

read_dtor.i65:                                    ; preds = %lookup_desc.i61
  %dtorp.i66 = getelementptr inbounds nuw i8, ptr %desc.i64, i64 16
  %dtor.i67 = load ptr, ptr %dtorp.i66, align 8
  %55 = icmp eq ptr %dtor.i67, null
  br i1 %55, label %skip_dtor.i60, label %call_dtor.i68

call_dtor.i68:                                    ; preds = %read_dtor.i65
  tail call void %dtor.i67(ptr nonnull %47)
  br label %skip_dtor.i60

skip_dtor.i60:                                    ; preds = %call_dtor.i68, %read_dtor.i65, %lookup_desc.i61, %do_free.i57
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit69

bucle_arc_release.exit69:                         ; preds = %bucle_arc_release.exit52, %skip_dtor.i60
  %56 = tail call ptr @bucle_args_get(i64 6)
  %57 = load i64, ptr %56, align 8, !tbaa !23
  %58 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %57)
  %putchar.i70 = tail call i32 @putchar(i32 10)
  %hdr.i71 = getelementptr i8, ptr %56, i64 -16
  %rc.i72 = load i64, ptr %hdr.i71, align 8
  %rc1.i73 = add i64 %rc.i72, -1
  store i64 %rc1.i73, ptr %hdr.i71, align 8
  %59 = icmp eq i64 %rc1.i73, 0
  br i1 %59, label %do_free.i74, label %bucle_arc_release.exit86

do_free.i74:                                      ; preds = %bucle_arc_release.exit69
  %tidp.i75 = getelementptr i8, ptr %56, i64 -8
  %tid.i76 = load i32, ptr %tidp.i75, align 4
  %60 = add i32 %tid.i76, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i78, label %skip_dtor.i77

lookup_desc.i78:                                  ; preds = %do_free.i74
  %idx.i79 = zext nneg i32 %tid.i76 to i64
  %slot.i80 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i79
  %desc.i81 = load ptr, ptr %slot.i80, align 8
  %62 = icmp eq ptr %desc.i81, null
  br i1 %62, label %skip_dtor.i77, label %read_dtor.i82

read_dtor.i82:                                    ; preds = %lookup_desc.i78
  %dtorp.i83 = getelementptr inbounds nuw i8, ptr %desc.i81, i64 16
  %dtor.i84 = load ptr, ptr %dtorp.i83, align 8
  %63 = icmp eq ptr %dtor.i84, null
  br i1 %63, label %skip_dtor.i77, label %call_dtor.i85

call_dtor.i85:                                    ; preds = %read_dtor.i82
  tail call void %dtor.i84(ptr nonnull %56)
  br label %skip_dtor.i77

skip_dtor.i77:                                    ; preds = %call_dtor.i85, %read_dtor.i82, %lookup_desc.i78, %do_free.i74
  tail call void @bucle_pool_free(ptr %hdr.i71)
  br label %bucle_arc_release.exit86

bucle_arc_release.exit86:                         ; preds = %bucle_arc_release.exit69, %skip_dtor.i77
  %64 = tail call ptr @bucle_args_get(i64 7)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !18
  %67 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %66) #28
  %putchar.i87 = tail call i32 @putchar(i32 10)
  %hdr.i88 = getelementptr i8, ptr %64, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 8
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 8
  %68 = icmp eq i64 %rc1.i90, 0
  br i1 %68, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit86
  %tidp.i92 = getelementptr i8, ptr %64, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 4
  %69 = add i32 %tid.i93, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %71 = icmp eq ptr %desc.i98, null
  br i1 %71, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %72 = icmp eq ptr %dtor.i101, null
  br i1 %72, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  tail call void %dtor.i101(ptr nonnull %64)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  tail call void @bucle_pool_free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit86, %skip_dtor.i94
  %73 = tail call ptr @bucle_args_get(i64 0)
  %74 = load i64, ptr %73, align 8, !tbaa !23
  %75 = icmp sgt i64 %74, 0
  %76 = select i1 %75, ptr @.str.true, ptr @.str.false
  %77 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.25, ptr nonnull %76)
  %putchar.i104 = tail call i32 @putchar(i32 10)
  %hdr.i105 = getelementptr i8, ptr %73, i64 -16
  %rc.i106 = load i64, ptr %hdr.i105, align 8
  %rc1.i107 = add i64 %rc.i106, -1
  store i64 %rc1.i107, ptr %hdr.i105, align 8
  %78 = icmp eq i64 %rc1.i107, 0
  br i1 %78, label %do_free.i108, label %bucle_arc_release.exit120

do_free.i108:                                     ; preds = %bucle_arc_release.exit103
  %tidp.i109 = getelementptr i8, ptr %73, i64 -8
  %tid.i110 = load i32, ptr %tidp.i109, align 4
  %79 = add i32 %tid.i110, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i112, label %skip_dtor.i111

lookup_desc.i112:                                 ; preds = %do_free.i108
  %idx.i113 = zext nneg i32 %tid.i110 to i64
  %slot.i114 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i113
  %desc.i115 = load ptr, ptr %slot.i114, align 8
  %81 = icmp eq ptr %desc.i115, null
  br i1 %81, label %skip_dtor.i111, label %read_dtor.i116

read_dtor.i116:                                   ; preds = %lookup_desc.i112
  %dtorp.i117 = getelementptr inbounds nuw i8, ptr %desc.i115, i64 16
  %dtor.i118 = load ptr, ptr %dtorp.i117, align 8
  %82 = icmp eq ptr %dtor.i118, null
  br i1 %82, label %skip_dtor.i111, label %call_dtor.i119

call_dtor.i119:                                   ; preds = %read_dtor.i116
  tail call void %dtor.i118(ptr nonnull %73)
  br label %skip_dtor.i111

skip_dtor.i111:                                   ; preds = %call_dtor.i119, %read_dtor.i116, %lookup_desc.i112, %do_free.i108
  tail call void @bucle_pool_free(ptr %hdr.i105)
  br label %bucle_arc_release.exit120

bucle_arc_release.exit120:                        ; preds = %bucle_arc_release.exit103, %skip_dtor.i111
  %83 = tail call ptr @bucle_args_get(i64 8)
  %84 = load i64, ptr %83, align 8, !tbaa !23
  %85 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %84)
  %putchar.i121 = tail call i32 @putchar(i32 10)
  %hdr.i122 = getelementptr i8, ptr %83, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 8
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 8
  %86 = icmp eq i64 %rc1.i124, 0
  br i1 %86, label %do_free.i125, label %bucle_arc_release.exit137

do_free.i125:                                     ; preds = %bucle_arc_release.exit120
  %tidp.i126 = getelementptr i8, ptr %83, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %87 = add i32 %tid.i127, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %89 = icmp eq ptr %desc.i132, null
  br i1 %89, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %90 = icmp eq ptr %dtor.i135, null
  br i1 %90, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  tail call void %dtor.i135(ptr nonnull %83)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  tail call void @bucle_pool_free(ptr %hdr.i122)
  br label %bucle_arc_release.exit137

bucle_arc_release.exit137:                        ; preds = %bucle_arc_release.exit120, %skip_dtor.i128
  %91 = tail call ptr @bucle_args_get(i64 1)
  %hdr.i138 = getelementptr i8, ptr %91, i64 -16
  %rc.i139 = load i64, ptr %hdr.i138, align 4
  %92 = add i64 %rc.i139, 1
  store i64 %92, ptr %hdr.i138, align 4
  %93 = load ptr, ptr @__bucle.src.1.s, align 8
  %94 = icmp eq ptr %93, null
  br i1 %94, label %bucle_arc_release.exit155, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit137
  %hdr.i140 = getelementptr i8, ptr %93, i64 -16
  %rc.i141 = load i64, ptr %hdr.i140, align 4
  %rc1.i142 = add i64 %rc.i141, -1
  store i64 %rc1.i142, ptr %hdr.i140, align 4
  %95 = icmp eq i64 %rc1.i142, 0
  br i1 %95, label %do_free.i143, label %bucle_arc_release.exit155

do_free.i143:                                     ; preds = %do_release.i
  %tidp.i144 = getelementptr i8, ptr %93, i64 -8
  %tid.i145 = load i32, ptr %tidp.i144, align 4
  %96 = add i32 %tid.i145, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i147, label %skip_dtor.i146

lookup_desc.i147:                                 ; preds = %do_free.i143
  %idx.i148 = zext nneg i32 %tid.i145 to i64
  %slot.i149 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i148
  %desc.i150 = load ptr, ptr %slot.i149, align 8
  %98 = icmp eq ptr %desc.i150, null
  br i1 %98, label %skip_dtor.i146, label %read_dtor.i151

read_dtor.i151:                                   ; preds = %lookup_desc.i147
  %dtorp.i152 = getelementptr inbounds nuw i8, ptr %desc.i150, i64 16
  %dtor.i153 = load ptr, ptr %dtorp.i152, align 8
  %99 = icmp eq ptr %dtor.i153, null
  br i1 %99, label %skip_dtor.i146, label %call_dtor.i154

call_dtor.i154:                                   ; preds = %read_dtor.i151
  tail call void %dtor.i153(ptr nonnull %93)
  br label %skip_dtor.i146

skip_dtor.i146:                                   ; preds = %call_dtor.i154, %read_dtor.i151, %lookup_desc.i147, %do_free.i143
  tail call void @bucle_pool_free(ptr %hdr.i140)
  br label %bucle_arc_release.exit155

bucle_arc_release.exit155:                        ; preds = %bucle_arc_release.exit137, %do_release.i, %skip_dtor.i146
  store ptr %91, ptr @__bucle.src.1.s, align 8
  %rc.i158 = load i64, ptr %hdr.i138, align 4
  %rc1.i159 = add i64 %rc.i158, -1
  store i64 %rc1.i159, ptr %hdr.i138, align 4
  %100 = icmp eq i64 %rc1.i159, 0
  br i1 %100, label %do_free.i160, label %bucle_arc_release.exit172

do_free.i160:                                     ; preds = %bucle_arc_release.exit155
  %tidp.i161 = getelementptr i8, ptr %91, i64 -8
  %tid.i162 = load i32, ptr %tidp.i161, align 4
  %101 = add i32 %tid.i162, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i164, label %skip_dtor.i163

lookup_desc.i164:                                 ; preds = %do_free.i160
  %idx.i165 = zext nneg i32 %tid.i162 to i64
  %slot.i166 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i165
  %desc.i167 = load ptr, ptr %slot.i166, align 8
  %103 = icmp eq ptr %desc.i167, null
  br i1 %103, label %skip_dtor.i163, label %read_dtor.i168

read_dtor.i168:                                   ; preds = %lookup_desc.i164
  %dtorp.i169 = getelementptr inbounds nuw i8, ptr %desc.i167, i64 16
  %dtor.i170 = load ptr, ptr %dtorp.i169, align 8
  %104 = icmp eq ptr %dtor.i170, null
  br i1 %104, label %skip_dtor.i163, label %call_dtor.i171

call_dtor.i171:                                   ; preds = %read_dtor.i168
  tail call void %dtor.i170(ptr nonnull %91)
  br label %skip_dtor.i163

skip_dtor.i163:                                   ; preds = %call_dtor.i171, %read_dtor.i168, %lookup_desc.i164, %do_free.i160
  tail call void @bucle_pool_free(ptr %hdr.i138)
  br label %bucle_arc_release.exit172

bucle_arc_release.exit172:                        ; preds = %bucle_arc_release.exit155, %skip_dtor.i163
  %105 = load ptr, ptr @__bucle.src.1.s, align 8
  %106 = icmp eq ptr %105, null
  br i1 %106, label %write_cstr.exit, label %107

107:                                              ; preds = %bucle_arc_release.exit172
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %109 = load ptr, ptr %108, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit172, %107
  %110 = phi ptr [ %109, %107 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit172 ]
  %111 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %110) #28
  %putchar.i173 = tail call i32 @putchar(i32 10)
  store i64 0, ptr @__bucle.src.5.total, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #28
  %112 = tail call ptr @GetCommandLineW() #28
  %113 = call fastcc i64 @scan_command_line(ptr noundef %112, i64 noundef -1, ptr noundef null, ptr noundef %0)
  %114 = add i64 %113, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #28
  store i64 1, ptr @__bucle.src.1.i, align 8
  %.not209 = icmp slt i64 %114, 1
  br i1 %.not209, label %for.exit3, label %for.body1

for.body1:                                        ; preds = %write_cstr.exit, %bucle_arc_release.exit190
  %storemerge210 = phi i64 [ %125, %bucle_arc_release.exit190 ], [ 1, %write_cstr.exit ]
  %115 = load i64, ptr @__bucle.src.5.total, align 8
  %116 = tail call ptr @bucle_args_get(i64 %storemerge210)
  %117 = load i64, ptr %116, align 8, !tbaa !23
  %118 = add i64 %117, %115
  store i64 %118, ptr @__bucle.src.5.total, align 8
  %hdr.i175 = getelementptr i8, ptr %116, i64 -16
  %rc.i176 = load i64, ptr %hdr.i175, align 8
  %rc1.i177 = add i64 %rc.i176, -1
  store i64 %rc1.i177, ptr %hdr.i175, align 8
  %119 = icmp eq i64 %rc1.i177, 0
  br i1 %119, label %do_free.i178, label %bucle_arc_release.exit190

do_free.i178:                                     ; preds = %for.body1
  %tidp.i179 = getelementptr i8, ptr %116, i64 -8
  %tid.i180 = load i32, ptr %tidp.i179, align 4
  %120 = add i32 %tid.i180, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i182, label %skip_dtor.i181

lookup_desc.i182:                                 ; preds = %do_free.i178
  %idx.i183 = zext nneg i32 %tid.i180 to i64
  %slot.i184 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i183
  %desc.i185 = load ptr, ptr %slot.i184, align 8
  %122 = icmp eq ptr %desc.i185, null
  br i1 %122, label %skip_dtor.i181, label %read_dtor.i186

read_dtor.i186:                                   ; preds = %lookup_desc.i182
  %dtorp.i187 = getelementptr inbounds nuw i8, ptr %desc.i185, i64 16
  %dtor.i188 = load ptr, ptr %dtorp.i187, align 8
  %123 = icmp eq ptr %dtor.i188, null
  br i1 %123, label %skip_dtor.i181, label %call_dtor.i189

call_dtor.i189:                                   ; preds = %read_dtor.i186
  tail call void %dtor.i188(ptr nonnull %116)
  br label %skip_dtor.i181

skip_dtor.i181:                                   ; preds = %call_dtor.i189, %read_dtor.i186, %lookup_desc.i182, %do_free.i178
  tail call void @bucle_pool_free(ptr %hdr.i175)
  br label %bucle_arc_release.exit190

bucle_arc_release.exit190:                        ; preds = %for.body1, %skip_dtor.i181
  %124 = load i64, ptr @__bucle.src.1.i, align 8
  %125 = add i64 %124, 1
  store i64 %125, ptr @__bucle.src.1.i, align 8
  %.not = icmp sgt i64 %125, %114
  br i1 %.not, label %for.exit3, label %for.body1

for.exit3:                                        ; preds = %bucle_arc_release.exit190, %write_cstr.exit
  %126 = load i64, ptr @__bucle.src.5.total, align 8
  %127 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %126)
  %putchar.i191 = tail call i32 @putchar(i32 10)
  %128 = load ptr, ptr @__bucle.src.1.s, align 8
  %129 = icmp eq ptr %128, null
  br i1 %129, label %bucle_arc_release.exit208, label %do_release.i192

do_release.i192:                                  ; preds = %for.exit3
  %hdr.i193 = getelementptr i8, ptr %128, i64 -16
  %rc.i194 = load i64, ptr %hdr.i193, align 4
  %rc1.i195 = add i64 %rc.i194, -1
  store i64 %rc1.i195, ptr %hdr.i193, align 4
  %130 = icmp eq i64 %rc1.i195, 0
  br i1 %130, label %do_free.i196, label %bucle_arc_release.exit208

do_free.i196:                                     ; preds = %do_release.i192
  %tidp.i197 = getelementptr i8, ptr %128, i64 -8
  %tid.i198 = load i32, ptr %tidp.i197, align 4
  %131 = add i32 %tid.i198, -1
  %132 = icmp ult i32 %131, 63
  br i1 %132, label %lookup_desc.i200, label %skip_dtor.i199

lookup_desc.i200:                                 ; preds = %do_free.i196
  %idx.i201 = zext nneg i32 %tid.i198 to i64
  %slot.i202 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i201
  %desc.i203 = load ptr, ptr %slot.i202, align 8
  %133 = icmp eq ptr %desc.i203, null
  br i1 %133, label %skip_dtor.i199, label %read_dtor.i204

read_dtor.i204:                                   ; preds = %lookup_desc.i200
  %dtorp.i205 = getelementptr inbounds nuw i8, ptr %desc.i203, i64 16
  %dtor.i206 = load ptr, ptr %dtorp.i205, align 8
  %134 = icmp eq ptr %dtor.i206, null
  br i1 %134, label %skip_dtor.i199, label %call_dtor.i207

call_dtor.i207:                                   ; preds = %read_dtor.i204
  tail call void %dtor.i206(ptr nonnull %128)
  br label %skip_dtor.i199

skip_dtor.i199:                                   ; preds = %call_dtor.i207, %read_dtor.i204, %lookup_desc.i200, %do_free.i196
  tail call void @bucle_pool_free(ptr %hdr.i193)
  br label %bucle_arc_release.exit208

bucle_arc_release.exit208:                        ; preds = %for.exit3, %do_release.i192, %skip_dtor.i199
  ret i32 0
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

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.25, ptr nonnull %1)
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !23
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #28
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %pascal_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
  unreachable

pascal_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !24
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !25
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr readonly align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !25
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !23
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %7) #28
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef nonnull @.str.7) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef nonnull @.str.2.23) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef nonnull @.str.3) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.34)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local i64 @bucle_args_count() local_unnamed_addr #16 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #28
  %2 = tail call ptr @GetCommandLineW() #28
  %3 = call fastcc i64 @scan_command_line(ptr noundef %2, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %4 = add i64 %3, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #28
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #17

declare dso_local ptr @GetCommandLineW() local_unnamed_addr #18

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i64 @scan_command_line(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef nonnull writeonly captures(none) initializes((0, 8)) %3) unnamed_addr #19 {
  store i64 0, ptr %3, align 8, !tbaa !26
  %5 = icmp eq i64 %1, 0
  %6 = icmp eq ptr %2, null
  br label %7

7:                                                ; preds = %24, %4
  %8 = phi i64 [ 0, %4 ], [ %25, %24 ]
  %9 = phi i32 [ 0, %4 ], [ %26, %24 ]
  %10 = phi ptr [ %0, %4 ], [ %27, %24 ]
  %11 = load i16, ptr %10, align 2, !tbaa !27
  switch i16 %11, label %15 [
    i16 0, label %.preheader109
    i16 34, label %12
  ]

12:                                               ; preds = %7
  %13 = icmp eq i32 %9, 0
  %14 = zext i1 %13 to i32
  br label %24

15:                                               ; preds = %7
  %16 = icmp eq i32 %9, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  switch i16 %11, label %18 [
    i16 32, label %.preheader109
    i16 9, label %.preheader109
  ]

.preheader109:                                    ; preds = %7, %17, %17
  br label %28

18:                                               ; preds = %17, %15
  br i1 %5, label %19, label %24

19:                                               ; preds = %18
  br i1 %6, label %22, label %20

20:                                               ; preds = %19
  %21 = getelementptr inbounds i16, ptr %2, i64 %8
  store i16 %11, ptr %21, align 2, !tbaa !27
  br label %22

22:                                               ; preds = %19, %20
  %23 = add i64 %8, 1
  store i64 %23, ptr %3, align 8, !tbaa !26
  br label %24

24:                                               ; preds = %18, %22, %12
  %25 = phi i64 [ %8, %12 ], [ %23, %22 ], [ %8, %18 ]
  %26 = phi i32 [ %14, %12 ], [ %9, %22 ], [ %9, %18 ]
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 2
  br label %7, !llvm.loop !29

.loopexit107:                                     ; preds = %109, %109, %.loopexit
  %.ph = phi i16 [ 0, %.loopexit ], [ %106, %109 ], [ %106, %109 ]
  %.ph108 = phi i32 [ %69, %.loopexit ], [ 0, %109 ], [ 0, %109 ]
  br label %28

28:                                               ; preds = %.preheader109, %.loopexit107
  %29 = phi i16 [ %.ph, %.loopexit107 ], [ %11, %.preheader109 ]
  %30 = phi i64 [ %105, %.loopexit107 ], [ %8, %.preheader109 ]
  %31 = phi i32 [ %.ph108, %.loopexit107 ], [ 0, %.preheader109 ]
  %32 = phi i64 [ %40, %.loopexit107 ], [ 0, %.preheader109 ]
  %33 = phi ptr [ %70, %.loopexit107 ], [ %10, %.preheader109 ]
  br label %34

34:                                               ; preds = %37, %28
  %35 = phi i16 [ %29, %28 ], [ %.pre, %37 ]
  %36 = phi ptr [ %33, %28 ], [ %38, %37 ]
  switch i16 %35, label %39 [
    i16 32, label %37
    i16 9, label %37
    i16 0, label %119
  ]

37:                                               ; preds = %34, %34
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 2
  %.pre = load i16, ptr %38, align 2, !tbaa !27
  br label %34, !llvm.loop !33

39:                                               ; preds = %34
  %40 = add i64 %32, 1
  %41 = icmp eq i64 %40, %1
  br label %42

42:                                               ; preds = %116, %39
  %43 = phi i64 [ %30, %39 ], [ %117, %116 ]
  %44 = phi i32 [ %31, %39 ], [ %69, %116 ]
  %45 = phi ptr [ %36, %39 ], [ %118, %116 ]
  br label %46

46:                                               ; preds = %50, %42
  %47 = phi ptr [ %45, %42 ], [ %51, %50 ]
  %48 = phi i64 [ 0, %42 ], [ %52, %50 ]
  %49 = load i16, ptr %47, align 2, !tbaa !27
  switch i16 %49, label %.loopexit4 [
    i16 92, label %50
    i16 34, label %53
  ]

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %52 = add i64 %48, 1
  br label %46, !llvm.loop !35

53:                                               ; preds = %46
  %54 = and i64 %48, 1
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %64

56:                                               ; preds = %53
  %57 = icmp eq i32 %44, 0
  br i1 %57, label %62, label %58

58:                                               ; preds = %56
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %60 = load i16, ptr %59, align 2, !tbaa !27
  %61 = icmp eq i16 %60, 34
  br i1 %61, label %64, label %62

62:                                               ; preds = %58, %56
  %63 = zext i1 %57 to i32
  br label %64

64:                                               ; preds = %58, %62, %53
  %65 = phi i32 [ %44, %53 ], [ %63, %62 ], [ 1, %58 ]
  %66 = phi ptr [ %47, %53 ], [ %47, %62 ], [ %59, %58 ]
  %67 = phi i1 [ %41, %53 ], [ false, %62 ], [ %41, %58 ]
  %68 = sdiv i64 %48, 2
  br label %.loopexit4

.loopexit4:                                       ; preds = %46, %64
  %69 = phi i32 [ %65, %64 ], [ %44, %46 ]
  %70 = phi ptr [ %66, %64 ], [ %47, %46 ]
  %71 = phi i1 [ %67, %64 ], [ %41, %46 ]
  %72 = phi i64 [ %68, %64 ], [ %48, %46 ]
  %73 = icmp sgt i64 %72, 0
  br i1 %73, label %74, label %.loopexit

74:                                               ; preds = %.loopexit4
  %75 = and i64 %72, 1
  %76 = icmp eq i64 %75, 0
  br i1 %76, label %86, label %77

77:                                               ; preds = %74
  br i1 %41, label %78, label %83

78:                                               ; preds = %77
  br i1 %6, label %81, label %79

79:                                               ; preds = %78
  %80 = getelementptr inbounds i16, ptr %2, i64 %43
  store i16 92, ptr %80, align 2, !tbaa !27
  br label %81

81:                                               ; preds = %79, %78
  %82 = add i64 %43, 1
  store i64 %82, ptr %3, align 8, !tbaa !26
  br label %83

83:                                               ; preds = %81, %77
  %84 = phi i64 [ %43, %77 ], [ %82, %81 ]
  %85 = add nsw i64 %72, -1
  br label %86

86:                                               ; preds = %83, %74
  %87 = phi i64 [ %43, %74 ], [ %84, %83 ]
  %88 = phi i64 [ %72, %74 ], [ %85, %83 ]
  %89 = phi i64 [ poison, %74 ], [ %84, %83 ]
  %90 = icmp eq i64 %72, 1
  br i1 %90, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %86, %101
  %91 = phi i64 [ %102, %101 ], [ %87, %86 ]
  %92 = phi i64 [ %103, %101 ], [ %88, %86 ]
  br i1 %41, label %93, label %101

93:                                               ; preds = %.preheader
  br i1 %6, label %.thread3, label %95

.thread3:                                         ; preds = %93
  %94 = add i64 %91, 1
  br label %99

95:                                               ; preds = %93
  %96 = getelementptr inbounds i16, ptr %2, i64 %91
  store i16 92, ptr %96, align 2, !tbaa !27
  %97 = add i64 %91, 1
  %98 = getelementptr inbounds i16, ptr %2, i64 %97
  store i16 92, ptr %98, align 2, !tbaa !27
  br label %99

99:                                               ; preds = %.thread3, %95
  %.sink = phi i64 [ %94, %.thread3 ], [ %97, %95 ]
  %100 = add i64 %.sink, 1
  store i64 %100, ptr %3, align 8, !tbaa !26
  br label %101

101:                                              ; preds = %.preheader, %99
  %102 = phi i64 [ %100, %99 ], [ %91, %.preheader ]
  %103 = add nsw i64 %92, -2
  %104 = icmp sgt i64 %92, 2
  br i1 %104, label %.preheader, label %.loopexit, !llvm.loop !36

.loopexit:                                        ; preds = %101, %86, %.loopexit4
  %105 = phi i64 [ %43, %.loopexit4 ], [ %89, %86 ], [ %102, %101 ]
  %106 = load i16, ptr %70, align 2, !tbaa !27
  %.not.not.not = icmp eq i16 %106, 0
  br i1 %.not.not.not, label %.loopexit107, label %107, !llvm.loop !37

107:                                              ; preds = %.loopexit
  %108 = icmp eq i32 %69, 0
  br i1 %108, label %109, label %110

109:                                              ; preds = %107
  switch i16 %106, label %110 [
    i16 32, label %.loopexit107
    i16 9, label %.loopexit107
  ], !llvm.loop !37

110:                                              ; preds = %109, %107
  br i1 %71, label %111, label %116

111:                                              ; preds = %110
  br i1 %6, label %114, label %112

112:                                              ; preds = %111
  %113 = getelementptr inbounds i16, ptr %2, i64 %105
  store i16 %106, ptr %113, align 2, !tbaa !27
  br label %114

114:                                              ; preds = %111, %112
  %115 = add i64 %105, 1
  store i64 %115, ptr %3, align 8, !tbaa !26
  br label %116

116:                                              ; preds = %110, %114
  %117 = phi i64 [ %115, %114 ], [ %105, %110 ]
  %118 = getelementptr inbounds nuw i8, ptr %70, i64 2
  br label %42, !llvm.loop !38

119:                                              ; preds = %34
  %120 = add i64 %32, 1
  ret i64 %120
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #17

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_args_get(i64 noundef %0) local_unnamed_addr #16 {
  %2 = alloca i64, align 8
  %3 = tail call ptr @GetCommandLineW() #28
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #28
  %4 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef null, ptr noundef %2)
  %5 = icmp slt i64 %0, 0
  br i1 %5, label %11, label %6

6:                                                ; preds = %1
  %7 = icmp sge i64 %0, %4
  %8 = load i64, ptr %2, align 8
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %7, i1 true, i1 %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %6, %1
  %12 = tail call ptr @bucle_string_arc_from_bytes(ptr noundef nonnull @.str.14, i64 noundef 0) #28
  br label %43

13:                                               ; preds = %6
  %14 = icmp slt i64 %8, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.15, i64 noundef range(i64 1, 0) %8) #28
  unreachable

16:                                               ; preds = %13
  %17 = shl nuw i64 %8, 1
  %18 = tail call ptr @bucle_pool_malloc(i64 noundef %17) #30
  %19 = icmp eq ptr %18, null
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.15) #28
  unreachable

21:                                               ; preds = %16
  %22 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef nonnull %18, ptr noundef %2)
  %23 = load i64, ptr %2, align 8, !tbaa !26
  %24 = trunc i64 %23 to i32
  %25 = icmp slt i32 %24, 1
  br i1 %25, label %31, label %26

26:                                               ; preds = %21
  %27 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %18, i32 noundef %24, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #28
  %28 = sext i32 %27 to i64
  %29 = icmp slt i32 %27, 0
  br i1 %29, label %30, label %31

30:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.15, i64 noundef range(i64 -2147483648, 2147483648) %28) #28
  unreachable

31:                                               ; preds = %21, %26
  %32 = phi i64 [ %28, %26 ], [ 0, %21 ]
  %33 = phi i32 [ %27, %26 ], [ 0, %21 ]
  %34 = tail call i64 @llvm.umax.i64(i64 range(i64 -2147483648, 2147483648) %32, i64 1)
  %35 = tail call ptr @bucle_pool_malloc(i64 noundef %34) #30
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %31
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.15) #28
  unreachable

38:                                               ; preds = %31
  br i1 %25, label %41, label %39

39:                                               ; preds = %38
  %40 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %18, i32 noundef %24, ptr noundef nonnull %35, i32 noundef %33, ptr noundef null, ptr noundef null) #28
  br label %41

41:                                               ; preds = %38, %39
  %42 = tail call ptr @bucle_string_arc_from_bytes(ptr noundef nonnull %35, i64 noundef %32) #28
  tail call void @bucle_pool_free(ptr noundef nonnull %35)
  tail call void @bucle_pool_free(ptr noundef nonnull %18)
  br label %43

43:                                               ; preds = %41, %11
  %44 = phi ptr [ %12, %11 ], [ %42, %41 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #28
  ret ptr %44
}

declare dso_local i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #18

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
  %10 = load ptr, ptr %9, align 8, !tbaa !39
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !41
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !44
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !45
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !39
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !46
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !47
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !47
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !48
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !39
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !46
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !39
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !47
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !39
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #30
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !44
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !49
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !48
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !41
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !45
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !50
  store ptr %58, ptr %9, align 8, !tbaa !39
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !49
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !41
  store ptr %27, ptr %9, align 8, !tbaa !39
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !45
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !51
  store ptr %75, ptr %74, align 8, !tbaa !41
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !45
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !50
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !50
  store ptr %82, ptr %83, align 8, !tbaa !53
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #30
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !53
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !55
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
  %5 = load i64, ptr %4, align 8, !tbaa !55
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !56

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.21) #31
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !53
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !41
  store ptr %15, ptr %9, align 8, !tbaa !51
  store ptr %9, ptr %14, align 8, !tbaa !41
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !50
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !50
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !48
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !39
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !41
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !45
  store i32 0, ptr %16, align 8, !tbaa !50
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !49
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !46
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !47
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !47
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !39
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !46
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !49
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !39
  store ptr %53, ptr %10, align 8, !tbaa !47
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !39
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !39
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !46
  store ptr %58, ptr %10, align 8, !tbaa !47
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !46
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !39
  store i32 1, ptr %31, align 8, !tbaa !49
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef nonnull @.str.2.23) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.25, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.35)
  tail call void @exit(i32 noundef 1) #29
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #32
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !55
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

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
  %8 = load i64, ptr %7, align 8, !tbaa !55
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !56

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.22) #31
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !53
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #33
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !48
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
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #18 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { cold noreturn nounwind }
attributes #30 = { allocsize(0) }
attributes #31 = { cold noreturn }
attributes #32 = { allocsize(0,1) }
attributes #33 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_args_rt.c", directory: ".")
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
!23 = !{!19, !20, i64 0}
!24 = !{!19, !20, i64 8}
!25 = !{!11, !11, i64 0}
!26 = !{!20, !20, i64 0}
!27 = !{!28, !28, i64 0}
!28 = !{!"short", !11, i64 0}
!29 = distinct !{!29, !30, !31, !32}
!30 = !{!"llvm.loop.vectorize.width", i32 1}
!31 = !{!"llvm.loop.interleave.count", i32 1}
!32 = !{!"llvm.loop.unroll.runtime.disable"}
!33 = distinct !{!33, !34, !30, !31, !32}
!34 = !{!"llvm.loop.mustprogress"}
!35 = distinct !{!35, !34, !30, !31, !32}
!36 = distinct !{!36, !34, !30, !31, !32}
!37 = distinct !{!37, !30, !31, !32}
!38 = distinct !{!38, !30, !31, !32}
!39 = !{!40, !40, i64 0}
!40 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!41 = !{!42, !43, i64 16}
!42 = !{!"PoolPage", !40, i64 0, !40, i64 8, !43, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!43 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!44 = !{!42, !21, i64 32}
!45 = !{!42, !21, i64 24}
!46 = !{!42, !40, i64 8}
!47 = !{!42, !40, i64 0}
!48 = !{!42, !10, i64 44}
!49 = !{!42, !10, i64 48}
!50 = !{!42, !10, i64 40}
!51 = !{!52, !43, i64 0}
!52 = !{!"PoolFree", !43, i64 0}
!53 = !{!54, !40, i64 0}
!54 = !{!"PoolHeader", !40, i64 0, !20, i64 8}
!55 = !{!54, !20, i64 8}
!56 = !{!"branch_weights", !"expected", i32 2000, i32 1}
