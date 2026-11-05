; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global [3 x i64] zeroinitializer
@__bucle.src.1.m = local_unnamed_addr global [6 x i64] zeroinitializer, align 32
@__bucle.src.1.z = local_unnamed_addr global [5 x i64] zeroinitializer, align 32
@__bucle.src.3.big = local_unnamed_addr global [300 x i64] zeroinitializer
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.j = local_unnamed_addr global i64 0
@__bucle.src.1.b = local_unnamed_addr global i64 0
@__bucle.src.1.k = local_unnamed_addr global i64 0
@.str.lit.164 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.279 = private unnamed_addr constant [2 x i8] c" \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.5 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.10 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.13 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.15 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.16 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.18 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.24 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.25 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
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
  store i64 10, ptr @__bucle.src.1.a, align 16
  store i64 20, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  store i64 30, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  store i64 4, ptr @__bucle.src.1.i, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 10)
  %7 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !16
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %9) #16
  %11 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %11)
  %13 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %15) #16
  %17 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %18 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %17)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %19 = icmp eq i64 %rc1.i, 0
  br i1 %19, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %13, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %20 = add i32 %tid.i, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %22 = icmp eq ptr %desc.i, null
  br i1 %22, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %23 = icmp eq ptr %dtor.i, null
  br i1 %23, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %hdr.i13 = getelementptr i8, ptr %7, i64 -16
  %rc.i14 = load i64, ptr %hdr.i13, align 4
  %rc1.i15 = add i64 %rc.i14, -1
  store i64 %rc1.i15, ptr %hdr.i13, align 4
  %24 = icmp eq i64 %rc1.i15, 0
  br i1 %24, label %do_free.i16, label %bucle_arc_release.exit28

do_free.i16:                                      ; preds = %bucle_arc_release.exit
  %tidp.i17 = getelementptr i8, ptr %7, i64 -8
  %tid.i18 = load i32, ptr %tidp.i17, align 4
  %25 = add i32 %tid.i18, -1
  %26 = icmp ult i32 %25, 63
  br i1 %26, label %lookup_desc.i20, label %skip_dtor.i19

lookup_desc.i20:                                  ; preds = %do_free.i16
  %idx.i21 = zext nneg i32 %tid.i18 to i64
  %slot.i22 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i21
  %desc.i23 = load ptr, ptr %slot.i22, align 8
  %27 = icmp eq ptr %desc.i23, null
  br i1 %27, label %skip_dtor.i19, label %read_dtor.i24

read_dtor.i24:                                    ; preds = %lookup_desc.i20
  %dtorp.i25 = getelementptr inbounds nuw i8, ptr %desc.i23, i64 16
  %dtor.i26 = load ptr, ptr %dtorp.i25, align 8
  %28 = icmp eq ptr %dtor.i26, null
  br i1 %28, label %skip_dtor.i19, label %call_dtor.i27

call_dtor.i27:                                    ; preds = %read_dtor.i24
  tail call void %dtor.i26(ptr nonnull %7)
  br label %skip_dtor.i19

skip_dtor.i19:                                    ; preds = %call_dtor.i27, %read_dtor.i24, %lookup_desc.i20, %do_free.i16
  tail call void @free(ptr %hdr.i13)
  br label %bucle_arc_release.exit28

bucle_arc_release.exit28:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i19
  store <4 x i64> <i64 11, i64 12, i64 13, i64 21>, ptr @__bucle.src.1.m, align 32
  store i64 22, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 32), align 32
  store i64 23, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 40), align 8
  store i64 3, ptr @__bucle.src.1.i, align 8
  store i64 4, ptr @__bucle.src.1.j, align 8
  %29 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 13)
  %30 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !16
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %32) #16
  %34 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %35 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %34)
  %putchar.i29 = tail call i32 @putchar(i32 10)
  %hdr.i30 = getelementptr i8, ptr %30, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 8
  %rc1.i32 = add i64 %rc.i31, -1
  store i64 %rc1.i32, ptr %hdr.i30, align 8
  %36 = icmp eq i64 %rc1.i32, 0
  br i1 %36, label %do_free.i33, label %bucle_arc_release.exit45

do_free.i33:                                      ; preds = %bucle_arc_release.exit28
  %tidp.i34 = getelementptr i8, ptr %30, i64 -8
  %tid.i35 = load i32, ptr %tidp.i34, align 4
  %37 = add i32 %tid.i35, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i37, label %skip_dtor.i36

lookup_desc.i37:                                  ; preds = %do_free.i33
  %idx.i38 = zext nneg i32 %tid.i35 to i64
  %slot.i39 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i38
  %desc.i40 = load ptr, ptr %slot.i39, align 8
  %39 = icmp eq ptr %desc.i40, null
  br i1 %39, label %skip_dtor.i36, label %read_dtor.i41

read_dtor.i41:                                    ; preds = %lookup_desc.i37
  %dtorp.i42 = getelementptr inbounds nuw i8, ptr %desc.i40, i64 16
  %dtor.i43 = load ptr, ptr %dtorp.i42, align 8
  %40 = icmp eq ptr %dtor.i43, null
  br i1 %40, label %skip_dtor.i36, label %call_dtor.i44

call_dtor.i44:                                    ; preds = %read_dtor.i41
  tail call void %dtor.i43(ptr nonnull %30)
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i44, %read_dtor.i41, %lookup_desc.i37, %do_free.i33
  tail call void @free(ptr %hdr.i30)
  br label %bucle_arc_release.exit45

bucle_arc_release.exit45:                         ; preds = %bucle_arc_release.exit28, %skip_dtor.i36
  store i64 99, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %41 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 99)
  %putchar.i46 = tail call i32 @putchar(i32 10)
  %42 = tail call dereferenceable_or_null(24) ptr @malloc(i64 24)
  %43 = icmp eq ptr %42, null
  br i1 %43, label %oom.err12, label %oom.ok13

oom.err12:                                        ; preds = %bucle_arc_release.exit45
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.164)
  unreachable

oom.ok13:                                         ; preds = %bucle_arc_release.exit45
  store ptr %42, ptr @__bucle.src.1.p, align 8
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body15

for.body15:                                       ; preds = %oom.ok13, %bucle_array_index.exit49
  %storemerge10134 = phi i64 [ 1, %oom.ok13 ], [ %51, %bucle_array_index.exit49 ]
  %44 = add i64 %storemerge10134, -1
  %45 = icmp ult i64 %44, 3
  br i1 %45, label %bucle_array_index.exit49, label %46

46:                                               ; preds = %for.body15
  tail call fastcc void @array_index_error(i64 noundef %storemerge10134, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit49:                         ; preds = %for.body15
  %47 = load ptr, ptr @__bucle.src.1.p, align 8
  %48 = or disjoint i64 %storemerge10134, 100
  %49 = getelementptr inbounds nuw i64, ptr %47, i64 %44
  store i64 %48, ptr %49, align 4
  %50 = load i64, ptr @__bucle.src.1.i, align 8
  %51 = add i64 %50, 1
  store i64 %51, ptr @__bucle.src.1.i, align 8
  %52 = icmp slt i64 %51, 4
  br i1 %52, label %for.body15, label %for.exit17

for.exit17:                                       ; preds = %bucle_array_index.exit49
  store i64 3, ptr @__bucle.src.1.i, align 8
  %53 = load ptr, ptr @__bucle.src.1.p, align 8
  %54 = load i64, ptr %53, align 4
  %55 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %54)
  %56 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !16
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %58) #16
  %60 = load i64, ptr @__bucle.src.1.i, align 8
  %61 = add i64 %60, -1
  %62 = icmp ult i64 %61, 3
  br i1 %62, label %bucle_array_index.exit50, label %63

63:                                               ; preds = %for.exit17
  tail call fastcc void @array_index_error(i64 noundef %60, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit50:                         ; preds = %for.exit17
  %64 = load ptr, ptr @__bucle.src.1.p, align 8
  %65 = getelementptr inbounds nuw i64, ptr %64, i64 %61
  %66 = load i64, ptr %65, align 4
  %67 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %66)
  %putchar.i51 = tail call i32 @putchar(i32 10)
  %hdr.i52 = getelementptr i8, ptr %56, i64 -16
  %rc.i53 = load i64, ptr %hdr.i52, align 4
  %rc1.i54 = add i64 %rc.i53, -1
  store i64 %rc1.i54, ptr %hdr.i52, align 4
  %68 = icmp eq i64 %rc1.i54, 0
  br i1 %68, label %do_free.i55, label %bucle_arc_release.exit67

do_free.i55:                                      ; preds = %bucle_array_index.exit50
  %tidp.i56 = getelementptr i8, ptr %56, i64 -8
  %tid.i57 = load i32, ptr %tidp.i56, align 4
  %69 = add i32 %tid.i57, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i59, label %skip_dtor.i58

lookup_desc.i59:                                  ; preds = %do_free.i55
  %idx.i60 = zext nneg i32 %tid.i57 to i64
  %slot.i61 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %71 = icmp eq ptr %desc.i62, null
  br i1 %71, label %skip_dtor.i58, label %read_dtor.i63

read_dtor.i63:                                    ; preds = %lookup_desc.i59
  %dtorp.i64 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i65 = load ptr, ptr %dtorp.i64, align 8
  %72 = icmp eq ptr %dtor.i65, null
  br i1 %72, label %skip_dtor.i58, label %call_dtor.i66

call_dtor.i66:                                    ; preds = %read_dtor.i63
  tail call void %dtor.i65(ptr nonnull %56)
  br label %skip_dtor.i58

skip_dtor.i58:                                    ; preds = %call_dtor.i66, %read_dtor.i63, %lookup_desc.i59, %do_free.i55
  tail call void @free(ptr %hdr.i52)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %bucle_array_index.exit50, %skip_dtor.i58
  %73 = load ptr, ptr @__bucle.src.1.p, align 8
  tail call void @free(ptr %73)
  %74 = alloca [3 x i64], align 8
  store i64 7, ptr %74, align 8
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 8
  store i64 14, ptr %75, align 8
  %76 = getelementptr inbounds nuw i8, ptr %74, i64 16
  store i64 21, ptr %76, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.1.a, ptr noundef nonnull align 8 dereferenceable(24) %74, i64 24, i1 false)
  %77 = load i64, ptr @__bucle.src.1.a, align 16
  %78 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %77)
  %79 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 16
  %81 = load ptr, ptr %80, align 8, !tbaa !16
  %82 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %81) #16
  %83 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %84 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %83)
  %putchar.i68 = tail call i32 @putchar(i32 10)
  %hdr.i69 = getelementptr i8, ptr %79, i64 -16
  %rc.i70 = load i64, ptr %hdr.i69, align 8
  %rc1.i71 = add i64 %rc.i70, -1
  store i64 %rc1.i71, ptr %hdr.i69, align 8
  %85 = icmp eq i64 %rc1.i71, 0
  br i1 %85, label %do_free.i72, label %bucle_arc_release.exit84

do_free.i72:                                      ; preds = %bucle_arc_release.exit67
  %tidp.i73 = getelementptr i8, ptr %79, i64 -8
  %tid.i74 = load i32, ptr %tidp.i73, align 4
  %86 = add i32 %tid.i74, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i76, label %skip_dtor.i75

lookup_desc.i76:                                  ; preds = %do_free.i72
  %idx.i77 = zext nneg i32 %tid.i74 to i64
  %slot.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i77
  %desc.i79 = load ptr, ptr %slot.i78, align 8
  %88 = icmp eq ptr %desc.i79, null
  br i1 %88, label %skip_dtor.i75, label %read_dtor.i80

read_dtor.i80:                                    ; preds = %lookup_desc.i76
  %dtorp.i81 = getelementptr inbounds nuw i8, ptr %desc.i79, i64 16
  %dtor.i82 = load ptr, ptr %dtorp.i81, align 8
  %89 = icmp eq ptr %dtor.i82, null
  br i1 %89, label %skip_dtor.i75, label %call_dtor.i83

call_dtor.i83:                                    ; preds = %read_dtor.i80
  tail call void %dtor.i82(ptr nonnull %79)
  br label %skip_dtor.i75

skip_dtor.i75:                                    ; preds = %call_dtor.i83, %read_dtor.i80, %lookup_desc.i76, %do_free.i72
  tail call void @free(ptr %hdr.i69)
  br label %bucle_arc_release.exit84

bucle_arc_release.exit84:                         ; preds = %bucle_arc_release.exit67, %skip_dtor.i75
  store i64 2, ptr @__bucle.src.1.i, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i)
  %90 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i)
  %91 = load i64, ptr %val.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i)
  store i64 %91, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %92 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %91)
  %putchar.i85 = call i32 @putchar(i32 10)
  store <4 x i64> <i64 4, i64 1, i64 0, i64 1>, ptr @__bucle.src.1.z, align 32
  store i64 4, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 32), align 32
  store i64 3, ptr @__bucle.src.1.i, align 8
  %93 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 4)
  %94 = call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 16
  %96 = load ptr, ptr %95, align 8, !tbaa !16
  %97 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %96) #16
  %98 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 16), align 16
  %99 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %98)
  %100 = call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 1)
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load ptr, ptr %101, align 8, !tbaa !16
  %103 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %102) #16
  %104 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 32), align 32
  %105 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %104)
  %putchar.i87 = call i32 @putchar(i32 10)
  %hdr.i88 = getelementptr i8, ptr %100, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 8
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 8
  %106 = icmp eq i64 %rc1.i90, 0
  br i1 %106, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit84
  %tidp.i92 = getelementptr i8, ptr %100, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 4
  %107 = add i32 %tid.i93, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %109 = icmp eq ptr %desc.i98, null
  br i1 %109, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %110 = icmp eq ptr %dtor.i101, null
  br i1 %110, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  call void %dtor.i101(ptr nonnull %100)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  call void @free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit84, %skip_dtor.i94
  %hdr.i104 = getelementptr i8, ptr %94, i64 -16
  %rc.i105 = load i64, ptr %hdr.i104, align 4
  %rc1.i106 = add i64 %rc.i105, -1
  store i64 %rc1.i106, ptr %hdr.i104, align 4
  %111 = icmp eq i64 %rc1.i106, 0
  br i1 %111, label %do_free.i107, label %bucle_array_index.exit120

do_free.i107:                                     ; preds = %bucle_arc_release.exit103
  %tidp.i108 = getelementptr i8, ptr %94, i64 -8
  %tid.i109 = load i32, ptr %tidp.i108, align 4
  %112 = add i32 %tid.i109, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i111, label %skip_dtor.i110

lookup_desc.i111:                                 ; preds = %do_free.i107
  %idx.i112 = zext nneg i32 %tid.i109 to i64
  %slot.i113 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i112
  %desc.i114 = load ptr, ptr %slot.i113, align 8
  %114 = icmp eq ptr %desc.i114, null
  br i1 %114, label %skip_dtor.i110, label %read_dtor.i115

read_dtor.i115:                                   ; preds = %lookup_desc.i111
  %dtorp.i116 = getelementptr inbounds nuw i8, ptr %desc.i114, i64 16
  %dtor.i117 = load ptr, ptr %dtorp.i116, align 8
  %115 = icmp eq ptr %dtor.i117, null
  br i1 %115, label %skip_dtor.i110, label %call_dtor.i118

call_dtor.i118:                                   ; preds = %read_dtor.i115
  call void %dtor.i117(ptr nonnull %94)
  br label %skip_dtor.i110

skip_dtor.i110:                                   ; preds = %call_dtor.i118, %read_dtor.i115, %lookup_desc.i111, %do_free.i107
  call void @free(ptr %hdr.i104)
  br label %bucle_array_index.exit120

bucle_array_index.exit120:                        ; preds = %skip_dtor.i110, %bucle_arc_release.exit103
  store i64 250, ptr @__bucle.src.1.b, align 8
  store i64 5, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.big, i64 1992), align 8
  %116 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 5)
  %putchar.i121 = call i32 @putchar(i32 10)
  store i64 3, ptr @__bucle.src.1.k, align 8
  %117 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %118 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %117)
  %putchar.i122 = call i32 @putchar(i32 10)
  ret i32 0
}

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

; Function Attrs: nofree nounwind uwtable
define i64 @read_i64() local_unnamed_addr #1 {
entry:
  %val = alloca i64, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val)
  %1 = load i64, ptr %val, align 8
  ret i64 %1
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
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %4 = icmp eq i32 %3, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %count.i4.i = phi i32 [ %count.i4.pre.i, %2 ], [ %8, %bucle_arc_register_type.exit.i ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4.i
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %9
  %idx.i5.i = sext i32 %10 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %14 = icmp eq ptr %desc.i.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %15 = icmp eq ptr %hdr.i.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = icmp eq ptr %payload.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %19

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !21
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #16
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #17
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %26, align 1, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !22
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !23
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #9 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #10 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #13 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.5) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.6) #16
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #16
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.7.10) #16
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %9) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.13) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.24)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.2.15) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.18, ptr noundef nonnull @.str.3.16) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.25)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #14

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #15

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #15

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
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
!21 = !{!17, !18, i64 8}
!22 = !{!9, !9, i64 0}
!23 = !{!17, !18, i64 0}
