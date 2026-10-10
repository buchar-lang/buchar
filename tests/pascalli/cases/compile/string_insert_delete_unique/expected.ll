; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.p = global ptr null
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
  br i1 %142, label %pascal_string_delete.exit.thread503, label %pascal_string_delete.exit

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
  br i1 %150, label %write_cstr.exit93, label %pascal_string_delete.exit.thread503

pascal_string_delete.exit.thread503:              ; preds = %140, %pascal_string_delete.exit
  %151 = phi ptr [ %.pr, %pascal_string_delete.exit ], [ %.ph, %140 ]
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !16
  br label %write_cstr.exit93

write_cstr.exit93:                                ; preds = %bucle_arc_release.exit75, %pascal_string_delete.exit, %pascal_string_delete.exit.thread503
  %154 = phi ptr [ %153, %pascal_string_delete.exit.thread503 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit ], [ @kPascalEmptyStringData, %bucle_arc_release.exit75 ]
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
  tail call void @__bucle.src.4.bump(ptr nonnull @__bucle.src.1.p)
  %203 = load ptr, ptr @__bucle.src.1.p, align 8
  %204 = icmp eq ptr %203, null
  br i1 %204, label %write_cstr.exit171, label %205

205:                                              ; preds = %bucle_arc_release.exit170
  %206 = getelementptr inbounds nuw i8, ptr %203, i64 16
  %207 = load ptr, ptr %206, align 8, !tbaa !16
  br label %write_cstr.exit171

write_cstr.exit171:                               ; preds = %bucle_arc_release.exit170, %205
  %208 = phi ptr [ %207, %205 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit170 ]
  %209 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %208) #24
  %210 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 16
  %212 = load ptr, ptr %211, align 8, !tbaa !16
  store i8 32, ptr %212, align 1
  %213 = load ptr, ptr %211, align 8, !tbaa !16
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 1
  store i8 0, ptr %214, align 1, !tbaa !21
  store i64 1, ptr %210, align 8, !tbaa !22
  %215 = load ptr, ptr %211, align 8, !tbaa !16
  %216 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %215) #24
  %217 = load ptr, ptr @__bucle.src.1.q, align 8
  %218 = icmp eq ptr %217, null
  br i1 %218, label %write_cstr.exit172, label %219

219:                                              ; preds = %write_cstr.exit171
  %220 = getelementptr inbounds nuw i8, ptr %217, i64 16
  %221 = load ptr, ptr %220, align 8, !tbaa !16
  br label %write_cstr.exit172

write_cstr.exit172:                               ; preds = %write_cstr.exit171, %219
  %222 = phi ptr [ %221, %219 ], [ @kPascalEmptyStringData, %write_cstr.exit171 ]
  %223 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %222) #24
  %putchar.i173 = tail call i32 @putchar(i32 10)
  %hdr.i175 = getelementptr i8, ptr %210, i64 -16
  %rc.i176 = load i64, ptr %hdr.i175, align 4
  %rc1.i177 = add i64 %rc.i176, -1
  store i64 %rc1.i177, ptr %hdr.i175, align 4
  %224 = icmp eq i64 %rc1.i177, 0
  br i1 %224, label %do_free.i178, label %bucle_arc_release.exit190

do_free.i178:                                     ; preds = %write_cstr.exit172
  %tidp.i179 = getelementptr i8, ptr %210, i64 -8
  %tid.i180 = load i32, ptr %tidp.i179, align 4
  %225 = add i32 %tid.i180, -1
  %226 = icmp ult i32 %225, 63
  br i1 %226, label %lookup_desc.i182, label %skip_dtor.i181

lookup_desc.i182:                                 ; preds = %do_free.i178
  %idx.i183 = zext nneg i32 %tid.i180 to i64
  %slot.i184 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i183
  %desc.i185 = load ptr, ptr %slot.i184, align 8
  %227 = icmp eq ptr %desc.i185, null
  br i1 %227, label %skip_dtor.i181, label %read_dtor.i186

read_dtor.i186:                                   ; preds = %lookup_desc.i182
  %dtorp.i187 = getelementptr inbounds nuw i8, ptr %desc.i185, i64 16
  %dtor.i188 = load ptr, ptr %dtorp.i187, align 8
  %228 = icmp eq ptr %dtor.i188, null
  br i1 %228, label %skip_dtor.i181, label %call_dtor.i189

call_dtor.i189:                                   ; preds = %read_dtor.i186
  tail call void %dtor.i188(ptr nonnull %210)
  br label %skip_dtor.i181

skip_dtor.i181:                                   ; preds = %call_dtor.i189, %read_dtor.i186, %lookup_desc.i182, %do_free.i178
  tail call void @free(ptr %hdr.i175)
  br label %bucle_arc_release.exit190

bucle_arc_release.exit190:                        ; preds = %write_cstr.exit172, %skip_dtor.i181
  %229 = load ptr, ptr @__bucle.src.1.t, align 8
  %230 = icmp eq ptr %229, null
  br i1 %230, label %bucle_arc_retain.exit194, label %do_retain.i191

do_retain.i191:                                   ; preds = %bucle_arc_release.exit190
  %hdr.i192 = getelementptr i8, ptr %229, i64 -16
  %rc.i193 = load i64, ptr %hdr.i192, align 4
  %231 = add i64 %rc.i193, 1
  store i64 %231, ptr %hdr.i192, align 4
  br label %bucle_arc_retain.exit194

bucle_arc_retain.exit194:                         ; preds = %bucle_arc_release.exit190, %do_retain.i191
  %232 = load ptr, ptr @__bucle.src.1.a, align 8
  %233 = icmp eq ptr %232, null
  br i1 %233, label %bucle_arc_release.exit211, label %do_release.i195

do_release.i195:                                  ; preds = %bucle_arc_retain.exit194
  %hdr.i196 = getelementptr i8, ptr %232, i64 -16
  %rc.i197 = load i64, ptr %hdr.i196, align 4
  %rc1.i198 = add i64 %rc.i197, -1
  store i64 %rc1.i198, ptr %hdr.i196, align 4
  %234 = icmp eq i64 %rc1.i198, 0
  br i1 %234, label %do_free.i199, label %bucle_arc_release.exit211

do_free.i199:                                     ; preds = %do_release.i195
  %tidp.i200 = getelementptr i8, ptr %232, i64 -8
  %tid.i201 = load i32, ptr %tidp.i200, align 4
  %235 = add i32 %tid.i201, -1
  %236 = icmp ult i32 %235, 63
  br i1 %236, label %lookup_desc.i203, label %skip_dtor.i202

lookup_desc.i203:                                 ; preds = %do_free.i199
  %idx.i204 = zext nneg i32 %tid.i201 to i64
  %slot.i205 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i204
  %desc.i206 = load ptr, ptr %slot.i205, align 8
  %237 = icmp eq ptr %desc.i206, null
  br i1 %237, label %skip_dtor.i202, label %read_dtor.i207

read_dtor.i207:                                   ; preds = %lookup_desc.i203
  %dtorp.i208 = getelementptr inbounds nuw i8, ptr %desc.i206, i64 16
  %dtor.i209 = load ptr, ptr %dtorp.i208, align 8
  %238 = icmp eq ptr %dtor.i209, null
  br i1 %238, label %skip_dtor.i202, label %call_dtor.i210

call_dtor.i210:                                   ; preds = %read_dtor.i207
  tail call void %dtor.i209(ptr nonnull %232)
  br label %skip_dtor.i202

skip_dtor.i202:                                   ; preds = %call_dtor.i210, %read_dtor.i207, %lookup_desc.i203, %do_free.i199
  tail call void @free(ptr %hdr.i196)
  br label %bucle_arc_release.exit211

bucle_arc_release.exit211:                        ; preds = %bucle_arc_retain.exit194, %do_release.i195, %skip_dtor.i202
  store ptr %229, ptr @__bucle.src.1.a, align 8
  %239 = load ptr, ptr @__bucle.src.1.t, align 8
  %240 = icmp eq ptr %239, null
  br i1 %240, label %bucle_arc_retain.exit215, label %do_retain.i212

do_retain.i212:                                   ; preds = %bucle_arc_release.exit211
  %hdr.i213 = getelementptr i8, ptr %239, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %241 = add i64 %rc.i214, 1
  store i64 %241, ptr %hdr.i213, align 4
  br label %bucle_arc_retain.exit215

bucle_arc_retain.exit215:                         ; preds = %bucle_arc_release.exit211, %do_retain.i212
  %242 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %243 = icmp eq ptr %242, null
  br i1 %243, label %bucle_arc_release.exit232, label %do_release.i216

do_release.i216:                                  ; preds = %bucle_arc_retain.exit215
  %hdr.i217 = getelementptr i8, ptr %242, i64 -16
  %rc.i218 = load i64, ptr %hdr.i217, align 4
  %rc1.i219 = add i64 %rc.i218, -1
  store i64 %rc1.i219, ptr %hdr.i217, align 4
  %244 = icmp eq i64 %rc1.i219, 0
  br i1 %244, label %do_free.i220, label %bucle_arc_release.exit232

do_free.i220:                                     ; preds = %do_release.i216
  %tidp.i221 = getelementptr i8, ptr %242, i64 -8
  %tid.i222 = load i32, ptr %tidp.i221, align 4
  %245 = add i32 %tid.i222, -1
  %246 = icmp ult i32 %245, 63
  br i1 %246, label %lookup_desc.i224, label %skip_dtor.i223

lookup_desc.i224:                                 ; preds = %do_free.i220
  %idx.i225 = zext nneg i32 %tid.i222 to i64
  %slot.i226 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i225
  %desc.i227 = load ptr, ptr %slot.i226, align 8
  %247 = icmp eq ptr %desc.i227, null
  br i1 %247, label %skip_dtor.i223, label %read_dtor.i228

read_dtor.i228:                                   ; preds = %lookup_desc.i224
  %dtorp.i229 = getelementptr inbounds nuw i8, ptr %desc.i227, i64 16
  %dtor.i230 = load ptr, ptr %dtorp.i229, align 8
  %248 = icmp eq ptr %dtor.i230, null
  br i1 %248, label %skip_dtor.i223, label %call_dtor.i231

call_dtor.i231:                                   ; preds = %read_dtor.i228
  tail call void %dtor.i230(ptr nonnull %242)
  br label %skip_dtor.i223

skip_dtor.i223:                                   ; preds = %call_dtor.i231, %read_dtor.i228, %lookup_desc.i224, %do_free.i220
  tail call void @free(ptr %hdr.i217)
  br label %bucle_arc_release.exit232

bucle_arc_release.exit232:                        ; preds = %bucle_arc_retain.exit215, %do_release.i216, %skip_dtor.i223
  store ptr %239, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %249 = load ptr, ptr @__bucle.src.1.t, align 8
  %250 = icmp eq ptr %249, null
  br i1 %250, label %write_cstr.exit252, label %bucle_arc_refcount.exit.i233

bucle_arc_refcount.exit.i233:                     ; preds = %bucle_arc_release.exit232
  %hdr.i.i234 = getelementptr i8, ptr %249, i64 -16
  %251 = load i64, ptr %hdr.i.i234, align 4
  %252 = icmp eq i64 %251, 1
  br i1 %252, label %266, label %do_release.i.i235

do_release.i.i235:                                ; preds = %bucle_arc_refcount.exit.i233
  %253 = getelementptr inbounds nuw i8, ptr %249, i64 16
  %254 = load ptr, ptr %253, align 8, !tbaa !16
  %255 = load i64, ptr %249, align 8, !tbaa !22
  %256 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %255)
  %257 = getelementptr inbounds nuw i8, ptr %256, i64 16
  %258 = load ptr, ptr %257, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %258, ptr readonly align 1 %254, i64 %255, i1 false)
  %259 = load ptr, ptr %257, align 8, !tbaa !16
  %260 = getelementptr inbounds i8, ptr %259, i64 %255
  store i8 0, ptr %260, align 1, !tbaa !21
  store i64 %255, ptr %256, align 8, !tbaa !22
  %rc.i.i236 = load i64, ptr %hdr.i.i234, align 8
  %rc1.i.i237 = add i64 %rc.i.i236, -1
  store i64 %rc1.i.i237, ptr %hdr.i.i234, align 8
  %261 = icmp eq i64 %rc1.i.i237, 0
  br i1 %261, label %do_free.i.i238, label %266

do_free.i.i238:                                   ; preds = %do_release.i.i235
  %tidp.i.i239 = getelementptr i8, ptr %249, i64 -8
  %tid.i.i240 = load i32, ptr %tidp.i.i239, align 4
  %262 = add i32 %tid.i.i240, -1
  %263 = icmp ult i32 %262, 63
  br i1 %263, label %lookup_desc.i.i242, label %skip_dtor.i.i241

lookup_desc.i.i242:                               ; preds = %do_free.i.i238
  %idx.i.i243 = zext nneg i32 %tid.i.i240 to i64
  %slot.i.i244 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i243
  %desc.i.i245 = load ptr, ptr %slot.i.i244, align 8
  %264 = icmp eq ptr %desc.i.i245, null
  br i1 %264, label %skip_dtor.i.i241, label %read_dtor.i.i246

read_dtor.i.i246:                                 ; preds = %lookup_desc.i.i242
  %dtorp.i.i247 = getelementptr inbounds nuw i8, ptr %desc.i.i245, i64 16
  %dtor.i.i248 = load ptr, ptr %dtorp.i.i247, align 8
  %265 = icmp eq ptr %dtor.i.i248, null
  br i1 %265, label %skip_dtor.i.i241, label %call_dtor.i.i249

call_dtor.i.i249:                                 ; preds = %read_dtor.i.i246
  tail call void %dtor.i.i248(ptr nonnull %249) #24
  br label %skip_dtor.i.i241

skip_dtor.i.i241:                                 ; preds = %call_dtor.i.i249, %read_dtor.i.i246, %lookup_desc.i.i242, %do_free.i.i238
  tail call void @free(ptr %hdr.i.i234)
  br label %266

266:                                              ; preds = %bucle_arc_refcount.exit.i233, %do_release.i.i235, %skip_dtor.i.i241
  %.ph504 = phi ptr [ %256, %skip_dtor.i.i241 ], [ %256, %do_release.i.i235 ], [ %249, %bucle_arc_refcount.exit.i233 ]
  store ptr %.ph504, ptr @__bucle.src.1.t, align 8
  %267 = load i64, ptr %.ph504, align 8, !tbaa !22
  %268 = icmp slt i64 %267, 1
  br i1 %268, label %pascal_string_delete.exit251.thread506, label %pascal_string_delete.exit251

pascal_string_delete.exit251:                     ; preds = %266
  %269 = add nsw i64 %267, -1
  %270 = getelementptr inbounds nuw i8, ptr %.ph504, i64 16
  %271 = load ptr, ptr %270, align 8, !tbaa !16
  %272 = getelementptr inbounds nuw i8, ptr %271, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %271, ptr nonnull align 1 %272, i64 %269, i1 false)
  %273 = load ptr, ptr %270, align 8, !tbaa !16
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 %269
  store i8 0, ptr %274, align 1, !tbaa !21
  store i64 %269, ptr %.ph504, align 8, !tbaa !22
  %.pr505 = load ptr, ptr @__bucle.src.1.t, align 8
  %275 = icmp eq ptr %.pr505, null
  br i1 %275, label %write_cstr.exit252, label %pascal_string_delete.exit251.thread506

pascal_string_delete.exit251.thread506:           ; preds = %266, %pascal_string_delete.exit251
  %276 = phi ptr [ %.pr505, %pascal_string_delete.exit251 ], [ %.ph504, %266 ]
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !16
  br label %write_cstr.exit252

write_cstr.exit252:                               ; preds = %bucle_arc_release.exit232, %pascal_string_delete.exit251, %pascal_string_delete.exit251.thread506
  %279 = phi ptr [ %278, %pascal_string_delete.exit251.thread506 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit251 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit232 ]
  %280 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %279) #24
  %281 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !16
  store i8 32, ptr %283, align 1
  %284 = load ptr, ptr %282, align 8, !tbaa !16
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 1
  store i8 0, ptr %285, align 1, !tbaa !21
  store i64 1, ptr %281, align 8, !tbaa !22
  %286 = load ptr, ptr %282, align 8, !tbaa !16
  %287 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %286) #24
  %288 = load ptr, ptr @__bucle.src.1.a, align 8
  %289 = icmp eq ptr %288, null
  br i1 %289, label %write_cstr.exit253, label %290

290:                                              ; preds = %write_cstr.exit252
  %291 = getelementptr inbounds nuw i8, ptr %288, i64 16
  %292 = load ptr, ptr %291, align 8, !tbaa !16
  br label %write_cstr.exit253

write_cstr.exit253:                               ; preds = %write_cstr.exit252, %290
  %293 = phi ptr [ %292, %290 ], [ @kPascalEmptyStringData, %write_cstr.exit252 ]
  %294 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %293) #24
  %295 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %296 = getelementptr inbounds nuw i8, ptr %295, i64 16
  %297 = load ptr, ptr %296, align 8, !tbaa !16
  store i8 32, ptr %297, align 1
  %298 = load ptr, ptr %296, align 8, !tbaa !16
  %299 = getelementptr inbounds nuw i8, ptr %298, i64 1
  store i8 0, ptr %299, align 1, !tbaa !21
  store i64 1, ptr %295, align 8, !tbaa !22
  %300 = load ptr, ptr %296, align 8, !tbaa !16
  %301 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %300) #24
  %302 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %303 = icmp eq ptr %302, null
  br i1 %303, label %write_cstr.exit254, label %304

304:                                              ; preds = %write_cstr.exit253
  %305 = getelementptr inbounds nuw i8, ptr %302, i64 16
  %306 = load ptr, ptr %305, align 8, !tbaa !16
  br label %write_cstr.exit254

write_cstr.exit254:                               ; preds = %write_cstr.exit253, %304
  %307 = phi ptr [ %306, %304 ], [ @kPascalEmptyStringData, %write_cstr.exit253 ]
  %308 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %307) #24
  %putchar.i255 = tail call i32 @putchar(i32 10)
  %hdr.i257 = getelementptr i8, ptr %295, i64 -16
  %rc.i258 = load i64, ptr %hdr.i257, align 4
  %rc1.i259 = add i64 %rc.i258, -1
  store i64 %rc1.i259, ptr %hdr.i257, align 4
  %309 = icmp eq i64 %rc1.i259, 0
  br i1 %309, label %do_free.i260, label %bucle_arc_release.exit272

do_free.i260:                                     ; preds = %write_cstr.exit254
  %tidp.i261 = getelementptr i8, ptr %295, i64 -8
  %tid.i262 = load i32, ptr %tidp.i261, align 4
  %310 = add i32 %tid.i262, -1
  %311 = icmp ult i32 %310, 63
  br i1 %311, label %lookup_desc.i264, label %skip_dtor.i263

lookup_desc.i264:                                 ; preds = %do_free.i260
  %idx.i265 = zext nneg i32 %tid.i262 to i64
  %slot.i266 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i265
  %desc.i267 = load ptr, ptr %slot.i266, align 8
  %312 = icmp eq ptr %desc.i267, null
  br i1 %312, label %skip_dtor.i263, label %read_dtor.i268

read_dtor.i268:                                   ; preds = %lookup_desc.i264
  %dtorp.i269 = getelementptr inbounds nuw i8, ptr %desc.i267, i64 16
  %dtor.i270 = load ptr, ptr %dtorp.i269, align 8
  %313 = icmp eq ptr %dtor.i270, null
  br i1 %313, label %skip_dtor.i263, label %call_dtor.i271

call_dtor.i271:                                   ; preds = %read_dtor.i268
  tail call void %dtor.i270(ptr nonnull %295)
  br label %skip_dtor.i263

skip_dtor.i263:                                   ; preds = %call_dtor.i271, %read_dtor.i268, %lookup_desc.i264, %do_free.i260
  tail call void @free(ptr %hdr.i257)
  br label %bucle_arc_release.exit272

bucle_arc_release.exit272:                        ; preds = %write_cstr.exit254, %skip_dtor.i263
  %hdr.i274 = getelementptr i8, ptr %281, i64 -16
  %rc.i275 = load i64, ptr %hdr.i274, align 4
  %rc1.i276 = add i64 %rc.i275, -1
  store i64 %rc1.i276, ptr %hdr.i274, align 4
  %314 = icmp eq i64 %rc1.i276, 0
  br i1 %314, label %do_free.i277, label %bucle_arc_release.exit289

do_free.i277:                                     ; preds = %bucle_arc_release.exit272
  %tidp.i278 = getelementptr i8, ptr %281, i64 -8
  %tid.i279 = load i32, ptr %tidp.i278, align 4
  %315 = add i32 %tid.i279, -1
  %316 = icmp ult i32 %315, 63
  br i1 %316, label %lookup_desc.i281, label %skip_dtor.i280

lookup_desc.i281:                                 ; preds = %do_free.i277
  %idx.i282 = zext nneg i32 %tid.i279 to i64
  %slot.i283 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i282
  %desc.i284 = load ptr, ptr %slot.i283, align 8
  %317 = icmp eq ptr %desc.i284, null
  br i1 %317, label %skip_dtor.i280, label %read_dtor.i285

read_dtor.i285:                                   ; preds = %lookup_desc.i281
  %dtorp.i286 = getelementptr inbounds nuw i8, ptr %desc.i284, i64 16
  %dtor.i287 = load ptr, ptr %dtorp.i286, align 8
  %318 = icmp eq ptr %dtor.i287, null
  br i1 %318, label %skip_dtor.i280, label %call_dtor.i288

call_dtor.i288:                                   ; preds = %read_dtor.i285
  tail call void %dtor.i287(ptr nonnull %281)
  br label %skip_dtor.i280

skip_dtor.i280:                                   ; preds = %call_dtor.i288, %read_dtor.i285, %lookup_desc.i281, %do_free.i277
  tail call void @free(ptr %hdr.i274)
  br label %bucle_arc_release.exit289

bucle_arc_release.exit289:                        ; preds = %bucle_arc_release.exit272, %skip_dtor.i280
  %319 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %320 = getelementptr inbounds nuw i8, ptr %319, i64 16
  %321 = load ptr, ptr %320, align 8, !tbaa !16
  store i32 1869377395, ptr %321, align 1
  %322 = load ptr, ptr %320, align 8, !tbaa !16
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 4
  store i8 0, ptr %323, align 1, !tbaa !21
  store i64 4, ptr %319, align 8, !tbaa !22
  %hdr.i291 = getelementptr i8, ptr %319, i64 -16
  %rc.i292 = load i64, ptr %hdr.i291, align 8
  %324 = add i64 %rc.i292, 1
  store i64 %324, ptr %hdr.i291, align 8
  %325 = load ptr, ptr @__bucle.src.4.only, align 8
  %326 = icmp eq ptr %325, null
  br i1 %326, label %bucle_arc_release.exit309, label %do_release.i293

do_release.i293:                                  ; preds = %bucle_arc_release.exit289
  %hdr.i294 = getelementptr i8, ptr %325, i64 -16
  %rc.i295 = load i64, ptr %hdr.i294, align 4
  %rc1.i296 = add i64 %rc.i295, -1
  store i64 %rc1.i296, ptr %hdr.i294, align 4
  %327 = icmp eq i64 %rc1.i296, 0
  br i1 %327, label %do_free.i297, label %bucle_arc_release.exit309

do_free.i297:                                     ; preds = %do_release.i293
  %tidp.i298 = getelementptr i8, ptr %325, i64 -8
  %tid.i299 = load i32, ptr %tidp.i298, align 4
  %328 = add i32 %tid.i299, -1
  %329 = icmp ult i32 %328, 63
  br i1 %329, label %lookup_desc.i301, label %skip_dtor.i300

lookup_desc.i301:                                 ; preds = %do_free.i297
  %idx.i302 = zext nneg i32 %tid.i299 to i64
  %slot.i303 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i302
  %desc.i304 = load ptr, ptr %slot.i303, align 8
  %330 = icmp eq ptr %desc.i304, null
  br i1 %330, label %skip_dtor.i300, label %read_dtor.i305

read_dtor.i305:                                   ; preds = %lookup_desc.i301
  %dtorp.i306 = getelementptr inbounds nuw i8, ptr %desc.i304, i64 16
  %dtor.i307 = load ptr, ptr %dtorp.i306, align 8
  %331 = icmp eq ptr %dtor.i307, null
  br i1 %331, label %skip_dtor.i300, label %call_dtor.i308

call_dtor.i308:                                   ; preds = %read_dtor.i305
  tail call void %dtor.i307(ptr nonnull %325)
  br label %skip_dtor.i300

skip_dtor.i300:                                   ; preds = %call_dtor.i308, %read_dtor.i305, %lookup_desc.i301, %do_free.i297
  tail call void @free(ptr %hdr.i294)
  br label %bucle_arc_release.exit309

bucle_arc_release.exit309:                        ; preds = %bucle_arc_release.exit289, %do_release.i293, %skip_dtor.i300
  store ptr %319, ptr @__bucle.src.4.only, align 8
  %rc.i312 = load i64, ptr %hdr.i291, align 4
  %rc1.i313 = add i64 %rc.i312, -1
  store i64 %rc1.i313, ptr %hdr.i291, align 4
  %332 = icmp eq i64 %rc1.i313, 0
  br i1 %332, label %do_free.i314, label %bucle_arc_release.exit326

do_free.i314:                                     ; preds = %bucle_arc_release.exit309
  %tidp.i315 = getelementptr i8, ptr %319, i64 -8
  %tid.i316 = load i32, ptr %tidp.i315, align 4
  %333 = add i32 %tid.i316, -1
  %334 = icmp ult i32 %333, 63
  br i1 %334, label %lookup_desc.i318, label %skip_dtor.i317

lookup_desc.i318:                                 ; preds = %do_free.i314
  %idx.i319 = zext nneg i32 %tid.i316 to i64
  %slot.i320 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i319
  %desc.i321 = load ptr, ptr %slot.i320, align 8
  %335 = icmp eq ptr %desc.i321, null
  br i1 %335, label %skip_dtor.i317, label %read_dtor.i322

read_dtor.i322:                                   ; preds = %lookup_desc.i318
  %dtorp.i323 = getelementptr inbounds nuw i8, ptr %desc.i321, i64 16
  %dtor.i324 = load ptr, ptr %dtorp.i323, align 8
  %336 = icmp eq ptr %dtor.i324, null
  br i1 %336, label %skip_dtor.i317, label %call_dtor.i325

call_dtor.i325:                                   ; preds = %read_dtor.i322
  tail call void %dtor.i324(ptr nonnull %319)
  br label %skip_dtor.i317

skip_dtor.i317:                                   ; preds = %call_dtor.i325, %read_dtor.i322, %lookup_desc.i318, %do_free.i314
  tail call void @free(ptr %hdr.i291)
  br label %bucle_arc_release.exit326

bucle_arc_release.exit326:                        ; preds = %bucle_arc_release.exit309, %skip_dtor.i317
  %337 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %338 = getelementptr inbounds nuw i8, ptr %337, i64 16
  %339 = load ptr, ptr %338, align 8, !tbaa !16
  store i8 43, ptr %339, align 1
  %340 = load ptr, ptr %338, align 8, !tbaa !16
  %341 = getelementptr inbounds nuw i8, ptr %340, i64 1
  store i8 0, ptr %341, align 1, !tbaa !21
  store i64 1, ptr %337, align 8, !tbaa !22
  %342 = load ptr, ptr @__bucle.src.4.only, align 8
  %343 = tail call ptr @pascal_string_ensure(ptr %342)
  %hdr.i.i328 = getelementptr i8, ptr %343, i64 -16
  %344 = load i64, ptr %hdr.i.i328, align 4
  %345 = icmp eq i64 %344, 1
  br i1 %345, label %bucle_string_arc_unique.exit344, label %do_release.i.i329

do_release.i.i329:                                ; preds = %bucle_arc_release.exit326
  %346 = getelementptr inbounds nuw i8, ptr %343, i64 16
  %347 = load ptr, ptr %346, align 8, !tbaa !16
  %348 = load i64, ptr %343, align 8, !tbaa !22
  %349 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %348)
  %350 = getelementptr inbounds nuw i8, ptr %349, i64 16
  %351 = load ptr, ptr %350, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %351, ptr readonly align 1 %347, i64 %348, i1 false)
  %352 = load ptr, ptr %350, align 8, !tbaa !16
  %353 = getelementptr inbounds i8, ptr %352, i64 %348
  store i8 0, ptr %353, align 1, !tbaa !21
  store i64 %348, ptr %349, align 8, !tbaa !22
  %rc.i.i330 = load i64, ptr %hdr.i.i328, align 8
  %rc1.i.i331 = add i64 %rc.i.i330, -1
  store i64 %rc1.i.i331, ptr %hdr.i.i328, align 8
  %354 = icmp eq i64 %rc1.i.i331, 0
  br i1 %354, label %do_free.i.i332, label %bucle_string_arc_unique.exit344

do_free.i.i332:                                   ; preds = %do_release.i.i329
  %tidp.i.i333 = getelementptr i8, ptr %343, i64 -8
  %tid.i.i334 = load i32, ptr %tidp.i.i333, align 4
  %355 = add i32 %tid.i.i334, -1
  %356 = icmp ult i32 %355, 63
  br i1 %356, label %lookup_desc.i.i336, label %skip_dtor.i.i335

lookup_desc.i.i336:                               ; preds = %do_free.i.i332
  %idx.i.i337 = zext nneg i32 %tid.i.i334 to i64
  %slot.i.i338 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i337
  %desc.i.i339 = load ptr, ptr %slot.i.i338, align 8
  %357 = icmp eq ptr %desc.i.i339, null
  br i1 %357, label %skip_dtor.i.i335, label %read_dtor.i.i340

read_dtor.i.i340:                                 ; preds = %lookup_desc.i.i336
  %dtorp.i.i341 = getelementptr inbounds nuw i8, ptr %desc.i.i339, i64 16
  %dtor.i.i342 = load ptr, ptr %dtorp.i.i341, align 8
  %358 = icmp eq ptr %dtor.i.i342, null
  br i1 %358, label %skip_dtor.i.i335, label %call_dtor.i.i343

call_dtor.i.i343:                                 ; preds = %read_dtor.i.i340
  tail call void %dtor.i.i342(ptr nonnull %343) #24
  br label %skip_dtor.i.i335

skip_dtor.i.i335:                                 ; preds = %call_dtor.i.i343, %read_dtor.i.i340, %lookup_desc.i.i336, %do_free.i.i332
  tail call void @free(ptr %hdr.i.i328)
  br label %bucle_string_arc_unique.exit344

bucle_string_arc_unique.exit344:                  ; preds = %bucle_arc_release.exit326, %do_release.i.i329, %skip_dtor.i.i335
  %359 = phi ptr [ %349, %skip_dtor.i.i335 ], [ %343, %bucle_arc_release.exit326 ], [ %349, %do_release.i.i329 ]
  store ptr %359, ptr @__bucle.src.4.only, align 8
  %360 = load i64, ptr %337, align 8, !tbaa !22
  %361 = icmp eq i64 %360, 0
  br i1 %361, label %pascal_string_insert.exit345, label %362

362:                                              ; preds = %bucle_string_arc_unique.exit344
  %363 = load i64, ptr %359, align 8, !tbaa !22
  %364 = add i64 %363, %360
  %365 = tail call i64 @llvm.smin.i64(i64 %363, i64 4)
  %366 = getelementptr inbounds nuw i8, ptr %359, i64 8
  %367 = load i64, ptr %366, align 8, !tbaa !23
  %368 = icmp slt i64 %364, %367
  br i1 %368, label %369, label %372

369:                                              ; preds = %362
  %370 = getelementptr inbounds nuw i8, ptr %359, i64 16
  %371 = load ptr, ptr %370, align 8, !tbaa !16
  br label %384

372:                                              ; preds = %362
  %373 = add i64 %364, 16
  %374 = getelementptr inbounds nuw i8, ptr %359, i64 16
  %375 = icmp slt i64 %373, 0
  br i1 %375, label %376, label %377

376:                                              ; preds = %372
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %373) #24
  unreachable

377:                                              ; preds = %372
  %378 = load ptr, ptr %374, align 8, !tbaa !16
  %379 = tail call i64 @llvm.umax.i64(i64 %373, i64 1)
  %380 = tail call ptr @realloc(ptr noundef %378, i64 noundef %379) #25
  %381 = icmp eq ptr %380, null
  br i1 %381, label %382, label %383

382:                                              ; preds = %377
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

383:                                              ; preds = %377
  store ptr %380, ptr %374, align 8, !tbaa !16
  store i64 %373, ptr %366, align 8, !tbaa !23
  br label %384

384:                                              ; preds = %383, %369
  %385 = phi ptr [ %371, %369 ], [ %380, %383 ]
  %386 = getelementptr inbounds nuw i8, ptr %359, i64 16
  %387 = getelementptr inbounds i8, ptr %385, i64 %365
  %388 = getelementptr inbounds i8, ptr %387, i64 %360
  %389 = sub i64 %363, %365
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %388, ptr align 1 %387, i64 %389, i1 false)
  %390 = load ptr, ptr %386, align 8, !tbaa !16
  %391 = getelementptr inbounds i8, ptr %390, i64 %365
  %392 = load ptr, ptr %338, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %391, ptr align 1 %392, i64 %360, i1 false)
  %393 = load ptr, ptr %386, align 8, !tbaa !16
  %394 = getelementptr inbounds i8, ptr %393, i64 %364
  store i8 0, ptr %394, align 1, !tbaa !21
  store i64 %364, ptr %359, align 8, !tbaa !22
  br label %pascal_string_insert.exit345

pascal_string_insert.exit345:                     ; preds = %bucle_string_arc_unique.exit344, %384
  %hdr.i347 = getelementptr i8, ptr %337, i64 -16
  %rc.i348 = load i64, ptr %hdr.i347, align 4
  %rc1.i349 = add i64 %rc.i348, -1
  store i64 %rc1.i349, ptr %hdr.i347, align 4
  %395 = icmp eq i64 %rc1.i349, 0
  br i1 %395, label %do_free.i350, label %bucle_arc_release.exit362

do_free.i350:                                     ; preds = %pascal_string_insert.exit345
  %tidp.i351 = getelementptr i8, ptr %337, i64 -8
  %tid.i352 = load i32, ptr %tidp.i351, align 4
  %396 = add i32 %tid.i352, -1
  %397 = icmp ult i32 %396, 63
  br i1 %397, label %lookup_desc.i354, label %skip_dtor.i353

lookup_desc.i354:                                 ; preds = %do_free.i350
  %idx.i355 = zext nneg i32 %tid.i352 to i64
  %slot.i356 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i355
  %desc.i357 = load ptr, ptr %slot.i356, align 8
  %398 = icmp eq ptr %desc.i357, null
  br i1 %398, label %skip_dtor.i353, label %read_dtor.i358

read_dtor.i358:                                   ; preds = %lookup_desc.i354
  %dtorp.i359 = getelementptr inbounds nuw i8, ptr %desc.i357, i64 16
  %dtor.i360 = load ptr, ptr %dtorp.i359, align 8
  %399 = icmp eq ptr %dtor.i360, null
  br i1 %399, label %skip_dtor.i353, label %call_dtor.i361

call_dtor.i361:                                   ; preds = %read_dtor.i358
  tail call void %dtor.i360(ptr nonnull %337)
  br label %skip_dtor.i353

skip_dtor.i353:                                   ; preds = %call_dtor.i361, %read_dtor.i358, %lookup_desc.i354, %do_free.i350
  tail call void @free(ptr %hdr.i347)
  br label %bucle_arc_release.exit362

bucle_arc_release.exit362:                        ; preds = %pascal_string_insert.exit345, %skip_dtor.i353
  %400 = load ptr, ptr @__bucle.src.4.only, align 8
  %401 = icmp eq ptr %400, null
  br i1 %401, label %write_cstr.exit382, label %bucle_arc_refcount.exit.i363

bucle_arc_refcount.exit.i363:                     ; preds = %bucle_arc_release.exit362
  %hdr.i.i364 = getelementptr i8, ptr %400, i64 -16
  %402 = load i64, ptr %hdr.i.i364, align 4
  %403 = icmp eq i64 %402, 1
  br i1 %403, label %417, label %do_release.i.i365

do_release.i.i365:                                ; preds = %bucle_arc_refcount.exit.i363
  %404 = getelementptr inbounds nuw i8, ptr %400, i64 16
  %405 = load ptr, ptr %404, align 8, !tbaa !16
  %406 = load i64, ptr %400, align 8, !tbaa !22
  %407 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %406)
  %408 = getelementptr inbounds nuw i8, ptr %407, i64 16
  %409 = load ptr, ptr %408, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %409, ptr readonly align 1 %405, i64 %406, i1 false)
  %410 = load ptr, ptr %408, align 8, !tbaa !16
  %411 = getelementptr inbounds i8, ptr %410, i64 %406
  store i8 0, ptr %411, align 1, !tbaa !21
  store i64 %406, ptr %407, align 8, !tbaa !22
  %rc.i.i366 = load i64, ptr %hdr.i.i364, align 8
  %rc1.i.i367 = add i64 %rc.i.i366, -1
  store i64 %rc1.i.i367, ptr %hdr.i.i364, align 8
  %412 = icmp eq i64 %rc1.i.i367, 0
  br i1 %412, label %do_free.i.i368, label %417

do_free.i.i368:                                   ; preds = %do_release.i.i365
  %tidp.i.i369 = getelementptr i8, ptr %400, i64 -8
  %tid.i.i370 = load i32, ptr %tidp.i.i369, align 4
  %413 = add i32 %tid.i.i370, -1
  %414 = icmp ult i32 %413, 63
  br i1 %414, label %lookup_desc.i.i372, label %skip_dtor.i.i371

lookup_desc.i.i372:                               ; preds = %do_free.i.i368
  %idx.i.i373 = zext nneg i32 %tid.i.i370 to i64
  %slot.i.i374 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i373
  %desc.i.i375 = load ptr, ptr %slot.i.i374, align 8
  %415 = icmp eq ptr %desc.i.i375, null
  br i1 %415, label %skip_dtor.i.i371, label %read_dtor.i.i376

read_dtor.i.i376:                                 ; preds = %lookup_desc.i.i372
  %dtorp.i.i377 = getelementptr inbounds nuw i8, ptr %desc.i.i375, i64 16
  %dtor.i.i378 = load ptr, ptr %dtorp.i.i377, align 8
  %416 = icmp eq ptr %dtor.i.i378, null
  br i1 %416, label %skip_dtor.i.i371, label %call_dtor.i.i379

call_dtor.i.i379:                                 ; preds = %read_dtor.i.i376
  tail call void %dtor.i.i378(ptr nonnull %400) #24
  br label %skip_dtor.i.i371

skip_dtor.i.i371:                                 ; preds = %call_dtor.i.i379, %read_dtor.i.i376, %lookup_desc.i.i372, %do_free.i.i368
  tail call void @free(ptr %hdr.i.i364)
  br label %417

417:                                              ; preds = %bucle_arc_refcount.exit.i363, %do_release.i.i365, %skip_dtor.i.i371
  %.ph507 = phi ptr [ %407, %skip_dtor.i.i371 ], [ %407, %do_release.i.i365 ], [ %400, %bucle_arc_refcount.exit.i363 ]
  store ptr %.ph507, ptr @__bucle.src.4.only, align 8
  %418 = load i64, ptr %.ph507, align 8, !tbaa !22
  %419 = icmp slt i64 %418, 1
  br i1 %419, label %pascal_string_delete.exit381.thread509, label %pascal_string_delete.exit381

pascal_string_delete.exit381:                     ; preds = %417
  %420 = add nsw i64 %418, -1
  %421 = getelementptr inbounds nuw i8, ptr %.ph507, i64 16
  %422 = load ptr, ptr %421, align 8, !tbaa !16
  %423 = getelementptr inbounds nuw i8, ptr %422, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %422, ptr nonnull align 1 %423, i64 %420, i1 false)
  %424 = load ptr, ptr %421, align 8, !tbaa !16
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 %420
  store i8 0, ptr %425, align 1, !tbaa !21
  store i64 %420, ptr %.ph507, align 8, !tbaa !22
  %.pr508 = load ptr, ptr @__bucle.src.4.only, align 8
  %426 = icmp eq ptr %.pr508, null
  br i1 %426, label %write_cstr.exit382, label %pascal_string_delete.exit381.thread509

pascal_string_delete.exit381.thread509:           ; preds = %417, %pascal_string_delete.exit381
  %427 = phi ptr [ %.pr508, %pascal_string_delete.exit381 ], [ %.ph507, %417 ]
  %428 = getelementptr inbounds nuw i8, ptr %427, i64 16
  %429 = load ptr, ptr %428, align 8, !tbaa !16
  br label %write_cstr.exit382

write_cstr.exit382:                               ; preds = %bucle_arc_release.exit362, %pascal_string_delete.exit381, %pascal_string_delete.exit381.thread509
  %430 = phi ptr [ %429, %pascal_string_delete.exit381.thread509 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit381 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit362 ]
  %431 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %430) #24
  %putchar.i383 = tail call i32 @putchar(i32 10)
  %432 = load ptr, ptr @__bucle.src.1.s, align 8
  %433 = icmp eq ptr %432, null
  br i1 %433, label %bucle_arc_release.exit400, label %do_release.i384

do_release.i384:                                  ; preds = %write_cstr.exit382
  %hdr.i385 = getelementptr i8, ptr %432, i64 -16
  %rc.i386 = load i64, ptr %hdr.i385, align 4
  %rc1.i387 = add i64 %rc.i386, -1
  store i64 %rc1.i387, ptr %hdr.i385, align 4
  %434 = icmp eq i64 %rc1.i387, 0
  br i1 %434, label %do_free.i388, label %bucle_arc_release.exit400

do_free.i388:                                     ; preds = %do_release.i384
  %tidp.i389 = getelementptr i8, ptr %432, i64 -8
  %tid.i390 = load i32, ptr %tidp.i389, align 4
  %435 = add i32 %tid.i390, -1
  %436 = icmp ult i32 %435, 63
  br i1 %436, label %lookup_desc.i392, label %skip_dtor.i391

lookup_desc.i392:                                 ; preds = %do_free.i388
  %idx.i393 = zext nneg i32 %tid.i390 to i64
  %slot.i394 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i393
  %desc.i395 = load ptr, ptr %slot.i394, align 8
  %437 = icmp eq ptr %desc.i395, null
  br i1 %437, label %skip_dtor.i391, label %read_dtor.i396

read_dtor.i396:                                   ; preds = %lookup_desc.i392
  %dtorp.i397 = getelementptr inbounds nuw i8, ptr %desc.i395, i64 16
  %dtor.i398 = load ptr, ptr %dtorp.i397, align 8
  %438 = icmp eq ptr %dtor.i398, null
  br i1 %438, label %skip_dtor.i391, label %call_dtor.i399

call_dtor.i399:                                   ; preds = %read_dtor.i396
  tail call void %dtor.i398(ptr nonnull %432)
  br label %skip_dtor.i391

skip_dtor.i391:                                   ; preds = %call_dtor.i399, %read_dtor.i396, %lookup_desc.i392, %do_free.i388
  tail call void @free(ptr %hdr.i385)
  br label %bucle_arc_release.exit400

bucle_arc_release.exit400:                        ; preds = %write_cstr.exit382, %do_release.i384, %skip_dtor.i391
  %439 = load ptr, ptr @__bucle.src.1.t, align 8
  %440 = icmp eq ptr %439, null
  br i1 %440, label %bucle_arc_release.exit417, label %do_release.i401

do_release.i401:                                  ; preds = %bucle_arc_release.exit400
  %hdr.i402 = getelementptr i8, ptr %439, i64 -16
  %rc.i403 = load i64, ptr %hdr.i402, align 4
  %rc1.i404 = add i64 %rc.i403, -1
  store i64 %rc1.i404, ptr %hdr.i402, align 4
  %441 = icmp eq i64 %rc1.i404, 0
  br i1 %441, label %do_free.i405, label %bucle_arc_release.exit417

do_free.i405:                                     ; preds = %do_release.i401
  %tidp.i406 = getelementptr i8, ptr %439, i64 -8
  %tid.i407 = load i32, ptr %tidp.i406, align 4
  %442 = add i32 %tid.i407, -1
  %443 = icmp ult i32 %442, 63
  br i1 %443, label %lookup_desc.i409, label %skip_dtor.i408

lookup_desc.i409:                                 ; preds = %do_free.i405
  %idx.i410 = zext nneg i32 %tid.i407 to i64
  %slot.i411 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i410
  %desc.i412 = load ptr, ptr %slot.i411, align 8
  %444 = icmp eq ptr %desc.i412, null
  br i1 %444, label %skip_dtor.i408, label %read_dtor.i413

read_dtor.i413:                                   ; preds = %lookup_desc.i409
  %dtorp.i414 = getelementptr inbounds nuw i8, ptr %desc.i412, i64 16
  %dtor.i415 = load ptr, ptr %dtorp.i414, align 8
  %445 = icmp eq ptr %dtor.i415, null
  br i1 %445, label %skip_dtor.i408, label %call_dtor.i416

call_dtor.i416:                                   ; preds = %read_dtor.i413
  tail call void %dtor.i415(ptr nonnull %439)
  br label %skip_dtor.i408

skip_dtor.i408:                                   ; preds = %call_dtor.i416, %read_dtor.i413, %lookup_desc.i409, %do_free.i405
  tail call void @free(ptr %hdr.i402)
  br label %bucle_arc_release.exit417

bucle_arc_release.exit417:                        ; preds = %bucle_arc_release.exit400, %do_release.i401, %skip_dtor.i408
  %446 = load ptr, ptr @__bucle.src.1.p, align 8
  %447 = icmp eq ptr %446, null
  br i1 %447, label %bucle_arc_release.exit434, label %do_release.i418

do_release.i418:                                  ; preds = %bucle_arc_release.exit417
  %hdr.i419 = getelementptr i8, ptr %446, i64 -16
  %rc.i420 = load i64, ptr %hdr.i419, align 4
  %rc1.i421 = add i64 %rc.i420, -1
  store i64 %rc1.i421, ptr %hdr.i419, align 4
  %448 = icmp eq i64 %rc1.i421, 0
  br i1 %448, label %do_free.i422, label %bucle_arc_release.exit434

do_free.i422:                                     ; preds = %do_release.i418
  %tidp.i423 = getelementptr i8, ptr %446, i64 -8
  %tid.i424 = load i32, ptr %tidp.i423, align 4
  %449 = add i32 %tid.i424, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i426, label %skip_dtor.i425

lookup_desc.i426:                                 ; preds = %do_free.i422
  %idx.i427 = zext nneg i32 %tid.i424 to i64
  %slot.i428 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i427
  %desc.i429 = load ptr, ptr %slot.i428, align 8
  %451 = icmp eq ptr %desc.i429, null
  br i1 %451, label %skip_dtor.i425, label %read_dtor.i430

read_dtor.i430:                                   ; preds = %lookup_desc.i426
  %dtorp.i431 = getelementptr inbounds nuw i8, ptr %desc.i429, i64 16
  %dtor.i432 = load ptr, ptr %dtorp.i431, align 8
  %452 = icmp eq ptr %dtor.i432, null
  br i1 %452, label %skip_dtor.i425, label %call_dtor.i433

call_dtor.i433:                                   ; preds = %read_dtor.i430
  tail call void %dtor.i432(ptr nonnull %446)
  br label %skip_dtor.i425

skip_dtor.i425:                                   ; preds = %call_dtor.i433, %read_dtor.i430, %lookup_desc.i426, %do_free.i422
  tail call void @free(ptr %hdr.i419)
  br label %bucle_arc_release.exit434

bucle_arc_release.exit434:                        ; preds = %bucle_arc_release.exit417, %do_release.i418, %skip_dtor.i425
  %453 = load ptr, ptr @__bucle.src.1.q, align 8
  %454 = icmp eq ptr %453, null
  br i1 %454, label %bucle_arc_release.exit451, label %do_release.i435

do_release.i435:                                  ; preds = %bucle_arc_release.exit434
  %hdr.i436 = getelementptr i8, ptr %453, i64 -16
  %rc.i437 = load i64, ptr %hdr.i436, align 4
  %rc1.i438 = add i64 %rc.i437, -1
  store i64 %rc1.i438, ptr %hdr.i436, align 4
  %455 = icmp eq i64 %rc1.i438, 0
  br i1 %455, label %do_free.i439, label %bucle_arc_release.exit451

do_free.i439:                                     ; preds = %do_release.i435
  %tidp.i440 = getelementptr i8, ptr %453, i64 -8
  %tid.i441 = load i32, ptr %tidp.i440, align 4
  %456 = add i32 %tid.i441, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i443, label %skip_dtor.i442

lookup_desc.i443:                                 ; preds = %do_free.i439
  %idx.i444 = zext nneg i32 %tid.i441 to i64
  %slot.i445 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i444
  %desc.i446 = load ptr, ptr %slot.i445, align 8
  %458 = icmp eq ptr %desc.i446, null
  br i1 %458, label %skip_dtor.i442, label %read_dtor.i447

read_dtor.i447:                                   ; preds = %lookup_desc.i443
  %dtorp.i448 = getelementptr inbounds nuw i8, ptr %desc.i446, i64 16
  %dtor.i449 = load ptr, ptr %dtorp.i448, align 8
  %459 = icmp eq ptr %dtor.i449, null
  br i1 %459, label %skip_dtor.i442, label %call_dtor.i450

call_dtor.i450:                                   ; preds = %read_dtor.i447
  tail call void %dtor.i449(ptr nonnull %453)
  br label %skip_dtor.i442

skip_dtor.i442:                                   ; preds = %call_dtor.i450, %read_dtor.i447, %lookup_desc.i443, %do_free.i439
  tail call void @free(ptr %hdr.i436)
  br label %bucle_arc_release.exit451

bucle_arc_release.exit451:                        ; preds = %bucle_arc_release.exit434, %do_release.i435, %skip_dtor.i442
  %460 = load ptr, ptr @__bucle.src.4.only, align 8
  %461 = icmp eq ptr %460, null
  br i1 %461, label %bucle_arc_release.exit468, label %do_release.i452

do_release.i452:                                  ; preds = %bucle_arc_release.exit451
  %hdr.i453 = getelementptr i8, ptr %460, i64 -16
  %rc.i454 = load i64, ptr %hdr.i453, align 4
  %rc1.i455 = add i64 %rc.i454, -1
  store i64 %rc1.i455, ptr %hdr.i453, align 4
  %462 = icmp eq i64 %rc1.i455, 0
  br i1 %462, label %do_free.i456, label %bucle_arc_release.exit468

do_free.i456:                                     ; preds = %do_release.i452
  %tidp.i457 = getelementptr i8, ptr %460, i64 -8
  %tid.i458 = load i32, ptr %tidp.i457, align 4
  %463 = add i32 %tid.i458, -1
  %464 = icmp ult i32 %463, 63
  br i1 %464, label %lookup_desc.i460, label %skip_dtor.i459

lookup_desc.i460:                                 ; preds = %do_free.i456
  %idx.i461 = zext nneg i32 %tid.i458 to i64
  %slot.i462 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i461
  %desc.i463 = load ptr, ptr %slot.i462, align 8
  %465 = icmp eq ptr %desc.i463, null
  br i1 %465, label %skip_dtor.i459, label %read_dtor.i464

read_dtor.i464:                                   ; preds = %lookup_desc.i460
  %dtorp.i465 = getelementptr inbounds nuw i8, ptr %desc.i463, i64 16
  %dtor.i466 = load ptr, ptr %dtorp.i465, align 8
  %466 = icmp eq ptr %dtor.i466, null
  br i1 %466, label %skip_dtor.i459, label %call_dtor.i467

call_dtor.i467:                                   ; preds = %read_dtor.i464
  tail call void %dtor.i466(ptr nonnull %460)
  br label %skip_dtor.i459

skip_dtor.i459:                                   ; preds = %call_dtor.i467, %read_dtor.i464, %lookup_desc.i460, %do_free.i456
  tail call void @free(ptr %hdr.i453)
  br label %bucle_arc_release.exit468

bucle_arc_release.exit468:                        ; preds = %bucle_arc_release.exit451, %do_release.i452, %skip_dtor.i459
  %467 = load ptr, ptr @__bucle.src.1.a, align 8
  %468 = icmp eq ptr %467, null
  br i1 %468, label %bucle_arc_release.exit485, label %do_release.i469

do_release.i469:                                  ; preds = %bucle_arc_release.exit468
  %hdr.i470 = getelementptr i8, ptr %467, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 4
  %rc1.i472 = add i64 %rc.i471, -1
  store i64 %rc1.i472, ptr %hdr.i470, align 4
  %469 = icmp eq i64 %rc1.i472, 0
  br i1 %469, label %do_free.i473, label %bucle_arc_release.exit485

do_free.i473:                                     ; preds = %do_release.i469
  %tidp.i474 = getelementptr i8, ptr %467, i64 -8
  %tid.i475 = load i32, ptr %tidp.i474, align 4
  %470 = add i32 %tid.i475, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i477, label %skip_dtor.i476

lookup_desc.i477:                                 ; preds = %do_free.i473
  %idx.i478 = zext nneg i32 %tid.i475 to i64
  %slot.i479 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i478
  %desc.i480 = load ptr, ptr %slot.i479, align 8
  %472 = icmp eq ptr %desc.i480, null
  br i1 %472, label %skip_dtor.i476, label %read_dtor.i481

read_dtor.i481:                                   ; preds = %lookup_desc.i477
  %dtorp.i482 = getelementptr inbounds nuw i8, ptr %desc.i480, i64 16
  %dtor.i483 = load ptr, ptr %dtorp.i482, align 8
  %473 = icmp eq ptr %dtor.i483, null
  br i1 %473, label %skip_dtor.i476, label %call_dtor.i484

call_dtor.i484:                                   ; preds = %read_dtor.i481
  tail call void %dtor.i483(ptr nonnull %467)
  br label %skip_dtor.i476

skip_dtor.i476:                                   ; preds = %call_dtor.i484, %read_dtor.i481, %lookup_desc.i477, %do_free.i473
  tail call void @free(ptr %hdr.i470)
  br label %bucle_arc_release.exit485

bucle_arc_release.exit485:                        ; preds = %bucle_arc_release.exit468, %do_release.i469, %skip_dtor.i476
  %474 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %475 = icmp eq ptr %474, null
  br i1 %475, label %bucle_arc_release.exit502, label %do_release.i486

do_release.i486:                                  ; preds = %bucle_arc_release.exit485
  %hdr.i487 = getelementptr i8, ptr %474, i64 -16
  %rc.i488 = load i64, ptr %hdr.i487, align 4
  %rc1.i489 = add i64 %rc.i488, -1
  store i64 %rc1.i489, ptr %hdr.i487, align 4
  %476 = icmp eq i64 %rc1.i489, 0
  br i1 %476, label %do_free.i490, label %bucle_arc_release.exit502

do_free.i490:                                     ; preds = %do_release.i486
  %tidp.i491 = getelementptr i8, ptr %474, i64 -8
  %tid.i492 = load i32, ptr %tidp.i491, align 4
  %477 = add i32 %tid.i492, -1
  %478 = icmp ult i32 %477, 63
  br i1 %478, label %lookup_desc.i494, label %skip_dtor.i493

lookup_desc.i494:                                 ; preds = %do_free.i490
  %idx.i495 = zext nneg i32 %tid.i492 to i64
  %slot.i496 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i495
  %desc.i497 = load ptr, ptr %slot.i496, align 8
  %479 = icmp eq ptr %desc.i497, null
  br i1 %479, label %skip_dtor.i493, label %read_dtor.i498

read_dtor.i498:                                   ; preds = %lookup_desc.i494
  %dtorp.i499 = getelementptr inbounds nuw i8, ptr %desc.i497, i64 16
  %dtor.i500 = load ptr, ptr %dtorp.i499, align 8
  %480 = icmp eq ptr %dtor.i500, null
  br i1 %480, label %skip_dtor.i493, label %call_dtor.i501

call_dtor.i501:                                   ; preds = %read_dtor.i498
  tail call void %dtor.i500(ptr nonnull %474)
  br label %skip_dtor.i493

skip_dtor.i493:                                   ; preds = %call_dtor.i501, %read_dtor.i498, %lookup_desc.i494, %do_free.i490
  tail call void @free(ptr %hdr.i487)
  br label %bucle_arc_release.exit502

bucle_arc_release.exit502:                        ; preds = %bucle_arc_release.exit485, %do_release.i486, %skip_dtor.i493
  ret i32 0
}

; Function Attrs: uwtable
define void @__bucle.src.4.bump(ptr captures(none) %0) local_unnamed_addr #0 {
entry:
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  store i8 60, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !16
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 1
  store i8 0, ptr %5, align 1, !tbaa !21
  store i64 1, ptr %1, align 8, !tbaa !22
  %6 = load ptr, ptr %0, align 8
  %7 = tail call ptr @pascal_string_ensure(ptr %6)
  %hdr.i.i = getelementptr i8, ptr %7, i64 -16
  %8 = load i64, ptr %hdr.i.i, align 4
  %9 = icmp eq i64 %8, 1
  br i1 %9, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %entry
  %10 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %11 = load ptr, ptr %10, align 8, !tbaa !16
  %12 = load i64, ptr %7, align 8, !tbaa !22
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr readonly align 1 %11, i64 %12, i1 false)
  %16 = load ptr, ptr %14, align 8, !tbaa !16
  %17 = getelementptr inbounds i8, ptr %16, i64 %12
  store i8 0, ptr %17, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %18 = icmp eq i64 %rc1.i.i, 0
  br i1 %18, label %do_free.i.i, label %bucle_string_arc_unique.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %7, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %19 = add i32 %tid.i.i, -1
  %20 = icmp ult i32 %19, 63
  br i1 %20, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %21 = icmp eq ptr %desc.i.i, null
  br i1 %21, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %22 = icmp eq ptr %dtor.i.i, null
  br i1 %22, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %7) #24
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_string_arc_unique.exit

bucle_string_arc_unique.exit:                     ; preds = %entry, %do_release.i.i, %skip_dtor.i.i
  %23 = phi ptr [ %13, %skip_dtor.i.i ], [ %7, %entry ], [ %13, %do_release.i.i ]
  store ptr %23, ptr %0, align 8
  %24 = load i64, ptr %1, align 8, !tbaa !22
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %pascal_string_insert.exit, label %26

26:                                               ; preds = %bucle_string_arc_unique.exit
  %27 = load i64, ptr %23, align 8, !tbaa !22
  %28 = add i64 %27, %24
  %29 = tail call i64 @llvm.smin.i64(i64 %27, i64 0)
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %31 = load i64, ptr %30, align 8, !tbaa !23
  %32 = icmp slt i64 %28, %31
  br i1 %32, label %33, label %36

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !16
  br label %48

36:                                               ; preds = %26
  %37 = add i64 %28, 16
  %38 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %39 = icmp slt i64 %37, 0
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %37) #24
  unreachable

41:                                               ; preds = %36
  %42 = load ptr, ptr %38, align 8, !tbaa !16
  %43 = tail call i64 @llvm.umax.i64(i64 %37, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %42, i64 noundef %43) #25
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %38, align 8, !tbaa !16
  store i64 %37, ptr %30, align 8, !tbaa !23
  br label %48

48:                                               ; preds = %47, %33
  %49 = phi ptr [ %35, %33 ], [ %44, %47 ]
  %50 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %51 = getelementptr inbounds i8, ptr %49, i64 %29
  %52 = getelementptr inbounds i8, ptr %51, i64 %24
  %53 = sub i64 %27, %29
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %52, ptr align 1 %51, i64 %53, i1 false)
  %54 = load ptr, ptr %50, align 8, !tbaa !16
  %55 = getelementptr inbounds i8, ptr %54, i64 %29
  %56 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %55, ptr align 1 %56, i64 %24, i1 false)
  %57 = load ptr, ptr %50, align 8, !tbaa !16
  %58 = getelementptr inbounds i8, ptr %57, i64 %28
  store i8 0, ptr %58, align 1, !tbaa !21
  store i64 %28, ptr %23, align 8, !tbaa !22
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %bucle_string_arc_unique.exit, %48
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %59 = icmp eq i64 %rc1.i, 0
  br i1 %59, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_string_insert.exit
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %60 = add i32 %tid.i, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %62 = icmp eq ptr %desc.i, null
  br i1 %62, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %63 = icmp eq ptr %dtor.i, null
  br i1 %63, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_insert.exit, %skip_dtor.i
  ret void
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
