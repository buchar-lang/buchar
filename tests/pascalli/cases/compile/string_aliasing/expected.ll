; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@.str.lit.3 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.11 = private unnamed_addr constant [7 x i8] c" world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.19 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.20 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.23 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.28 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.3, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 5, ptr %6, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.s, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i1 = getelementptr i8, ptr %12, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %15 = add i32 %tid.i, -1
  %16 = icmp ult i32 %15, 63
  br i1 %16, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %18 = icmp eq ptr %dtor.i, null
  br i1 %18, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i6, 0
  br i1 %19, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %6, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %20 = add i32 %tid.i9, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %22 = icmp eq ptr %desc.i14, null
  br i1 %22, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %23 = icmp eq ptr %dtor.i17, null
  br i1 %23, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %6)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit19
  %hdr.i20 = getelementptr i8, ptr %24, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %26 = add i64 %rc.i21, 1
  store i64 %26, ptr %hdr.i20, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit19, %do_retain.i
  %27 = load ptr, ptr @__bucle.src.1.t, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i23 = getelementptr i8, ptr %27, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %29 = icmp eq i64 %rc1.i25, 0
  br i1 %29, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %27, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %30 = add i32 %tid.i28, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %32 = icmp eq ptr %desc.i33, null
  br i1 %32, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %33 = icmp eq ptr %dtor.i36, null
  br i1 %33, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %27)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_retain.exit, %do_release.i22, %skip_dtor.i29
  store ptr %24, ptr @__bucle.src.1.t, align 8
  %34 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %36, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.11, i64 6, i1 false)
  %37 = load ptr, ptr %35, align 8, !tbaa !16
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 6
  store i8 0, ptr %38, align 1, !tbaa !21
  store i64 6, ptr %34, align 8, !tbaa !22
  %39 = load ptr, ptr @__bucle.src.1.s, align 8
  %40 = tail call ptr @pascal_string_ensure(ptr %39)
  %hdr.i.i = getelementptr i8, ptr %40, i64 -16
  %41 = load i64, ptr %hdr.i.i, align 4
  %42 = icmp eq i64 %41, 1
  br i1 %42, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit38
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !16
  %45 = load i64, ptr %40, align 8, !tbaa !22
  %46 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %45)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr readonly align 1 %44, i64 %45, i1 false)
  %49 = load ptr, ptr %47, align 8, !tbaa !16
  %50 = getelementptr inbounds i8, ptr %49, i64 %45
  store i8 0, ptr %50, align 1, !tbaa !21
  store i64 %45, ptr %46, align 8, !tbaa !22
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %51 = icmp eq i64 %rc1.i.i, 0
  br i1 %51, label %do_free.i.i, label %bucle_string_arc_unique.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %40, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %52 = add i32 %tid.i.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i39 = zext nneg i32 %tid.i.i to i64
  %slot.i.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i39
  %desc.i.i = load ptr, ptr %slot.i.i40, align 8
  %54 = icmp eq ptr %desc.i.i, null
  br i1 %54, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %55 = icmp eq ptr %dtor.i.i, null
  br i1 %55, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %40) #22
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_string_arc_unique.exit

bucle_string_arc_unique.exit:                     ; preds = %bucle_arc_release.exit38, %do_release.i.i, %skip_dtor.i.i
  %56 = phi ptr [ %46, %skip_dtor.i.i ], [ %40, %bucle_arc_release.exit38 ], [ %46, %do_release.i.i ]
  store ptr %56, ptr @__bucle.src.1.s, align 8
  %57 = load i64, ptr %34, align 8, !tbaa !22
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %pascal_string_insert.exit, label %59

59:                                               ; preds = %bucle_string_arc_unique.exit
  %60 = load i64, ptr %56, align 8, !tbaa !22
  %61 = add i64 %60, %57
  %62 = tail call i64 @llvm.smin.i64(i64 %60, i64 5)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %64 = load i64, ptr %63, align 8, !tbaa !23
  %65 = icmp slt i64 %61, %64
  br i1 %65, label %66, label %69

66:                                               ; preds = %59
  %67 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !16
  br label %81

69:                                               ; preds = %59
  %70 = add i64 %61, 16
  %71 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %72 = icmp slt i64 %70, 0
  br i1 %72, label %73, label %74

73:                                               ; preds = %69
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %70) #22
  unreachable

74:                                               ; preds = %69
  %75 = load ptr, ptr %71, align 8, !tbaa !16
  %76 = tail call i64 @llvm.umax.i64(i64 %70, i64 1)
  %77 = tail call ptr @realloc(ptr noundef %75, i64 noundef %76) #23
  %78 = icmp eq ptr %77, null
  br i1 %78, label %79, label %80

79:                                               ; preds = %74
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #22
  unreachable

80:                                               ; preds = %74
  store ptr %77, ptr %71, align 8, !tbaa !16
  store i64 %70, ptr %63, align 8, !tbaa !23
  br label %81

81:                                               ; preds = %80, %66
  %82 = phi ptr [ %68, %66 ], [ %77, %80 ]
  %83 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %84 = getelementptr inbounds i8, ptr %82, i64 %62
  %85 = getelementptr inbounds i8, ptr %84, i64 %57
  %86 = sub i64 %60, %62
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %85, ptr align 1 %84, i64 %86, i1 false)
  %87 = load ptr, ptr %83, align 8, !tbaa !16
  %88 = getelementptr inbounds i8, ptr %87, i64 %62
  %89 = load ptr, ptr %35, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %88, ptr align 1 %89, i64 %57, i1 false)
  %90 = load ptr, ptr %83, align 8, !tbaa !16
  %91 = getelementptr inbounds i8, ptr %90, i64 %61
  store i8 0, ptr %91, align 1, !tbaa !21
  store i64 %61, ptr %56, align 8, !tbaa !22
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %bucle_string_arc_unique.exit, %81
  %hdr.i42 = getelementptr i8, ptr %34, i64 -16
  %rc.i43 = load i64, ptr %hdr.i42, align 4
  %rc1.i44 = add i64 %rc.i43, -1
  store i64 %rc1.i44, ptr %hdr.i42, align 4
  %92 = icmp eq i64 %rc1.i44, 0
  br i1 %92, label %do_free.i45, label %bucle_arc_release.exit57

do_free.i45:                                      ; preds = %pascal_string_insert.exit
  %tidp.i46 = getelementptr i8, ptr %34, i64 -8
  %tid.i47 = load i32, ptr %tidp.i46, align 4
  %93 = add i32 %tid.i47, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i49, label %skip_dtor.i48

lookup_desc.i49:                                  ; preds = %do_free.i45
  %idx.i50 = zext nneg i32 %tid.i47 to i64
  %slot.i51 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50
  %desc.i52 = load ptr, ptr %slot.i51, align 8
  %95 = icmp eq ptr %desc.i52, null
  br i1 %95, label %skip_dtor.i48, label %read_dtor.i53

read_dtor.i53:                                    ; preds = %lookup_desc.i49
  %dtorp.i54 = getelementptr inbounds nuw i8, ptr %desc.i52, i64 16
  %dtor.i55 = load ptr, ptr %dtorp.i54, align 8
  %96 = icmp eq ptr %dtor.i55, null
  br i1 %96, label %skip_dtor.i48, label %call_dtor.i56

call_dtor.i56:                                    ; preds = %read_dtor.i53
  tail call void %dtor.i55(ptr nonnull %34)
  br label %skip_dtor.i48

skip_dtor.i48:                                    ; preds = %call_dtor.i56, %read_dtor.i53, %lookup_desc.i49, %do_free.i45
  tail call void @free(ptr %hdr.i42)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %pascal_string_insert.exit, %skip_dtor.i48
  %97 = load ptr, ptr @__bucle.src.1.s, align 8
  %98 = icmp eq ptr %97, null
  br i1 %98, label %write_cstr.exit, label %99

99:                                               ; preds = %bucle_arc_release.exit57
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit57, %99
  %102 = phi ptr [ %101, %99 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit57 ]
  %103 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %102) #22
  %putchar.i = tail call i32 @putchar(i32 10)
  %104 = load ptr, ptr @__bucle.src.1.t, align 8
  %105 = icmp eq ptr %104, null
  br i1 %105, label %write_cstr.exit58, label %106

106:                                              ; preds = %write_cstr.exit
  %107 = getelementptr inbounds nuw i8, ptr %104, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !16
  br label %write_cstr.exit58

write_cstr.exit58:                                ; preds = %write_cstr.exit, %106
  %109 = phi ptr [ %108, %106 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %109) #22
  %putchar.i59 = tail call i32 @putchar(i32 10)
  %111 = load ptr, ptr @__bucle.src.1.s, align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %bucle_arc_release.exit76, label %do_release.i60

do_release.i60:                                   ; preds = %write_cstr.exit58
  %hdr.i61 = getelementptr i8, ptr %111, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 4
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 4
  %113 = icmp eq i64 %rc1.i63, 0
  br i1 %113, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %do_release.i60
  %tidp.i65 = getelementptr i8, ptr %111, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %114 = add i32 %tid.i66, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %116 = icmp eq ptr %desc.i71, null
  br i1 %116, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %117 = icmp eq ptr %dtor.i74, null
  br i1 %117, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %111)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %write_cstr.exit58, %do_release.i60, %skip_dtor.i67
  %118 = load ptr, ptr @__bucle.src.1.t, align 8
  %119 = icmp eq ptr %118, null
  br i1 %119, label %bucle_arc_release.exit93, label %do_release.i77

do_release.i77:                                   ; preds = %bucle_arc_release.exit76
  %hdr.i78 = getelementptr i8, ptr %118, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 4
  %120 = icmp eq i64 %rc1.i80, 0
  br i1 %120, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %do_release.i77
  %tidp.i82 = getelementptr i8, ptr %118, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %121 = add i32 %tid.i83, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %123 = icmp eq ptr %desc.i88, null
  br i1 %123, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %124 = icmp eq ptr %dtor.i91, null
  br i1 %124, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %118)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @free(ptr %hdr.i78)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %do_release.i77, %skip_dtor.i84
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #22
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #24
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %26

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = tail call dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #24
  %22 = icmp eq ptr %21, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

24:                                               ; preds = %20
  %25 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %21, ptr %25, align 8, !tbaa !16
  store i8 0, ptr %21, align 1, !tbaa !21
  br label %26

26:                                               ; preds = %1, %24
  %27 = phi ptr [ %payload.i, %24 ], [ %0, %1 ]
  ret ptr %27
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #22
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !16
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #23
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !16
  store i64 %1, ptr %3, align 8, !tbaa !23
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address_is_null) %1, i64 noundef %2) local_unnamed_addr #14 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %46, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !22
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %46, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !23
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !16
  br label %34

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = icmp slt i64 %23, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #22
  unreachable

27:                                               ; preds = %22
  %28 = load ptr, ptr %24, align 8, !tbaa !16
  %29 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #23
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #22
  unreachable

33:                                               ; preds = %27
  store ptr %30, ptr %24, align 8, !tbaa !16
  store i64 %23, ptr %16, align 8, !tbaa !23
  br label %34

34:                                               ; preds = %19, %33
  %35 = phi ptr [ %21, %19 ], [ %30, %33 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %37 = getelementptr inbounds i8, ptr %35, i64 %15
  %38 = getelementptr inbounds i8, ptr %37, i64 %8
  %39 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %37, i64 %39, i1 false)
  %40 = load ptr, ptr %36, align 8, !tbaa !16
  %41 = getelementptr inbounds i8, ptr %40, i64 %15
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %43, i64 %8, i1 false)
  %44 = load ptr, ptr %36, align 8, !tbaa !16
  %45 = getelementptr inbounds i8, ptr %44, i64 %12
  store i8 0, ptr %45, align 1, !tbaa !21
  store i64 %12, ptr %1, align 8, !tbaa !22
  br label %46

46:                                               ; preds = %34, %7, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %7) #22
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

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

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #19 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %bucle_arc_release.exit, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %1
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %3 = load i64, ptr %hdr.i, align 4
  %4 = icmp eq i64 %3, 1
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_refcount.exit
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !16
  %7 = load i64, ptr %0, align 8, !tbaa !22
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr readonly align 1 %6, i64 %7, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds i8, ptr %11, i64 %7
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 %7, ptr %8, align 8, !tbaa !22
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %14 = add i32 %tid.i, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %16 = icmp eq ptr %desc.i, null
  br i1 %16, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %17 = icmp eq ptr %dtor.i, null
  br i1 %17, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #22
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.17) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.2.19) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.22, ptr noundef nonnull @.str.3.20) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.23, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.28)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #21

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #21

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nofree nounwind }
attributes #22 = { nounwind }
attributes #23 = { allocsize(1) }
attributes #24 = { allocsize(0) }
attributes #25 = { cold noreturn nounwind }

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
