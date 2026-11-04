; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.n = local_unnamed_addr global i64 0
@__bucle.src.1.m = local_unnamed_addr global i64 0
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.11 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.1.17 = private unnamed_addr constant [7 x i8] c"%*[^\0A]\00", align 1
@_read_line_buf = private global [256 x i8] zeroinitializer, align 1
@.fmt.rd.str = private unnamed_addr constant [9 x i8] c"%255[^\0A]\00", align 1
@.fmt.skip.nl = private unnamed_addr constant [4 x i8] c"%*c\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.21 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %val.i18 = alloca i64, align 8
  %val.i = alloca i64, align 8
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
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i)
  %6 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i)
  %7 = load i64, ptr %val.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i)
  store i64 %7, ptr @__bucle.src.1.n, align 8
  %8 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.17)
  %9 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %10 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %11 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %12 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %13 = call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr nonnull readonly align 1 @_read_line_buf, i64 %12, i1 false)
  %16 = load ptr, ptr %14, align 8, !tbaa !16
  %17 = getelementptr inbounds i8, ptr %16, i64 %12
  store i8 0, ptr %17, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %18 = load ptr, ptr @__bucle.src.1.s, align 8
  %19 = icmp eq ptr %18, null
  br i1 %19, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i = getelementptr i8, ptr %18, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %20 = icmp eq i64 %rc1.i, 0
  br i1 %20, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %18, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %21 = add i32 %tid.i, -1
  %22 = icmp ult i32 %21, 63
  br i1 %22, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %23 = icmp eq ptr %desc.i, null
  br i1 %23, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %24 = icmp eq ptr %dtor.i, null
  br i1 %24, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %18)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %13, ptr @__bucle.src.1.s, align 8
  %25 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.17)
  %26 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %27 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %28 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %29 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %30 = call fastcc ptr @pascal_string_alloc(i64 noundef %29)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr nonnull readonly align 1 @_read_line_buf, i64 %29, i1 false)
  %33 = load ptr, ptr %31, align 8, !tbaa !16
  %34 = getelementptr inbounds i8, ptr %33, i64 %29
  store i8 0, ptr %34, align 1, !tbaa !21
  store i64 %29, ptr %30, align 8, !tbaa !22
  %35 = load ptr, ptr @__bucle.src.1.t, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %bucle_arc_release.exit17, label %do_release.i1

do_release.i1:                                    ; preds = %bucle_arc_release.exit
  %hdr.i2 = getelementptr i8, ptr %35, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 4
  %37 = icmp eq i64 %rc1.i4, 0
  br i1 %37, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %do_release.i1
  %tidp.i6 = getelementptr i8, ptr %35, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %38 = add i32 %tid.i7, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %40 = icmp eq ptr %desc.i12, null
  br i1 %40, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %41 = icmp eq ptr %dtor.i15, null
  br i1 %41, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  call void %dtor.i15(ptr nonnull %35)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %bucle_arc_release.exit, %do_release.i1, %skip_dtor.i8
  store ptr %30, ptr @__bucle.src.1.t, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i18)
  %42 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i18)
  %43 = load i64, ptr %val.i18, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i18)
  store i64 %43, ptr @__bucle.src.1.m, align 8
  %44 = load i64, ptr @__bucle.src.1.n, align 8
  %45 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %44)
  %46 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !16
  store i8 124, ptr %48, align 1
  %49 = load ptr, ptr %47, align 8, !tbaa !16
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 1
  store i8 0, ptr %50, align 1, !tbaa !21
  store i64 1, ptr %46, align 8, !tbaa !22
  %51 = load ptr, ptr %47, align 8, !tbaa !16
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %51) #17
  %53 = load ptr, ptr @__bucle.src.1.s, align 8
  %54 = icmp eq ptr %53, null
  br i1 %54, label %write_cstr.exit, label %55

55:                                               ; preds = %bucle_arc_release.exit17
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit17, %55
  %58 = phi ptr [ %57, %55 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit17 ]
  %59 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %58) #17
  %60 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !16
  store i8 124, ptr %62, align 1
  %63 = load ptr, ptr %61, align 8, !tbaa !16
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 1
  store i8 0, ptr %64, align 1, !tbaa !21
  store i64 1, ptr %60, align 8, !tbaa !22
  %65 = load ptr, ptr %61, align 8, !tbaa !16
  %66 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %65) #17
  %67 = load ptr, ptr @__bucle.src.1.t, align 8
  %68 = icmp eq ptr %67, null
  br i1 %68, label %write_cstr.exit19, label %69

69:                                               ; preds = %write_cstr.exit
  %70 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !16
  br label %write_cstr.exit19

write_cstr.exit19:                                ; preds = %write_cstr.exit, %69
  %72 = phi ptr [ %71, %69 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %73 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %72) #17
  %74 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !16
  store i8 124, ptr %76, align 1
  %77 = load ptr, ptr %75, align 8, !tbaa !16
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 1
  store i8 0, ptr %78, align 1, !tbaa !21
  store i64 1, ptr %74, align 8, !tbaa !22
  %79 = load ptr, ptr %75, align 8, !tbaa !16
  %80 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %79) #17
  %81 = load i64, ptr @__bucle.src.1.m, align 8
  %82 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %81)
  %putchar.i = call i32 @putchar(i32 10)
  %hdr.i21 = getelementptr i8, ptr %74, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 8
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 8
  %83 = icmp eq i64 %rc1.i23, 0
  br i1 %83, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %write_cstr.exit19
  %tidp.i25 = getelementptr i8, ptr %74, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %84 = add i32 %tid.i26, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %86 = icmp eq ptr %desc.i31, null
  br i1 %86, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %87 = icmp eq ptr %dtor.i34, null
  br i1 %87, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  call void %dtor.i34(ptr nonnull %74)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %write_cstr.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %60, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %88 = icmp eq i64 %rc1.i40, 0
  br i1 %88, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %60, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %89 = add i32 %tid.i43, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %91 = icmp eq ptr %desc.i48, null
  br i1 %91, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %92 = icmp eq ptr %dtor.i51, null
  br i1 %92, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  call void %dtor.i51(ptr nonnull %60)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  call void @free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %hdr.i55 = getelementptr i8, ptr %46, i64 -16
  %rc.i56 = load i64, ptr %hdr.i55, align 4
  %rc1.i57 = add i64 %rc.i56, -1
  store i64 %rc1.i57, ptr %hdr.i55, align 4
  %93 = icmp eq i64 %rc1.i57, 0
  br i1 %93, label %do_free.i58, label %bucle_arc_release.exit70

do_free.i58:                                      ; preds = %bucle_arc_release.exit53
  %tidp.i59 = getelementptr i8, ptr %46, i64 -8
  %tid.i60 = load i32, ptr %tidp.i59, align 4
  %94 = add i32 %tid.i60, -1
  %95 = icmp ult i32 %94, 63
  br i1 %95, label %lookup_desc.i62, label %skip_dtor.i61

lookup_desc.i62:                                  ; preds = %do_free.i58
  %idx.i63 = zext nneg i32 %tid.i60 to i64
  %slot.i64 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i63
  %desc.i65 = load ptr, ptr %slot.i64, align 8
  %96 = icmp eq ptr %desc.i65, null
  br i1 %96, label %skip_dtor.i61, label %read_dtor.i66

read_dtor.i66:                                    ; preds = %lookup_desc.i62
  %dtorp.i67 = getelementptr inbounds nuw i8, ptr %desc.i65, i64 16
  %dtor.i68 = load ptr, ptr %dtorp.i67, align 8
  %97 = icmp eq ptr %dtor.i68, null
  br i1 %97, label %skip_dtor.i61, label %call_dtor.i69

call_dtor.i69:                                    ; preds = %read_dtor.i66
  call void %dtor.i68(ptr nonnull %46)
  br label %skip_dtor.i61

skip_dtor.i61:                                    ; preds = %call_dtor.i69, %read_dtor.i66, %lookup_desc.i62, %do_free.i58
  call void @free(ptr %hdr.i55)
  br label %bucle_arc_release.exit70

bucle_arc_release.exit70:                         ; preds = %bucle_arc_release.exit53, %skip_dtor.i61
  %98 = load ptr, ptr @__bucle.src.1.s, align 8
  %99 = icmp eq ptr %98, null
  br i1 %99, label %bucle_arc_release.exit87, label %do_release.i71

do_release.i71:                                   ; preds = %bucle_arc_release.exit70
  %hdr.i72 = getelementptr i8, ptr %98, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %100 = icmp eq i64 %rc1.i74, 0
  br i1 %100, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %do_release.i71
  %tidp.i76 = getelementptr i8, ptr %98, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %101 = add i32 %tid.i77, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %103 = icmp eq ptr %desc.i82, null
  br i1 %103, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %104 = icmp eq ptr %dtor.i85, null
  br i1 %104, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  call void %dtor.i85(ptr nonnull %98)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  call void @free(ptr %hdr.i72)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %bucle_arc_release.exit70, %do_release.i71, %skip_dtor.i78
  %105 = load ptr, ptr @__bucle.src.1.t, align 8
  %106 = icmp eq ptr %105, null
  br i1 %106, label %bucle_arc_release.exit104, label %do_release.i88

do_release.i88:                                   ; preds = %bucle_arc_release.exit87
  %hdr.i89 = getelementptr i8, ptr %105, i64 -16
  %rc.i90 = load i64, ptr %hdr.i89, align 4
  %rc1.i91 = add i64 %rc.i90, -1
  store i64 %rc1.i91, ptr %hdr.i89, align 4
  %107 = icmp eq i64 %rc1.i91, 0
  br i1 %107, label %do_free.i92, label %bucle_arc_release.exit104

do_free.i92:                                      ; preds = %do_release.i88
  %tidp.i93 = getelementptr i8, ptr %105, i64 -8
  %tid.i94 = load i32, ptr %tidp.i93, align 4
  %108 = add i32 %tid.i94, -1
  %109 = icmp ult i32 %108, 63
  br i1 %109, label %lookup_desc.i96, label %skip_dtor.i95

lookup_desc.i96:                                  ; preds = %do_free.i92
  %idx.i97 = zext nneg i32 %tid.i94 to i64
  %slot.i98 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i97
  %desc.i99 = load ptr, ptr %slot.i98, align 8
  %110 = icmp eq ptr %desc.i99, null
  br i1 %110, label %skip_dtor.i95, label %read_dtor.i100

read_dtor.i100:                                   ; preds = %lookup_desc.i96
  %dtorp.i101 = getelementptr inbounds nuw i8, ptr %desc.i99, i64 16
  %dtor.i102 = load ptr, ptr %dtorp.i101, align 8
  %111 = icmp eq ptr %dtor.i102, null
  br i1 %111, label %skip_dtor.i95, label %call_dtor.i103

call_dtor.i103:                                   ; preds = %read_dtor.i100
  call void %dtor.i102(ptr nonnull %105)
  br label %skip_dtor.i95

skip_dtor.i95:                                    ; preds = %call_dtor.i103, %read_dtor.i100, %lookup_desc.i96, %do_free.i92
  call void @free(ptr %hdr.i89)
  br label %bucle_arc_release.exit104

bucle_arc_release.exit104:                        ; preds = %bucle_arc_release.exit87, %do_release.i88, %skip_dtor.i95
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define i64 @read_i64() local_unnamed_addr #1 {
entry:
  %val = alloca i64, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val)
  %1 = load i64, ptr %val, align 8
  ret i64 %1
}

; Function Attrs: nofree nounwind uwtable
define noundef nonnull ptr @read_line() local_unnamed_addr #1 {
entry:
  %0 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %1 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  ret ptr @_read_line_buf
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr captures(none)) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %0)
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #17
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #17
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #18
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #17
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #11 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #17
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.9) #17
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #17
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.11) #17
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #17
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #17
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #17
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.21)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_read_skip_line() local_unnamed_addr #9 {
  %1 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.17)
  %2 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #15

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #16

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #16

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind }
attributes #16 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #17 = { nounwind }
attributes #18 = { allocsize(0) }
attributes #19 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_console_rt.c", directory: ".")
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
