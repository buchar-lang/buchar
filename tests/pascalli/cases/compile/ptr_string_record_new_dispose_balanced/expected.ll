; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.c = local_unnamed_addr global ptr null
@__bucle.src.1.r = local_unnamed_addr global { ptr, i64, [2 x ptr] } zeroinitializer
@__bucle.src.4.back = local_unnamed_addr global { ptr, i64, [2 x ptr] } zeroinitializer
@.str.lit.5 = private unnamed_addr constant [6 x i8] c"first\00", align 1
@.str.lit.13 = private unnamed_addr constant [4 x i8] c"tag\00", align 1
@.str.lit.131 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.11 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.16 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.5, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !14
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !19
  store i64 5, ptr %6, align 8, !tbaa !20
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.r, align 16
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i4 = getelementptr i8, ptr %12, i64 -16
  %rc.i5 = load i64, ptr %hdr.i4, align 4
  %rc1.i = add i64 %rc.i5, -1
  store i64 %rc1.i, ptr %hdr.i4, align 4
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
  tail call void @free(ptr %hdr.i4)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.r, align 16
  %rc.i8 = load i64, ptr %hdr.i, align 4
  %rc1.i9 = add i64 %rc.i8, -1
  store i64 %rc1.i9, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i9, 0
  br i1 %19, label %do_free.i10, label %bucle_arc_release.exit22

do_free.i10:                                      ; preds = %bucle_arc_release.exit
  %tidp.i11 = getelementptr i8, ptr %6, i64 -8
  %tid.i12 = load i32, ptr %tidp.i11, align 4
  %20 = add i32 %tid.i12, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i14, label %skip_dtor.i13

lookup_desc.i14:                                  ; preds = %do_free.i10
  %idx.i15 = zext nneg i32 %tid.i12 to i64
  %slot.i16 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i15
  %desc.i17 = load ptr, ptr %slot.i16, align 8
  %22 = icmp eq ptr %desc.i17, null
  br i1 %22, label %skip_dtor.i13, label %read_dtor.i18

read_dtor.i18:                                    ; preds = %lookup_desc.i14
  %dtorp.i19 = getelementptr inbounds nuw i8, ptr %desc.i17, i64 16
  %dtor.i20 = load ptr, ptr %dtorp.i19, align 8
  %23 = icmp eq ptr %dtor.i20, null
  br i1 %23, label %skip_dtor.i13, label %call_dtor.i21

call_dtor.i21:                                    ; preds = %read_dtor.i18
  tail call void %dtor.i20(ptr nonnull %6)
  br label %skip_dtor.i13

skip_dtor.i13:                                    ; preds = %call_dtor.i21, %read_dtor.i18, %lookup_desc.i14, %do_free.i10
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit22

bucle_arc_release.exit22:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i13
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %24 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %26, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.13, i64 3, i1 false)
  %27 = load ptr, ptr %25, align 8, !tbaa !14
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 3
  store i8 0, ptr %28, align 1, !tbaa !19
  store i64 3, ptr %24, align 8, !tbaa !20
  %hdr.i23 = getelementptr i8, ptr %24, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 8
  %29 = add i64 %rc.i24, 1
  store i64 %29, ptr %hdr.i23, align 8
  %30 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit41, label %do_release.i25

do_release.i25:                                   ; preds = %bucle_arc_release.exit22
  %hdr.i26 = getelementptr i8, ptr %30, i64 -16
  %rc.i27 = load i64, ptr %hdr.i26, align 4
  %rc1.i28 = add i64 %rc.i27, -1
  store i64 %rc1.i28, ptr %hdr.i26, align 4
  %32 = icmp eq i64 %rc1.i28, 0
  br i1 %32, label %do_free.i29, label %bucle_arc_release.exit41

do_free.i29:                                      ; preds = %do_release.i25
  %tidp.i30 = getelementptr i8, ptr %30, i64 -8
  %tid.i31 = load i32, ptr %tidp.i30, align 4
  %33 = add i32 %tid.i31, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i33, label %skip_dtor.i32

lookup_desc.i33:                                  ; preds = %do_free.i29
  %idx.i34 = zext nneg i32 %tid.i31 to i64
  %slot.i35 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34
  %desc.i36 = load ptr, ptr %slot.i35, align 8
  %35 = icmp eq ptr %desc.i36, null
  br i1 %35, label %skip_dtor.i32, label %read_dtor.i37

read_dtor.i37:                                    ; preds = %lookup_desc.i33
  %dtorp.i38 = getelementptr inbounds nuw i8, ptr %desc.i36, i64 16
  %dtor.i39 = load ptr, ptr %dtorp.i38, align 8
  %36 = icmp eq ptr %dtor.i39, null
  br i1 %36, label %skip_dtor.i32, label %call_dtor.i40

call_dtor.i40:                                    ; preds = %read_dtor.i37
  tail call void %dtor.i39(ptr nonnull %30)
  br label %skip_dtor.i32

skip_dtor.i32:                                    ; preds = %call_dtor.i40, %read_dtor.i37, %lookup_desc.i33, %do_free.i29
  tail call void @free(ptr %hdr.i26)
  br label %bucle_arc_release.exit41

bucle_arc_release.exit41:                         ; preds = %bucle_arc_release.exit22, %do_release.i25, %skip_dtor.i32
  store ptr %24, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %rc.i44 = load i64, ptr %hdr.i23, align 4
  %rc1.i45 = add i64 %rc.i44, -1
  store i64 %rc1.i45, ptr %hdr.i23, align 4
  %37 = icmp eq i64 %rc1.i45, 0
  br i1 %37, label %do_free.i46, label %bucle_arc_release.exit58

do_free.i46:                                      ; preds = %bucle_arc_release.exit41
  %tidp.i47 = getelementptr i8, ptr %24, i64 -8
  %tid.i48 = load i32, ptr %tidp.i47, align 4
  %38 = add i32 %tid.i48, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i50, label %skip_dtor.i49

lookup_desc.i50:                                  ; preds = %do_free.i46
  %idx.i51 = zext nneg i32 %tid.i48 to i64
  %slot.i52 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i51
  %desc.i53 = load ptr, ptr %slot.i52, align 8
  %40 = icmp eq ptr %desc.i53, null
  br i1 %40, label %skip_dtor.i49, label %read_dtor.i54

read_dtor.i54:                                    ; preds = %lookup_desc.i50
  %dtorp.i55 = getelementptr inbounds nuw i8, ptr %desc.i53, i64 16
  %dtor.i56 = load ptr, ptr %dtorp.i55, align 8
  %41 = icmp eq ptr %dtor.i56, null
  br i1 %41, label %skip_dtor.i49, label %call_dtor.i57

call_dtor.i57:                                    ; preds = %read_dtor.i54
  tail call void %dtor.i56(ptr nonnull %24)
  br label %skip_dtor.i49

skip_dtor.i49:                                    ; preds = %call_dtor.i57, %read_dtor.i54, %lookup_desc.i50, %do_free.i46
  tail call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit58

bucle_arc_release.exit58:                         ; preds = %bucle_arc_release.exit41, %skip_dtor.i49
  %42 = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  %43 = icmp eq ptr %42, null
  br i1 %43, label %oom.err0, label %bucle_arc_release.exit92

oom.err0:                                         ; preds = %bucle_arc_release.exit58
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.131)
  unreachable

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit58
  store ptr %42, ptr @__bucle.src.1.p, align 8
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %42, ptr noundef nonnull align 16 dereferenceable(32) @__bucle.src.1.r, i64 32, i1 false)
  %46 = load ptr, ptr %42, align 8
  %47 = icmp eq ptr %46, null
  br i1 %47, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit92
  %hdr.i93 = getelementptr i8, ptr %46, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %48 = add i64 %rc.i94, 1
  store i64 %48, ptr %hdr.i93, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit92, %do_retain.i
  %49 = load ptr, ptr %44, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %bucle_arc_retain.exit98, label %do_retain.i95

do_retain.i95:                                    ; preds = %bucle_arc_retain.exit
  %hdr.i96 = getelementptr i8, ptr %49, i64 -16
  %rc.i97 = load i64, ptr %hdr.i96, align 4
  %51 = add i64 %rc.i97, 1
  store i64 %51, ptr %hdr.i96, align 4
  br label %bucle_arc_retain.exit98

bucle_arc_retain.exit98:                          ; preds = %bucle_arc_retain.exit, %do_retain.i95
  %52 = load ptr, ptr %45, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %bucle_arc_retain.exit102, label %do_retain.i99

do_retain.i99:                                    ; preds = %bucle_arc_retain.exit98
  %hdr.i100 = getelementptr i8, ptr %52, i64 -16
  %rc.i101 = load i64, ptr %hdr.i100, align 4
  %54 = add i64 %rc.i101, 1
  store i64 %54, ptr %hdr.i100, align 4
  br label %bucle_arc_retain.exit102

bucle_arc_retain.exit102:                         ; preds = %bucle_arc_retain.exit98, %do_retain.i99
  %55 = load ptr, ptr @__bucle.src.1.r, align 16
  %56 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !14
  store i8 63, ptr %58, align 1
  %59 = load ptr, ptr %57, align 8, !tbaa !14
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 1
  store i8 0, ptr %60, align 1, !tbaa !19
  store i64 1, ptr %56, align 8, !tbaa !20
  %61 = icmp eq ptr %55, null
  br i1 %61, label %.thread, label %63

.thread:                                          ; preds = %bucle_arc_retain.exit102
  %62 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

63:                                               ; preds = %bucle_arc_retain.exit102
  %64 = load i64, ptr %55, align 8, !tbaa !20
  %65 = add i64 %64, 1
  %66 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %65)
  %67 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !14
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %63
  %69 = phi ptr [ %66, %63 ], [ %62, %.thread ]
  %70 = phi i64 [ %65, %63 ], [ 1, %.thread ]
  %71 = phi i64 [ %64, %63 ], [ 0, %.thread ]
  %72 = phi ptr [ %68, %63 ], [ @kPascalEmptyStringData, %.thread ]
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 16
  %74 = load ptr, ptr %73, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %74, ptr align 1 %72, i64 %71, i1 false)
  %75 = load ptr, ptr %73, align 8, !tbaa !14
  %76 = load ptr, ptr %57, align 8, !tbaa !14
  %77 = getelementptr inbounds i8, ptr %75, i64 %71
  %78 = load i8, ptr %76, align 1
  store i8 %78, ptr %77, align 1
  %79 = load ptr, ptr %73, align 8, !tbaa !14
  %80 = getelementptr inbounds i8, ptr %79, i64 %70
  store i8 0, ptr %80, align 1, !tbaa !19
  store i64 %70, ptr %69, align 8, !tbaa !20
  %hdr.i104 = getelementptr i8, ptr %69, i64 -16
  %rc.i105 = load i64, ptr %hdr.i104, align 8
  %81 = add i64 %rc.i105, 1
  store i64 %81, ptr %hdr.i104, align 8
  %82 = load ptr, ptr @__bucle.src.1.r, align 16
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_release.exit122, label %do_release.i106

do_release.i106:                                  ; preds = %pascal_string_concat.exit
  %hdr.i107 = getelementptr i8, ptr %82, i64 -16
  %rc.i108 = load i64, ptr %hdr.i107, align 4
  %rc1.i109 = add i64 %rc.i108, -1
  store i64 %rc1.i109, ptr %hdr.i107, align 4
  %84 = icmp eq i64 %rc1.i109, 0
  br i1 %84, label %do_free.i110, label %bucle_arc_release.exit122

do_free.i110:                                     ; preds = %do_release.i106
  %tidp.i111 = getelementptr i8, ptr %82, i64 -8
  %tid.i112 = load i32, ptr %tidp.i111, align 4
  %85 = add i32 %tid.i112, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i114, label %skip_dtor.i113

lookup_desc.i114:                                 ; preds = %do_free.i110
  %idx.i115 = zext nneg i32 %tid.i112 to i64
  %slot.i116 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i115
  %desc.i117 = load ptr, ptr %slot.i116, align 8
  %87 = icmp eq ptr %desc.i117, null
  br i1 %87, label %skip_dtor.i113, label %read_dtor.i118

read_dtor.i118:                                   ; preds = %lookup_desc.i114
  %dtorp.i119 = getelementptr inbounds nuw i8, ptr %desc.i117, i64 16
  %dtor.i120 = load ptr, ptr %dtorp.i119, align 8
  %88 = icmp eq ptr %dtor.i120, null
  br i1 %88, label %skip_dtor.i113, label %call_dtor.i121

call_dtor.i121:                                   ; preds = %read_dtor.i118
  tail call void %dtor.i120(ptr nonnull %82)
  br label %skip_dtor.i113

skip_dtor.i113:                                   ; preds = %call_dtor.i121, %read_dtor.i118, %lookup_desc.i114, %do_free.i110
  tail call void @free(ptr %hdr.i107)
  br label %bucle_arc_release.exit122

bucle_arc_release.exit122:                        ; preds = %pascal_string_concat.exit, %do_release.i106, %skip_dtor.i113
  store ptr %69, ptr @__bucle.src.1.r, align 16
  %rc.i125 = load i64, ptr %hdr.i104, align 4
  %rc1.i126 = add i64 %rc.i125, -1
  store i64 %rc1.i126, ptr %hdr.i104, align 4
  %89 = icmp eq i64 %rc1.i126, 0
  br i1 %89, label %do_free.i127, label %bucle_arc_release.exit139

do_free.i127:                                     ; preds = %bucle_arc_release.exit122
  %tidp.i128 = getelementptr i8, ptr %69, i64 -8
  %tid.i129 = load i32, ptr %tidp.i128, align 4
  %90 = add i32 %tid.i129, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i131, label %skip_dtor.i130

lookup_desc.i131:                                 ; preds = %do_free.i127
  %idx.i132 = zext nneg i32 %tid.i129 to i64
  %slot.i133 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i132
  %desc.i134 = load ptr, ptr %slot.i133, align 8
  %92 = icmp eq ptr %desc.i134, null
  br i1 %92, label %skip_dtor.i130, label %read_dtor.i135

read_dtor.i135:                                   ; preds = %lookup_desc.i131
  %dtorp.i136 = getelementptr inbounds nuw i8, ptr %desc.i134, i64 16
  %dtor.i137 = load ptr, ptr %dtorp.i136, align 8
  %93 = icmp eq ptr %dtor.i137, null
  br i1 %93, label %skip_dtor.i130, label %call_dtor.i138

call_dtor.i138:                                   ; preds = %read_dtor.i135
  tail call void %dtor.i137(ptr nonnull %69)
  br label %skip_dtor.i130

skip_dtor.i130:                                   ; preds = %call_dtor.i138, %read_dtor.i135, %lookup_desc.i131, %do_free.i127
  tail call void @free(ptr %hdr.i104)
  br label %bucle_arc_release.exit139

bucle_arc_release.exit139:                        ; preds = %bucle_arc_release.exit122, %skip_dtor.i130
  %hdr.i141 = getelementptr i8, ptr %56, i64 -16
  %rc.i142 = load i64, ptr %hdr.i141, align 4
  %rc1.i143 = add i64 %rc.i142, -1
  store i64 %rc1.i143, ptr %hdr.i141, align 4
  %94 = icmp eq i64 %rc1.i143, 0
  br i1 %94, label %do_free.i144, label %bucle_arc_release.exit156

do_free.i144:                                     ; preds = %bucle_arc_release.exit139
  %tidp.i145 = getelementptr i8, ptr %56, i64 -8
  %tid.i146 = load i32, ptr %tidp.i145, align 4
  %95 = add i32 %tid.i146, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i148, label %skip_dtor.i147

lookup_desc.i148:                                 ; preds = %do_free.i144
  %idx.i149 = zext nneg i32 %tid.i146 to i64
  %slot.i150 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i149
  %desc.i151 = load ptr, ptr %slot.i150, align 8
  %97 = icmp eq ptr %desc.i151, null
  br i1 %97, label %skip_dtor.i147, label %read_dtor.i152

read_dtor.i152:                                   ; preds = %lookup_desc.i148
  %dtorp.i153 = getelementptr inbounds nuw i8, ptr %desc.i151, i64 16
  %dtor.i154 = load ptr, ptr %dtorp.i153, align 8
  %98 = icmp eq ptr %dtor.i154, null
  br i1 %98, label %skip_dtor.i147, label %call_dtor.i155

call_dtor.i155:                                   ; preds = %read_dtor.i152
  tail call void %dtor.i154(ptr nonnull %56)
  br label %skip_dtor.i147

skip_dtor.i147:                                   ; preds = %call_dtor.i155, %read_dtor.i152, %lookup_desc.i148, %do_free.i144
  tail call void @free(ptr %hdr.i141)
  br label %bucle_arc_release.exit156

bucle_arc_release.exit156:                        ; preds = %bucle_arc_release.exit139, %skip_dtor.i147
  %99 = load ptr, ptr @__bucle.src.1.p, align 8
  %100 = load ptr, ptr @__bucle.src.4.back, align 16
  %101 = icmp eq ptr %100, null
  br i1 %101, label %bucle_arc_release.exit173, label %do_release.i157

do_release.i157:                                  ; preds = %bucle_arc_release.exit156
  %hdr.i158 = getelementptr i8, ptr %100, i64 -16
  %rc.i159 = load i64, ptr %hdr.i158, align 4
  %rc1.i160 = add i64 %rc.i159, -1
  store i64 %rc1.i160, ptr %hdr.i158, align 4
  %102 = icmp eq i64 %rc1.i160, 0
  br i1 %102, label %do_free.i161, label %bucle_arc_release.exit173

do_free.i161:                                     ; preds = %do_release.i157
  %tidp.i162 = getelementptr i8, ptr %100, i64 -8
  %tid.i163 = load i32, ptr %tidp.i162, align 4
  %103 = add i32 %tid.i163, -1
  %104 = icmp ult i32 %103, 63
  br i1 %104, label %lookup_desc.i165, label %skip_dtor.i164

lookup_desc.i165:                                 ; preds = %do_free.i161
  %idx.i166 = zext nneg i32 %tid.i163 to i64
  %slot.i167 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i166
  %desc.i168 = load ptr, ptr %slot.i167, align 8
  %105 = icmp eq ptr %desc.i168, null
  br i1 %105, label %skip_dtor.i164, label %read_dtor.i169

read_dtor.i169:                                   ; preds = %lookup_desc.i165
  %dtorp.i170 = getelementptr inbounds nuw i8, ptr %desc.i168, i64 16
  %dtor.i171 = load ptr, ptr %dtorp.i170, align 8
  %106 = icmp eq ptr %dtor.i171, null
  br i1 %106, label %skip_dtor.i164, label %call_dtor.i172

call_dtor.i172:                                   ; preds = %read_dtor.i169
  tail call void %dtor.i171(ptr nonnull %100)
  br label %skip_dtor.i164

skip_dtor.i164:                                   ; preds = %call_dtor.i172, %read_dtor.i169, %lookup_desc.i165, %do_free.i161
  tail call void @free(ptr %hdr.i158)
  br label %bucle_arc_release.exit173

bucle_arc_release.exit173:                        ; preds = %bucle_arc_release.exit156, %do_release.i157, %skip_dtor.i164
  %107 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 16), align 16
  %108 = icmp eq ptr %107, null
  br i1 %108, label %bucle_arc_release.exit190, label %do_release.i174

do_release.i174:                                  ; preds = %bucle_arc_release.exit173
  %hdr.i175 = getelementptr i8, ptr %107, i64 -16
  %rc.i176 = load i64, ptr %hdr.i175, align 4
  %rc1.i177 = add i64 %rc.i176, -1
  store i64 %rc1.i177, ptr %hdr.i175, align 4
  %109 = icmp eq i64 %rc1.i177, 0
  br i1 %109, label %do_free.i178, label %bucle_arc_release.exit190

do_free.i178:                                     ; preds = %do_release.i174
  %tidp.i179 = getelementptr i8, ptr %107, i64 -8
  %tid.i180 = load i32, ptr %tidp.i179, align 4
  %110 = add i32 %tid.i180, -1
  %111 = icmp ult i32 %110, 63
  br i1 %111, label %lookup_desc.i182, label %skip_dtor.i181

lookup_desc.i182:                                 ; preds = %do_free.i178
  %idx.i183 = zext nneg i32 %tid.i180 to i64
  %slot.i184 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i183
  %desc.i185 = load ptr, ptr %slot.i184, align 8
  %112 = icmp eq ptr %desc.i185, null
  br i1 %112, label %skip_dtor.i181, label %read_dtor.i186

read_dtor.i186:                                   ; preds = %lookup_desc.i182
  %dtorp.i187 = getelementptr inbounds nuw i8, ptr %desc.i185, i64 16
  %dtor.i188 = load ptr, ptr %dtorp.i187, align 8
  %113 = icmp eq ptr %dtor.i188, null
  br i1 %113, label %skip_dtor.i181, label %call_dtor.i189

call_dtor.i189:                                   ; preds = %read_dtor.i186
  tail call void %dtor.i188(ptr nonnull %107)
  br label %skip_dtor.i181

skip_dtor.i181:                                   ; preds = %call_dtor.i189, %read_dtor.i186, %lookup_desc.i182, %do_free.i178
  tail call void @free(ptr %hdr.i175)
  br label %bucle_arc_release.exit190

bucle_arc_release.exit190:                        ; preds = %bucle_arc_release.exit173, %do_release.i174, %skip_dtor.i181
  %114 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 24), align 8
  %115 = icmp eq ptr %114, null
  br i1 %115, label %bucle_arc_release.exit207, label %do_release.i191

do_release.i191:                                  ; preds = %bucle_arc_release.exit190
  %hdr.i192 = getelementptr i8, ptr %114, i64 -16
  %rc.i193 = load i64, ptr %hdr.i192, align 4
  %rc1.i194 = add i64 %rc.i193, -1
  store i64 %rc1.i194, ptr %hdr.i192, align 4
  %116 = icmp eq i64 %rc1.i194, 0
  br i1 %116, label %do_free.i195, label %bucle_arc_release.exit207

do_free.i195:                                     ; preds = %do_release.i191
  %tidp.i196 = getelementptr i8, ptr %114, i64 -8
  %tid.i197 = load i32, ptr %tidp.i196, align 4
  %117 = add i32 %tid.i197, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i199, label %skip_dtor.i198

lookup_desc.i199:                                 ; preds = %do_free.i195
  %idx.i200 = zext nneg i32 %tid.i197 to i64
  %slot.i201 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i200
  %desc.i202 = load ptr, ptr %slot.i201, align 8
  %119 = icmp eq ptr %desc.i202, null
  br i1 %119, label %skip_dtor.i198, label %read_dtor.i203

read_dtor.i203:                                   ; preds = %lookup_desc.i199
  %dtorp.i204 = getelementptr inbounds nuw i8, ptr %desc.i202, i64 16
  %dtor.i205 = load ptr, ptr %dtorp.i204, align 8
  %120 = icmp eq ptr %dtor.i205, null
  br i1 %120, label %skip_dtor.i198, label %call_dtor.i206

call_dtor.i206:                                   ; preds = %read_dtor.i203
  tail call void %dtor.i205(ptr nonnull %114)
  br label %skip_dtor.i198

skip_dtor.i198:                                   ; preds = %call_dtor.i206, %read_dtor.i203, %lookup_desc.i199, %do_free.i195
  tail call void @free(ptr %hdr.i192)
  br label %bucle_arc_release.exit207

bucle_arc_release.exit207:                        ; preds = %bucle_arc_release.exit190, %do_release.i191, %skip_dtor.i198
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) @__bucle.src.4.back, ptr noundef nonnull align 1 dereferenceable(32) %99, i64 32, i1 false)
  %121 = load ptr, ptr @__bucle.src.4.back, align 16
  %122 = icmp eq ptr %121, null
  br i1 %122, label %bucle_arc_retain.exit211, label %do_retain.i208

do_retain.i208:                                   ; preds = %bucle_arc_release.exit207
  %hdr.i209 = getelementptr i8, ptr %121, i64 -16
  %rc.i210 = load i64, ptr %hdr.i209, align 4
  %123 = add i64 %rc.i210, 1
  store i64 %123, ptr %hdr.i209, align 4
  br label %bucle_arc_retain.exit211

bucle_arc_retain.exit211:                         ; preds = %bucle_arc_release.exit207, %do_retain.i208
  %124 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 16), align 16
  %125 = icmp eq ptr %124, null
  br i1 %125, label %bucle_arc_retain.exit215, label %do_retain.i212

do_retain.i212:                                   ; preds = %bucle_arc_retain.exit211
  %hdr.i213 = getelementptr i8, ptr %124, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %126 = add i64 %rc.i214, 1
  store i64 %126, ptr %hdr.i213, align 4
  br label %bucle_arc_retain.exit215

bucle_arc_retain.exit215:                         ; preds = %bucle_arc_retain.exit211, %do_retain.i212
  %127 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 24), align 8
  %128 = icmp eq ptr %127, null
  br i1 %128, label %bucle_arc_retain.exit219, label %do_retain.i216

do_retain.i216:                                   ; preds = %bucle_arc_retain.exit215
  %hdr.i217 = getelementptr i8, ptr %127, i64 -16
  %rc.i218 = load i64, ptr %hdr.i217, align 4
  %129 = add i64 %rc.i218, 1
  store i64 %129, ptr %hdr.i217, align 4
  br label %bucle_arc_retain.exit219

bucle_arc_retain.exit219:                         ; preds = %bucle_arc_retain.exit215, %do_retain.i216
  %130 = load ptr, ptr @__bucle.src.4.back, align 16
  %131 = icmp eq ptr %130, null
  br i1 %131, label %write_cstr.exit, label %132

132:                                              ; preds = %bucle_arc_retain.exit219
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %134 = load ptr, ptr %133, align 8, !tbaa !14
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_retain.exit219, %132
  %135 = phi ptr [ %134, %132 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit219 ]
  %136 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %135) #16
  %137 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %139 = load ptr, ptr %138, align 8, !tbaa !14
  store i8 32, ptr %139, align 1
  %140 = load ptr, ptr %138, align 8, !tbaa !14
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 1
  store i8 0, ptr %141, align 1, !tbaa !19
  store i64 1, ptr %137, align 8, !tbaa !20
  %142 = load ptr, ptr %138, align 8, !tbaa !14
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %142) #16
  %144 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 8), align 8
  %145 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %144)
  %146 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !14
  store i8 32, ptr %148, align 1
  %149 = load ptr, ptr %147, align 8, !tbaa !14
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 1
  store i8 0, ptr %150, align 1, !tbaa !19
  store i64 1, ptr %146, align 8, !tbaa !20
  %151 = load ptr, ptr %147, align 8, !tbaa !14
  %152 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %151) #16
  %153 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 24), align 8
  %154 = icmp eq ptr %153, null
  br i1 %154, label %write_cstr.exit220, label %155

155:                                              ; preds = %write_cstr.exit
  %156 = getelementptr inbounds nuw i8, ptr %153, i64 16
  %157 = load ptr, ptr %156, align 8, !tbaa !14
  br label %write_cstr.exit220

write_cstr.exit220:                               ; preds = %write_cstr.exit, %155
  %158 = phi ptr [ %157, %155 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %159 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %158) #16
  %160 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !14
  store i8 32, ptr %162, align 1
  %163 = load ptr, ptr %161, align 8, !tbaa !14
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 1
  store i8 0, ptr %164, align 1, !tbaa !19
  store i64 1, ptr %160, align 8, !tbaa !20
  %165 = load ptr, ptr %161, align 8, !tbaa !14
  %166 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %165) #16
  %167 = load ptr, ptr @__bucle.src.1.r, align 16
  %168 = icmp eq ptr %167, null
  br i1 %168, label %write_cstr.exit221, label %169

169:                                              ; preds = %write_cstr.exit220
  %170 = getelementptr inbounds nuw i8, ptr %167, i64 16
  %171 = load ptr, ptr %170, align 8, !tbaa !14
  br label %write_cstr.exit221

write_cstr.exit221:                               ; preds = %write_cstr.exit220, %169
  %172 = phi ptr [ %171, %169 ], [ @kPascalEmptyStringData, %write_cstr.exit220 ]
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %172) #16
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i223 = getelementptr i8, ptr %160, i64 -16
  %rc.i224 = load i64, ptr %hdr.i223, align 4
  %rc1.i225 = add i64 %rc.i224, -1
  store i64 %rc1.i225, ptr %hdr.i223, align 4
  %174 = icmp eq i64 %rc1.i225, 0
  br i1 %174, label %do_free.i226, label %bucle_arc_release.exit238

do_free.i226:                                     ; preds = %write_cstr.exit221
  %tidp.i227 = getelementptr i8, ptr %160, i64 -8
  %tid.i228 = load i32, ptr %tidp.i227, align 4
  %175 = add i32 %tid.i228, -1
  %176 = icmp ult i32 %175, 63
  br i1 %176, label %lookup_desc.i230, label %skip_dtor.i229

lookup_desc.i230:                                 ; preds = %do_free.i226
  %idx.i231 = zext nneg i32 %tid.i228 to i64
  %slot.i232 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i231
  %desc.i233 = load ptr, ptr %slot.i232, align 8
  %177 = icmp eq ptr %desc.i233, null
  br i1 %177, label %skip_dtor.i229, label %read_dtor.i234

read_dtor.i234:                                   ; preds = %lookup_desc.i230
  %dtorp.i235 = getelementptr inbounds nuw i8, ptr %desc.i233, i64 16
  %dtor.i236 = load ptr, ptr %dtorp.i235, align 8
  %178 = icmp eq ptr %dtor.i236, null
  br i1 %178, label %skip_dtor.i229, label %call_dtor.i237

call_dtor.i237:                                   ; preds = %read_dtor.i234
  tail call void %dtor.i236(ptr nonnull %160)
  br label %skip_dtor.i229

skip_dtor.i229:                                   ; preds = %call_dtor.i237, %read_dtor.i234, %lookup_desc.i230, %do_free.i226
  tail call void @free(ptr %hdr.i223)
  br label %bucle_arc_release.exit238

bucle_arc_release.exit238:                        ; preds = %write_cstr.exit221, %skip_dtor.i229
  %hdr.i240 = getelementptr i8, ptr %146, i64 -16
  %rc.i241 = load i64, ptr %hdr.i240, align 4
  %rc1.i242 = add i64 %rc.i241, -1
  store i64 %rc1.i242, ptr %hdr.i240, align 4
  %179 = icmp eq i64 %rc1.i242, 0
  br i1 %179, label %do_free.i243, label %bucle_arc_release.exit255

do_free.i243:                                     ; preds = %bucle_arc_release.exit238
  %tidp.i244 = getelementptr i8, ptr %146, i64 -8
  %tid.i245 = load i32, ptr %tidp.i244, align 4
  %180 = add i32 %tid.i245, -1
  %181 = icmp ult i32 %180, 63
  br i1 %181, label %lookup_desc.i247, label %skip_dtor.i246

lookup_desc.i247:                                 ; preds = %do_free.i243
  %idx.i248 = zext nneg i32 %tid.i245 to i64
  %slot.i249 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i248
  %desc.i250 = load ptr, ptr %slot.i249, align 8
  %182 = icmp eq ptr %desc.i250, null
  br i1 %182, label %skip_dtor.i246, label %read_dtor.i251

read_dtor.i251:                                   ; preds = %lookup_desc.i247
  %dtorp.i252 = getelementptr inbounds nuw i8, ptr %desc.i250, i64 16
  %dtor.i253 = load ptr, ptr %dtorp.i252, align 8
  %183 = icmp eq ptr %dtor.i253, null
  br i1 %183, label %skip_dtor.i246, label %call_dtor.i254

call_dtor.i254:                                   ; preds = %read_dtor.i251
  tail call void %dtor.i253(ptr nonnull %146)
  br label %skip_dtor.i246

skip_dtor.i246:                                   ; preds = %call_dtor.i254, %read_dtor.i251, %lookup_desc.i247, %do_free.i243
  tail call void @free(ptr %hdr.i240)
  br label %bucle_arc_release.exit255

bucle_arc_release.exit255:                        ; preds = %bucle_arc_release.exit238, %skip_dtor.i246
  %hdr.i257 = getelementptr i8, ptr %137, i64 -16
  %rc.i258 = load i64, ptr %hdr.i257, align 4
  %rc1.i259 = add i64 %rc.i258, -1
  store i64 %rc1.i259, ptr %hdr.i257, align 4
  %184 = icmp eq i64 %rc1.i259, 0
  br i1 %184, label %do_free.i260, label %bucle_arc_release.exit272

do_free.i260:                                     ; preds = %bucle_arc_release.exit255
  %tidp.i261 = getelementptr i8, ptr %137, i64 -8
  %tid.i262 = load i32, ptr %tidp.i261, align 4
  %185 = add i32 %tid.i262, -1
  %186 = icmp ult i32 %185, 63
  br i1 %186, label %lookup_desc.i264, label %skip_dtor.i263

lookup_desc.i264:                                 ; preds = %do_free.i260
  %idx.i265 = zext nneg i32 %tid.i262 to i64
  %slot.i266 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i265
  %desc.i267 = load ptr, ptr %slot.i266, align 8
  %187 = icmp eq ptr %desc.i267, null
  br i1 %187, label %skip_dtor.i263, label %read_dtor.i268

read_dtor.i268:                                   ; preds = %lookup_desc.i264
  %dtorp.i269 = getelementptr inbounds nuw i8, ptr %desc.i267, i64 16
  %dtor.i270 = load ptr, ptr %dtorp.i269, align 8
  %188 = icmp eq ptr %dtor.i270, null
  br i1 %188, label %skip_dtor.i263, label %call_dtor.i271

call_dtor.i271:                                   ; preds = %read_dtor.i268
  tail call void %dtor.i270(ptr nonnull %137)
  br label %skip_dtor.i263

skip_dtor.i263:                                   ; preds = %call_dtor.i271, %read_dtor.i268, %lookup_desc.i264, %do_free.i260
  tail call void @free(ptr %hdr.i257)
  br label %bucle_arc_release.exit272

bucle_arc_release.exit272:                        ; preds = %bucle_arc_release.exit255, %skip_dtor.i263
  %189 = load ptr, ptr @__bucle.src.1.p, align 8
  %190 = icmp eq ptr %189, null
  br i1 %190, label %dispose.done3, label %dispose.release2

dispose.release2:                                 ; preds = %bucle_arc_release.exit272
  %191 = load ptr, ptr %189, align 8
  %192 = icmp eq ptr %191, null
  br i1 %192, label %bucle_arc_release.exit289, label %do_release.i273

do_release.i273:                                  ; preds = %dispose.release2
  %hdr.i274 = getelementptr i8, ptr %191, i64 -16
  %rc.i275 = load i64, ptr %hdr.i274, align 4
  %rc1.i276 = add i64 %rc.i275, -1
  store i64 %rc1.i276, ptr %hdr.i274, align 4
  %193 = icmp eq i64 %rc1.i276, 0
  br i1 %193, label %do_free.i277, label %bucle_arc_release.exit289

do_free.i277:                                     ; preds = %do_release.i273
  %tidp.i278 = getelementptr i8, ptr %191, i64 -8
  %tid.i279 = load i32, ptr %tidp.i278, align 4
  %194 = add i32 %tid.i279, -1
  %195 = icmp ult i32 %194, 63
  br i1 %195, label %lookup_desc.i281, label %skip_dtor.i280

lookup_desc.i281:                                 ; preds = %do_free.i277
  %idx.i282 = zext nneg i32 %tid.i279 to i64
  %slot.i283 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i282
  %desc.i284 = load ptr, ptr %slot.i283, align 8
  %196 = icmp eq ptr %desc.i284, null
  br i1 %196, label %skip_dtor.i280, label %read_dtor.i285

read_dtor.i285:                                   ; preds = %lookup_desc.i281
  %dtorp.i286 = getelementptr inbounds nuw i8, ptr %desc.i284, i64 16
  %dtor.i287 = load ptr, ptr %dtorp.i286, align 8
  %197 = icmp eq ptr %dtor.i287, null
  br i1 %197, label %skip_dtor.i280, label %call_dtor.i288

call_dtor.i288:                                   ; preds = %read_dtor.i285
  tail call void %dtor.i287(ptr nonnull %191)
  br label %skip_dtor.i280

skip_dtor.i280:                                   ; preds = %call_dtor.i288, %read_dtor.i285, %lookup_desc.i281, %do_free.i277
  tail call void @free(ptr %hdr.i274)
  br label %bucle_arc_release.exit289

bucle_arc_release.exit289:                        ; preds = %dispose.release2, %do_release.i273, %skip_dtor.i280
  %198 = getelementptr inbounds nuw i8, ptr %189, i64 16
  %199 = load ptr, ptr %198, align 8
  %200 = icmp eq ptr %199, null
  br i1 %200, label %bucle_arc_release.exit306, label %do_release.i290

do_release.i290:                                  ; preds = %bucle_arc_release.exit289
  %hdr.i291 = getelementptr i8, ptr %199, i64 -16
  %rc.i292 = load i64, ptr %hdr.i291, align 4
  %rc1.i293 = add i64 %rc.i292, -1
  store i64 %rc1.i293, ptr %hdr.i291, align 4
  %201 = icmp eq i64 %rc1.i293, 0
  br i1 %201, label %do_free.i294, label %bucle_arc_release.exit306

do_free.i294:                                     ; preds = %do_release.i290
  %tidp.i295 = getelementptr i8, ptr %199, i64 -8
  %tid.i296 = load i32, ptr %tidp.i295, align 4
  %202 = add i32 %tid.i296, -1
  %203 = icmp ult i32 %202, 63
  br i1 %203, label %lookup_desc.i298, label %skip_dtor.i297

lookup_desc.i298:                                 ; preds = %do_free.i294
  %idx.i299 = zext nneg i32 %tid.i296 to i64
  %slot.i300 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i299
  %desc.i301 = load ptr, ptr %slot.i300, align 8
  %204 = icmp eq ptr %desc.i301, null
  br i1 %204, label %skip_dtor.i297, label %read_dtor.i302

read_dtor.i302:                                   ; preds = %lookup_desc.i298
  %dtorp.i303 = getelementptr inbounds nuw i8, ptr %desc.i301, i64 16
  %dtor.i304 = load ptr, ptr %dtorp.i303, align 8
  %205 = icmp eq ptr %dtor.i304, null
  br i1 %205, label %skip_dtor.i297, label %call_dtor.i305

call_dtor.i305:                                   ; preds = %read_dtor.i302
  tail call void %dtor.i304(ptr nonnull %199)
  br label %skip_dtor.i297

skip_dtor.i297:                                   ; preds = %call_dtor.i305, %read_dtor.i302, %lookup_desc.i298, %do_free.i294
  tail call void @free(ptr %hdr.i291)
  br label %bucle_arc_release.exit306

bucle_arc_release.exit306:                        ; preds = %bucle_arc_release.exit289, %do_release.i290, %skip_dtor.i297
  %206 = getelementptr inbounds nuw i8, ptr %189, i64 24
  %207 = load ptr, ptr %206, align 8
  %208 = icmp eq ptr %207, null
  br i1 %208, label %dispose.done3, label %do_release.i307

do_release.i307:                                  ; preds = %bucle_arc_release.exit306
  %hdr.i308 = getelementptr i8, ptr %207, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 4
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 4
  %209 = icmp eq i64 %rc1.i310, 0
  br i1 %209, label %do_free.i311, label %dispose.done3

do_free.i311:                                     ; preds = %do_release.i307
  %tidp.i312 = getelementptr i8, ptr %207, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %210 = add i32 %tid.i313, -1
  %211 = icmp ult i32 %210, 63
  br i1 %211, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %212 = icmp eq ptr %desc.i318, null
  br i1 %212, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %213 = icmp eq ptr %dtor.i321, null
  br i1 %213, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  tail call void %dtor.i321(ptr nonnull %207)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  tail call void @free(ptr %hdr.i308)
  br label %dispose.done3

dispose.done3:                                    ; preds = %skip_dtor.i314, %do_release.i307, %bucle_arc_release.exit306, %bucle_arc_release.exit272
  tail call void @free(ptr %189)
  %calloc = tail call dereferenceable_or_null(64) ptr @calloc(i64 1, i64 64)
  %214 = icmp eq ptr %calloc, null
  br i1 %214, label %oom.err4, label %oom.ok5

oom.err4:                                         ; preds = %dispose.done3
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.131)
  unreachable

oom.ok5:                                          ; preds = %dispose.done3
  store ptr %calloc, ptr @__bucle.src.1.c, align 8
  %215 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 16
  %217 = load ptr, ptr %216, align 8, !tbaa !14
  store i32 1819043171, ptr %217, align 1
  %218 = load ptr, ptr %216, align 8, !tbaa !14
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 4
  store i8 0, ptr %219, align 1, !tbaa !19
  store i64 4, ptr %215, align 8, !tbaa !20
  %220 = load ptr, ptr @__bucle.src.1.c, align 8
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 32
  %hdr.i325 = getelementptr i8, ptr %215, i64 -16
  %rc.i326 = load i64, ptr %hdr.i325, align 8
  %222 = add i64 %rc.i326, 1
  store i64 %222, ptr %hdr.i325, align 8
  %223 = load ptr, ptr %221, align 8
  %224 = icmp eq ptr %223, null
  br i1 %224, label %bucle_arc_release.exit343, label %do_release.i327

do_release.i327:                                  ; preds = %oom.ok5
  %hdr.i328 = getelementptr i8, ptr %223, i64 -16
  %rc.i329 = load i64, ptr %hdr.i328, align 4
  %rc1.i330 = add i64 %rc.i329, -1
  store i64 %rc1.i330, ptr %hdr.i328, align 4
  %225 = icmp eq i64 %rc1.i330, 0
  br i1 %225, label %do_free.i331, label %bucle_arc_release.exit343

do_free.i331:                                     ; preds = %do_release.i327
  %tidp.i332 = getelementptr i8, ptr %223, i64 -8
  %tid.i333 = load i32, ptr %tidp.i332, align 4
  %226 = add i32 %tid.i333, -1
  %227 = icmp ult i32 %226, 63
  br i1 %227, label %lookup_desc.i335, label %skip_dtor.i334

lookup_desc.i335:                                 ; preds = %do_free.i331
  %idx.i336 = zext nneg i32 %tid.i333 to i64
  %slot.i337 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i336
  %desc.i338 = load ptr, ptr %slot.i337, align 8
  %228 = icmp eq ptr %desc.i338, null
  br i1 %228, label %skip_dtor.i334, label %read_dtor.i339

read_dtor.i339:                                   ; preds = %lookup_desc.i335
  %dtorp.i340 = getelementptr inbounds nuw i8, ptr %desc.i338, i64 16
  %dtor.i341 = load ptr, ptr %dtorp.i340, align 8
  %229 = icmp eq ptr %dtor.i341, null
  br i1 %229, label %skip_dtor.i334, label %call_dtor.i342

call_dtor.i342:                                   ; preds = %read_dtor.i339
  tail call void %dtor.i341(ptr nonnull %223)
  br label %skip_dtor.i334

skip_dtor.i334:                                   ; preds = %call_dtor.i342, %read_dtor.i339, %lookup_desc.i335, %do_free.i331
  tail call void @free(ptr %hdr.i328)
  br label %bucle_arc_release.exit343

bucle_arc_release.exit343:                        ; preds = %oom.ok5, %do_release.i327, %skip_dtor.i334
  store ptr %215, ptr %221, align 8
  %rc.i346 = load i64, ptr %hdr.i325, align 4
  %rc1.i347 = add i64 %rc.i346, -1
  store i64 %rc1.i347, ptr %hdr.i325, align 4
  %230 = icmp eq i64 %rc1.i347, 0
  br i1 %230, label %do_free.i348, label %bucle_arc_release.exit360

do_free.i348:                                     ; preds = %bucle_arc_release.exit343
  %tidp.i349 = getelementptr i8, ptr %215, i64 -8
  %tid.i350 = load i32, ptr %tidp.i349, align 4
  %231 = add i32 %tid.i350, -1
  %232 = icmp ult i32 %231, 63
  br i1 %232, label %lookup_desc.i352, label %skip_dtor.i351

lookup_desc.i352:                                 ; preds = %do_free.i348
  %idx.i353 = zext nneg i32 %tid.i350 to i64
  %slot.i354 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i353
  %desc.i355 = load ptr, ptr %slot.i354, align 8
  %233 = icmp eq ptr %desc.i355, null
  br i1 %233, label %skip_dtor.i351, label %read_dtor.i356

read_dtor.i356:                                   ; preds = %lookup_desc.i352
  %dtorp.i357 = getelementptr inbounds nuw i8, ptr %desc.i355, i64 16
  %dtor.i358 = load ptr, ptr %dtorp.i357, align 8
  %234 = icmp eq ptr %dtor.i358, null
  br i1 %234, label %skip_dtor.i351, label %call_dtor.i359

call_dtor.i359:                                   ; preds = %read_dtor.i356
  tail call void %dtor.i358(ptr nonnull %215)
  br label %skip_dtor.i351

skip_dtor.i351:                                   ; preds = %call_dtor.i359, %read_dtor.i356, %lookup_desc.i352, %do_free.i348
  tail call void @free(ptr %hdr.i325)
  br label %bucle_arc_release.exit360

bucle_arc_release.exit360:                        ; preds = %bucle_arc_release.exit343, %skip_dtor.i351
  %235 = load ptr, ptr @__bucle.src.1.c, align 8
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 32
  %237 = load ptr, ptr %236, align 8
  %238 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 16
  %240 = load ptr, ptr %239, align 8, !tbaa !14
  store i16 30765, ptr %240, align 1
  %241 = load ptr, ptr %239, align 8, !tbaa !14
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 2
  store i8 0, ptr %242, align 1, !tbaa !19
  store i64 2, ptr %238, align 8, !tbaa !20
  %243 = icmp eq ptr %237, null
  br i1 %243, label %.thread692, label %245

.thread692:                                       ; preds = %bucle_arc_release.exit360
  %244 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  br label %pascal_string_concat.exit361

245:                                              ; preds = %bucle_arc_release.exit360
  %246 = load i64, ptr %237, align 8, !tbaa !20
  %247 = add i64 %246, 2
  %248 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %247)
  %249 = getelementptr inbounds nuw i8, ptr %237, i64 16
  %250 = load ptr, ptr %249, align 8, !tbaa !14
  br label %pascal_string_concat.exit361

pascal_string_concat.exit361:                     ; preds = %.thread692, %245
  %251 = phi ptr [ %248, %245 ], [ %244, %.thread692 ]
  %252 = phi i64 [ %247, %245 ], [ 2, %.thread692 ]
  %253 = phi i64 [ %246, %245 ], [ 0, %.thread692 ]
  %254 = phi ptr [ %250, %245 ], [ @kPascalEmptyStringData, %.thread692 ]
  %255 = getelementptr inbounds nuw i8, ptr %251, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %256, ptr align 1 %254, i64 %253, i1 false)
  %257 = load ptr, ptr %255, align 8, !tbaa !14
  %258 = load ptr, ptr %239, align 8, !tbaa !14
  %259 = getelementptr inbounds i8, ptr %257, i64 %253
  %260 = load i16, ptr %258, align 1
  store i16 %260, ptr %259, align 1
  %261 = load ptr, ptr %255, align 8, !tbaa !14
  %262 = getelementptr inbounds i8, ptr %261, i64 %252
  store i8 0, ptr %262, align 1, !tbaa !19
  store i64 %252, ptr %251, align 8, !tbaa !20
  %263 = load ptr, ptr @__bucle.src.1.c, align 8
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 48
  %hdr.i363 = getelementptr i8, ptr %251, i64 -16
  %rc.i364 = load i64, ptr %hdr.i363, align 8
  %265 = add i64 %rc.i364, 1
  store i64 %265, ptr %hdr.i363, align 8
  %266 = load ptr, ptr %264, align 8
  %267 = icmp eq ptr %266, null
  br i1 %267, label %bucle_arc_release.exit381, label %do_release.i365

do_release.i365:                                  ; preds = %pascal_string_concat.exit361
  %hdr.i366 = getelementptr i8, ptr %266, i64 -16
  %rc.i367 = load i64, ptr %hdr.i366, align 4
  %rc1.i368 = add i64 %rc.i367, -1
  store i64 %rc1.i368, ptr %hdr.i366, align 4
  %268 = icmp eq i64 %rc1.i368, 0
  br i1 %268, label %do_free.i369, label %bucle_arc_release.exit381

do_free.i369:                                     ; preds = %do_release.i365
  %tidp.i370 = getelementptr i8, ptr %266, i64 -8
  %tid.i371 = load i32, ptr %tidp.i370, align 4
  %269 = add i32 %tid.i371, -1
  %270 = icmp ult i32 %269, 63
  br i1 %270, label %lookup_desc.i373, label %skip_dtor.i372

lookup_desc.i373:                                 ; preds = %do_free.i369
  %idx.i374 = zext nneg i32 %tid.i371 to i64
  %slot.i375 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i374
  %desc.i376 = load ptr, ptr %slot.i375, align 8
  %271 = icmp eq ptr %desc.i376, null
  br i1 %271, label %skip_dtor.i372, label %read_dtor.i377

read_dtor.i377:                                   ; preds = %lookup_desc.i373
  %dtorp.i378 = getelementptr inbounds nuw i8, ptr %desc.i376, i64 16
  %dtor.i379 = load ptr, ptr %dtorp.i378, align 8
  %272 = icmp eq ptr %dtor.i379, null
  br i1 %272, label %skip_dtor.i372, label %call_dtor.i380

call_dtor.i380:                                   ; preds = %read_dtor.i377
  tail call void %dtor.i379(ptr nonnull %266)
  br label %skip_dtor.i372

skip_dtor.i372:                                   ; preds = %call_dtor.i380, %read_dtor.i377, %lookup_desc.i373, %do_free.i369
  tail call void @free(ptr %hdr.i366)
  br label %bucle_arc_release.exit381

bucle_arc_release.exit381:                        ; preds = %pascal_string_concat.exit361, %do_release.i365, %skip_dtor.i372
  store ptr %251, ptr %264, align 8
  %rc.i384 = load i64, ptr %hdr.i363, align 4
  %rc1.i385 = add i64 %rc.i384, -1
  store i64 %rc1.i385, ptr %hdr.i363, align 4
  %273 = icmp eq i64 %rc1.i385, 0
  br i1 %273, label %do_free.i386, label %bucle_arc_release.exit398

do_free.i386:                                     ; preds = %bucle_arc_release.exit381
  %tidp.i387 = getelementptr i8, ptr %251, i64 -8
  %tid.i388 = load i32, ptr %tidp.i387, align 4
  %274 = add i32 %tid.i388, -1
  %275 = icmp ult i32 %274, 63
  br i1 %275, label %lookup_desc.i390, label %skip_dtor.i389

lookup_desc.i390:                                 ; preds = %do_free.i386
  %idx.i391 = zext nneg i32 %tid.i388 to i64
  %slot.i392 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i391
  %desc.i393 = load ptr, ptr %slot.i392, align 8
  %276 = icmp eq ptr %desc.i393, null
  br i1 %276, label %skip_dtor.i389, label %read_dtor.i394

read_dtor.i394:                                   ; preds = %lookup_desc.i390
  %dtorp.i395 = getelementptr inbounds nuw i8, ptr %desc.i393, i64 16
  %dtor.i396 = load ptr, ptr %dtorp.i395, align 8
  %277 = icmp eq ptr %dtor.i396, null
  br i1 %277, label %skip_dtor.i389, label %call_dtor.i397

call_dtor.i397:                                   ; preds = %read_dtor.i394
  tail call void %dtor.i396(ptr nonnull %251)
  br label %skip_dtor.i389

skip_dtor.i389:                                   ; preds = %call_dtor.i397, %read_dtor.i394, %lookup_desc.i390, %do_free.i386
  tail call void @free(ptr %hdr.i363)
  br label %bucle_arc_release.exit398

bucle_arc_release.exit398:                        ; preds = %bucle_arc_release.exit381, %skip_dtor.i389
  %hdr.i400 = getelementptr i8, ptr %238, i64 -16
  %rc.i401 = load i64, ptr %hdr.i400, align 4
  %rc1.i402 = add i64 %rc.i401, -1
  store i64 %rc1.i402, ptr %hdr.i400, align 4
  %278 = icmp eq i64 %rc1.i402, 0
  br i1 %278, label %do_free.i403, label %bucle_arc_release.exit415

do_free.i403:                                     ; preds = %bucle_arc_release.exit398
  %tidp.i404 = getelementptr i8, ptr %238, i64 -8
  %tid.i405 = load i32, ptr %tidp.i404, align 4
  %279 = add i32 %tid.i405, -1
  %280 = icmp ult i32 %279, 63
  br i1 %280, label %lookup_desc.i407, label %skip_dtor.i406

lookup_desc.i407:                                 ; preds = %do_free.i403
  %idx.i408 = zext nneg i32 %tid.i405 to i64
  %slot.i409 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i408
  %desc.i410 = load ptr, ptr %slot.i409, align 8
  %281 = icmp eq ptr %desc.i410, null
  br i1 %281, label %skip_dtor.i406, label %read_dtor.i411

read_dtor.i411:                                   ; preds = %lookup_desc.i407
  %dtorp.i412 = getelementptr inbounds nuw i8, ptr %desc.i410, i64 16
  %dtor.i413 = load ptr, ptr %dtorp.i412, align 8
  %282 = icmp eq ptr %dtor.i413, null
  br i1 %282, label %skip_dtor.i406, label %call_dtor.i414

call_dtor.i414:                                   ; preds = %read_dtor.i411
  tail call void %dtor.i413(ptr nonnull %238)
  br label %skip_dtor.i406

skip_dtor.i406:                                   ; preds = %call_dtor.i414, %read_dtor.i411, %lookup_desc.i407, %do_free.i403
  tail call void @free(ptr %hdr.i400)
  br label %bucle_arc_release.exit415

bucle_arc_release.exit415:                        ; preds = %bucle_arc_release.exit398, %skip_dtor.i406
  %283 = load ptr, ptr @__bucle.src.1.c, align 8
  %284 = getelementptr inbounds nuw i8, ptr %283, i64 8
  store i64 7, ptr %284, align 4
  %285 = getelementptr inbounds nuw i8, ptr %283, i64 32
  %286 = load ptr, ptr %285, align 8
  %287 = icmp eq ptr %286, null
  br i1 %287, label %write_cstr.exit416, label %288

288:                                              ; preds = %bucle_arc_release.exit415
  %289 = getelementptr inbounds nuw i8, ptr %286, i64 16
  %290 = load ptr, ptr %289, align 8, !tbaa !14
  br label %write_cstr.exit416

write_cstr.exit416:                               ; preds = %bucle_arc_release.exit415, %288
  %291 = phi ptr [ %290, %288 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit415 ]
  %292 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %291) #16
  %293 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %294 = getelementptr inbounds nuw i8, ptr %293, i64 16
  %295 = load ptr, ptr %294, align 8, !tbaa !14
  store i8 32, ptr %295, align 1
  %296 = load ptr, ptr %294, align 8, !tbaa !14
  %297 = getelementptr inbounds nuw i8, ptr %296, i64 1
  store i8 0, ptr %297, align 1, !tbaa !19
  store i64 1, ptr %293, align 8, !tbaa !20
  %298 = load ptr, ptr %294, align 8, !tbaa !14
  %299 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %298) #16
  %300 = load ptr, ptr @__bucle.src.1.c, align 8
  %301 = getelementptr inbounds nuw i8, ptr %300, i64 48
  %302 = load ptr, ptr %301, align 8
  %303 = icmp eq ptr %302, null
  br i1 %303, label %write_cstr.exit417, label %304

304:                                              ; preds = %write_cstr.exit416
  %305 = getelementptr inbounds nuw i8, ptr %302, i64 16
  %306 = load ptr, ptr %305, align 8, !tbaa !14
  br label %write_cstr.exit417

write_cstr.exit417:                               ; preds = %write_cstr.exit416, %304
  %307 = phi ptr [ %306, %304 ], [ @kPascalEmptyStringData, %write_cstr.exit416 ]
  %308 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %307) #16
  %309 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %310 = getelementptr inbounds nuw i8, ptr %309, i64 16
  %311 = load ptr, ptr %310, align 8, !tbaa !14
  store i8 32, ptr %311, align 1
  %312 = load ptr, ptr %310, align 8, !tbaa !14
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 1
  store i8 0, ptr %313, align 1, !tbaa !19
  store i64 1, ptr %309, align 8, !tbaa !20
  %314 = load ptr, ptr %310, align 8, !tbaa !14
  %315 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %314) #16
  %316 = load ptr, ptr @__bucle.src.1.c, align 8
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %318 = load i64, ptr %317, align 4
  %319 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %318)
  %320 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 16
  %322 = load ptr, ptr %321, align 8, !tbaa !14
  store i16 23328, ptr %322, align 1
  %323 = load ptr, ptr %321, align 8, !tbaa !14
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 2
  store i8 0, ptr %324, align 1, !tbaa !19
  store i64 2, ptr %320, align 8, !tbaa !20
  %325 = load ptr, ptr %321, align 8, !tbaa !14
  %326 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %325) #16
  %327 = load ptr, ptr @__bucle.src.1.c, align 8
  %328 = load ptr, ptr %327, align 8
  %329 = icmp eq ptr %328, null
  br i1 %329, label %write_cstr.exit418, label %330

330:                                              ; preds = %write_cstr.exit417
  %331 = getelementptr inbounds nuw i8, ptr %328, i64 16
  %332 = load ptr, ptr %331, align 8, !tbaa !14
  br label %write_cstr.exit418

write_cstr.exit418:                               ; preds = %write_cstr.exit417, %330
  %333 = phi ptr [ %332, %330 ], [ @kPascalEmptyStringData, %write_cstr.exit417 ]
  %334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %333) #16
  %335 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %336 = getelementptr inbounds nuw i8, ptr %335, i64 16
  %337 = load ptr, ptr %336, align 8, !tbaa !14
  store i8 93, ptr %337, align 1
  %338 = load ptr, ptr %336, align 8, !tbaa !14
  %339 = getelementptr inbounds nuw i8, ptr %338, i64 1
  store i8 0, ptr %339, align 1, !tbaa !19
  store i64 1, ptr %335, align 8, !tbaa !20
  %340 = load ptr, ptr %336, align 8, !tbaa !14
  %341 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %340) #16
  %putchar.i419 = tail call i32 @putchar(i32 10)
  %hdr.i421 = getelementptr i8, ptr %335, i64 -16
  %rc.i422 = load i64, ptr %hdr.i421, align 8
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i421, align 8
  %342 = icmp eq i64 %rc1.i423, 0
  br i1 %342, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %write_cstr.exit418
  %tidp.i425 = getelementptr i8, ptr %335, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %343 = add i32 %tid.i426, -1
  %344 = icmp ult i32 %343, 63
  br i1 %344, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %345 = icmp eq ptr %desc.i431, null
  br i1 %345, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %346 = icmp eq ptr %dtor.i434, null
  br i1 %346, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %335)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @free(ptr %hdr.i421)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %write_cstr.exit418, %skip_dtor.i427
  %hdr.i438 = getelementptr i8, ptr %320, i64 -16
  %rc.i439 = load i64, ptr %hdr.i438, align 4
  %rc1.i440 = add i64 %rc.i439, -1
  store i64 %rc1.i440, ptr %hdr.i438, align 4
  %347 = icmp eq i64 %rc1.i440, 0
  br i1 %347, label %do_free.i441, label %bucle_arc_release.exit453

do_free.i441:                                     ; preds = %bucle_arc_release.exit436
  %tidp.i442 = getelementptr i8, ptr %320, i64 -8
  %tid.i443 = load i32, ptr %tidp.i442, align 4
  %348 = add i32 %tid.i443, -1
  %349 = icmp ult i32 %348, 63
  br i1 %349, label %lookup_desc.i445, label %skip_dtor.i444

lookup_desc.i445:                                 ; preds = %do_free.i441
  %idx.i446 = zext nneg i32 %tid.i443 to i64
  %slot.i447 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i446
  %desc.i448 = load ptr, ptr %slot.i447, align 8
  %350 = icmp eq ptr %desc.i448, null
  br i1 %350, label %skip_dtor.i444, label %read_dtor.i449

read_dtor.i449:                                   ; preds = %lookup_desc.i445
  %dtorp.i450 = getelementptr inbounds nuw i8, ptr %desc.i448, i64 16
  %dtor.i451 = load ptr, ptr %dtorp.i450, align 8
  %351 = icmp eq ptr %dtor.i451, null
  br i1 %351, label %skip_dtor.i444, label %call_dtor.i452

call_dtor.i452:                                   ; preds = %read_dtor.i449
  tail call void %dtor.i451(ptr nonnull %320)
  br label %skip_dtor.i444

skip_dtor.i444:                                   ; preds = %call_dtor.i452, %read_dtor.i449, %lookup_desc.i445, %do_free.i441
  tail call void @free(ptr %hdr.i438)
  br label %bucle_arc_release.exit453

bucle_arc_release.exit453:                        ; preds = %bucle_arc_release.exit436, %skip_dtor.i444
  %hdr.i455 = getelementptr i8, ptr %309, i64 -16
  %rc.i456 = load i64, ptr %hdr.i455, align 4
  %rc1.i457 = add i64 %rc.i456, -1
  store i64 %rc1.i457, ptr %hdr.i455, align 4
  %352 = icmp eq i64 %rc1.i457, 0
  br i1 %352, label %do_free.i458, label %bucle_arc_release.exit470

do_free.i458:                                     ; preds = %bucle_arc_release.exit453
  %tidp.i459 = getelementptr i8, ptr %309, i64 -8
  %tid.i460 = load i32, ptr %tidp.i459, align 4
  %353 = add i32 %tid.i460, -1
  %354 = icmp ult i32 %353, 63
  br i1 %354, label %lookup_desc.i462, label %skip_dtor.i461

lookup_desc.i462:                                 ; preds = %do_free.i458
  %idx.i463 = zext nneg i32 %tid.i460 to i64
  %slot.i464 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i463
  %desc.i465 = load ptr, ptr %slot.i464, align 8
  %355 = icmp eq ptr %desc.i465, null
  br i1 %355, label %skip_dtor.i461, label %read_dtor.i466

read_dtor.i466:                                   ; preds = %lookup_desc.i462
  %dtorp.i467 = getelementptr inbounds nuw i8, ptr %desc.i465, i64 16
  %dtor.i468 = load ptr, ptr %dtorp.i467, align 8
  %356 = icmp eq ptr %dtor.i468, null
  br i1 %356, label %skip_dtor.i461, label %call_dtor.i469

call_dtor.i469:                                   ; preds = %read_dtor.i466
  tail call void %dtor.i468(ptr nonnull %309)
  br label %skip_dtor.i461

skip_dtor.i461:                                   ; preds = %call_dtor.i469, %read_dtor.i466, %lookup_desc.i462, %do_free.i458
  tail call void @free(ptr %hdr.i455)
  br label %bucle_arc_release.exit470

bucle_arc_release.exit470:                        ; preds = %bucle_arc_release.exit453, %skip_dtor.i461
  %hdr.i472 = getelementptr i8, ptr %293, i64 -16
  %rc.i473 = load i64, ptr %hdr.i472, align 4
  %rc1.i474 = add i64 %rc.i473, -1
  store i64 %rc1.i474, ptr %hdr.i472, align 4
  %357 = icmp eq i64 %rc1.i474, 0
  br i1 %357, label %do_free.i475, label %bucle_arc_release.exit487

do_free.i475:                                     ; preds = %bucle_arc_release.exit470
  %tidp.i476 = getelementptr i8, ptr %293, i64 -8
  %tid.i477 = load i32, ptr %tidp.i476, align 4
  %358 = add i32 %tid.i477, -1
  %359 = icmp ult i32 %358, 63
  br i1 %359, label %lookup_desc.i479, label %skip_dtor.i478

lookup_desc.i479:                                 ; preds = %do_free.i475
  %idx.i480 = zext nneg i32 %tid.i477 to i64
  %slot.i481 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i480
  %desc.i482 = load ptr, ptr %slot.i481, align 8
  %360 = icmp eq ptr %desc.i482, null
  br i1 %360, label %skip_dtor.i478, label %read_dtor.i483

read_dtor.i483:                                   ; preds = %lookup_desc.i479
  %dtorp.i484 = getelementptr inbounds nuw i8, ptr %desc.i482, i64 16
  %dtor.i485 = load ptr, ptr %dtorp.i484, align 8
  %361 = icmp eq ptr %dtor.i485, null
  br i1 %361, label %skip_dtor.i478, label %call_dtor.i486

call_dtor.i486:                                   ; preds = %read_dtor.i483
  tail call void %dtor.i485(ptr nonnull %293)
  br label %skip_dtor.i478

skip_dtor.i478:                                   ; preds = %call_dtor.i486, %read_dtor.i483, %lookup_desc.i479, %do_free.i475
  tail call void @free(ptr %hdr.i472)
  br label %bucle_arc_release.exit487

bucle_arc_release.exit487:                        ; preds = %bucle_arc_release.exit470, %skip_dtor.i478
  %362 = load ptr, ptr @__bucle.src.1.c, align 8
  %363 = icmp eq ptr %362, null
  br i1 %363, label %dispose.done7, label %dispose.release6

dispose.release6:                                 ; preds = %bucle_arc_release.exit487
  %364 = load ptr, ptr %362, align 8
  %365 = icmp eq ptr %364, null
  br i1 %365, label %bucle_arc_release.exit504, label %do_release.i488

do_release.i488:                                  ; preds = %dispose.release6
  %hdr.i489 = getelementptr i8, ptr %364, i64 -16
  %rc.i490 = load i64, ptr %hdr.i489, align 4
  %rc1.i491 = add i64 %rc.i490, -1
  store i64 %rc1.i491, ptr %hdr.i489, align 4
  %366 = icmp eq i64 %rc1.i491, 0
  br i1 %366, label %do_free.i492, label %bucle_arc_release.exit504

do_free.i492:                                     ; preds = %do_release.i488
  %tidp.i493 = getelementptr i8, ptr %364, i64 -8
  %tid.i494 = load i32, ptr %tidp.i493, align 4
  %367 = add i32 %tid.i494, -1
  %368 = icmp ult i32 %367, 63
  br i1 %368, label %lookup_desc.i496, label %skip_dtor.i495

lookup_desc.i496:                                 ; preds = %do_free.i492
  %idx.i497 = zext nneg i32 %tid.i494 to i64
  %slot.i498 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i497
  %desc.i499 = load ptr, ptr %slot.i498, align 8
  %369 = icmp eq ptr %desc.i499, null
  br i1 %369, label %skip_dtor.i495, label %read_dtor.i500

read_dtor.i500:                                   ; preds = %lookup_desc.i496
  %dtorp.i501 = getelementptr inbounds nuw i8, ptr %desc.i499, i64 16
  %dtor.i502 = load ptr, ptr %dtorp.i501, align 8
  %370 = icmp eq ptr %dtor.i502, null
  br i1 %370, label %skip_dtor.i495, label %call_dtor.i503

call_dtor.i503:                                   ; preds = %read_dtor.i500
  tail call void %dtor.i502(ptr nonnull %364)
  br label %skip_dtor.i495

skip_dtor.i495:                                   ; preds = %call_dtor.i503, %read_dtor.i500, %lookup_desc.i496, %do_free.i492
  tail call void @free(ptr %hdr.i489)
  br label %bucle_arc_release.exit504

bucle_arc_release.exit504:                        ; preds = %dispose.release6, %do_release.i488, %skip_dtor.i495
  %371 = getelementptr inbounds nuw i8, ptr %362, i64 16
  %372 = load ptr, ptr %371, align 8
  %373 = icmp eq ptr %372, null
  br i1 %373, label %bucle_arc_release.exit521, label %do_release.i505

do_release.i505:                                  ; preds = %bucle_arc_release.exit504
  %hdr.i506 = getelementptr i8, ptr %372, i64 -16
  %rc.i507 = load i64, ptr %hdr.i506, align 4
  %rc1.i508 = add i64 %rc.i507, -1
  store i64 %rc1.i508, ptr %hdr.i506, align 4
  %374 = icmp eq i64 %rc1.i508, 0
  br i1 %374, label %do_free.i509, label %bucle_arc_release.exit521

do_free.i509:                                     ; preds = %do_release.i505
  %tidp.i510 = getelementptr i8, ptr %372, i64 -8
  %tid.i511 = load i32, ptr %tidp.i510, align 4
  %375 = add i32 %tid.i511, -1
  %376 = icmp ult i32 %375, 63
  br i1 %376, label %lookup_desc.i513, label %skip_dtor.i512

lookup_desc.i513:                                 ; preds = %do_free.i509
  %idx.i514 = zext nneg i32 %tid.i511 to i64
  %slot.i515 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i514
  %desc.i516 = load ptr, ptr %slot.i515, align 8
  %377 = icmp eq ptr %desc.i516, null
  br i1 %377, label %skip_dtor.i512, label %read_dtor.i517

read_dtor.i517:                                   ; preds = %lookup_desc.i513
  %dtorp.i518 = getelementptr inbounds nuw i8, ptr %desc.i516, i64 16
  %dtor.i519 = load ptr, ptr %dtorp.i518, align 8
  %378 = icmp eq ptr %dtor.i519, null
  br i1 %378, label %skip_dtor.i512, label %call_dtor.i520

call_dtor.i520:                                   ; preds = %read_dtor.i517
  tail call void %dtor.i519(ptr nonnull %372)
  br label %skip_dtor.i512

skip_dtor.i512:                                   ; preds = %call_dtor.i520, %read_dtor.i517, %lookup_desc.i513, %do_free.i509
  tail call void @free(ptr %hdr.i506)
  br label %bucle_arc_release.exit521

bucle_arc_release.exit521:                        ; preds = %bucle_arc_release.exit504, %do_release.i505, %skip_dtor.i512
  %379 = getelementptr inbounds nuw i8, ptr %362, i64 24
  %380 = load ptr, ptr %379, align 8
  %381 = icmp eq ptr %380, null
  br i1 %381, label %bucle_arc_release.exit538, label %do_release.i522

do_release.i522:                                  ; preds = %bucle_arc_release.exit521
  %hdr.i523 = getelementptr i8, ptr %380, i64 -16
  %rc.i524 = load i64, ptr %hdr.i523, align 4
  %rc1.i525 = add i64 %rc.i524, -1
  store i64 %rc1.i525, ptr %hdr.i523, align 4
  %382 = icmp eq i64 %rc1.i525, 0
  br i1 %382, label %do_free.i526, label %bucle_arc_release.exit538

do_free.i526:                                     ; preds = %do_release.i522
  %tidp.i527 = getelementptr i8, ptr %380, i64 -8
  %tid.i528 = load i32, ptr %tidp.i527, align 4
  %383 = add i32 %tid.i528, -1
  %384 = icmp ult i32 %383, 63
  br i1 %384, label %lookup_desc.i530, label %skip_dtor.i529

lookup_desc.i530:                                 ; preds = %do_free.i526
  %idx.i531 = zext nneg i32 %tid.i528 to i64
  %slot.i532 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i531
  %desc.i533 = load ptr, ptr %slot.i532, align 8
  %385 = icmp eq ptr %desc.i533, null
  br i1 %385, label %skip_dtor.i529, label %read_dtor.i534

read_dtor.i534:                                   ; preds = %lookup_desc.i530
  %dtorp.i535 = getelementptr inbounds nuw i8, ptr %desc.i533, i64 16
  %dtor.i536 = load ptr, ptr %dtorp.i535, align 8
  %386 = icmp eq ptr %dtor.i536, null
  br i1 %386, label %skip_dtor.i529, label %call_dtor.i537

call_dtor.i537:                                   ; preds = %read_dtor.i534
  tail call void %dtor.i536(ptr nonnull %380)
  br label %skip_dtor.i529

skip_dtor.i529:                                   ; preds = %call_dtor.i537, %read_dtor.i534, %lookup_desc.i530, %do_free.i526
  tail call void @free(ptr %hdr.i523)
  br label %bucle_arc_release.exit538

bucle_arc_release.exit538:                        ; preds = %bucle_arc_release.exit521, %do_release.i522, %skip_dtor.i529
  %387 = getelementptr inbounds nuw i8, ptr %362, i64 32
  %388 = load ptr, ptr %387, align 8
  %389 = icmp eq ptr %388, null
  br i1 %389, label %bucle_arc_release.exit555, label %do_release.i539

do_release.i539:                                  ; preds = %bucle_arc_release.exit538
  %hdr.i540 = getelementptr i8, ptr %388, i64 -16
  %rc.i541 = load i64, ptr %hdr.i540, align 4
  %rc1.i542 = add i64 %rc.i541, -1
  store i64 %rc1.i542, ptr %hdr.i540, align 4
  %390 = icmp eq i64 %rc1.i542, 0
  br i1 %390, label %do_free.i543, label %bucle_arc_release.exit555

do_free.i543:                                     ; preds = %do_release.i539
  %tidp.i544 = getelementptr i8, ptr %388, i64 -8
  %tid.i545 = load i32, ptr %tidp.i544, align 4
  %391 = add i32 %tid.i545, -1
  %392 = icmp ult i32 %391, 63
  br i1 %392, label %lookup_desc.i547, label %skip_dtor.i546

lookup_desc.i547:                                 ; preds = %do_free.i543
  %idx.i548 = zext nneg i32 %tid.i545 to i64
  %slot.i549 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i548
  %desc.i550 = load ptr, ptr %slot.i549, align 8
  %393 = icmp eq ptr %desc.i550, null
  br i1 %393, label %skip_dtor.i546, label %read_dtor.i551

read_dtor.i551:                                   ; preds = %lookup_desc.i547
  %dtorp.i552 = getelementptr inbounds nuw i8, ptr %desc.i550, i64 16
  %dtor.i553 = load ptr, ptr %dtorp.i552, align 8
  %394 = icmp eq ptr %dtor.i553, null
  br i1 %394, label %skip_dtor.i546, label %call_dtor.i554

call_dtor.i554:                                   ; preds = %read_dtor.i551
  tail call void %dtor.i553(ptr nonnull %388)
  br label %skip_dtor.i546

skip_dtor.i546:                                   ; preds = %call_dtor.i554, %read_dtor.i551, %lookup_desc.i547, %do_free.i543
  tail call void @free(ptr %hdr.i540)
  br label %bucle_arc_release.exit555

bucle_arc_release.exit555:                        ; preds = %bucle_arc_release.exit538, %do_release.i539, %skip_dtor.i546
  %395 = getelementptr inbounds nuw i8, ptr %362, i64 48
  %396 = load ptr, ptr %395, align 8
  %397 = icmp eq ptr %396, null
  br i1 %397, label %bucle_arc_release.exit572, label %do_release.i556

do_release.i556:                                  ; preds = %bucle_arc_release.exit555
  %hdr.i557 = getelementptr i8, ptr %396, i64 -16
  %rc.i558 = load i64, ptr %hdr.i557, align 4
  %rc1.i559 = add i64 %rc.i558, -1
  store i64 %rc1.i559, ptr %hdr.i557, align 4
  %398 = icmp eq i64 %rc1.i559, 0
  br i1 %398, label %do_free.i560, label %bucle_arc_release.exit572

do_free.i560:                                     ; preds = %do_release.i556
  %tidp.i561 = getelementptr i8, ptr %396, i64 -8
  %tid.i562 = load i32, ptr %tidp.i561, align 4
  %399 = add i32 %tid.i562, -1
  %400 = icmp ult i32 %399, 63
  br i1 %400, label %lookup_desc.i564, label %skip_dtor.i563

lookup_desc.i564:                                 ; preds = %do_free.i560
  %idx.i565 = zext nneg i32 %tid.i562 to i64
  %slot.i566 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i565
  %desc.i567 = load ptr, ptr %slot.i566, align 8
  %401 = icmp eq ptr %desc.i567, null
  br i1 %401, label %skip_dtor.i563, label %read_dtor.i568

read_dtor.i568:                                   ; preds = %lookup_desc.i564
  %dtorp.i569 = getelementptr inbounds nuw i8, ptr %desc.i567, i64 16
  %dtor.i570 = load ptr, ptr %dtorp.i569, align 8
  %402 = icmp eq ptr %dtor.i570, null
  br i1 %402, label %skip_dtor.i563, label %call_dtor.i571

call_dtor.i571:                                   ; preds = %read_dtor.i568
  tail call void %dtor.i570(ptr nonnull %396)
  br label %skip_dtor.i563

skip_dtor.i563:                                   ; preds = %call_dtor.i571, %read_dtor.i568, %lookup_desc.i564, %do_free.i560
  tail call void @free(ptr %hdr.i557)
  br label %bucle_arc_release.exit572

bucle_arc_release.exit572:                        ; preds = %bucle_arc_release.exit555, %do_release.i556, %skip_dtor.i563
  %403 = getelementptr inbounds nuw i8, ptr %362, i64 56
  %404 = load ptr, ptr %403, align 8
  %405 = icmp eq ptr %404, null
  br i1 %405, label %dispose.done7, label %do_release.i573

do_release.i573:                                  ; preds = %bucle_arc_release.exit572
  %hdr.i574 = getelementptr i8, ptr %404, i64 -16
  %rc.i575 = load i64, ptr %hdr.i574, align 4
  %rc1.i576 = add i64 %rc.i575, -1
  store i64 %rc1.i576, ptr %hdr.i574, align 4
  %406 = icmp eq i64 %rc1.i576, 0
  br i1 %406, label %do_free.i577, label %dispose.done7

do_free.i577:                                     ; preds = %do_release.i573
  %tidp.i578 = getelementptr i8, ptr %404, i64 -8
  %tid.i579 = load i32, ptr %tidp.i578, align 4
  %407 = add i32 %tid.i579, -1
  %408 = icmp ult i32 %407, 63
  br i1 %408, label %lookup_desc.i581, label %skip_dtor.i580

lookup_desc.i581:                                 ; preds = %do_free.i577
  %idx.i582 = zext nneg i32 %tid.i579 to i64
  %slot.i583 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i582
  %desc.i584 = load ptr, ptr %slot.i583, align 8
  %409 = icmp eq ptr %desc.i584, null
  br i1 %409, label %skip_dtor.i580, label %read_dtor.i585

read_dtor.i585:                                   ; preds = %lookup_desc.i581
  %dtorp.i586 = getelementptr inbounds nuw i8, ptr %desc.i584, i64 16
  %dtor.i587 = load ptr, ptr %dtorp.i586, align 8
  %410 = icmp eq ptr %dtor.i587, null
  br i1 %410, label %skip_dtor.i580, label %call_dtor.i588

call_dtor.i588:                                   ; preds = %read_dtor.i585
  tail call void %dtor.i587(ptr nonnull %404)
  br label %skip_dtor.i580

skip_dtor.i580:                                   ; preds = %call_dtor.i588, %read_dtor.i585, %lookup_desc.i581, %do_free.i577
  tail call void @free(ptr %hdr.i574)
  br label %dispose.done7

dispose.done7:                                    ; preds = %skip_dtor.i580, %do_release.i573, %bucle_arc_release.exit572, %bucle_arc_release.exit487
  tail call void @free(ptr %362)
  %411 = load ptr, ptr @__bucle.src.1.r, align 16
  %412 = icmp eq ptr %411, null
  br i1 %412, label %bucle_arc_release.exit606, label %do_release.i590

do_release.i590:                                  ; preds = %dispose.done7
  %hdr.i591 = getelementptr i8, ptr %411, i64 -16
  %rc.i592 = load i64, ptr %hdr.i591, align 4
  %rc1.i593 = add i64 %rc.i592, -1
  store i64 %rc1.i593, ptr %hdr.i591, align 4
  %413 = icmp eq i64 %rc1.i593, 0
  br i1 %413, label %do_free.i594, label %bucle_arc_release.exit606

do_free.i594:                                     ; preds = %do_release.i590
  %tidp.i595 = getelementptr i8, ptr %411, i64 -8
  %tid.i596 = load i32, ptr %tidp.i595, align 4
  %414 = add i32 %tid.i596, -1
  %415 = icmp ult i32 %414, 63
  br i1 %415, label %lookup_desc.i598, label %skip_dtor.i597

lookup_desc.i598:                                 ; preds = %do_free.i594
  %idx.i599 = zext nneg i32 %tid.i596 to i64
  %slot.i600 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i599
  %desc.i601 = load ptr, ptr %slot.i600, align 8
  %416 = icmp eq ptr %desc.i601, null
  br i1 %416, label %skip_dtor.i597, label %read_dtor.i602

read_dtor.i602:                                   ; preds = %lookup_desc.i598
  %dtorp.i603 = getelementptr inbounds nuw i8, ptr %desc.i601, i64 16
  %dtor.i604 = load ptr, ptr %dtorp.i603, align 8
  %417 = icmp eq ptr %dtor.i604, null
  br i1 %417, label %skip_dtor.i597, label %call_dtor.i605

call_dtor.i605:                                   ; preds = %read_dtor.i602
  tail call void %dtor.i604(ptr nonnull %411)
  br label %skip_dtor.i597

skip_dtor.i597:                                   ; preds = %call_dtor.i605, %read_dtor.i602, %lookup_desc.i598, %do_free.i594
  tail call void @free(ptr %hdr.i591)
  br label %bucle_arc_release.exit606

bucle_arc_release.exit606:                        ; preds = %dispose.done7, %do_release.i590, %skip_dtor.i597
  %418 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %419 = icmp eq ptr %418, null
  br i1 %419, label %bucle_arc_release.exit623, label %do_release.i607

do_release.i607:                                  ; preds = %bucle_arc_release.exit606
  %hdr.i608 = getelementptr i8, ptr %418, i64 -16
  %rc.i609 = load i64, ptr %hdr.i608, align 4
  %rc1.i610 = add i64 %rc.i609, -1
  store i64 %rc1.i610, ptr %hdr.i608, align 4
  %420 = icmp eq i64 %rc1.i610, 0
  br i1 %420, label %do_free.i611, label %bucle_arc_release.exit623

do_free.i611:                                     ; preds = %do_release.i607
  %tidp.i612 = getelementptr i8, ptr %418, i64 -8
  %tid.i613 = load i32, ptr %tidp.i612, align 4
  %421 = add i32 %tid.i613, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i615, label %skip_dtor.i614

lookup_desc.i615:                                 ; preds = %do_free.i611
  %idx.i616 = zext nneg i32 %tid.i613 to i64
  %slot.i617 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i616
  %desc.i618 = load ptr, ptr %slot.i617, align 8
  %423 = icmp eq ptr %desc.i618, null
  br i1 %423, label %skip_dtor.i614, label %read_dtor.i619

read_dtor.i619:                                   ; preds = %lookup_desc.i615
  %dtorp.i620 = getelementptr inbounds nuw i8, ptr %desc.i618, i64 16
  %dtor.i621 = load ptr, ptr %dtorp.i620, align 8
  %424 = icmp eq ptr %dtor.i621, null
  br i1 %424, label %skip_dtor.i614, label %call_dtor.i622

call_dtor.i622:                                   ; preds = %read_dtor.i619
  tail call void %dtor.i621(ptr nonnull %418)
  br label %skip_dtor.i614

skip_dtor.i614:                                   ; preds = %call_dtor.i622, %read_dtor.i619, %lookup_desc.i615, %do_free.i611
  tail call void @free(ptr %hdr.i608)
  br label %bucle_arc_release.exit623

bucle_arc_release.exit623:                        ; preds = %bucle_arc_release.exit606, %do_release.i607, %skip_dtor.i614
  %425 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %426 = icmp eq ptr %425, null
  br i1 %426, label %bucle_arc_release.exit640, label %do_release.i624

do_release.i624:                                  ; preds = %bucle_arc_release.exit623
  %hdr.i625 = getelementptr i8, ptr %425, i64 -16
  %rc.i626 = load i64, ptr %hdr.i625, align 4
  %rc1.i627 = add i64 %rc.i626, -1
  store i64 %rc1.i627, ptr %hdr.i625, align 4
  %427 = icmp eq i64 %rc1.i627, 0
  br i1 %427, label %do_free.i628, label %bucle_arc_release.exit640

do_free.i628:                                     ; preds = %do_release.i624
  %tidp.i629 = getelementptr i8, ptr %425, i64 -8
  %tid.i630 = load i32, ptr %tidp.i629, align 4
  %428 = add i32 %tid.i630, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i632, label %skip_dtor.i631

lookup_desc.i632:                                 ; preds = %do_free.i628
  %idx.i633 = zext nneg i32 %tid.i630 to i64
  %slot.i634 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i633
  %desc.i635 = load ptr, ptr %slot.i634, align 8
  %430 = icmp eq ptr %desc.i635, null
  br i1 %430, label %skip_dtor.i631, label %read_dtor.i636

read_dtor.i636:                                   ; preds = %lookup_desc.i632
  %dtorp.i637 = getelementptr inbounds nuw i8, ptr %desc.i635, i64 16
  %dtor.i638 = load ptr, ptr %dtorp.i637, align 8
  %431 = icmp eq ptr %dtor.i638, null
  br i1 %431, label %skip_dtor.i631, label %call_dtor.i639

call_dtor.i639:                                   ; preds = %read_dtor.i636
  tail call void %dtor.i638(ptr nonnull %425)
  br label %skip_dtor.i631

skip_dtor.i631:                                   ; preds = %call_dtor.i639, %read_dtor.i636, %lookup_desc.i632, %do_free.i628
  tail call void @free(ptr %hdr.i625)
  br label %bucle_arc_release.exit640

bucle_arc_release.exit640:                        ; preds = %bucle_arc_release.exit623, %do_release.i624, %skip_dtor.i631
  %432 = load ptr, ptr @__bucle.src.4.back, align 16
  %433 = icmp eq ptr %432, null
  br i1 %433, label %bucle_arc_release.exit657, label %do_release.i641

do_release.i641:                                  ; preds = %bucle_arc_release.exit640
  %hdr.i642 = getelementptr i8, ptr %432, i64 -16
  %rc.i643 = load i64, ptr %hdr.i642, align 4
  %rc1.i644 = add i64 %rc.i643, -1
  store i64 %rc1.i644, ptr %hdr.i642, align 4
  %434 = icmp eq i64 %rc1.i644, 0
  br i1 %434, label %do_free.i645, label %bucle_arc_release.exit657

do_free.i645:                                     ; preds = %do_release.i641
  %tidp.i646 = getelementptr i8, ptr %432, i64 -8
  %tid.i647 = load i32, ptr %tidp.i646, align 4
  %435 = add i32 %tid.i647, -1
  %436 = icmp ult i32 %435, 63
  br i1 %436, label %lookup_desc.i649, label %skip_dtor.i648

lookup_desc.i649:                                 ; preds = %do_free.i645
  %idx.i650 = zext nneg i32 %tid.i647 to i64
  %slot.i651 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i650
  %desc.i652 = load ptr, ptr %slot.i651, align 8
  %437 = icmp eq ptr %desc.i652, null
  br i1 %437, label %skip_dtor.i648, label %read_dtor.i653

read_dtor.i653:                                   ; preds = %lookup_desc.i649
  %dtorp.i654 = getelementptr inbounds nuw i8, ptr %desc.i652, i64 16
  %dtor.i655 = load ptr, ptr %dtorp.i654, align 8
  %438 = icmp eq ptr %dtor.i655, null
  br i1 %438, label %skip_dtor.i648, label %call_dtor.i656

call_dtor.i656:                                   ; preds = %read_dtor.i653
  tail call void %dtor.i655(ptr nonnull %432)
  br label %skip_dtor.i648

skip_dtor.i648:                                   ; preds = %call_dtor.i656, %read_dtor.i653, %lookup_desc.i649, %do_free.i645
  tail call void @free(ptr %hdr.i642)
  br label %bucle_arc_release.exit657

bucle_arc_release.exit657:                        ; preds = %bucle_arc_release.exit640, %do_release.i641, %skip_dtor.i648
  %439 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 16), align 16
  %440 = icmp eq ptr %439, null
  br i1 %440, label %bucle_arc_release.exit674, label %do_release.i658

do_release.i658:                                  ; preds = %bucle_arc_release.exit657
  %hdr.i659 = getelementptr i8, ptr %439, i64 -16
  %rc.i660 = load i64, ptr %hdr.i659, align 4
  %rc1.i661 = add i64 %rc.i660, -1
  store i64 %rc1.i661, ptr %hdr.i659, align 4
  %441 = icmp eq i64 %rc1.i661, 0
  br i1 %441, label %do_free.i662, label %bucle_arc_release.exit674

do_free.i662:                                     ; preds = %do_release.i658
  %tidp.i663 = getelementptr i8, ptr %439, i64 -8
  %tid.i664 = load i32, ptr %tidp.i663, align 4
  %442 = add i32 %tid.i664, -1
  %443 = icmp ult i32 %442, 63
  br i1 %443, label %lookup_desc.i666, label %skip_dtor.i665

lookup_desc.i666:                                 ; preds = %do_free.i662
  %idx.i667 = zext nneg i32 %tid.i664 to i64
  %slot.i668 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i667
  %desc.i669 = load ptr, ptr %slot.i668, align 8
  %444 = icmp eq ptr %desc.i669, null
  br i1 %444, label %skip_dtor.i665, label %read_dtor.i670

read_dtor.i670:                                   ; preds = %lookup_desc.i666
  %dtorp.i671 = getelementptr inbounds nuw i8, ptr %desc.i669, i64 16
  %dtor.i672 = load ptr, ptr %dtorp.i671, align 8
  %445 = icmp eq ptr %dtor.i672, null
  br i1 %445, label %skip_dtor.i665, label %call_dtor.i673

call_dtor.i673:                                   ; preds = %read_dtor.i670
  tail call void %dtor.i672(ptr nonnull %439)
  br label %skip_dtor.i665

skip_dtor.i665:                                   ; preds = %call_dtor.i673, %read_dtor.i670, %lookup_desc.i666, %do_free.i662
  tail call void @free(ptr %hdr.i659)
  br label %bucle_arc_release.exit674

bucle_arc_release.exit674:                        ; preds = %bucle_arc_release.exit657, %do_release.i658, %skip_dtor.i665
  %446 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.back, i64 24), align 8
  %447 = icmp eq ptr %446, null
  br i1 %447, label %bucle_arc_release.exit691, label %do_release.i675

do_release.i675:                                  ; preds = %bucle_arc_release.exit674
  %hdr.i676 = getelementptr i8, ptr %446, i64 -16
  %rc.i677 = load i64, ptr %hdr.i676, align 4
  %rc1.i678 = add i64 %rc.i677, -1
  store i64 %rc1.i678, ptr %hdr.i676, align 4
  %448 = icmp eq i64 %rc1.i678, 0
  br i1 %448, label %do_free.i679, label %bucle_arc_release.exit691

do_free.i679:                                     ; preds = %do_release.i675
  %tidp.i680 = getelementptr i8, ptr %446, i64 -8
  %tid.i681 = load i32, ptr %tidp.i680, align 4
  %449 = add i32 %tid.i681, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i683, label %skip_dtor.i682

lookup_desc.i683:                                 ; preds = %do_free.i679
  %idx.i684 = zext nneg i32 %tid.i681 to i64
  %slot.i685 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i684
  %desc.i686 = load ptr, ptr %slot.i685, align 8
  %451 = icmp eq ptr %desc.i686, null
  br i1 %451, label %skip_dtor.i682, label %read_dtor.i687

read_dtor.i687:                                   ; preds = %lookup_desc.i683
  %dtorp.i688 = getelementptr inbounds nuw i8, ptr %desc.i686, i64 16
  %dtor.i689 = load ptr, ptr %dtorp.i688, align 8
  %452 = icmp eq ptr %dtor.i689, null
  br i1 %452, label %skip_dtor.i682, label %call_dtor.i690

call_dtor.i690:                                   ; preds = %read_dtor.i687
  tail call void %dtor.i689(ptr nonnull %446)
  br label %skip_dtor.i682

skip_dtor.i682:                                   ; preds = %call_dtor.i690, %read_dtor.i687, %lookup_desc.i683, %do_free.i679
  tail call void @free(ptr %hdr.i676)
  br label %bucle_arc_release.exit691

bucle_arc_release.exit691:                        ; preds = %bucle_arc_release.exit674, %do_release.i675, %skip_dtor.i682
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !20
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !21
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #16
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #17
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #8 {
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
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !14
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !19
  store i64 %1, ptr %3, align 8, !tbaa !20
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !20
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !14
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !14
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !19
  store i64 %13, ptr %14, align 8, !tbaa !20
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.9) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.11) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.16)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #14

; Function Attrs: nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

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
!14 = !{!15, !17, i64 16}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!7, !7, i64 0}
!20 = !{!15, !16, i64 0}
!21 = !{!15, !16, i64 8}
