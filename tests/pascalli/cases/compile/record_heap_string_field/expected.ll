; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.8.original = local_unnamed_addr global { ptr } zeroinitializer
@__bucle.src.9.copyvalue = local_unnamed_addr global { ptr } zeroinitializer
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.17 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.22 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = load ptr, ptr @__bucle.src.8.original, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %pascal_string_length.exit, label %8

8:                                                ; preds = %pascal_strings_init.exit
  %9 = load i64, ptr %6, align 8, !tbaa !14
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %pascal_strings_init.exit, %8
  %10 = phi i64 [ %9, %8 ], [ 0, %pascal_strings_init.exit ]
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %10)
  %putchar.i = tail call i32 @putchar(i32 10)
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !19
  store i32 1684366707, ptr %14, align 1
  %15 = load ptr, ptr %13, align 8, !tbaa !19
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 4
  store i8 0, ptr %16, align 1, !tbaa !20
  store i64 4, ptr %12, align 8, !tbaa !14
  %17 = load ptr, ptr @__bucle.src.8.original, align 8
  %18 = tail call ptr @pascal_string_ensure(ptr %17)
  store ptr %18, ptr @__bucle.src.8.original, align 8
  %19 = load i64, ptr %12, align 8, !tbaa !14
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %pascal_string_insert.exit, label %21

21:                                               ; preds = %pascal_string_length.exit
  %22 = load i64, ptr %18, align 8, !tbaa !14
  %23 = add i64 %22, %19
  %24 = tail call i64 @llvm.smin.i64(i64 %22, i64 0)
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !21
  %27 = icmp slt i64 %23, %26
  br i1 %27, label %28, label %31

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !19
  br label %43

31:                                               ; preds = %21
  %32 = add i64 %23, 16
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %34 = icmp slt i64 %32, 0
  br i1 %34, label %35, label %36

35:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %32) #19
  unreachable

36:                                               ; preds = %31
  %37 = load ptr, ptr %33, align 8, !tbaa !19
  %38 = tail call i64 @llvm.umax.i64(i64 %32, i64 1)
  %39 = tail call ptr @realloc(ptr noundef %37, i64 noundef %38) #20
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %42

41:                                               ; preds = %36
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #19
  unreachable

42:                                               ; preds = %36
  store ptr %39, ptr %33, align 8, !tbaa !19
  store i64 %32, ptr %25, align 8, !tbaa !21
  br label %43

43:                                               ; preds = %42, %28
  %44 = phi ptr [ %30, %28 ], [ %39, %42 ]
  %45 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %46 = getelementptr inbounds i8, ptr %44, i64 %24
  %47 = getelementptr inbounds i8, ptr %46, i64 %19
  %48 = sub i64 %22, %24
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %47, ptr align 1 %46, i64 %48, i1 false)
  %49 = load ptr, ptr %45, align 8, !tbaa !19
  %50 = getelementptr inbounds i8, ptr %49, i64 %24
  %51 = load ptr, ptr %13, align 8, !tbaa !19
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %50, ptr align 1 %51, i64 %19, i1 false)
  %52 = load ptr, ptr %45, align 8, !tbaa !19
  %53 = getelementptr inbounds i8, ptr %52, i64 %23
  store i8 0, ptr %53, align 1, !tbaa !20
  store i64 %23, ptr %18, align 8, !tbaa !14
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %pascal_string_length.exit, %43
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %54 = icmp eq i64 %rc1.i, 0
  br i1 %54, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_string_insert.exit
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %55 = add i32 %tid.i, -1
  %56 = icmp ult i32 %55, 63
  br i1 %56, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %57 = icmp eq ptr %desc.i, null
  br i1 %57, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %58 = icmp eq ptr %dtor.i, null
  br i1 %58, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_insert.exit, %skip_dtor.i
  %59 = load ptr, ptr @__bucle.src.9.copyvalue, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %bucle_arc_release.exit16, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit
  %hdr.i1 = getelementptr i8, ptr %59, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i3 = add i64 %rc.i2, -1
  store i64 %rc1.i3, ptr %hdr.i1, align 4
  %61 = icmp eq i64 %rc1.i3, 0
  br i1 %61, label %do_free.i4, label %bucle_arc_release.exit16

do_free.i4:                                       ; preds = %do_release.i
  %tidp.i5 = getelementptr i8, ptr %59, i64 -8
  %tid.i6 = load i32, ptr %tidp.i5, align 4
  %62 = add i32 %tid.i6, -1
  %63 = icmp ult i32 %62, 63
  br i1 %63, label %lookup_desc.i8, label %skip_dtor.i7

lookup_desc.i8:                                   ; preds = %do_free.i4
  %idx.i9 = zext nneg i32 %tid.i6 to i64
  %slot.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i11 = load ptr, ptr %slot.i10, align 8
  %64 = icmp eq ptr %desc.i11, null
  br i1 %64, label %skip_dtor.i7, label %read_dtor.i12

read_dtor.i12:                                    ; preds = %lookup_desc.i8
  %dtorp.i13 = getelementptr inbounds nuw i8, ptr %desc.i11, i64 16
  %dtor.i14 = load ptr, ptr %dtorp.i13, align 8
  %65 = icmp eq ptr %dtor.i14, null
  br i1 %65, label %skip_dtor.i7, label %call_dtor.i15

call_dtor.i15:                                    ; preds = %read_dtor.i12
  tail call void %dtor.i14(ptr nonnull %59)
  br label %skip_dtor.i7

skip_dtor.i7:                                     ; preds = %call_dtor.i15, %read_dtor.i12, %lookup_desc.i8, %do_free.i4
  tail call void @free(ptr %hdr.i1)
  br label %bucle_arc_release.exit16

bucle_arc_release.exit16:                         ; preds = %bucle_arc_release.exit, %do_release.i, %skip_dtor.i7
  %66 = load i64, ptr @__bucle.src.8.original, align 8
  store i64 %66, ptr @__bucle.src.9.copyvalue, align 8
  %67 = icmp eq i64 %66, 0
  %68 = inttoptr i64 %66 to ptr
  br i1 %67, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit16
  %hdr.i17 = getelementptr i8, ptr %68, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 4
  %69 = add i64 %rc.i18, 1
  store i64 %69, ptr %hdr.i17, align 4
  %.pr = load ptr, ptr @__bucle.src.8.original, align 8
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit16, %do_retain.i
  %70 = phi ptr [ %68, %bucle_arc_release.exit16 ], [ %.pr, %do_retain.i ]
  %71 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 8)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !19
  store i64 7234302100218864429, ptr %73, align 1
  %74 = load ptr, ptr %72, align 8, !tbaa !19
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 8
  store i8 0, ptr %75, align 1, !tbaa !20
  store i64 8, ptr %71, align 8, !tbaa !14
  %76 = icmp eq ptr %70, null
  br i1 %76, label %79, label %77

77:                                               ; preds = %bucle_arc_retain.exit
  %78 = load i64, ptr %70, align 8, !tbaa !14
  br label %79

79:                                               ; preds = %77, %bucle_arc_retain.exit
  %80 = phi i64 [ %78, %77 ], [ 0, %bucle_arc_retain.exit ]
  %81 = add i64 %80, 8
  %82 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %81)
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !19
  br i1 %76, label %pascal_string_concat.exit, label %85

85:                                               ; preds = %79
  %86 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !19
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %79, %85
  %88 = phi ptr [ %87, %85 ], [ @kPascalEmptyStringData, %79 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %84, ptr align 1 %88, i64 %80, i1 false)
  %89 = load ptr, ptr %83, align 8, !tbaa !19
  %90 = load ptr, ptr %72, align 8, !tbaa !19
  %91 = getelementptr inbounds i8, ptr %89, i64 %80
  %92 = load i64, ptr %90, align 1
  store i64 %92, ptr %91, align 1
  %93 = load ptr, ptr %83, align 8, !tbaa !19
  %94 = getelementptr inbounds i8, ptr %93, i64 %81
  store i8 0, ptr %94, align 1, !tbaa !20
  store i64 %81, ptr %82, align 8, !tbaa !14
  %hdr.i20 = getelementptr i8, ptr %82, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %95 = add i64 %rc.i21, 1
  store i64 %95, ptr %hdr.i20, align 8
  %96 = load ptr, ptr @__bucle.src.8.original, align 8
  %97 = icmp eq ptr %96, null
  br i1 %97, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %pascal_string_concat.exit
  %hdr.i23 = getelementptr i8, ptr %96, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %98 = icmp eq i64 %rc1.i25, 0
  br i1 %98, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %96, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %99 = add i32 %tid.i28, -1
  %100 = icmp ult i32 %99, 63
  br i1 %100, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %101 = icmp eq ptr %desc.i33, null
  br i1 %101, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %102 = icmp eq ptr %dtor.i36, null
  br i1 %102, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %96)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %pascal_string_concat.exit, %do_release.i22, %skip_dtor.i29
  store ptr %82, ptr @__bucle.src.8.original, align 8
  %rc.i41 = load i64, ptr %hdr.i20, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i20, align 4
  %103 = icmp eq i64 %rc1.i42, 0
  br i1 %103, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit38
  %tidp.i44 = getelementptr i8, ptr %82, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %104 = add i32 %tid.i45, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %106 = icmp eq ptr %desc.i50, null
  br i1 %106, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %107 = icmp eq ptr %dtor.i53, null
  br i1 %107, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  tail call void %dtor.i53(ptr nonnull %82)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  tail call void @free(ptr %hdr.i20)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit38, %skip_dtor.i46
  %hdr.i57 = getelementptr i8, ptr %71, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %108 = icmp eq i64 %rc1.i59, 0
  br i1 %108, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i61 = getelementptr i8, ptr %71, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %109 = add i32 %tid.i62, -1
  %110 = icmp ult i32 %109, 63
  br i1 %110, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %111 = icmp eq ptr %desc.i67, null
  br i1 %111, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %112 = icmp eq ptr %dtor.i70, null
  br i1 %112, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %71)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i63
  %113 = load ptr, ptr @__bucle.src.8.original, align 8
  %114 = icmp eq ptr %113, null
  br i1 %114, label %write_cstr.exit, label %115

115:                                              ; preds = %bucle_arc_release.exit72
  %116 = getelementptr inbounds nuw i8, ptr %113, i64 16
  %117 = load ptr, ptr %116, align 8, !tbaa !19
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit72, %115
  %118 = phi ptr [ %117, %115 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit72 ]
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %118) #19
  %putchar.i73 = tail call i32 @putchar(i32 10)
  %120 = load ptr, ptr @__bucle.src.9.copyvalue, align 8
  %121 = icmp eq ptr %120, null
  br i1 %121, label %write_cstr.exit74, label %122

122:                                              ; preds = %write_cstr.exit
  %123 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !19
  br label %write_cstr.exit74

write_cstr.exit74:                                ; preds = %write_cstr.exit, %122
  %125 = phi ptr [ %124, %122 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %126 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %125) #19
  %putchar.i75 = tail call i32 @putchar(i32 10)
  %127 = load ptr, ptr @__bucle.src.8.original, align 8
  %128 = icmp eq ptr %127, null
  br i1 %128, label %bucle_arc_release.exit92, label %do_release.i76

do_release.i76:                                   ; preds = %write_cstr.exit74
  %hdr.i77 = getelementptr i8, ptr %127, i64 -16
  %rc.i78 = load i64, ptr %hdr.i77, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i77, align 4
  %129 = icmp eq i64 %rc1.i79, 0
  br i1 %129, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %do_release.i76
  %tidp.i81 = getelementptr i8, ptr %127, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %130 = add i32 %tid.i82, -1
  %131 = icmp ult i32 %130, 63
  br i1 %131, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %132 = icmp eq ptr %desc.i87, null
  br i1 %132, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %133 = icmp eq ptr %dtor.i90, null
  br i1 %133, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %127)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @free(ptr %hdr.i77)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %write_cstr.exit74, %do_release.i76, %skip_dtor.i83
  %134 = load ptr, ptr @__bucle.src.9.copyvalue, align 8
  %135 = icmp eq ptr %134, null
  br i1 %135, label %bucle_arc_release.exit109, label %do_release.i93

do_release.i93:                                   ; preds = %bucle_arc_release.exit92
  %hdr.i94 = getelementptr i8, ptr %134, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 4
  %rc1.i96 = add i64 %rc.i95, -1
  store i64 %rc1.i96, ptr %hdr.i94, align 4
  %136 = icmp eq i64 %rc1.i96, 0
  br i1 %136, label %do_free.i97, label %bucle_arc_release.exit109

do_free.i97:                                      ; preds = %do_release.i93
  %tidp.i98 = getelementptr i8, ptr %134, i64 -8
  %tid.i99 = load i32, ptr %tidp.i98, align 4
  %137 = add i32 %tid.i99, -1
  %138 = icmp ult i32 %137, 63
  br i1 %138, label %lookup_desc.i101, label %skip_dtor.i100

lookup_desc.i101:                                 ; preds = %do_free.i97
  %idx.i102 = zext nneg i32 %tid.i99 to i64
  %slot.i103 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i102
  %desc.i104 = load ptr, ptr %slot.i103, align 8
  %139 = icmp eq ptr %desc.i104, null
  br i1 %139, label %skip_dtor.i100, label %read_dtor.i105

read_dtor.i105:                                   ; preds = %lookup_desc.i101
  %dtorp.i106 = getelementptr inbounds nuw i8, ptr %desc.i104, i64 16
  %dtor.i107 = load ptr, ptr %dtorp.i106, align 8
  %140 = icmp eq ptr %dtor.i107, null
  br i1 %140, label %skip_dtor.i100, label %call_dtor.i108

call_dtor.i108:                                   ; preds = %read_dtor.i105
  tail call void %dtor.i107(ptr nonnull %134)
  br label %skip_dtor.i100

skip_dtor.i100:                                   ; preds = %call_dtor.i108, %read_dtor.i105, %lookup_desc.i101, %do_free.i97
  tail call void @free(ptr %hdr.i94)
  br label %bucle_arc_release.exit109

bucle_arc_release.exit109:                        ; preds = %bucle_arc_release.exit92, %do_release.i93, %skip_dtor.i100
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !19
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !14
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !21
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #19
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #21
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !19
  store i8 0, ptr %25, align 1, !tbaa !20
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
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !19
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !20
  store i64 %1, ptr %3, align 8, !tbaa !14
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #6 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %26

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %5 = icmp eq i32 %4, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i4.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %10

10:                                               ; preds = %bucle_arc_register_type.exit, %3
  %count.i4 = phi i32 [ %count.i4.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i4
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i5 = sext i32 %11 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %20

bucle_arc_alloc.exit.thread:                      ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = tail call dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #21
  %22 = icmp eq ptr %21, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

24:                                               ; preds = %20
  %25 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %21, ptr %25, align 8, !tbaa !19
  store i8 0, ptr %21, align 1, !tbaa !20
  br label %26

26:                                               ; preds = %1, %24
  %27 = phi ptr [ %payload.i, %24 ], [ %0, %1 ]
  ret ptr %27
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !14
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !14
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !19
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !19
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !19
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !19
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !19
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !20
  store i64 %13, ptr %14, align 8, !tbaa !14
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #8

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address_is_null) %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %46, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !14
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %46, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !14
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !21
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !19
  br label %34

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = icmp slt i64 %23, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #19
  unreachable

27:                                               ; preds = %22
  %28 = load ptr, ptr %24, align 8, !tbaa !19
  %29 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #20
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #19
  unreachable

33:                                               ; preds = %27
  store ptr %30, ptr %24, align 8, !tbaa !19
  store i64 %23, ptr %16, align 8, !tbaa !21
  br label %34

34:                                               ; preds = %19, %33
  %35 = phi ptr [ %21, %19 ], [ %30, %33 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %37 = getelementptr inbounds i8, ptr %35, i64 %15
  %38 = getelementptr inbounds i8, ptr %37, i64 %8
  %39 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %37, i64 %39, i1 false)
  %40 = load ptr, ptr %36, align 8, !tbaa !19
  %41 = getelementptr inbounds i8, ptr %40, i64 %15
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !19
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %43, i64 %8, i1 false)
  %44 = load ptr, ptr %36, align 8, !tbaa !19
  %45 = getelementptr inbounds i8, ptr %44, i64 %12
  store i8 0, ptr %45, align 1, !tbaa !20
  store i64 %12, ptr %1, align 8, !tbaa !14
  br label %46

46:                                               ; preds = %34, %7, %3
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !19
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #19
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.15) #19
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #19
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #22
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.17) #19
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #19
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #19
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #19
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.22)
  tail call void @exit(i32 noundef 1) #22
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #18

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #18

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree nounwind }
attributes #19 = { nounwind }
attributes #20 = { allocsize(1) }
attributes #21 = { allocsize(0) }
attributes #22 = { cold noreturn nounwind }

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
!14 = !{!15, !16, i64 0}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!15, !17, i64 16}
!20 = !{!7, !7, i64 0}
!21 = !{!15, !16, i64 8}
