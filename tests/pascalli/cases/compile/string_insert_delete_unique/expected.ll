; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.q = local_unnamed_addr global ptr null
@__bucle.src.4.only = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.15 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.18 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.20 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.21 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.23 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.24 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.15, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 3, ptr %6, align 8, !tbaa !22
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
  %34 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !16
  store i8 33, ptr %36, align 1
  %37 = load ptr, ptr %35, align 8, !tbaa !16
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 0, ptr %38, align 1, !tbaa !21
  store i64 1, ptr %34, align 8, !tbaa !22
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
  tail call void %dtor.i.i(ptr nonnull %40) #24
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
  %62 = tail call i64 @llvm.smin.i64(i64 %60, i64 0)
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %70) #24
  unreachable

74:                                               ; preds = %69
  %75 = load ptr, ptr %71, align 8, !tbaa !16
  %76 = tail call i64 @llvm.umax.i64(i64 %70, i64 1)
  %77 = tail call ptr @realloc(ptr noundef %75, i64 noundef %76) #25
  %78 = icmp eq ptr %77, null
  br i1 %78, label %79, label %80

79:                                               ; preds = %74
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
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
  %103 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %102) #24
  %104 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 16
  %106 = load ptr, ptr %105, align 8, !tbaa !16
  store i8 32, ptr %106, align 1
  %107 = load ptr, ptr %105, align 8, !tbaa !16
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 1
  store i8 0, ptr %108, align 1, !tbaa !21
  store i64 1, ptr %104, align 8, !tbaa !22
  %109 = load ptr, ptr %105, align 8, !tbaa !16
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %109) #24
  %111 = load ptr, ptr @__bucle.src.1.t, align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %write_cstr.exit58, label %113

113:                                              ; preds = %write_cstr.exit
  %114 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !16
  br label %write_cstr.exit58

write_cstr.exit58:                                ; preds = %write_cstr.exit, %113
  %116 = phi ptr [ %115, %113 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %116) #24
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i60 = getelementptr i8, ptr %104, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i60, align 4
  %118 = icmp eq i64 %rc1.i62, 0
  br i1 %118, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %write_cstr.exit58
  %tidp.i64 = getelementptr i8, ptr %104, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %119 = add i32 %tid.i65, -1
  %120 = icmp ult i32 %119, 63
  br i1 %120, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %121 = icmp eq ptr %desc.i70, null
  br i1 %121, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %122 = icmp eq ptr %dtor.i73, null
  br i1 %122, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %104)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @free(ptr %hdr.i60)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %write_cstr.exit58, %skip_dtor.i66
  %123 = load ptr, ptr @__bucle.src.1.s, align 8
  %124 = icmp eq ptr %123, null
  br i1 %124, label %write_cstr.exit93, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit75
  %hdr.i.i76 = getelementptr i8, ptr %123, i64 -16
  %125 = load i64, ptr %hdr.i.i76, align 4
  %126 = icmp eq i64 %125, 1
  br i1 %126, label %140, label %do_release.i.i77

do_release.i.i77:                                 ; preds = %bucle_arc_refcount.exit.i
  %127 = getelementptr inbounds nuw i8, ptr %123, i64 16
  %128 = load ptr, ptr %127, align 8, !tbaa !16
  %129 = load i64, ptr %123, align 8, !tbaa !22
  %130 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %129)
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %132, ptr readonly align 1 %128, i64 %129, i1 false)
  %133 = load ptr, ptr %131, align 8, !tbaa !16
  %134 = getelementptr inbounds i8, ptr %133, i64 %129
  store i8 0, ptr %134, align 1, !tbaa !21
  store i64 %129, ptr %130, align 8, !tbaa !22
  %rc.i.i78 = load i64, ptr %hdr.i.i76, align 8
  %rc1.i.i79 = add i64 %rc.i.i78, -1
  store i64 %rc1.i.i79, ptr %hdr.i.i76, align 8
  %135 = icmp eq i64 %rc1.i.i79, 0
  br i1 %135, label %do_free.i.i80, label %140

do_free.i.i80:                                    ; preds = %do_release.i.i77
  %tidp.i.i81 = getelementptr i8, ptr %123, i64 -8
  %tid.i.i82 = load i32, ptr %tidp.i.i81, align 4
  %136 = add i32 %tid.i.i82, -1
  %137 = icmp ult i32 %136, 63
  br i1 %137, label %lookup_desc.i.i84, label %skip_dtor.i.i83

lookup_desc.i.i84:                                ; preds = %do_free.i.i80
  %idx.i.i85 = zext nneg i32 %tid.i.i82 to i64
  %slot.i.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i85
  %desc.i.i87 = load ptr, ptr %slot.i.i86, align 8
  %138 = icmp eq ptr %desc.i.i87, null
  br i1 %138, label %skip_dtor.i.i83, label %read_dtor.i.i88

read_dtor.i.i88:                                  ; preds = %lookup_desc.i.i84
  %dtorp.i.i89 = getelementptr inbounds nuw i8, ptr %desc.i.i87, i64 16
  %dtor.i.i90 = load ptr, ptr %dtorp.i.i89, align 8
  %139 = icmp eq ptr %dtor.i.i90, null
  br i1 %139, label %skip_dtor.i.i83, label %call_dtor.i.i91

call_dtor.i.i91:                                  ; preds = %read_dtor.i.i88
  tail call void %dtor.i.i90(ptr nonnull %123) #24
  br label %skip_dtor.i.i83

skip_dtor.i.i83:                                  ; preds = %call_dtor.i.i91, %read_dtor.i.i88, %lookup_desc.i.i84, %do_free.i.i80
  tail call void @free(ptr %hdr.i.i76)
  br label %140

140:                                              ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i77, %skip_dtor.i.i83
  %.ph = phi ptr [ %130, %skip_dtor.i.i83 ], [ %130, %do_release.i.i77 ], [ %123, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %141 = load i64, ptr %.ph, align 8, !tbaa !22
  %142 = icmp slt i64 %141, 1
  br i1 %142, label %pascal_string_delete.exit.thread518, label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %140
  %143 = tail call i64 @llvm.umin.i64(i64 %141, i64 2)
  %144 = sub nsw i64 %141, %143
  %145 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %146 = load ptr, ptr %145, align 8, !tbaa !16
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 %143
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %146, ptr nonnull align 1 %147, i64 %144, i1 false)
  %148 = load ptr, ptr %145, align 8, !tbaa !16
  %149 = getelementptr inbounds i8, ptr %148, i64 %144
  store i8 0, ptr %149, align 1, !tbaa !21
  store i64 %144, ptr %.ph, align 8, !tbaa !22
  %.pr = load ptr, ptr @__bucle.src.1.s, align 8
  %150 = icmp eq ptr %.pr, null
  br i1 %150, label %write_cstr.exit93, label %pascal_string_delete.exit.thread518

pascal_string_delete.exit.thread518:              ; preds = %140, %pascal_string_delete.exit
  %151 = phi ptr [ %.pr, %pascal_string_delete.exit ], [ %.ph, %140 ]
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !16
  br label %write_cstr.exit93

write_cstr.exit93:                                ; preds = %bucle_arc_release.exit75, %pascal_string_delete.exit, %pascal_string_delete.exit.thread518
  %154 = phi ptr [ %153, %pascal_string_delete.exit.thread518 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit ], [ @kPascalEmptyStringData, %bucle_arc_release.exit75 ]
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %154) #24
  %156 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 16
  %158 = load ptr, ptr %157, align 8, !tbaa !16
  store i8 32, ptr %158, align 1
  %159 = load ptr, ptr %157, align 8, !tbaa !16
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 1
  store i8 0, ptr %160, align 1, !tbaa !21
  store i64 1, ptr %156, align 8, !tbaa !22
  %161 = load ptr, ptr %157, align 8, !tbaa !16
  %162 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %161) #24
  %163 = load ptr, ptr @__bucle.src.1.t, align 8
  %164 = icmp eq ptr %163, null
  br i1 %164, label %write_cstr.exit94, label %165

165:                                              ; preds = %write_cstr.exit93
  %166 = getelementptr inbounds nuw i8, ptr %163, i64 16
  %167 = load ptr, ptr %166, align 8, !tbaa !16
  br label %write_cstr.exit94

write_cstr.exit94:                                ; preds = %write_cstr.exit93, %165
  %168 = phi ptr [ %167, %165 ], [ @kPascalEmptyStringData, %write_cstr.exit93 ]
  %169 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %168) #24
  %putchar.i95 = tail call i32 @putchar(i32 10)
  %hdr.i97 = getelementptr i8, ptr %156, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %170 = icmp eq i64 %rc1.i99, 0
  br i1 %170, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %write_cstr.exit94
  %tidp.i101 = getelementptr i8, ptr %156, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %171 = add i32 %tid.i102, -1
  %172 = icmp ult i32 %171, 63
  br i1 %172, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %173 = icmp eq ptr %desc.i107, null
  br i1 %173, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %174 = icmp eq ptr %dtor.i110, null
  br i1 %174, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %156)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %write_cstr.exit94, %skip_dtor.i103
  %175 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 16
  %177 = load ptr, ptr %176, align 8, !tbaa !16
  store i16 29040, ptr %177, align 1
  %178 = load ptr, ptr %176, align 8, !tbaa !16
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 2
  store i8 0, ptr %179, align 1, !tbaa !21
  store i64 2, ptr %175, align 8, !tbaa !22
  %hdr.i114 = getelementptr i8, ptr %175, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 8
  %180 = add i64 %rc.i115, 1
  store i64 %180, ptr %hdr.i114, align 8
  %181 = load ptr, ptr @__bucle.src.1.p, align 8
  %182 = icmp eq ptr %181, null
  br i1 %182, label %bucle_arc_release.exit132, label %do_release.i116

do_release.i116:                                  ; preds = %bucle_arc_release.exit112
  %hdr.i117 = getelementptr i8, ptr %181, i64 -16
  %rc.i118 = load i64, ptr %hdr.i117, align 4
  %rc1.i119 = add i64 %rc.i118, -1
  store i64 %rc1.i119, ptr %hdr.i117, align 4
  %183 = icmp eq i64 %rc1.i119, 0
  br i1 %183, label %do_free.i120, label %bucle_arc_release.exit132

do_free.i120:                                     ; preds = %do_release.i116
  %tidp.i121 = getelementptr i8, ptr %181, i64 -8
  %tid.i122 = load i32, ptr %tidp.i121, align 4
  %184 = add i32 %tid.i122, -1
  %185 = icmp ult i32 %184, 63
  br i1 %185, label %lookup_desc.i124, label %skip_dtor.i123

lookup_desc.i124:                                 ; preds = %do_free.i120
  %idx.i125 = zext nneg i32 %tid.i122 to i64
  %slot.i126 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i125
  %desc.i127 = load ptr, ptr %slot.i126, align 8
  %186 = icmp eq ptr %desc.i127, null
  br i1 %186, label %skip_dtor.i123, label %read_dtor.i128

read_dtor.i128:                                   ; preds = %lookup_desc.i124
  %dtorp.i129 = getelementptr inbounds nuw i8, ptr %desc.i127, i64 16
  %dtor.i130 = load ptr, ptr %dtorp.i129, align 8
  %187 = icmp eq ptr %dtor.i130, null
  br i1 %187, label %skip_dtor.i123, label %call_dtor.i131

call_dtor.i131:                                   ; preds = %read_dtor.i128
  tail call void %dtor.i130(ptr nonnull %181)
  br label %skip_dtor.i123

skip_dtor.i123:                                   ; preds = %call_dtor.i131, %read_dtor.i128, %lookup_desc.i124, %do_free.i120
  tail call void @free(ptr %hdr.i117)
  br label %bucle_arc_release.exit132

bucle_arc_release.exit132:                        ; preds = %bucle_arc_release.exit112, %do_release.i116, %skip_dtor.i123
  store ptr %175, ptr @__bucle.src.1.p, align 8
  %rc.i135 = load i64, ptr %hdr.i114, align 4
  %rc1.i136 = add i64 %rc.i135, -1
  store i64 %rc1.i136, ptr %hdr.i114, align 4
  %188 = icmp eq i64 %rc1.i136, 0
  br i1 %188, label %do_free.i137, label %bucle_arc_release.exit149

do_free.i137:                                     ; preds = %bucle_arc_release.exit132
  %tidp.i138 = getelementptr i8, ptr %175, i64 -8
  %tid.i139 = load i32, ptr %tidp.i138, align 4
  %189 = add i32 %tid.i139, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i141, label %skip_dtor.i140

lookup_desc.i141:                                 ; preds = %do_free.i137
  %idx.i142 = zext nneg i32 %tid.i139 to i64
  %slot.i143 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i142
  %desc.i144 = load ptr, ptr %slot.i143, align 8
  %191 = icmp eq ptr %desc.i144, null
  br i1 %191, label %skip_dtor.i140, label %read_dtor.i145

read_dtor.i145:                                   ; preds = %lookup_desc.i141
  %dtorp.i146 = getelementptr inbounds nuw i8, ptr %desc.i144, i64 16
  %dtor.i147 = load ptr, ptr %dtorp.i146, align 8
  %192 = icmp eq ptr %dtor.i147, null
  br i1 %192, label %skip_dtor.i140, label %call_dtor.i148

call_dtor.i148:                                   ; preds = %read_dtor.i145
  tail call void %dtor.i147(ptr nonnull %175)
  br label %skip_dtor.i140

skip_dtor.i140:                                   ; preds = %call_dtor.i148, %read_dtor.i145, %lookup_desc.i141, %do_free.i137
  tail call void @free(ptr %hdr.i114)
  br label %bucle_arc_release.exit149

bucle_arc_release.exit149:                        ; preds = %bucle_arc_release.exit132, %skip_dtor.i140
  %193 = load ptr, ptr @__bucle.src.1.p, align 8
  %194 = icmp eq ptr %193, null
  br i1 %194, label %bucle_arc_retain.exit153, label %do_retain.i150

do_retain.i150:                                   ; preds = %bucle_arc_release.exit149
  %hdr.i151 = getelementptr i8, ptr %193, i64 -16
  %rc.i152 = load i64, ptr %hdr.i151, align 4
  %195 = add i64 %rc.i152, 1
  store i64 %195, ptr %hdr.i151, align 4
  br label %bucle_arc_retain.exit153

bucle_arc_retain.exit153:                         ; preds = %bucle_arc_release.exit149, %do_retain.i150
  %196 = load ptr, ptr @__bucle.src.1.q, align 8
  %197 = icmp eq ptr %196, null
  br i1 %197, label %bucle_arc_release.exit170, label %do_release.i154

do_release.i154:                                  ; preds = %bucle_arc_retain.exit153
  %hdr.i155 = getelementptr i8, ptr %196, i64 -16
  %rc.i156 = load i64, ptr %hdr.i155, align 4
  %rc1.i157 = add i64 %rc.i156, -1
  store i64 %rc1.i157, ptr %hdr.i155, align 4
  %198 = icmp eq i64 %rc1.i157, 0
  br i1 %198, label %do_free.i158, label %bucle_arc_release.exit170

do_free.i158:                                     ; preds = %do_release.i154
  %tidp.i159 = getelementptr i8, ptr %196, i64 -8
  %tid.i160 = load i32, ptr %tidp.i159, align 4
  %199 = add i32 %tid.i160, -1
  %200 = icmp ult i32 %199, 63
  br i1 %200, label %lookup_desc.i162, label %skip_dtor.i161

lookup_desc.i162:                                 ; preds = %do_free.i158
  %idx.i163 = zext nneg i32 %tid.i160 to i64
  %slot.i164 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i163
  %desc.i165 = load ptr, ptr %slot.i164, align 8
  %201 = icmp eq ptr %desc.i165, null
  br i1 %201, label %skip_dtor.i161, label %read_dtor.i166

read_dtor.i166:                                   ; preds = %lookup_desc.i162
  %dtorp.i167 = getelementptr inbounds nuw i8, ptr %desc.i165, i64 16
  %dtor.i168 = load ptr, ptr %dtorp.i167, align 8
  %202 = icmp eq ptr %dtor.i168, null
  br i1 %202, label %skip_dtor.i161, label %call_dtor.i169

call_dtor.i169:                                   ; preds = %read_dtor.i166
  tail call void %dtor.i168(ptr nonnull %196)
  br label %skip_dtor.i161

skip_dtor.i161:                                   ; preds = %call_dtor.i169, %read_dtor.i166, %lookup_desc.i162, %do_free.i158
  tail call void @free(ptr %hdr.i155)
  br label %bucle_arc_release.exit170

bucle_arc_release.exit170:                        ; preds = %bucle_arc_retain.exit153, %do_release.i154, %skip_dtor.i161
  store ptr %193, ptr @__bucle.src.1.q, align 8
  %203 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 16
  %205 = load ptr, ptr %204, align 8, !tbaa !16
  store i8 60, ptr %205, align 1
  %206 = load ptr, ptr %204, align 8, !tbaa !16
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 1
  store i8 0, ptr %207, align 1, !tbaa !21
  store i64 1, ptr %203, align 8, !tbaa !22
  %208 = load ptr, ptr @__bucle.src.1.p, align 8
  %209 = tail call ptr @pascal_string_ensure(ptr %208)
  %hdr.i.i.i = getelementptr i8, ptr %209, i64 -16
  %210 = load i64, ptr %hdr.i.i.i, align 4
  %211 = icmp eq i64 %210, 1
  br i1 %211, label %bucle_string_arc_unique.exit.i, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %bucle_arc_release.exit170
  %212 = getelementptr inbounds nuw i8, ptr %209, i64 16
  %213 = load ptr, ptr %212, align 8, !tbaa !16
  %214 = load i64, ptr %209, align 8, !tbaa !22
  %215 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %214)
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 16
  %217 = load ptr, ptr %216, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %217, ptr readonly align 1 %213, i64 %214, i1 false)
  %218 = load ptr, ptr %216, align 8, !tbaa !16
  %219 = getelementptr inbounds i8, ptr %218, i64 %214
  store i8 0, ptr %219, align 1, !tbaa !21
  store i64 %214, ptr %215, align 8, !tbaa !22
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 8
  %220 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %220, label %do_free.i.i.i, label %bucle_string_arc_unique.exit.i

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %209, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %221 = add i32 %tid.i.i.i, -1
  %222 = icmp ult i32 %221, 63
  br i1 %222, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %223 = icmp eq ptr %desc.i.i.i, null
  br i1 %223, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %224 = icmp eq ptr %dtor.i.i.i, null
  br i1 %224, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %209) #24
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i.i)
  br label %bucle_string_arc_unique.exit.i

bucle_string_arc_unique.exit.i:                   ; preds = %skip_dtor.i.i.i, %do_release.i.i.i, %bucle_arc_release.exit170
  %225 = phi ptr [ %215, %skip_dtor.i.i.i ], [ %209, %bucle_arc_release.exit170 ], [ %215, %do_release.i.i.i ]
  store ptr %225, ptr @__bucle.src.1.p, align 8
  %226 = load i64, ptr %203, align 8, !tbaa !22
  %227 = icmp eq i64 %226, 0
  br i1 %227, label %pascal_string_insert.exit.i, label %228

228:                                              ; preds = %bucle_string_arc_unique.exit.i
  %229 = load i64, ptr %225, align 8, !tbaa !22
  %230 = add i64 %229, %226
  %231 = tail call i64 @llvm.smin.i64(i64 %229, i64 0)
  %232 = getelementptr inbounds nuw i8, ptr %225, i64 8
  %233 = load i64, ptr %232, align 8, !tbaa !23
  %234 = icmp slt i64 %230, %233
  br i1 %234, label %235, label %238

235:                                              ; preds = %228
  %236 = getelementptr inbounds nuw i8, ptr %225, i64 16
  %237 = load ptr, ptr %236, align 8, !tbaa !16
  br label %250

238:                                              ; preds = %228
  %239 = add i64 %230, 16
  %240 = getelementptr inbounds nuw i8, ptr %225, i64 16
  %241 = icmp slt i64 %239, 0
  br i1 %241, label %242, label %243

242:                                              ; preds = %238
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %239) #24
  unreachable

243:                                              ; preds = %238
  %244 = load ptr, ptr %240, align 8, !tbaa !16
  %245 = tail call i64 @llvm.umax.i64(i64 %239, i64 1)
  %246 = tail call ptr @realloc(ptr noundef %244, i64 noundef %245) #25
  %247 = icmp eq ptr %246, null
  br i1 %247, label %248, label %249

248:                                              ; preds = %243
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

249:                                              ; preds = %243
  store ptr %246, ptr %240, align 8, !tbaa !16
  store i64 %239, ptr %232, align 8, !tbaa !23
  br label %250

250:                                              ; preds = %249, %235
  %251 = phi ptr [ %237, %235 ], [ %246, %249 ]
  %252 = getelementptr inbounds nuw i8, ptr %225, i64 16
  %253 = getelementptr inbounds i8, ptr %251, i64 %231
  %254 = getelementptr inbounds i8, ptr %253, i64 %226
  %255 = sub i64 %229, %231
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %254, ptr align 1 %253, i64 %255, i1 false)
  %256 = load ptr, ptr %252, align 8, !tbaa !16
  %257 = getelementptr inbounds i8, ptr %256, i64 %231
  %258 = load ptr, ptr %204, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %257, ptr align 1 %258, i64 %226, i1 false)
  %259 = load ptr, ptr %252, align 8, !tbaa !16
  %260 = getelementptr inbounds i8, ptr %259, i64 %230
  store i8 0, ptr %260, align 1, !tbaa !21
  store i64 %230, ptr %225, align 8, !tbaa !22
  br label %pascal_string_insert.exit.i

pascal_string_insert.exit.i:                      ; preds = %250, %bucle_string_arc_unique.exit.i
  %hdr.i.i171 = getelementptr i8, ptr %203, i64 -16
  %rc.i.i172 = load i64, ptr %hdr.i.i171, align 4
  %rc1.i.i173 = add i64 %rc.i.i172, -1
  store i64 %rc1.i.i173, ptr %hdr.i.i171, align 4
  %261 = icmp eq i64 %rc1.i.i173, 0
  br i1 %261, label %do_free.i.i174, label %__bucle.src.4.bump.exit

do_free.i.i174:                                   ; preds = %pascal_string_insert.exit.i
  %tidp.i.i175 = getelementptr i8, ptr %203, i64 -8
  %tid.i.i176 = load i32, ptr %tidp.i.i175, align 4
  %262 = add i32 %tid.i.i176, -1
  %263 = icmp ult i32 %262, 63
  br i1 %263, label %lookup_desc.i.i178, label %skip_dtor.i.i177

lookup_desc.i.i178:                               ; preds = %do_free.i.i174
  %idx.i.i179 = zext nneg i32 %tid.i.i176 to i64
  %slot.i.i180 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i179
  %desc.i.i181 = load ptr, ptr %slot.i.i180, align 8
  %264 = icmp eq ptr %desc.i.i181, null
  br i1 %264, label %skip_dtor.i.i177, label %read_dtor.i.i182

read_dtor.i.i182:                                 ; preds = %lookup_desc.i.i178
  %dtorp.i.i183 = getelementptr inbounds nuw i8, ptr %desc.i.i181, i64 16
  %dtor.i.i184 = load ptr, ptr %dtorp.i.i183, align 8
  %265 = icmp eq ptr %dtor.i.i184, null
  br i1 %265, label %skip_dtor.i.i177, label %call_dtor.i.i185

call_dtor.i.i185:                                 ; preds = %read_dtor.i.i182
  tail call void %dtor.i.i184(ptr nonnull %203)
  br label %skip_dtor.i.i177

skip_dtor.i.i177:                                 ; preds = %call_dtor.i.i185, %read_dtor.i.i182, %lookup_desc.i.i178, %do_free.i.i174
  tail call void @free(ptr %hdr.i.i171)
  br label %__bucle.src.4.bump.exit

__bucle.src.4.bump.exit:                          ; preds = %pascal_string_insert.exit.i, %skip_dtor.i.i177
  %266 = load ptr, ptr @__bucle.src.1.p, align 8
  %267 = icmp eq ptr %266, null
  br i1 %267, label %write_cstr.exit186, label %268

268:                                              ; preds = %__bucle.src.4.bump.exit
  %269 = getelementptr inbounds nuw i8, ptr %266, i64 16
  %270 = load ptr, ptr %269, align 8, !tbaa !16
  br label %write_cstr.exit186

write_cstr.exit186:                               ; preds = %__bucle.src.4.bump.exit, %268
  %271 = phi ptr [ %270, %268 ], [ @kPascalEmptyStringData, %__bucle.src.4.bump.exit ]
  %272 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %271) #24
  %273 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !16
  store i8 32, ptr %275, align 1
  %276 = load ptr, ptr %274, align 8, !tbaa !16
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 1
  store i8 0, ptr %277, align 1, !tbaa !21
  store i64 1, ptr %273, align 8, !tbaa !22
  %278 = load ptr, ptr %274, align 8, !tbaa !16
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %278) #24
  %280 = load ptr, ptr @__bucle.src.1.q, align 8
  %281 = icmp eq ptr %280, null
  br i1 %281, label %write_cstr.exit187, label %282

282:                                              ; preds = %write_cstr.exit186
  %283 = getelementptr inbounds nuw i8, ptr %280, i64 16
  %284 = load ptr, ptr %283, align 8, !tbaa !16
  br label %write_cstr.exit187

write_cstr.exit187:                               ; preds = %write_cstr.exit186, %282
  %285 = phi ptr [ %284, %282 ], [ @kPascalEmptyStringData, %write_cstr.exit186 ]
  %286 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %285) #24
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %hdr.i190 = getelementptr i8, ptr %273, i64 -16
  %rc.i191 = load i64, ptr %hdr.i190, align 4
  %rc1.i192 = add i64 %rc.i191, -1
  store i64 %rc1.i192, ptr %hdr.i190, align 4
  %287 = icmp eq i64 %rc1.i192, 0
  br i1 %287, label %do_free.i193, label %bucle_arc_release.exit205

do_free.i193:                                     ; preds = %write_cstr.exit187
  %tidp.i194 = getelementptr i8, ptr %273, i64 -8
  %tid.i195 = load i32, ptr %tidp.i194, align 4
  %288 = add i32 %tid.i195, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i197, label %skip_dtor.i196

lookup_desc.i197:                                 ; preds = %do_free.i193
  %idx.i198 = zext nneg i32 %tid.i195 to i64
  %slot.i199 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i198
  %desc.i200 = load ptr, ptr %slot.i199, align 8
  %290 = icmp eq ptr %desc.i200, null
  br i1 %290, label %skip_dtor.i196, label %read_dtor.i201

read_dtor.i201:                                   ; preds = %lookup_desc.i197
  %dtorp.i202 = getelementptr inbounds nuw i8, ptr %desc.i200, i64 16
  %dtor.i203 = load ptr, ptr %dtorp.i202, align 8
  %291 = icmp eq ptr %dtor.i203, null
  br i1 %291, label %skip_dtor.i196, label %call_dtor.i204

call_dtor.i204:                                   ; preds = %read_dtor.i201
  tail call void %dtor.i203(ptr nonnull %273)
  br label %skip_dtor.i196

skip_dtor.i196:                                   ; preds = %call_dtor.i204, %read_dtor.i201, %lookup_desc.i197, %do_free.i193
  tail call void @free(ptr %hdr.i190)
  br label %bucle_arc_release.exit205

bucle_arc_release.exit205:                        ; preds = %write_cstr.exit187, %skip_dtor.i196
  %292 = load ptr, ptr @__bucle.src.1.t, align 8
  %293 = icmp eq ptr %292, null
  br i1 %293, label %bucle_arc_retain.exit209, label %do_retain.i206

do_retain.i206:                                   ; preds = %bucle_arc_release.exit205
  %hdr.i207 = getelementptr i8, ptr %292, i64 -16
  %rc.i208 = load i64, ptr %hdr.i207, align 4
  %294 = add i64 %rc.i208, 1
  store i64 %294, ptr %hdr.i207, align 4
  br label %bucle_arc_retain.exit209

bucle_arc_retain.exit209:                         ; preds = %bucle_arc_release.exit205, %do_retain.i206
  %295 = load ptr, ptr @__bucle.src.1.a, align 8
  %296 = icmp eq ptr %295, null
  br i1 %296, label %bucle_arc_release.exit226, label %do_release.i210

do_release.i210:                                  ; preds = %bucle_arc_retain.exit209
  %hdr.i211 = getelementptr i8, ptr %295, i64 -16
  %rc.i212 = load i64, ptr %hdr.i211, align 4
  %rc1.i213 = add i64 %rc.i212, -1
  store i64 %rc1.i213, ptr %hdr.i211, align 4
  %297 = icmp eq i64 %rc1.i213, 0
  br i1 %297, label %do_free.i214, label %bucle_arc_release.exit226

do_free.i214:                                     ; preds = %do_release.i210
  %tidp.i215 = getelementptr i8, ptr %295, i64 -8
  %tid.i216 = load i32, ptr %tidp.i215, align 4
  %298 = add i32 %tid.i216, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i218, label %skip_dtor.i217

lookup_desc.i218:                                 ; preds = %do_free.i214
  %idx.i219 = zext nneg i32 %tid.i216 to i64
  %slot.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i219
  %desc.i221 = load ptr, ptr %slot.i220, align 8
  %300 = icmp eq ptr %desc.i221, null
  br i1 %300, label %skip_dtor.i217, label %read_dtor.i222

read_dtor.i222:                                   ; preds = %lookup_desc.i218
  %dtorp.i223 = getelementptr inbounds nuw i8, ptr %desc.i221, i64 16
  %dtor.i224 = load ptr, ptr %dtorp.i223, align 8
  %301 = icmp eq ptr %dtor.i224, null
  br i1 %301, label %skip_dtor.i217, label %call_dtor.i225

call_dtor.i225:                                   ; preds = %read_dtor.i222
  tail call void %dtor.i224(ptr nonnull %295)
  br label %skip_dtor.i217

skip_dtor.i217:                                   ; preds = %call_dtor.i225, %read_dtor.i222, %lookup_desc.i218, %do_free.i214
  tail call void @free(ptr %hdr.i211)
  br label %bucle_arc_release.exit226

bucle_arc_release.exit226:                        ; preds = %bucle_arc_retain.exit209, %do_release.i210, %skip_dtor.i217
  store ptr %292, ptr @__bucle.src.1.a, align 8
  %302 = load ptr, ptr @__bucle.src.1.t, align 8
  %303 = icmp eq ptr %302, null
  br i1 %303, label %bucle_arc_retain.exit230, label %do_retain.i227

do_retain.i227:                                   ; preds = %bucle_arc_release.exit226
  %hdr.i228 = getelementptr i8, ptr %302, i64 -16
  %rc.i229 = load i64, ptr %hdr.i228, align 4
  %304 = add i64 %rc.i229, 1
  store i64 %304, ptr %hdr.i228, align 4
  br label %bucle_arc_retain.exit230

bucle_arc_retain.exit230:                         ; preds = %bucle_arc_release.exit226, %do_retain.i227
  %305 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %306 = icmp eq ptr %305, null
  br i1 %306, label %bucle_arc_release.exit247, label %do_release.i231

do_release.i231:                                  ; preds = %bucle_arc_retain.exit230
  %hdr.i232 = getelementptr i8, ptr %305, i64 -16
  %rc.i233 = load i64, ptr %hdr.i232, align 4
  %rc1.i234 = add i64 %rc.i233, -1
  store i64 %rc1.i234, ptr %hdr.i232, align 4
  %307 = icmp eq i64 %rc1.i234, 0
  br i1 %307, label %do_free.i235, label %bucle_arc_release.exit247

do_free.i235:                                     ; preds = %do_release.i231
  %tidp.i236 = getelementptr i8, ptr %305, i64 -8
  %tid.i237 = load i32, ptr %tidp.i236, align 4
  %308 = add i32 %tid.i237, -1
  %309 = icmp ult i32 %308, 63
  br i1 %309, label %lookup_desc.i239, label %skip_dtor.i238

lookup_desc.i239:                                 ; preds = %do_free.i235
  %idx.i240 = zext nneg i32 %tid.i237 to i64
  %slot.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i240
  %desc.i242 = load ptr, ptr %slot.i241, align 8
  %310 = icmp eq ptr %desc.i242, null
  br i1 %310, label %skip_dtor.i238, label %read_dtor.i243

read_dtor.i243:                                   ; preds = %lookup_desc.i239
  %dtorp.i244 = getelementptr inbounds nuw i8, ptr %desc.i242, i64 16
  %dtor.i245 = load ptr, ptr %dtorp.i244, align 8
  %311 = icmp eq ptr %dtor.i245, null
  br i1 %311, label %skip_dtor.i238, label %call_dtor.i246

call_dtor.i246:                                   ; preds = %read_dtor.i243
  tail call void %dtor.i245(ptr nonnull %305)
  br label %skip_dtor.i238

skip_dtor.i238:                                   ; preds = %call_dtor.i246, %read_dtor.i243, %lookup_desc.i239, %do_free.i235
  tail call void @free(ptr %hdr.i232)
  br label %bucle_arc_release.exit247

bucle_arc_release.exit247:                        ; preds = %bucle_arc_retain.exit230, %do_release.i231, %skip_dtor.i238
  store ptr %302, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %312 = load ptr, ptr @__bucle.src.1.t, align 8
  %313 = icmp eq ptr %312, null
  br i1 %313, label %write_cstr.exit267, label %bucle_arc_refcount.exit.i248

bucle_arc_refcount.exit.i248:                     ; preds = %bucle_arc_release.exit247
  %hdr.i.i249 = getelementptr i8, ptr %312, i64 -16
  %314 = load i64, ptr %hdr.i.i249, align 4
  %315 = icmp eq i64 %314, 1
  br i1 %315, label %329, label %do_release.i.i250

do_release.i.i250:                                ; preds = %bucle_arc_refcount.exit.i248
  %316 = getelementptr inbounds nuw i8, ptr %312, i64 16
  %317 = load ptr, ptr %316, align 8, !tbaa !16
  %318 = load i64, ptr %312, align 8, !tbaa !22
  %319 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %318)
  %320 = getelementptr inbounds nuw i8, ptr %319, i64 16
  %321 = load ptr, ptr %320, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %321, ptr readonly align 1 %317, i64 %318, i1 false)
  %322 = load ptr, ptr %320, align 8, !tbaa !16
  %323 = getelementptr inbounds i8, ptr %322, i64 %318
  store i8 0, ptr %323, align 1, !tbaa !21
  store i64 %318, ptr %319, align 8, !tbaa !22
  %rc.i.i251 = load i64, ptr %hdr.i.i249, align 8
  %rc1.i.i252 = add i64 %rc.i.i251, -1
  store i64 %rc1.i.i252, ptr %hdr.i.i249, align 8
  %324 = icmp eq i64 %rc1.i.i252, 0
  br i1 %324, label %do_free.i.i253, label %329

do_free.i.i253:                                   ; preds = %do_release.i.i250
  %tidp.i.i254 = getelementptr i8, ptr %312, i64 -8
  %tid.i.i255 = load i32, ptr %tidp.i.i254, align 4
  %325 = add i32 %tid.i.i255, -1
  %326 = icmp ult i32 %325, 63
  br i1 %326, label %lookup_desc.i.i257, label %skip_dtor.i.i256

lookup_desc.i.i257:                               ; preds = %do_free.i.i253
  %idx.i.i258 = zext nneg i32 %tid.i.i255 to i64
  %slot.i.i259 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i258
  %desc.i.i260 = load ptr, ptr %slot.i.i259, align 8
  %327 = icmp eq ptr %desc.i.i260, null
  br i1 %327, label %skip_dtor.i.i256, label %read_dtor.i.i261

read_dtor.i.i261:                                 ; preds = %lookup_desc.i.i257
  %dtorp.i.i262 = getelementptr inbounds nuw i8, ptr %desc.i.i260, i64 16
  %dtor.i.i263 = load ptr, ptr %dtorp.i.i262, align 8
  %328 = icmp eq ptr %dtor.i.i263, null
  br i1 %328, label %skip_dtor.i.i256, label %call_dtor.i.i264

call_dtor.i.i264:                                 ; preds = %read_dtor.i.i261
  tail call void %dtor.i.i263(ptr nonnull %312) #24
  br label %skip_dtor.i.i256

skip_dtor.i.i256:                                 ; preds = %call_dtor.i.i264, %read_dtor.i.i261, %lookup_desc.i.i257, %do_free.i.i253
  tail call void @free(ptr %hdr.i.i249)
  br label %329

329:                                              ; preds = %bucle_arc_refcount.exit.i248, %do_release.i.i250, %skip_dtor.i.i256
  %.ph519 = phi ptr [ %319, %skip_dtor.i.i256 ], [ %319, %do_release.i.i250 ], [ %312, %bucle_arc_refcount.exit.i248 ]
  store ptr %.ph519, ptr @__bucle.src.1.t, align 8
  %330 = load i64, ptr %.ph519, align 8, !tbaa !22
  %331 = icmp slt i64 %330, 1
  br i1 %331, label %pascal_string_delete.exit266.thread521, label %pascal_string_delete.exit266

pascal_string_delete.exit266:                     ; preds = %329
  %332 = add nsw i64 %330, -1
  %333 = getelementptr inbounds nuw i8, ptr %.ph519, i64 16
  %334 = load ptr, ptr %333, align 8, !tbaa !16
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %334, ptr nonnull align 1 %335, i64 %332, i1 false)
  %336 = load ptr, ptr %333, align 8, !tbaa !16
  %337 = getelementptr inbounds nuw i8, ptr %336, i64 %332
  store i8 0, ptr %337, align 1, !tbaa !21
  store i64 %332, ptr %.ph519, align 8, !tbaa !22
  %.pr520 = load ptr, ptr @__bucle.src.1.t, align 8
  %338 = icmp eq ptr %.pr520, null
  br i1 %338, label %write_cstr.exit267, label %pascal_string_delete.exit266.thread521

pascal_string_delete.exit266.thread521:           ; preds = %329, %pascal_string_delete.exit266
  %339 = phi ptr [ %.pr520, %pascal_string_delete.exit266 ], [ %.ph519, %329 ]
  %340 = getelementptr inbounds nuw i8, ptr %339, i64 16
  %341 = load ptr, ptr %340, align 8, !tbaa !16
  br label %write_cstr.exit267

write_cstr.exit267:                               ; preds = %bucle_arc_release.exit247, %pascal_string_delete.exit266, %pascal_string_delete.exit266.thread521
  %342 = phi ptr [ %341, %pascal_string_delete.exit266.thread521 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit266 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit247 ]
  %343 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %342) #24
  %344 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %345 = getelementptr inbounds nuw i8, ptr %344, i64 16
  %346 = load ptr, ptr %345, align 8, !tbaa !16
  store i8 32, ptr %346, align 1
  %347 = load ptr, ptr %345, align 8, !tbaa !16
  %348 = getelementptr inbounds nuw i8, ptr %347, i64 1
  store i8 0, ptr %348, align 1, !tbaa !21
  store i64 1, ptr %344, align 8, !tbaa !22
  %349 = load ptr, ptr %345, align 8, !tbaa !16
  %350 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %349) #24
  %351 = load ptr, ptr @__bucle.src.1.a, align 8
  %352 = icmp eq ptr %351, null
  br i1 %352, label %write_cstr.exit268, label %353

353:                                              ; preds = %write_cstr.exit267
  %354 = getelementptr inbounds nuw i8, ptr %351, i64 16
  %355 = load ptr, ptr %354, align 8, !tbaa !16
  br label %write_cstr.exit268

write_cstr.exit268:                               ; preds = %write_cstr.exit267, %353
  %356 = phi ptr [ %355, %353 ], [ @kPascalEmptyStringData, %write_cstr.exit267 ]
  %357 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %356) #24
  %358 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %359 = getelementptr inbounds nuw i8, ptr %358, i64 16
  %360 = load ptr, ptr %359, align 8, !tbaa !16
  store i8 32, ptr %360, align 1
  %361 = load ptr, ptr %359, align 8, !tbaa !16
  %362 = getelementptr inbounds nuw i8, ptr %361, i64 1
  store i8 0, ptr %362, align 1, !tbaa !21
  store i64 1, ptr %358, align 8, !tbaa !22
  %363 = load ptr, ptr %359, align 8, !tbaa !16
  %364 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %363) #24
  %365 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %366 = icmp eq ptr %365, null
  br i1 %366, label %write_cstr.exit269, label %367

367:                                              ; preds = %write_cstr.exit268
  %368 = getelementptr inbounds nuw i8, ptr %365, i64 16
  %369 = load ptr, ptr %368, align 8, !tbaa !16
  br label %write_cstr.exit269

write_cstr.exit269:                               ; preds = %write_cstr.exit268, %367
  %370 = phi ptr [ %369, %367 ], [ @kPascalEmptyStringData, %write_cstr.exit268 ]
  %371 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %370) #24
  %putchar.i270 = tail call i32 @putchar(i32 10)
  %hdr.i272 = getelementptr i8, ptr %358, i64 -16
  %rc.i273 = load i64, ptr %hdr.i272, align 4
  %rc1.i274 = add i64 %rc.i273, -1
  store i64 %rc1.i274, ptr %hdr.i272, align 4
  %372 = icmp eq i64 %rc1.i274, 0
  br i1 %372, label %do_free.i275, label %bucle_arc_release.exit287

do_free.i275:                                     ; preds = %write_cstr.exit269
  %tidp.i276 = getelementptr i8, ptr %358, i64 -8
  %tid.i277 = load i32, ptr %tidp.i276, align 4
  %373 = add i32 %tid.i277, -1
  %374 = icmp ult i32 %373, 63
  br i1 %374, label %lookup_desc.i279, label %skip_dtor.i278

lookup_desc.i279:                                 ; preds = %do_free.i275
  %idx.i280 = zext nneg i32 %tid.i277 to i64
  %slot.i281 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i280
  %desc.i282 = load ptr, ptr %slot.i281, align 8
  %375 = icmp eq ptr %desc.i282, null
  br i1 %375, label %skip_dtor.i278, label %read_dtor.i283

read_dtor.i283:                                   ; preds = %lookup_desc.i279
  %dtorp.i284 = getelementptr inbounds nuw i8, ptr %desc.i282, i64 16
  %dtor.i285 = load ptr, ptr %dtorp.i284, align 8
  %376 = icmp eq ptr %dtor.i285, null
  br i1 %376, label %skip_dtor.i278, label %call_dtor.i286

call_dtor.i286:                                   ; preds = %read_dtor.i283
  tail call void %dtor.i285(ptr nonnull %358)
  br label %skip_dtor.i278

skip_dtor.i278:                                   ; preds = %call_dtor.i286, %read_dtor.i283, %lookup_desc.i279, %do_free.i275
  tail call void @free(ptr %hdr.i272)
  br label %bucle_arc_release.exit287

bucle_arc_release.exit287:                        ; preds = %write_cstr.exit269, %skip_dtor.i278
  %hdr.i289 = getelementptr i8, ptr %344, i64 -16
  %rc.i290 = load i64, ptr %hdr.i289, align 4
  %rc1.i291 = add i64 %rc.i290, -1
  store i64 %rc1.i291, ptr %hdr.i289, align 4
  %377 = icmp eq i64 %rc1.i291, 0
  br i1 %377, label %do_free.i292, label %bucle_arc_release.exit304

do_free.i292:                                     ; preds = %bucle_arc_release.exit287
  %tidp.i293 = getelementptr i8, ptr %344, i64 -8
  %tid.i294 = load i32, ptr %tidp.i293, align 4
  %378 = add i32 %tid.i294, -1
  %379 = icmp ult i32 %378, 63
  br i1 %379, label %lookup_desc.i296, label %skip_dtor.i295

lookup_desc.i296:                                 ; preds = %do_free.i292
  %idx.i297 = zext nneg i32 %tid.i294 to i64
  %slot.i298 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i297
  %desc.i299 = load ptr, ptr %slot.i298, align 8
  %380 = icmp eq ptr %desc.i299, null
  br i1 %380, label %skip_dtor.i295, label %read_dtor.i300

read_dtor.i300:                                   ; preds = %lookup_desc.i296
  %dtorp.i301 = getelementptr inbounds nuw i8, ptr %desc.i299, i64 16
  %dtor.i302 = load ptr, ptr %dtorp.i301, align 8
  %381 = icmp eq ptr %dtor.i302, null
  br i1 %381, label %skip_dtor.i295, label %call_dtor.i303

call_dtor.i303:                                   ; preds = %read_dtor.i300
  tail call void %dtor.i302(ptr nonnull %344)
  br label %skip_dtor.i295

skip_dtor.i295:                                   ; preds = %call_dtor.i303, %read_dtor.i300, %lookup_desc.i296, %do_free.i292
  tail call void @free(ptr %hdr.i289)
  br label %bucle_arc_release.exit304

bucle_arc_release.exit304:                        ; preds = %bucle_arc_release.exit287, %skip_dtor.i295
  %382 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 16
  %384 = load ptr, ptr %383, align 8, !tbaa !16
  store i32 1869377395, ptr %384, align 1
  %385 = load ptr, ptr %383, align 8, !tbaa !16
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 4
  store i8 0, ptr %386, align 1, !tbaa !21
  store i64 4, ptr %382, align 8, !tbaa !22
  %hdr.i306 = getelementptr i8, ptr %382, i64 -16
  %rc.i307 = load i64, ptr %hdr.i306, align 8
  %387 = add i64 %rc.i307, 1
  store i64 %387, ptr %hdr.i306, align 8
  %388 = load ptr, ptr @__bucle.src.4.only, align 8
  %389 = icmp eq ptr %388, null
  br i1 %389, label %bucle_arc_release.exit324, label %do_release.i308

do_release.i308:                                  ; preds = %bucle_arc_release.exit304
  %hdr.i309 = getelementptr i8, ptr %388, i64 -16
  %rc.i310 = load i64, ptr %hdr.i309, align 4
  %rc1.i311 = add i64 %rc.i310, -1
  store i64 %rc1.i311, ptr %hdr.i309, align 4
  %390 = icmp eq i64 %rc1.i311, 0
  br i1 %390, label %do_free.i312, label %bucle_arc_release.exit324

do_free.i312:                                     ; preds = %do_release.i308
  %tidp.i313 = getelementptr i8, ptr %388, i64 -8
  %tid.i314 = load i32, ptr %tidp.i313, align 4
  %391 = add i32 %tid.i314, -1
  %392 = icmp ult i32 %391, 63
  br i1 %392, label %lookup_desc.i316, label %skip_dtor.i315

lookup_desc.i316:                                 ; preds = %do_free.i312
  %idx.i317 = zext nneg i32 %tid.i314 to i64
  %slot.i318 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i317
  %desc.i319 = load ptr, ptr %slot.i318, align 8
  %393 = icmp eq ptr %desc.i319, null
  br i1 %393, label %skip_dtor.i315, label %read_dtor.i320

read_dtor.i320:                                   ; preds = %lookup_desc.i316
  %dtorp.i321 = getelementptr inbounds nuw i8, ptr %desc.i319, i64 16
  %dtor.i322 = load ptr, ptr %dtorp.i321, align 8
  %394 = icmp eq ptr %dtor.i322, null
  br i1 %394, label %skip_dtor.i315, label %call_dtor.i323

call_dtor.i323:                                   ; preds = %read_dtor.i320
  tail call void %dtor.i322(ptr nonnull %388)
  br label %skip_dtor.i315

skip_dtor.i315:                                   ; preds = %call_dtor.i323, %read_dtor.i320, %lookup_desc.i316, %do_free.i312
  tail call void @free(ptr %hdr.i309)
  br label %bucle_arc_release.exit324

bucle_arc_release.exit324:                        ; preds = %bucle_arc_release.exit304, %do_release.i308, %skip_dtor.i315
  store ptr %382, ptr @__bucle.src.4.only, align 8
  %rc.i327 = load i64, ptr %hdr.i306, align 4
  %rc1.i328 = add i64 %rc.i327, -1
  store i64 %rc1.i328, ptr %hdr.i306, align 4
  %395 = icmp eq i64 %rc1.i328, 0
  br i1 %395, label %do_free.i329, label %bucle_arc_release.exit341

do_free.i329:                                     ; preds = %bucle_arc_release.exit324
  %tidp.i330 = getelementptr i8, ptr %382, i64 -8
  %tid.i331 = load i32, ptr %tidp.i330, align 4
  %396 = add i32 %tid.i331, -1
  %397 = icmp ult i32 %396, 63
  br i1 %397, label %lookup_desc.i333, label %skip_dtor.i332

lookup_desc.i333:                                 ; preds = %do_free.i329
  %idx.i334 = zext nneg i32 %tid.i331 to i64
  %slot.i335 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i334
  %desc.i336 = load ptr, ptr %slot.i335, align 8
  %398 = icmp eq ptr %desc.i336, null
  br i1 %398, label %skip_dtor.i332, label %read_dtor.i337

read_dtor.i337:                                   ; preds = %lookup_desc.i333
  %dtorp.i338 = getelementptr inbounds nuw i8, ptr %desc.i336, i64 16
  %dtor.i339 = load ptr, ptr %dtorp.i338, align 8
  %399 = icmp eq ptr %dtor.i339, null
  br i1 %399, label %skip_dtor.i332, label %call_dtor.i340

call_dtor.i340:                                   ; preds = %read_dtor.i337
  tail call void %dtor.i339(ptr nonnull %382)
  br label %skip_dtor.i332

skip_dtor.i332:                                   ; preds = %call_dtor.i340, %read_dtor.i337, %lookup_desc.i333, %do_free.i329
  tail call void @free(ptr %hdr.i306)
  br label %bucle_arc_release.exit341

bucle_arc_release.exit341:                        ; preds = %bucle_arc_release.exit324, %skip_dtor.i332
  %400 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 16
  %402 = load ptr, ptr %401, align 8, !tbaa !16
  store i8 43, ptr %402, align 1
  %403 = load ptr, ptr %401, align 8, !tbaa !16
  %404 = getelementptr inbounds nuw i8, ptr %403, i64 1
  store i8 0, ptr %404, align 1, !tbaa !21
  store i64 1, ptr %400, align 8, !tbaa !22
  %405 = load ptr, ptr @__bucle.src.4.only, align 8
  %406 = tail call ptr @pascal_string_ensure(ptr %405)
  %hdr.i.i343 = getelementptr i8, ptr %406, i64 -16
  %407 = load i64, ptr %hdr.i.i343, align 4
  %408 = icmp eq i64 %407, 1
  br i1 %408, label %bucle_string_arc_unique.exit359, label %do_release.i.i344

do_release.i.i344:                                ; preds = %bucle_arc_release.exit341
  %409 = getelementptr inbounds nuw i8, ptr %406, i64 16
  %410 = load ptr, ptr %409, align 8, !tbaa !16
  %411 = load i64, ptr %406, align 8, !tbaa !22
  %412 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %411)
  %413 = getelementptr inbounds nuw i8, ptr %412, i64 16
  %414 = load ptr, ptr %413, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %414, ptr readonly align 1 %410, i64 %411, i1 false)
  %415 = load ptr, ptr %413, align 8, !tbaa !16
  %416 = getelementptr inbounds i8, ptr %415, i64 %411
  store i8 0, ptr %416, align 1, !tbaa !21
  store i64 %411, ptr %412, align 8, !tbaa !22
  %rc.i.i345 = load i64, ptr %hdr.i.i343, align 8
  %rc1.i.i346 = add i64 %rc.i.i345, -1
  store i64 %rc1.i.i346, ptr %hdr.i.i343, align 8
  %417 = icmp eq i64 %rc1.i.i346, 0
  br i1 %417, label %do_free.i.i347, label %bucle_string_arc_unique.exit359

do_free.i.i347:                                   ; preds = %do_release.i.i344
  %tidp.i.i348 = getelementptr i8, ptr %406, i64 -8
  %tid.i.i349 = load i32, ptr %tidp.i.i348, align 4
  %418 = add i32 %tid.i.i349, -1
  %419 = icmp ult i32 %418, 63
  br i1 %419, label %lookup_desc.i.i351, label %skip_dtor.i.i350

lookup_desc.i.i351:                               ; preds = %do_free.i.i347
  %idx.i.i352 = zext nneg i32 %tid.i.i349 to i64
  %slot.i.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i352
  %desc.i.i354 = load ptr, ptr %slot.i.i353, align 8
  %420 = icmp eq ptr %desc.i.i354, null
  br i1 %420, label %skip_dtor.i.i350, label %read_dtor.i.i355

read_dtor.i.i355:                                 ; preds = %lookup_desc.i.i351
  %dtorp.i.i356 = getelementptr inbounds nuw i8, ptr %desc.i.i354, i64 16
  %dtor.i.i357 = load ptr, ptr %dtorp.i.i356, align 8
  %421 = icmp eq ptr %dtor.i.i357, null
  br i1 %421, label %skip_dtor.i.i350, label %call_dtor.i.i358

call_dtor.i.i358:                                 ; preds = %read_dtor.i.i355
  tail call void %dtor.i.i357(ptr nonnull %406) #24
  br label %skip_dtor.i.i350

skip_dtor.i.i350:                                 ; preds = %call_dtor.i.i358, %read_dtor.i.i355, %lookup_desc.i.i351, %do_free.i.i347
  tail call void @free(ptr %hdr.i.i343)
  br label %bucle_string_arc_unique.exit359

bucle_string_arc_unique.exit359:                  ; preds = %bucle_arc_release.exit341, %do_release.i.i344, %skip_dtor.i.i350
  %422 = phi ptr [ %412, %skip_dtor.i.i350 ], [ %406, %bucle_arc_release.exit341 ], [ %412, %do_release.i.i344 ]
  store ptr %422, ptr @__bucle.src.4.only, align 8
  %423 = load i64, ptr %400, align 8, !tbaa !22
  %424 = icmp eq i64 %423, 0
  br i1 %424, label %pascal_string_insert.exit360, label %425

425:                                              ; preds = %bucle_string_arc_unique.exit359
  %426 = load i64, ptr %422, align 8, !tbaa !22
  %427 = add i64 %426, %423
  %428 = tail call i64 @llvm.smin.i64(i64 %426, i64 4)
  %429 = getelementptr inbounds nuw i8, ptr %422, i64 8
  %430 = load i64, ptr %429, align 8, !tbaa !23
  %431 = icmp slt i64 %427, %430
  br i1 %431, label %432, label %435

432:                                              ; preds = %425
  %433 = getelementptr inbounds nuw i8, ptr %422, i64 16
  %434 = load ptr, ptr %433, align 8, !tbaa !16
  br label %447

435:                                              ; preds = %425
  %436 = add i64 %427, 16
  %437 = getelementptr inbounds nuw i8, ptr %422, i64 16
  %438 = icmp slt i64 %436, 0
  br i1 %438, label %439, label %440

439:                                              ; preds = %435
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %436) #24
  unreachable

440:                                              ; preds = %435
  %441 = load ptr, ptr %437, align 8, !tbaa !16
  %442 = tail call i64 @llvm.umax.i64(i64 %436, i64 1)
  %443 = tail call ptr @realloc(ptr noundef %441, i64 noundef %442) #25
  %444 = icmp eq ptr %443, null
  br i1 %444, label %445, label %446

445:                                              ; preds = %440
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

446:                                              ; preds = %440
  store ptr %443, ptr %437, align 8, !tbaa !16
  store i64 %436, ptr %429, align 8, !tbaa !23
  br label %447

447:                                              ; preds = %446, %432
  %448 = phi ptr [ %434, %432 ], [ %443, %446 ]
  %449 = getelementptr inbounds nuw i8, ptr %422, i64 16
  %450 = getelementptr inbounds i8, ptr %448, i64 %428
  %451 = getelementptr inbounds i8, ptr %450, i64 %423
  %452 = sub i64 %426, %428
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %451, ptr align 1 %450, i64 %452, i1 false)
  %453 = load ptr, ptr %449, align 8, !tbaa !16
  %454 = getelementptr inbounds i8, ptr %453, i64 %428
  %455 = load ptr, ptr %401, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %454, ptr align 1 %455, i64 %423, i1 false)
  %456 = load ptr, ptr %449, align 8, !tbaa !16
  %457 = getelementptr inbounds i8, ptr %456, i64 %427
  store i8 0, ptr %457, align 1, !tbaa !21
  store i64 %427, ptr %422, align 8, !tbaa !22
  br label %pascal_string_insert.exit360

pascal_string_insert.exit360:                     ; preds = %bucle_string_arc_unique.exit359, %447
  %hdr.i362 = getelementptr i8, ptr %400, i64 -16
  %rc.i363 = load i64, ptr %hdr.i362, align 4
  %rc1.i364 = add i64 %rc.i363, -1
  store i64 %rc1.i364, ptr %hdr.i362, align 4
  %458 = icmp eq i64 %rc1.i364, 0
  br i1 %458, label %do_free.i365, label %bucle_arc_release.exit377

do_free.i365:                                     ; preds = %pascal_string_insert.exit360
  %tidp.i366 = getelementptr i8, ptr %400, i64 -8
  %tid.i367 = load i32, ptr %tidp.i366, align 4
  %459 = add i32 %tid.i367, -1
  %460 = icmp ult i32 %459, 63
  br i1 %460, label %lookup_desc.i369, label %skip_dtor.i368

lookup_desc.i369:                                 ; preds = %do_free.i365
  %idx.i370 = zext nneg i32 %tid.i367 to i64
  %slot.i371 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i370
  %desc.i372 = load ptr, ptr %slot.i371, align 8
  %461 = icmp eq ptr %desc.i372, null
  br i1 %461, label %skip_dtor.i368, label %read_dtor.i373

read_dtor.i373:                                   ; preds = %lookup_desc.i369
  %dtorp.i374 = getelementptr inbounds nuw i8, ptr %desc.i372, i64 16
  %dtor.i375 = load ptr, ptr %dtorp.i374, align 8
  %462 = icmp eq ptr %dtor.i375, null
  br i1 %462, label %skip_dtor.i368, label %call_dtor.i376

call_dtor.i376:                                   ; preds = %read_dtor.i373
  tail call void %dtor.i375(ptr nonnull %400)
  br label %skip_dtor.i368

skip_dtor.i368:                                   ; preds = %call_dtor.i376, %read_dtor.i373, %lookup_desc.i369, %do_free.i365
  tail call void @free(ptr %hdr.i362)
  br label %bucle_arc_release.exit377

bucle_arc_release.exit377:                        ; preds = %pascal_string_insert.exit360, %skip_dtor.i368
  %463 = load ptr, ptr @__bucle.src.4.only, align 8
  %464 = icmp eq ptr %463, null
  br i1 %464, label %write_cstr.exit397, label %bucle_arc_refcount.exit.i378

bucle_arc_refcount.exit.i378:                     ; preds = %bucle_arc_release.exit377
  %hdr.i.i379 = getelementptr i8, ptr %463, i64 -16
  %465 = load i64, ptr %hdr.i.i379, align 4
  %466 = icmp eq i64 %465, 1
  br i1 %466, label %480, label %do_release.i.i380

do_release.i.i380:                                ; preds = %bucle_arc_refcount.exit.i378
  %467 = getelementptr inbounds nuw i8, ptr %463, i64 16
  %468 = load ptr, ptr %467, align 8, !tbaa !16
  %469 = load i64, ptr %463, align 8, !tbaa !22
  %470 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %469)
  %471 = getelementptr inbounds nuw i8, ptr %470, i64 16
  %472 = load ptr, ptr %471, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %472, ptr readonly align 1 %468, i64 %469, i1 false)
  %473 = load ptr, ptr %471, align 8, !tbaa !16
  %474 = getelementptr inbounds i8, ptr %473, i64 %469
  store i8 0, ptr %474, align 1, !tbaa !21
  store i64 %469, ptr %470, align 8, !tbaa !22
  %rc.i.i381 = load i64, ptr %hdr.i.i379, align 8
  %rc1.i.i382 = add i64 %rc.i.i381, -1
  store i64 %rc1.i.i382, ptr %hdr.i.i379, align 8
  %475 = icmp eq i64 %rc1.i.i382, 0
  br i1 %475, label %do_free.i.i383, label %480

do_free.i.i383:                                   ; preds = %do_release.i.i380
  %tidp.i.i384 = getelementptr i8, ptr %463, i64 -8
  %tid.i.i385 = load i32, ptr %tidp.i.i384, align 4
  %476 = add i32 %tid.i.i385, -1
  %477 = icmp ult i32 %476, 63
  br i1 %477, label %lookup_desc.i.i387, label %skip_dtor.i.i386

lookup_desc.i.i387:                               ; preds = %do_free.i.i383
  %idx.i.i388 = zext nneg i32 %tid.i.i385 to i64
  %slot.i.i389 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i388
  %desc.i.i390 = load ptr, ptr %slot.i.i389, align 8
  %478 = icmp eq ptr %desc.i.i390, null
  br i1 %478, label %skip_dtor.i.i386, label %read_dtor.i.i391

read_dtor.i.i391:                                 ; preds = %lookup_desc.i.i387
  %dtorp.i.i392 = getelementptr inbounds nuw i8, ptr %desc.i.i390, i64 16
  %dtor.i.i393 = load ptr, ptr %dtorp.i.i392, align 8
  %479 = icmp eq ptr %dtor.i.i393, null
  br i1 %479, label %skip_dtor.i.i386, label %call_dtor.i.i394

call_dtor.i.i394:                                 ; preds = %read_dtor.i.i391
  tail call void %dtor.i.i393(ptr nonnull %463) #24
  br label %skip_dtor.i.i386

skip_dtor.i.i386:                                 ; preds = %call_dtor.i.i394, %read_dtor.i.i391, %lookup_desc.i.i387, %do_free.i.i383
  tail call void @free(ptr %hdr.i.i379)
  br label %480

480:                                              ; preds = %bucle_arc_refcount.exit.i378, %do_release.i.i380, %skip_dtor.i.i386
  %.ph522 = phi ptr [ %470, %skip_dtor.i.i386 ], [ %470, %do_release.i.i380 ], [ %463, %bucle_arc_refcount.exit.i378 ]
  store ptr %.ph522, ptr @__bucle.src.4.only, align 8
  %481 = load i64, ptr %.ph522, align 8, !tbaa !22
  %482 = icmp slt i64 %481, 1
  br i1 %482, label %pascal_string_delete.exit396.thread524, label %pascal_string_delete.exit396

pascal_string_delete.exit396:                     ; preds = %480
  %483 = add nsw i64 %481, -1
  %484 = getelementptr inbounds nuw i8, ptr %.ph522, i64 16
  %485 = load ptr, ptr %484, align 8, !tbaa !16
  %486 = getelementptr inbounds nuw i8, ptr %485, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %485, ptr nonnull align 1 %486, i64 %483, i1 false)
  %487 = load ptr, ptr %484, align 8, !tbaa !16
  %488 = getelementptr inbounds nuw i8, ptr %487, i64 %483
  store i8 0, ptr %488, align 1, !tbaa !21
  store i64 %483, ptr %.ph522, align 8, !tbaa !22
  %.pr523 = load ptr, ptr @__bucle.src.4.only, align 8
  %489 = icmp eq ptr %.pr523, null
  br i1 %489, label %write_cstr.exit397, label %pascal_string_delete.exit396.thread524

pascal_string_delete.exit396.thread524:           ; preds = %480, %pascal_string_delete.exit396
  %490 = phi ptr [ %.pr523, %pascal_string_delete.exit396 ], [ %.ph522, %480 ]
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 16
  %492 = load ptr, ptr %491, align 8, !tbaa !16
  br label %write_cstr.exit397

write_cstr.exit397:                               ; preds = %bucle_arc_release.exit377, %pascal_string_delete.exit396, %pascal_string_delete.exit396.thread524
  %493 = phi ptr [ %492, %pascal_string_delete.exit396.thread524 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit396 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit377 ]
  %494 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %493) #24
  %putchar.i398 = tail call i32 @putchar(i32 10)
  %495 = load ptr, ptr @__bucle.src.1.s, align 8
  %496 = icmp eq ptr %495, null
  br i1 %496, label %bucle_arc_release.exit415, label %do_release.i399

do_release.i399:                                  ; preds = %write_cstr.exit397
  %hdr.i400 = getelementptr i8, ptr %495, i64 -16
  %rc.i401 = load i64, ptr %hdr.i400, align 4
  %rc1.i402 = add i64 %rc.i401, -1
  store i64 %rc1.i402, ptr %hdr.i400, align 4
  %497 = icmp eq i64 %rc1.i402, 0
  br i1 %497, label %do_free.i403, label %bucle_arc_release.exit415

do_free.i403:                                     ; preds = %do_release.i399
  %tidp.i404 = getelementptr i8, ptr %495, i64 -8
  %tid.i405 = load i32, ptr %tidp.i404, align 4
  %498 = add i32 %tid.i405, -1
  %499 = icmp ult i32 %498, 63
  br i1 %499, label %lookup_desc.i407, label %skip_dtor.i406

lookup_desc.i407:                                 ; preds = %do_free.i403
  %idx.i408 = zext nneg i32 %tid.i405 to i64
  %slot.i409 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i408
  %desc.i410 = load ptr, ptr %slot.i409, align 8
  %500 = icmp eq ptr %desc.i410, null
  br i1 %500, label %skip_dtor.i406, label %read_dtor.i411

read_dtor.i411:                                   ; preds = %lookup_desc.i407
  %dtorp.i412 = getelementptr inbounds nuw i8, ptr %desc.i410, i64 16
  %dtor.i413 = load ptr, ptr %dtorp.i412, align 8
  %501 = icmp eq ptr %dtor.i413, null
  br i1 %501, label %skip_dtor.i406, label %call_dtor.i414

call_dtor.i414:                                   ; preds = %read_dtor.i411
  tail call void %dtor.i413(ptr nonnull %495)
  br label %skip_dtor.i406

skip_dtor.i406:                                   ; preds = %call_dtor.i414, %read_dtor.i411, %lookup_desc.i407, %do_free.i403
  tail call void @free(ptr %hdr.i400)
  br label %bucle_arc_release.exit415

bucle_arc_release.exit415:                        ; preds = %write_cstr.exit397, %do_release.i399, %skip_dtor.i406
  %502 = load ptr, ptr @__bucle.src.1.t, align 8
  %503 = icmp eq ptr %502, null
  br i1 %503, label %bucle_arc_release.exit432, label %do_release.i416

do_release.i416:                                  ; preds = %bucle_arc_release.exit415
  %hdr.i417 = getelementptr i8, ptr %502, i64 -16
  %rc.i418 = load i64, ptr %hdr.i417, align 4
  %rc1.i419 = add i64 %rc.i418, -1
  store i64 %rc1.i419, ptr %hdr.i417, align 4
  %504 = icmp eq i64 %rc1.i419, 0
  br i1 %504, label %do_free.i420, label %bucle_arc_release.exit432

do_free.i420:                                     ; preds = %do_release.i416
  %tidp.i421 = getelementptr i8, ptr %502, i64 -8
  %tid.i422 = load i32, ptr %tidp.i421, align 4
  %505 = add i32 %tid.i422, -1
  %506 = icmp ult i32 %505, 63
  br i1 %506, label %lookup_desc.i424, label %skip_dtor.i423

lookup_desc.i424:                                 ; preds = %do_free.i420
  %idx.i425 = zext nneg i32 %tid.i422 to i64
  %slot.i426 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i425
  %desc.i427 = load ptr, ptr %slot.i426, align 8
  %507 = icmp eq ptr %desc.i427, null
  br i1 %507, label %skip_dtor.i423, label %read_dtor.i428

read_dtor.i428:                                   ; preds = %lookup_desc.i424
  %dtorp.i429 = getelementptr inbounds nuw i8, ptr %desc.i427, i64 16
  %dtor.i430 = load ptr, ptr %dtorp.i429, align 8
  %508 = icmp eq ptr %dtor.i430, null
  br i1 %508, label %skip_dtor.i423, label %call_dtor.i431

call_dtor.i431:                                   ; preds = %read_dtor.i428
  tail call void %dtor.i430(ptr nonnull %502)
  br label %skip_dtor.i423

skip_dtor.i423:                                   ; preds = %call_dtor.i431, %read_dtor.i428, %lookup_desc.i424, %do_free.i420
  tail call void @free(ptr %hdr.i417)
  br label %bucle_arc_release.exit432

bucle_arc_release.exit432:                        ; preds = %bucle_arc_release.exit415, %do_release.i416, %skip_dtor.i423
  %509 = load ptr, ptr @__bucle.src.1.p, align 8
  %510 = icmp eq ptr %509, null
  br i1 %510, label %bucle_arc_release.exit449, label %do_release.i433

do_release.i433:                                  ; preds = %bucle_arc_release.exit432
  %hdr.i434 = getelementptr i8, ptr %509, i64 -16
  %rc.i435 = load i64, ptr %hdr.i434, align 4
  %rc1.i436 = add i64 %rc.i435, -1
  store i64 %rc1.i436, ptr %hdr.i434, align 4
  %511 = icmp eq i64 %rc1.i436, 0
  br i1 %511, label %do_free.i437, label %bucle_arc_release.exit449

do_free.i437:                                     ; preds = %do_release.i433
  %tidp.i438 = getelementptr i8, ptr %509, i64 -8
  %tid.i439 = load i32, ptr %tidp.i438, align 4
  %512 = add i32 %tid.i439, -1
  %513 = icmp ult i32 %512, 63
  br i1 %513, label %lookup_desc.i441, label %skip_dtor.i440

lookup_desc.i441:                                 ; preds = %do_free.i437
  %idx.i442 = zext nneg i32 %tid.i439 to i64
  %slot.i443 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i442
  %desc.i444 = load ptr, ptr %slot.i443, align 8
  %514 = icmp eq ptr %desc.i444, null
  br i1 %514, label %skip_dtor.i440, label %read_dtor.i445

read_dtor.i445:                                   ; preds = %lookup_desc.i441
  %dtorp.i446 = getelementptr inbounds nuw i8, ptr %desc.i444, i64 16
  %dtor.i447 = load ptr, ptr %dtorp.i446, align 8
  %515 = icmp eq ptr %dtor.i447, null
  br i1 %515, label %skip_dtor.i440, label %call_dtor.i448

call_dtor.i448:                                   ; preds = %read_dtor.i445
  tail call void %dtor.i447(ptr nonnull %509)
  br label %skip_dtor.i440

skip_dtor.i440:                                   ; preds = %call_dtor.i448, %read_dtor.i445, %lookup_desc.i441, %do_free.i437
  tail call void @free(ptr %hdr.i434)
  br label %bucle_arc_release.exit449

bucle_arc_release.exit449:                        ; preds = %bucle_arc_release.exit432, %do_release.i433, %skip_dtor.i440
  %516 = load ptr, ptr @__bucle.src.1.q, align 8
  %517 = icmp eq ptr %516, null
  br i1 %517, label %bucle_arc_release.exit466, label %do_release.i450

do_release.i450:                                  ; preds = %bucle_arc_release.exit449
  %hdr.i451 = getelementptr i8, ptr %516, i64 -16
  %rc.i452 = load i64, ptr %hdr.i451, align 4
  %rc1.i453 = add i64 %rc.i452, -1
  store i64 %rc1.i453, ptr %hdr.i451, align 4
  %518 = icmp eq i64 %rc1.i453, 0
  br i1 %518, label %do_free.i454, label %bucle_arc_release.exit466

do_free.i454:                                     ; preds = %do_release.i450
  %tidp.i455 = getelementptr i8, ptr %516, i64 -8
  %tid.i456 = load i32, ptr %tidp.i455, align 4
  %519 = add i32 %tid.i456, -1
  %520 = icmp ult i32 %519, 63
  br i1 %520, label %lookup_desc.i458, label %skip_dtor.i457

lookup_desc.i458:                                 ; preds = %do_free.i454
  %idx.i459 = zext nneg i32 %tid.i456 to i64
  %slot.i460 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i459
  %desc.i461 = load ptr, ptr %slot.i460, align 8
  %521 = icmp eq ptr %desc.i461, null
  br i1 %521, label %skip_dtor.i457, label %read_dtor.i462

read_dtor.i462:                                   ; preds = %lookup_desc.i458
  %dtorp.i463 = getelementptr inbounds nuw i8, ptr %desc.i461, i64 16
  %dtor.i464 = load ptr, ptr %dtorp.i463, align 8
  %522 = icmp eq ptr %dtor.i464, null
  br i1 %522, label %skip_dtor.i457, label %call_dtor.i465

call_dtor.i465:                                   ; preds = %read_dtor.i462
  tail call void %dtor.i464(ptr nonnull %516)
  br label %skip_dtor.i457

skip_dtor.i457:                                   ; preds = %call_dtor.i465, %read_dtor.i462, %lookup_desc.i458, %do_free.i454
  tail call void @free(ptr %hdr.i451)
  br label %bucle_arc_release.exit466

bucle_arc_release.exit466:                        ; preds = %bucle_arc_release.exit449, %do_release.i450, %skip_dtor.i457
  %523 = load ptr, ptr @__bucle.src.4.only, align 8
  %524 = icmp eq ptr %523, null
  br i1 %524, label %bucle_arc_release.exit483, label %do_release.i467

do_release.i467:                                  ; preds = %bucle_arc_release.exit466
  %hdr.i468 = getelementptr i8, ptr %523, i64 -16
  %rc.i469 = load i64, ptr %hdr.i468, align 4
  %rc1.i470 = add i64 %rc.i469, -1
  store i64 %rc1.i470, ptr %hdr.i468, align 4
  %525 = icmp eq i64 %rc1.i470, 0
  br i1 %525, label %do_free.i471, label %bucle_arc_release.exit483

do_free.i471:                                     ; preds = %do_release.i467
  %tidp.i472 = getelementptr i8, ptr %523, i64 -8
  %tid.i473 = load i32, ptr %tidp.i472, align 4
  %526 = add i32 %tid.i473, -1
  %527 = icmp ult i32 %526, 63
  br i1 %527, label %lookup_desc.i475, label %skip_dtor.i474

lookup_desc.i475:                                 ; preds = %do_free.i471
  %idx.i476 = zext nneg i32 %tid.i473 to i64
  %slot.i477 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i476
  %desc.i478 = load ptr, ptr %slot.i477, align 8
  %528 = icmp eq ptr %desc.i478, null
  br i1 %528, label %skip_dtor.i474, label %read_dtor.i479

read_dtor.i479:                                   ; preds = %lookup_desc.i475
  %dtorp.i480 = getelementptr inbounds nuw i8, ptr %desc.i478, i64 16
  %dtor.i481 = load ptr, ptr %dtorp.i480, align 8
  %529 = icmp eq ptr %dtor.i481, null
  br i1 %529, label %skip_dtor.i474, label %call_dtor.i482

call_dtor.i482:                                   ; preds = %read_dtor.i479
  tail call void %dtor.i481(ptr nonnull %523)
  br label %skip_dtor.i474

skip_dtor.i474:                                   ; preds = %call_dtor.i482, %read_dtor.i479, %lookup_desc.i475, %do_free.i471
  tail call void @free(ptr %hdr.i468)
  br label %bucle_arc_release.exit483

bucle_arc_release.exit483:                        ; preds = %bucle_arc_release.exit466, %do_release.i467, %skip_dtor.i474
  %530 = load ptr, ptr @__bucle.src.1.a, align 8
  %531 = icmp eq ptr %530, null
  br i1 %531, label %bucle_arc_release.exit500, label %do_release.i484

do_release.i484:                                  ; preds = %bucle_arc_release.exit483
  %hdr.i485 = getelementptr i8, ptr %530, i64 -16
  %rc.i486 = load i64, ptr %hdr.i485, align 4
  %rc1.i487 = add i64 %rc.i486, -1
  store i64 %rc1.i487, ptr %hdr.i485, align 4
  %532 = icmp eq i64 %rc1.i487, 0
  br i1 %532, label %do_free.i488, label %bucle_arc_release.exit500

do_free.i488:                                     ; preds = %do_release.i484
  %tidp.i489 = getelementptr i8, ptr %530, i64 -8
  %tid.i490 = load i32, ptr %tidp.i489, align 4
  %533 = add i32 %tid.i490, -1
  %534 = icmp ult i32 %533, 63
  br i1 %534, label %lookup_desc.i492, label %skip_dtor.i491

lookup_desc.i492:                                 ; preds = %do_free.i488
  %idx.i493 = zext nneg i32 %tid.i490 to i64
  %slot.i494 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i493
  %desc.i495 = load ptr, ptr %slot.i494, align 8
  %535 = icmp eq ptr %desc.i495, null
  br i1 %535, label %skip_dtor.i491, label %read_dtor.i496

read_dtor.i496:                                   ; preds = %lookup_desc.i492
  %dtorp.i497 = getelementptr inbounds nuw i8, ptr %desc.i495, i64 16
  %dtor.i498 = load ptr, ptr %dtorp.i497, align 8
  %536 = icmp eq ptr %dtor.i498, null
  br i1 %536, label %skip_dtor.i491, label %call_dtor.i499

call_dtor.i499:                                   ; preds = %read_dtor.i496
  tail call void %dtor.i498(ptr nonnull %530)
  br label %skip_dtor.i491

skip_dtor.i491:                                   ; preds = %call_dtor.i499, %read_dtor.i496, %lookup_desc.i492, %do_free.i488
  tail call void @free(ptr %hdr.i485)
  br label %bucle_arc_release.exit500

bucle_arc_release.exit500:                        ; preds = %bucle_arc_release.exit483, %do_release.i484, %skip_dtor.i491
  %537 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %538 = icmp eq ptr %537, null
  br i1 %538, label %bucle_arc_release.exit517, label %do_release.i501

do_release.i501:                                  ; preds = %bucle_arc_release.exit500
  %hdr.i502 = getelementptr i8, ptr %537, i64 -16
  %rc.i503 = load i64, ptr %hdr.i502, align 4
  %rc1.i504 = add i64 %rc.i503, -1
  store i64 %rc1.i504, ptr %hdr.i502, align 4
  %539 = icmp eq i64 %rc1.i504, 0
  br i1 %539, label %do_free.i505, label %bucle_arc_release.exit517

do_free.i505:                                     ; preds = %do_release.i501
  %tidp.i506 = getelementptr i8, ptr %537, i64 -8
  %tid.i507 = load i32, ptr %tidp.i506, align 4
  %540 = add i32 %tid.i507, -1
  %541 = icmp ult i32 %540, 63
  br i1 %541, label %lookup_desc.i509, label %skip_dtor.i508

lookup_desc.i509:                                 ; preds = %do_free.i505
  %idx.i510 = zext nneg i32 %tid.i507 to i64
  %slot.i511 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i510
  %desc.i512 = load ptr, ptr %slot.i511, align 8
  %542 = icmp eq ptr %desc.i512, null
  br i1 %542, label %skip_dtor.i508, label %read_dtor.i513

read_dtor.i513:                                   ; preds = %lookup_desc.i509
  %dtorp.i514 = getelementptr inbounds nuw i8, ptr %desc.i512, i64 16
  %dtor.i515 = load ptr, ptr %dtorp.i514, align 8
  %543 = icmp eq ptr %dtor.i515, null
  br i1 %543, label %skip_dtor.i508, label %call_dtor.i516

call_dtor.i516:                                   ; preds = %read_dtor.i513
  tail call void %dtor.i515(ptr nonnull %537)
  br label %skip_dtor.i508

skip_dtor.i508:                                   ; preds = %call_dtor.i516, %read_dtor.i513, %lookup_desc.i509, %do_free.i505
  tail call void @free(ptr %hdr.i502)
  br label %bucle_arc_release.exit517

bucle_arc_release.exit517:                        ; preds = %bucle_arc_release.exit500, %do_release.i501, %skip_dtor.i508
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #24
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #26
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = tail call dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #26
  %22 = icmp eq ptr %21, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #24
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !16
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #25
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #24
  unreachable

27:                                               ; preds = %22
  %28 = load ptr, ptr %24, align 8, !tbaa !16
  %29 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #25
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #16 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %22, label %5

5:                                                ; preds = %3
  %6 = load i64, ptr %0, align 8, !tbaa !22
  %7 = add i64 %1, -1
  %8 = icmp sge i64 %7, %6
  %9 = icmp slt i64 %2, 1
  %10 = or i1 %9, %8
  br i1 %10, label %22, label %11

11:                                               ; preds = %5
  %12 = sub i64 %6, %7
  %13 = tail call i64 @llvm.smin.i64(i64 %2, i64 %12)
  %14 = sub i64 %6, %13
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  %17 = getelementptr inbounds i8, ptr %16, i64 %7
  %18 = getelementptr inbounds i8, ptr %17, i64 %13
  %19 = sub i64 %12, %13
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %19, i1 false)
  %20 = load ptr, ptr %15, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %14
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %14, ptr %0, align 8, !tbaa !22
  br label %22

22:                                               ; preds = %11, %5, %3
  ret void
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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %7) #24
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #18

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

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #20 {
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
  tail call void %dtor.i(ptr nonnull %0) #24
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.18) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.2.20) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.3.21) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #23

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
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nounwind }
attributes #25 = { allocsize(1) }
attributes #26 = { allocsize(0) }
attributes #27 = { cold noreturn nounwind }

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
