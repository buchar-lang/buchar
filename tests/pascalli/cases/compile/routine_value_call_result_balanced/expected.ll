; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.calls = local_unnamed_addr global i64 0
@__bucle.src.5.other = local_unnamed_addr global ptr null
@__bucle.src.2.gv = local_unnamed_addr global ptr null
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.2.mk = local_unnamed_addr global ptr null
@__bucle.src.2.nm = local_unnamed_addr global ptr null
@__bucle.src.2.pm = local_unnamed_addr global ptr null
@.str.lit.174 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.lit.20 = private unnamed_addr constant [6 x i8] c"show \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.14 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  store i64 1, ptr @__bucle.src.5.calls, align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.5.other, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 10)
  %7 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !14
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %9) #17
  %11 = load i64, ptr @__bucle.src.5.calls, align 8
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %11)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %7, i64 -8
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
  tail call void %dtor.i(ptr nonnull %7)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %18 = load i64, ptr @__bucle.src.5.calls, align 8
  %19 = add i64 %18, 1
  store i64 %19, ptr @__bucle.src.5.calls, align 8
  store ptr @__bucle.src.5.seven, ptr @__bucle.src.2.gv, align 8
  %20 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %21 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !14
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %23) #17
  %25 = load i64, ptr @__bucle.src.5.calls, align 8
  %26 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %25)
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %hdr.i2 = getelementptr i8, ptr %21, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 8
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 8
  %27 = icmp eq i64 %rc1.i4, 0
  br i1 %27, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %bucle_arc_release.exit
  %tidp.i6 = getelementptr i8, ptr %21, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %28 = add i32 %tid.i7, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %30 = icmp eq ptr %desc.i12, null
  br i1 %30, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %31 = icmp eq ptr %dtor.i15, null
  br i1 %31, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  tail call void %dtor.i15(ptr nonnull %21)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i8
  %32 = load i64, ptr @__bucle.src.5.calls, align 8
  %33 = add i64 %32, 1
  store i64 %33, ptr @__bucle.src.5.calls, align 8
  store ptr @__bucle.src.4.show, ptr @__bucle.src.1.p, align 8
  tail call void @__bucle.src.4.show(i64 1)
  %34 = load i64, ptr @__bucle.src.5.calls, align 8
  %35 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %34)
  %putchar.i18 = tail call i32 @putchar(i32 10)
  %36 = load i64, ptr @__bucle.src.5.calls, align 8
  %37 = add i64 %36, 1
  store i64 %37, ptr @__bucle.src.5.calls, align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.5.other, align 8
  %38 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 12)
  %39 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !14
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %41) #17
  %43 = load i64, ptr @__bucle.src.5.calls, align 8
  %44 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %43)
  %putchar.i19 = tail call i32 @putchar(i32 10)
  %hdr.i20 = getelementptr i8, ptr %39, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 8
  %45 = icmp eq i64 %rc1.i22, 0
  br i1 %45, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit17
  %tidp.i24 = getelementptr i8, ptr %39, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %46 = add i32 %tid.i25, -1
  %47 = icmp ult i32 %46, 63
  br i1 %47, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %48 = icmp eq ptr %desc.i30, null
  br i1 %48, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %49 = icmp eq ptr %dtor.i33, null
  br i1 %49, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %39)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit17, %skip_dtor.i26
  %50 = load i64, ptr @__bucle.src.5.calls, align 8
  %51 = add i64 %50, 1
  store i64 %51, ptr @__bucle.src.5.calls, align 8
  %52 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 14)
  %53 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !14
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %55) #17
  %57 = load i64, ptr @__bucle.src.5.calls, align 8
  %58 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %57)
  %putchar.i36 = tail call i32 @putchar(i32 10)
  %hdr.i37 = getelementptr i8, ptr %53, i64 -16
  %rc.i38 = load i64, ptr %hdr.i37, align 8
  %rc1.i39 = add i64 %rc.i38, -1
  store i64 %rc1.i39, ptr %hdr.i37, align 8
  %59 = icmp eq i64 %rc1.i39, 0
  br i1 %59, label %do_free.i40, label %bucle_arc_release.exit52

do_free.i40:                                      ; preds = %bucle_arc_release.exit35
  %tidp.i41 = getelementptr i8, ptr %53, i64 -8
  %tid.i42 = load i32, ptr %tidp.i41, align 4
  %60 = add i32 %tid.i42, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i44, label %skip_dtor.i43

lookup_desc.i44:                                  ; preds = %do_free.i40
  %idx.i45 = zext nneg i32 %tid.i42 to i64
  %slot.i46 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45
  %desc.i47 = load ptr, ptr %slot.i46, align 8
  %62 = icmp eq ptr %desc.i47, null
  br i1 %62, label %skip_dtor.i43, label %read_dtor.i48

read_dtor.i48:                                    ; preds = %lookup_desc.i44
  %dtorp.i49 = getelementptr inbounds nuw i8, ptr %desc.i47, i64 16
  %dtor.i50 = load ptr, ptr %dtorp.i49, align 8
  %63 = icmp eq ptr %dtor.i50, null
  br i1 %63, label %skip_dtor.i43, label %call_dtor.i51

call_dtor.i51:                                    ; preds = %read_dtor.i48
  tail call void %dtor.i50(ptr nonnull %53)
  br label %skip_dtor.i43

skip_dtor.i43:                                    ; preds = %call_dtor.i51, %read_dtor.i48, %lookup_desc.i44, %do_free.i40
  tail call void @free(ptr %hdr.i37)
  br label %bucle_arc_release.exit52

bucle_arc_release.exit52:                         ; preds = %bucle_arc_release.exit35, %skip_dtor.i43
  %64 = load i64, ptr @__bucle.src.5.calls, align 8
  %65 = add i64 %64, 1
  store i64 %65, ptr @__bucle.src.5.calls, align 8
  tail call void @__bucle.src.4.show(i64 2)
  %66 = load i64, ptr @__bucle.src.5.calls, align 8
  %67 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %66)
  %putchar.i53 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.7.pickvar, ptr @__bucle.src.2.mk, align 8
  store ptr @__bucle.src.9.picknoarg, ptr @__bucle.src.2.nm, align 8
  store ptr @__bucle.src.7.getproc, ptr @__bucle.src.2.pm, align 8
  %68 = load i64, ptr @__bucle.src.5.calls, align 8
  %69 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %68)
  %putchar.i54 = tail call i32 @putchar(i32 10)
  %70 = load ptr, ptr @__bucle.src.2.mk, align 8
  %71 = tail call ptr %70()
  store ptr %71, ptr @__bucle.src.5.other, align 8
  %72 = tail call i64 %71(i64 8)
  %73 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %72)
  %74 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !14
  %77 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %76) #17
  %78 = load i64, ptr @__bucle.src.5.calls, align 8
  %79 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %78)
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i56 = getelementptr i8, ptr %74, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 8
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 8
  %80 = icmp eq i64 %rc1.i58, 0
  br i1 %80, label %do_free.i59, label %bucle_arc_release.exit71

do_free.i59:                                      ; preds = %bucle_arc_release.exit52
  %tidp.i60 = getelementptr i8, ptr %74, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %81 = add i32 %tid.i61, -1
  %82 = icmp ult i32 %81, 63
  br i1 %82, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %83 = icmp eq ptr %desc.i66, null
  br i1 %83, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %84 = icmp eq ptr %dtor.i69, null
  br i1 %84, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  tail call void %dtor.i69(ptr nonnull %74)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  tail call void @free(ptr %hdr.i56)
  br label %bucle_arc_release.exit71

bucle_arc_release.exit71:                         ; preds = %bucle_arc_release.exit52, %skip_dtor.i62
  %85 = load ptr, ptr @__bucle.src.2.nm, align 8
  %86 = tail call ptr %85()
  store ptr %86, ptr @__bucle.src.2.gv, align 8
  %87 = tail call i64 %86()
  %88 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %87)
  %89 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %91 = load ptr, ptr %90, align 8, !tbaa !14
  %92 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %91) #17
  %93 = load i64, ptr @__bucle.src.5.calls, align 8
  %94 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %93)
  %putchar.i72 = tail call i32 @putchar(i32 10)
  %hdr.i73 = getelementptr i8, ptr %89, i64 -16
  %rc.i74 = load i64, ptr %hdr.i73, align 8
  %rc1.i75 = add i64 %rc.i74, -1
  store i64 %rc1.i75, ptr %hdr.i73, align 8
  %95 = icmp eq i64 %rc1.i75, 0
  br i1 %95, label %do_free.i76, label %bucle_arc_release.exit88

do_free.i76:                                      ; preds = %bucle_arc_release.exit71
  %tidp.i77 = getelementptr i8, ptr %89, i64 -8
  %tid.i78 = load i32, ptr %tidp.i77, align 4
  %96 = add i32 %tid.i78, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i80, label %skip_dtor.i79

lookup_desc.i80:                                  ; preds = %do_free.i76
  %idx.i81 = zext nneg i32 %tid.i78 to i64
  %slot.i82 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i81
  %desc.i83 = load ptr, ptr %slot.i82, align 8
  %98 = icmp eq ptr %desc.i83, null
  br i1 %98, label %skip_dtor.i79, label %read_dtor.i84

read_dtor.i84:                                    ; preds = %lookup_desc.i80
  %dtorp.i85 = getelementptr inbounds nuw i8, ptr %desc.i83, i64 16
  %dtor.i86 = load ptr, ptr %dtorp.i85, align 8
  %99 = icmp eq ptr %dtor.i86, null
  br i1 %99, label %skip_dtor.i79, label %call_dtor.i87

call_dtor.i87:                                    ; preds = %read_dtor.i84
  tail call void %dtor.i86(ptr nonnull %89)
  br label %skip_dtor.i79

skip_dtor.i79:                                    ; preds = %call_dtor.i87, %read_dtor.i84, %lookup_desc.i80, %do_free.i76
  tail call void @free(ptr %hdr.i73)
  br label %bucle_arc_release.exit88

bucle_arc_release.exit88:                         ; preds = %bucle_arc_release.exit71, %skip_dtor.i79
  %100 = load ptr, ptr @__bucle.src.2.pm, align 8
  %101 = tail call ptr %100()
  store ptr %101, ptr @__bucle.src.1.p, align 8
  tail call void %101(i64 3)
  %102 = load ptr, ptr @__bucle.src.2.mk, align 8
  %103 = tail call ptr %102()
  %104 = tail call i64 %103(i64 9)
  %105 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %104)
  %106 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !14
  %109 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %108) #17
  %110 = load i64, ptr @__bucle.src.5.calls, align 8
  %111 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %110)
  %putchar.i89 = tail call i32 @putchar(i32 10)
  %hdr.i90 = getelementptr i8, ptr %106, i64 -16
  %rc.i91 = load i64, ptr %hdr.i90, align 8
  %rc1.i92 = add i64 %rc.i91, -1
  store i64 %rc1.i92, ptr %hdr.i90, align 8
  %112 = icmp eq i64 %rc1.i92, 0
  br i1 %112, label %do_free.i93, label %bucle_arc_release.exit105

do_free.i93:                                      ; preds = %bucle_arc_release.exit88
  %tidp.i94 = getelementptr i8, ptr %106, i64 -8
  %tid.i95 = load i32, ptr %tidp.i94, align 4
  %113 = add i32 %tid.i95, -1
  %114 = icmp ult i32 %113, 63
  br i1 %114, label %lookup_desc.i97, label %skip_dtor.i96

lookup_desc.i97:                                  ; preds = %do_free.i93
  %idx.i98 = zext nneg i32 %tid.i95 to i64
  %slot.i99 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i98
  %desc.i100 = load ptr, ptr %slot.i99, align 8
  %115 = icmp eq ptr %desc.i100, null
  br i1 %115, label %skip_dtor.i96, label %read_dtor.i101

read_dtor.i101:                                   ; preds = %lookup_desc.i97
  %dtorp.i102 = getelementptr inbounds nuw i8, ptr %desc.i100, i64 16
  %dtor.i103 = load ptr, ptr %dtorp.i102, align 8
  %116 = icmp eq ptr %dtor.i103, null
  br i1 %116, label %skip_dtor.i96, label %call_dtor.i104

call_dtor.i104:                                   ; preds = %read_dtor.i101
  tail call void %dtor.i103(ptr nonnull %106)
  br label %skip_dtor.i96

skip_dtor.i96:                                    ; preds = %call_dtor.i104, %read_dtor.i101, %lookup_desc.i97, %do_free.i93
  tail call void @free(ptr %hdr.i90)
  br label %bucle_arc_release.exit105

bucle_arc_release.exit105:                        ; preds = %bucle_arc_release.exit88, %skip_dtor.i96
  %117 = load ptr, ptr @__bucle.src.2.pm, align 8
  %118 = tail call ptr %117()
  tail call void %118(i64 4)
  %119 = load i64, ptr @__bucle.src.5.calls, align 8
  %120 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %119)
  %putchar.i106 = tail call i32 @putchar(i32 10)
  %121 = load ptr, ptr @__bucle.src.2.mk, align 8
  %122 = tail call ptr %121()
  store ptr %122, ptr @__bucle.src.5.other, align 8
  %123 = tail call i64 %122(i64 10)
  %124 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %123)
  %125 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !14
  %128 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %127) #17
  %129 = load i64, ptr @__bucle.src.5.calls, align 8
  %130 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %129)
  %putchar.i107 = tail call i32 @putchar(i32 10)
  %hdr.i108 = getelementptr i8, ptr %125, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 8
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 8
  %131 = icmp eq i64 %rc1.i110, 0
  br i1 %131, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit105
  %tidp.i112 = getelementptr i8, ptr %125, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %132 = add i32 %tid.i113, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %134 = icmp eq ptr %desc.i118, null
  br i1 %134, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %135 = icmp eq ptr %dtor.i121, null
  br i1 %135, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %125)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @free(ptr %hdr.i108)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit105, %skip_dtor.i114
  %136 = load i64, ptr @__bucle.src.5.calls, align 8
  %137 = add i64 %136, 1
  store i64 %137, ptr @__bucle.src.5.calls, align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.5.other, align 8
  %138 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 22)
  %139 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.174, i64 1)
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load ptr, ptr %140, align 8, !tbaa !14
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %141) #17
  %143 = load i64, ptr @__bucle.src.5.calls, align 8
  %144 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %143)
  %putchar.i124 = tail call i32 @putchar(i32 10)
  %hdr.i125 = getelementptr i8, ptr %139, i64 -16
  %rc.i126 = load i64, ptr %hdr.i125, align 8
  %rc1.i127 = add i64 %rc.i126, -1
  store i64 %rc1.i127, ptr %hdr.i125, align 8
  %145 = icmp eq i64 %rc1.i127, 0
  br i1 %145, label %do_free.i128, label %bucle_arc_release.exit140

do_free.i128:                                     ; preds = %bucle_arc_release.exit123
  %tidp.i129 = getelementptr i8, ptr %139, i64 -8
  %tid.i130 = load i32, ptr %tidp.i129, align 4
  %146 = add i32 %tid.i130, -1
  %147 = icmp ult i32 %146, 63
  br i1 %147, label %lookup_desc.i132, label %skip_dtor.i131

lookup_desc.i132:                                 ; preds = %do_free.i128
  %idx.i133 = zext nneg i32 %tid.i130 to i64
  %slot.i134 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i133
  %desc.i135 = load ptr, ptr %slot.i134, align 8
  %148 = icmp eq ptr %desc.i135, null
  br i1 %148, label %skip_dtor.i131, label %read_dtor.i136

read_dtor.i136:                                   ; preds = %lookup_desc.i132
  %dtorp.i137 = getelementptr inbounds nuw i8, ptr %desc.i135, i64 16
  %dtor.i138 = load ptr, ptr %dtorp.i137, align 8
  %149 = icmp eq ptr %dtor.i138, null
  br i1 %149, label %skip_dtor.i131, label %call_dtor.i139

call_dtor.i139:                                   ; preds = %read_dtor.i136
  tail call void %dtor.i138(ptr nonnull %139)
  br label %skip_dtor.i131

skip_dtor.i131:                                   ; preds = %call_dtor.i139, %read_dtor.i136, %lookup_desc.i132, %do_free.i128
  tail call void @free(ptr %hdr.i125)
  br label %bucle_arc_release.exit140

bucle_arc_release.exit140:                        ; preds = %bucle_arc_release.exit123, %skip_dtor.i131
  %150 = load ptr, ptr @__bucle.src.2.mk, align 8
  %151 = tail call ptr %150()
  %152 = tail call i64 %151(i64 12)
  %153 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %152)
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %154 = load i64, ptr @__bucle.src.5.calls, align 8
  %155 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %154)
  %putchar.i141 = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal range(i64 0, -1) i64 @__bucle.src.5.twice(i64 %0) #1 {
entry:
  %1 = shl i64 %0, 1
  ret i64 %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i64 @__bucle.src.5.seven() #1 {
entry:
  ret i64 7
}

; Function Attrs: uwtable
define internal void @__bucle.src.4.show(i64 %0) #0 {
entry:
  %1 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.20, i64 5)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %3) #17
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %6 = icmp eq i64 %rc1.i, 0
  br i1 %6, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %7 = add i32 %tid.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %9 = icmp eq ptr %desc.i, null
  br i1 %9, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %10 = icmp eq ptr %dtor.i, null
  br i1 %10, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal noundef nonnull ptr @__bucle.src.7.pickvar() #2 {
entry:
  %0 = load i64, ptr @__bucle.src.5.calls, align 8
  %1 = add i64 %0, 1
  store i64 %1, ptr @__bucle.src.5.calls, align 8
  ret ptr @__bucle.src.5.twice
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal noundef nonnull ptr @__bucle.src.9.picknoarg() #2 {
entry:
  %0 = load i64, ptr @__bucle.src.5.calls, align 8
  %1 = add i64 %0, 1
  store i64 %1, ptr @__bucle.src.5.calls, align 8
  ret ptr @__bucle.src.5.seven
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal noundef nonnull ptr @__bucle.src.7.getproc() #2 {
entry:
  %0 = load i64, ptr @__bucle.src.5.calls, align 8
  %1 = add i64 %0, 1
  store i64 %1, ptr @__bucle.src.5.calls, align 8
  ret ptr @__bucle.src.4.show
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #3 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #3 {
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #17
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #17
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #18
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #17
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %26, align 1, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !20
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !21
  ret ptr %payload.i.i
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #17
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #17
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #17
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #17
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #17
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #17
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #17
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #16

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable }
attributes #3 = { nofree nounwind uwtable }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind }
attributes #17 = { nounwind }
attributes #18 = { allocsize(0) }
attributes #19 = { cold noreturn nounwind }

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
!19 = !{!15, !16, i64 8}
!20 = !{!7, !7, i64 0}
!21 = !{!15, !16, i64 0}
