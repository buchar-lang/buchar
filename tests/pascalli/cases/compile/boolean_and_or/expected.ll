; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global i1 false
@__bucle.src.1.b = local_unnamed_addr global i1 false
@__bucle.src.1.c = local_unnamed_addr global i1 false
@__bucle.src.1.n = local_unnamed_addr global i64 0
@.str.lit.16 = private unnamed_addr constant [12 x i8] c"and1: false\00", align 1
@.str.lit.24 = private unnamed_addr constant [11 x i8] c"and2: true\00", align 1
@.str.lit.27 = private unnamed_addr constant [12 x i8] c"and2: false\00", align 1
@.str.lit.35 = private unnamed_addr constant [10 x i8] c"or1: true\00", align 1
@.str.lit.38 = private unnamed_addr constant [11 x i8] c"or1: false\00", align 1
@.str.lit.46 = private unnamed_addr constant [10 x i8] c"or2: true\00", align 1
@.str.lit.49 = private unnamed_addr constant [11 x i8] c"or2: false\00", align 1
@.str.lit.61 = private unnamed_addr constant [16 x i8] c"chain-and: true\00", align 1
@.str.lit.64 = private unnamed_addr constant [17 x i8] c"chain-and: false\00", align 1
@.str.lit.76 = private unnamed_addr constant [15 x i8] c"chain-or: true\00", align 1
@.str.lit.79 = private unnamed_addr constant [16 x i8] c"chain-or: false\00", align 1
@.str.lit.95 = private unnamed_addr constant [12 x i8] c"mixed: true\00", align 1
@.str.lit.98 = private unnamed_addr constant [13 x i8] c"mixed: false\00", align 1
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
  br i1 %1, label %2, label %if.else4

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
  br label %if.else4

if.merge3:                                        ; preds = %skip_dtor.i22, %if.else4
  %6 = load i1, ptr @__bucle.src.1.a, align 1
  %7 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select = select i1 %6, i1 %7, i1 false
  br i1 %spec.select, label %if.then7, label %if.else9

if.else4:                                         ; preds = %bucle_arc_register_type.exit.i, %entry
  store i1 true, ptr @__bucle.src.1.a, align 1
  store i1 false, ptr @__bucle.src.1.b, align 1
  store i1 true, ptr @__bucle.src.1.c, align 1
  %8 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.16, i64 11)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !14
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %10) #15
  %putchar.i15 = tail call i32 @putchar(i32 10)
  %hdr.i16 = getelementptr i8, ptr %8, i64 -16
  %rc.i17 = load i64, ptr %hdr.i16, align 8
  %rc1.i18 = add i64 %rc.i17, -1
  store i64 %rc1.i18, ptr %hdr.i16, align 8
  %12 = icmp eq i64 %rc1.i18, 0
  br i1 %12, label %do_free.i19, label %if.merge3

do_free.i19:                                      ; preds = %if.else4
  %tidp.i20 = getelementptr i8, ptr %8, i64 -8
  %tid.i21 = load i32, ptr %tidp.i20, align 4
  %13 = add i32 %tid.i21, -1
  %14 = icmp ult i32 %13, 63
  br i1 %14, label %lookup_desc.i23, label %skip_dtor.i22

lookup_desc.i23:                                  ; preds = %do_free.i19
  %idx.i24 = zext nneg i32 %tid.i21 to i64
  %slot.i25 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i24
  %desc.i26 = load ptr, ptr %slot.i25, align 8
  %15 = icmp eq ptr %desc.i26, null
  br i1 %15, label %skip_dtor.i22, label %read_dtor.i27

read_dtor.i27:                                    ; preds = %lookup_desc.i23
  %dtorp.i28 = getelementptr inbounds nuw i8, ptr %desc.i26, i64 16
  %dtor.i29 = load ptr, ptr %dtorp.i28, align 8
  %16 = icmp eq ptr %dtor.i29, null
  br i1 %16, label %skip_dtor.i22, label %call_dtor.i30

call_dtor.i30:                                    ; preds = %read_dtor.i27
  tail call void %dtor.i29(ptr nonnull %8)
  br label %skip_dtor.i22

skip_dtor.i22:                                    ; preds = %call_dtor.i30, %read_dtor.i27, %lookup_desc.i23, %do_free.i19
  tail call void @free(ptr %hdr.i16)
  br label %if.merge3

if.then7:                                         ; preds = %if.merge3
  %17 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.24, i64 10)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %19) #15
  %putchar.i32 = tail call i32 @putchar(i32 10)
  %hdr.i33 = getelementptr i8, ptr %17, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 8
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 8
  %21 = icmp eq i64 %rc1.i35, 0
  br i1 %21, label %do_free.i36, label %if.merge8

do_free.i36:                                      ; preds = %if.then7
  %tidp.i37 = getelementptr i8, ptr %17, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %22 = add i32 %tid.i38, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i40, label %if.merge8.sink.split

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %24 = icmp eq ptr %desc.i43, null
  br i1 %24, label %if.merge8.sink.split, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %25 = icmp eq ptr %dtor.i46, null
  br i1 %25, label %if.merge8.sink.split, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %17)
  br label %if.merge8.sink.split

if.merge8.sink.split:                             ; preds = %do_free.i36, %lookup_desc.i40, %read_dtor.i44, %call_dtor.i47, %do_free.i53, %lookup_desc.i57, %read_dtor.i61, %call_dtor.i64
  %hdr.i50.sink = phi ptr [ %hdr.i50, %do_free.i53 ], [ %hdr.i50, %call_dtor.i64 ], [ %hdr.i50, %read_dtor.i61 ], [ %hdr.i50, %lookup_desc.i57 ], [ %hdr.i33, %call_dtor.i47 ], [ %hdr.i33, %read_dtor.i44 ], [ %hdr.i33, %lookup_desc.i40 ], [ %hdr.i33, %do_free.i36 ]
  tail call void @free(ptr %hdr.i50.sink)
  br label %if.merge8

if.merge8:                                        ; preds = %if.merge8.sink.split, %if.else9, %if.then7
  %26 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %26, label %if.then12, label %if.else14

if.else9:                                         ; preds = %if.merge3
  %27 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.27, i64 11)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !14
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %29) #15
  %putchar.i49 = tail call i32 @putchar(i32 10)
  %hdr.i50 = getelementptr i8, ptr %27, i64 -16
  %rc.i51 = load i64, ptr %hdr.i50, align 8
  %rc1.i52 = add i64 %rc.i51, -1
  store i64 %rc1.i52, ptr %hdr.i50, align 8
  %31 = icmp eq i64 %rc1.i52, 0
  br i1 %31, label %do_free.i53, label %if.merge8

do_free.i53:                                      ; preds = %if.else9
  %tidp.i54 = getelementptr i8, ptr %27, i64 -8
  %tid.i55 = load i32, ptr %tidp.i54, align 4
  %32 = add i32 %tid.i55, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i57, label %if.merge8.sink.split

lookup_desc.i57:                                  ; preds = %do_free.i53
  %idx.i58 = zext nneg i32 %tid.i55 to i64
  %slot.i59 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i58
  %desc.i60 = load ptr, ptr %slot.i59, align 8
  %34 = icmp eq ptr %desc.i60, null
  br i1 %34, label %if.merge8.sink.split, label %read_dtor.i61

read_dtor.i61:                                    ; preds = %lookup_desc.i57
  %dtorp.i62 = getelementptr inbounds nuw i8, ptr %desc.i60, i64 16
  %dtor.i63 = load ptr, ptr %dtorp.i62, align 8
  %35 = icmp eq ptr %dtor.i63, null
  br i1 %35, label %if.merge8.sink.split, label %call_dtor.i64

call_dtor.i64:                                    ; preds = %read_dtor.i61
  tail call void %dtor.i63(ptr nonnull %27)
  br label %if.merge8.sink.split

if.then12:                                        ; preds = %if.merge8
  %36 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.35, i64 9)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !14
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %38) #15
  %putchar.i66 = tail call i32 @putchar(i32 10)
  %hdr.i67 = getelementptr i8, ptr %36, i64 -16
  %rc.i68 = load i64, ptr %hdr.i67, align 8
  %rc1.i69 = add i64 %rc.i68, -1
  store i64 %rc1.i69, ptr %hdr.i67, align 8
  %40 = icmp eq i64 %rc1.i69, 0
  br i1 %40, label %do_free.i70, label %if.merge13

do_free.i70:                                      ; preds = %if.then12
  %tidp.i71 = getelementptr i8, ptr %36, i64 -8
  %tid.i72 = load i32, ptr %tidp.i71, align 4
  %41 = add i32 %tid.i72, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i74, label %if.merge13.sink.split

lookup_desc.i74:                                  ; preds = %do_free.i70
  %idx.i75 = zext nneg i32 %tid.i72 to i64
  %slot.i76 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i75
  %desc.i77 = load ptr, ptr %slot.i76, align 8
  %43 = icmp eq ptr %desc.i77, null
  br i1 %43, label %if.merge13.sink.split, label %read_dtor.i78

read_dtor.i78:                                    ; preds = %lookup_desc.i74
  %dtorp.i79 = getelementptr inbounds nuw i8, ptr %desc.i77, i64 16
  %dtor.i80 = load ptr, ptr %dtorp.i79, align 8
  %44 = icmp eq ptr %dtor.i80, null
  br i1 %44, label %if.merge13.sink.split, label %call_dtor.i81

call_dtor.i81:                                    ; preds = %read_dtor.i78
  tail call void %dtor.i80(ptr nonnull %36)
  br label %if.merge13.sink.split

if.merge13.sink.split:                            ; preds = %do_free.i70, %lookup_desc.i74, %read_dtor.i78, %call_dtor.i81, %do_free.i87, %lookup_desc.i91, %read_dtor.i95, %call_dtor.i98
  %hdr.i84.sink = phi ptr [ %hdr.i84, %do_free.i87 ], [ %hdr.i84, %call_dtor.i98 ], [ %hdr.i84, %read_dtor.i95 ], [ %hdr.i84, %lookup_desc.i91 ], [ %hdr.i67, %call_dtor.i81 ], [ %hdr.i67, %read_dtor.i78 ], [ %hdr.i67, %lookup_desc.i74 ], [ %hdr.i67, %do_free.i70 ]
  tail call void @free(ptr %hdr.i84.sink)
  br label %if.merge13

if.merge13:                                       ; preds = %if.merge13.sink.split, %if.else14, %if.then12
  %45 = load i1, ptr @__bucle.src.1.b, align 1
  %46 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select12 = select i1 %45, i1 true, i1 %46
  br i1 %spec.select12, label %if.then17, label %if.else19

if.else14:                                        ; preds = %if.merge8
  %47 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.38, i64 10)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !14
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %49) #15
  %putchar.i83 = tail call i32 @putchar(i32 10)
  %hdr.i84 = getelementptr i8, ptr %47, i64 -16
  %rc.i85 = load i64, ptr %hdr.i84, align 8
  %rc1.i86 = add i64 %rc.i85, -1
  store i64 %rc1.i86, ptr %hdr.i84, align 8
  %51 = icmp eq i64 %rc1.i86, 0
  br i1 %51, label %do_free.i87, label %if.merge13

do_free.i87:                                      ; preds = %if.else14
  %tidp.i88 = getelementptr i8, ptr %47, i64 -8
  %tid.i89 = load i32, ptr %tidp.i88, align 4
  %52 = add i32 %tid.i89, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i91, label %if.merge13.sink.split

lookup_desc.i91:                                  ; preds = %do_free.i87
  %idx.i92 = zext nneg i32 %tid.i89 to i64
  %slot.i93 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i92
  %desc.i94 = load ptr, ptr %slot.i93, align 8
  %54 = icmp eq ptr %desc.i94, null
  br i1 %54, label %if.merge13.sink.split, label %read_dtor.i95

read_dtor.i95:                                    ; preds = %lookup_desc.i91
  %dtorp.i96 = getelementptr inbounds nuw i8, ptr %desc.i94, i64 16
  %dtor.i97 = load ptr, ptr %dtorp.i96, align 8
  %55 = icmp eq ptr %dtor.i97, null
  br i1 %55, label %if.merge13.sink.split, label %call_dtor.i98

call_dtor.i98:                                    ; preds = %read_dtor.i95
  tail call void %dtor.i97(ptr nonnull %47)
  br label %if.merge13.sink.split

if.then17:                                        ; preds = %if.merge13
  %56 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.46, i64 9)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !14
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %58) #15
  %putchar.i100 = tail call i32 @putchar(i32 10)
  %hdr.i101 = getelementptr i8, ptr %56, i64 -16
  %rc.i102 = load i64, ptr %hdr.i101, align 8
  %rc1.i103 = add i64 %rc.i102, -1
  store i64 %rc1.i103, ptr %hdr.i101, align 8
  %60 = icmp eq i64 %rc1.i103, 0
  br i1 %60, label %do_free.i104, label %if.merge18

do_free.i104:                                     ; preds = %if.then17
  %tidp.i105 = getelementptr i8, ptr %56, i64 -8
  %tid.i106 = load i32, ptr %tidp.i105, align 4
  %61 = add i32 %tid.i106, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i108, label %if.merge18.sink.split

lookup_desc.i108:                                 ; preds = %do_free.i104
  %idx.i109 = zext nneg i32 %tid.i106 to i64
  %slot.i110 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i109
  %desc.i111 = load ptr, ptr %slot.i110, align 8
  %63 = icmp eq ptr %desc.i111, null
  br i1 %63, label %if.merge18.sink.split, label %read_dtor.i112

read_dtor.i112:                                   ; preds = %lookup_desc.i108
  %dtorp.i113 = getelementptr inbounds nuw i8, ptr %desc.i111, i64 16
  %dtor.i114 = load ptr, ptr %dtorp.i113, align 8
  %64 = icmp eq ptr %dtor.i114, null
  br i1 %64, label %if.merge18.sink.split, label %call_dtor.i115

call_dtor.i115:                                   ; preds = %read_dtor.i112
  tail call void %dtor.i114(ptr nonnull %56)
  br label %if.merge18.sink.split

if.merge18.sink.split:                            ; preds = %do_free.i104, %lookup_desc.i108, %read_dtor.i112, %call_dtor.i115, %do_free.i121, %lookup_desc.i125, %read_dtor.i129, %call_dtor.i132
  %hdr.i118.sink = phi ptr [ %hdr.i118, %do_free.i121 ], [ %hdr.i118, %call_dtor.i132 ], [ %hdr.i118, %read_dtor.i129 ], [ %hdr.i118, %lookup_desc.i125 ], [ %hdr.i101, %call_dtor.i115 ], [ %hdr.i101, %read_dtor.i112 ], [ %hdr.i101, %lookup_desc.i108 ], [ %hdr.i101, %do_free.i104 ]
  tail call void @free(ptr %hdr.i118.sink)
  br label %if.merge18

if.merge18:                                       ; preds = %if.merge18.sink.split, %if.else19, %if.then17
  %65 = load i1, ptr @__bucle.src.1.a, align 1
  %66 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select13 = select i1 %65, i1 %66, i1 false
  br i1 %spec.select13, label %and.rhs22, label %if.else26

if.else19:                                        ; preds = %if.merge13
  %67 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.49, i64 10)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !14
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %69) #15
  %putchar.i117 = tail call i32 @putchar(i32 10)
  %hdr.i118 = getelementptr i8, ptr %67, i64 -16
  %rc.i119 = load i64, ptr %hdr.i118, align 8
  %rc1.i120 = add i64 %rc.i119, -1
  store i64 %rc1.i120, ptr %hdr.i118, align 8
  %71 = icmp eq i64 %rc1.i120, 0
  br i1 %71, label %do_free.i121, label %if.merge18

do_free.i121:                                     ; preds = %if.else19
  %tidp.i122 = getelementptr i8, ptr %67, i64 -8
  %tid.i123 = load i32, ptr %tidp.i122, align 4
  %72 = add i32 %tid.i123, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i125, label %if.merge18.sink.split

lookup_desc.i125:                                 ; preds = %do_free.i121
  %idx.i126 = zext nneg i32 %tid.i123 to i64
  %slot.i127 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i126
  %desc.i128 = load ptr, ptr %slot.i127, align 8
  %74 = icmp eq ptr %desc.i128, null
  br i1 %74, label %if.merge18.sink.split, label %read_dtor.i129

read_dtor.i129:                                   ; preds = %lookup_desc.i125
  %dtorp.i130 = getelementptr inbounds nuw i8, ptr %desc.i128, i64 16
  %dtor.i131 = load ptr, ptr %dtorp.i130, align 8
  %75 = icmp eq ptr %dtor.i131, null
  br i1 %75, label %if.merge18.sink.split, label %call_dtor.i132

call_dtor.i132:                                   ; preds = %read_dtor.i129
  tail call void %dtor.i131(ptr nonnull %67)
  br label %if.merge18.sink.split

and.rhs22:                                        ; preds = %if.merge18
  %76 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %76, label %if.then24, label %if.else26

if.then24:                                        ; preds = %and.rhs22
  %77 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.61, i64 15)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %79 = load ptr, ptr %78, align 8, !tbaa !14
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %79) #15
  %putchar.i134 = tail call i32 @putchar(i32 10)
  %hdr.i135 = getelementptr i8, ptr %77, i64 -16
  %rc.i136 = load i64, ptr %hdr.i135, align 8
  %rc1.i137 = add i64 %rc.i136, -1
  store i64 %rc1.i137, ptr %hdr.i135, align 8
  %81 = icmp eq i64 %rc1.i137, 0
  br i1 %81, label %do_free.i138, label %if.merge25

do_free.i138:                                     ; preds = %if.then24
  %tidp.i139 = getelementptr i8, ptr %77, i64 -8
  %tid.i140 = load i32, ptr %tidp.i139, align 4
  %82 = add i32 %tid.i140, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i142, label %if.merge25.sink.split

lookup_desc.i142:                                 ; preds = %do_free.i138
  %idx.i143 = zext nneg i32 %tid.i140 to i64
  %slot.i144 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i143
  %desc.i145 = load ptr, ptr %slot.i144, align 8
  %84 = icmp eq ptr %desc.i145, null
  br i1 %84, label %if.merge25.sink.split, label %read_dtor.i146

read_dtor.i146:                                   ; preds = %lookup_desc.i142
  %dtorp.i147 = getelementptr inbounds nuw i8, ptr %desc.i145, i64 16
  %dtor.i148 = load ptr, ptr %dtorp.i147, align 8
  %85 = icmp eq ptr %dtor.i148, null
  br i1 %85, label %if.merge25.sink.split, label %call_dtor.i149

call_dtor.i149:                                   ; preds = %read_dtor.i146
  tail call void %dtor.i148(ptr nonnull %77)
  br label %if.merge25.sink.split

if.merge25.sink.split:                            ; preds = %do_free.i138, %lookup_desc.i142, %read_dtor.i146, %call_dtor.i149, %do_free.i155, %lookup_desc.i159, %read_dtor.i163, %call_dtor.i166
  %hdr.i152.sink = phi ptr [ %hdr.i152, %do_free.i155 ], [ %hdr.i152, %call_dtor.i166 ], [ %hdr.i152, %read_dtor.i163 ], [ %hdr.i152, %lookup_desc.i159 ], [ %hdr.i135, %call_dtor.i149 ], [ %hdr.i135, %read_dtor.i146 ], [ %hdr.i135, %lookup_desc.i142 ], [ %hdr.i135, %do_free.i138 ]
  tail call void @free(ptr %hdr.i152.sink)
  br label %if.merge25

if.merge25:                                       ; preds = %if.merge25.sink.split, %if.else26, %if.then24
  %86 = load i1, ptr @__bucle.src.1.b, align 1
  %87 = load i1, ptr @__bucle.src.1.a, align 1
  %storemerge8 = select i1 %86, i1 true, i1 %87
  br i1 %storemerge8, label %if.then31, label %if.else33

if.else26:                                        ; preds = %if.merge18, %and.rhs22
  %88 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.64, i64 16)
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %90 = load ptr, ptr %89, align 8, !tbaa !14
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %90) #15
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %hdr.i152 = getelementptr i8, ptr %88, i64 -16
  %rc.i153 = load i64, ptr %hdr.i152, align 8
  %rc1.i154 = add i64 %rc.i153, -1
  store i64 %rc1.i154, ptr %hdr.i152, align 8
  %92 = icmp eq i64 %rc1.i154, 0
  br i1 %92, label %do_free.i155, label %if.merge25

do_free.i155:                                     ; preds = %if.else26
  %tidp.i156 = getelementptr i8, ptr %88, i64 -8
  %tid.i157 = load i32, ptr %tidp.i156, align 4
  %93 = add i32 %tid.i157, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i159, label %if.merge25.sink.split

lookup_desc.i159:                                 ; preds = %do_free.i155
  %idx.i160 = zext nneg i32 %tid.i157 to i64
  %slot.i161 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i160
  %desc.i162 = load ptr, ptr %slot.i161, align 8
  %95 = icmp eq ptr %desc.i162, null
  br i1 %95, label %if.merge25.sink.split, label %read_dtor.i163

read_dtor.i163:                                   ; preds = %lookup_desc.i159
  %dtorp.i164 = getelementptr inbounds nuw i8, ptr %desc.i162, i64 16
  %dtor.i165 = load ptr, ptr %dtorp.i164, align 8
  %96 = icmp eq ptr %dtor.i165, null
  br i1 %96, label %if.merge25.sink.split, label %call_dtor.i166

call_dtor.i166:                                   ; preds = %read_dtor.i163
  tail call void %dtor.i165(ptr nonnull %88)
  br label %if.merge25.sink.split

if.then31:                                        ; preds = %if.merge25
  %97 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.76, i64 14)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !14
  %100 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %99) #15
  %putchar.i168 = tail call i32 @putchar(i32 10)
  %hdr.i169 = getelementptr i8, ptr %97, i64 -16
  %rc.i170 = load i64, ptr %hdr.i169, align 8
  %rc1.i171 = add i64 %rc.i170, -1
  store i64 %rc1.i171, ptr %hdr.i169, align 8
  %101 = icmp eq i64 %rc1.i171, 0
  br i1 %101, label %do_free.i172, label %if.merge32

do_free.i172:                                     ; preds = %if.then31
  %tidp.i173 = getelementptr i8, ptr %97, i64 -8
  %tid.i174 = load i32, ptr %tidp.i173, align 4
  %102 = add i32 %tid.i174, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i176, label %if.merge32.sink.split

lookup_desc.i176:                                 ; preds = %do_free.i172
  %idx.i177 = zext nneg i32 %tid.i174 to i64
  %slot.i178 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i177
  %desc.i179 = load ptr, ptr %slot.i178, align 8
  %104 = icmp eq ptr %desc.i179, null
  br i1 %104, label %if.merge32.sink.split, label %read_dtor.i180

read_dtor.i180:                                   ; preds = %lookup_desc.i176
  %dtorp.i181 = getelementptr inbounds nuw i8, ptr %desc.i179, i64 16
  %dtor.i182 = load ptr, ptr %dtorp.i181, align 8
  %105 = icmp eq ptr %dtor.i182, null
  br i1 %105, label %if.merge32.sink.split, label %call_dtor.i183

call_dtor.i183:                                   ; preds = %read_dtor.i180
  tail call void %dtor.i182(ptr nonnull %97)
  br label %if.merge32.sink.split

if.merge32.sink.split:                            ; preds = %do_free.i172, %lookup_desc.i176, %read_dtor.i180, %call_dtor.i183, %do_free.i189, %lookup_desc.i193, %read_dtor.i197, %call_dtor.i200
  %hdr.i186.sink = phi ptr [ %hdr.i186, %do_free.i189 ], [ %hdr.i186, %call_dtor.i200 ], [ %hdr.i186, %read_dtor.i197 ], [ %hdr.i186, %lookup_desc.i193 ], [ %hdr.i169, %call_dtor.i183 ], [ %hdr.i169, %read_dtor.i180 ], [ %hdr.i169, %lookup_desc.i176 ], [ %hdr.i169, %do_free.i172 ]
  tail call void @free(ptr %hdr.i186.sink)
  br label %if.merge32

if.merge32:                                       ; preds = %if.merge32.sink.split, %if.else33, %if.then31
  %106 = load i1, ptr @__bucle.src.1.b, align 1
  %107 = load i1, ptr @__bucle.src.1.a, align 1
  %spec.select14 = select i1 %106, i1 true, i1 %107
  %108 = load i1, ptr @__bucle.src.1.c, align 1
  %storemerge10 = and i1 %106, %108
  %109 = select i1 %spec.select14, i1 %storemerge10, i1 false
  br i1 %109, label %if.then40, label %if.else42

if.else33:                                        ; preds = %if.merge25
  %110 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.79, i64 15)
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %112 = load ptr, ptr %111, align 8, !tbaa !14
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %112) #15
  %putchar.i185 = tail call i32 @putchar(i32 10)
  %hdr.i186 = getelementptr i8, ptr %110, i64 -16
  %rc.i187 = load i64, ptr %hdr.i186, align 8
  %rc1.i188 = add i64 %rc.i187, -1
  store i64 %rc1.i188, ptr %hdr.i186, align 8
  %114 = icmp eq i64 %rc1.i188, 0
  br i1 %114, label %do_free.i189, label %if.merge32

do_free.i189:                                     ; preds = %if.else33
  %tidp.i190 = getelementptr i8, ptr %110, i64 -8
  %tid.i191 = load i32, ptr %tidp.i190, align 4
  %115 = add i32 %tid.i191, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i193, label %if.merge32.sink.split

lookup_desc.i193:                                 ; preds = %do_free.i189
  %idx.i194 = zext nneg i32 %tid.i191 to i64
  %slot.i195 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i194
  %desc.i196 = load ptr, ptr %slot.i195, align 8
  %117 = icmp eq ptr %desc.i196, null
  br i1 %117, label %if.merge32.sink.split, label %read_dtor.i197

read_dtor.i197:                                   ; preds = %lookup_desc.i193
  %dtorp.i198 = getelementptr inbounds nuw i8, ptr %desc.i196, i64 16
  %dtor.i199 = load ptr, ptr %dtorp.i198, align 8
  %118 = icmp eq ptr %dtor.i199, null
  br i1 %118, label %if.merge32.sink.split, label %call_dtor.i200

call_dtor.i200:                                   ; preds = %read_dtor.i197
  tail call void %dtor.i199(ptr nonnull %110)
  br label %if.merge32.sink.split

if.then40:                                        ; preds = %if.merge32
  %119 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.95, i64 11)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 16
  %121 = load ptr, ptr %120, align 8, !tbaa !14
  %122 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %121) #15
  %putchar.i202 = tail call i32 @putchar(i32 10)
  %hdr.i203 = getelementptr i8, ptr %119, i64 -16
  %rc.i204 = load i64, ptr %hdr.i203, align 8
  %rc1.i205 = add i64 %rc.i204, -1
  store i64 %rc1.i205, ptr %hdr.i203, align 8
  %123 = icmp eq i64 %rc1.i205, 0
  br i1 %123, label %do_free.i206, label %if.merge41

do_free.i206:                                     ; preds = %if.then40
  %tidp.i207 = getelementptr i8, ptr %119, i64 -8
  %tid.i208 = load i32, ptr %tidp.i207, align 4
  %124 = add i32 %tid.i208, -1
  %125 = icmp ult i32 %124, 63
  br i1 %125, label %lookup_desc.i210, label %if.merge41.sink.split

lookup_desc.i210:                                 ; preds = %do_free.i206
  %idx.i211 = zext nneg i32 %tid.i208 to i64
  %slot.i212 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i211
  %desc.i213 = load ptr, ptr %slot.i212, align 8
  %126 = icmp eq ptr %desc.i213, null
  br i1 %126, label %if.merge41.sink.split, label %read_dtor.i214

read_dtor.i214:                                   ; preds = %lookup_desc.i210
  %dtorp.i215 = getelementptr inbounds nuw i8, ptr %desc.i213, i64 16
  %dtor.i216 = load ptr, ptr %dtorp.i215, align 8
  %127 = icmp eq ptr %dtor.i216, null
  br i1 %127, label %if.merge41.sink.split, label %call_dtor.i217

call_dtor.i217:                                   ; preds = %read_dtor.i214
  tail call void %dtor.i216(ptr nonnull %119)
  br label %if.merge41.sink.split

if.merge41.sink.split:                            ; preds = %do_free.i206, %lookup_desc.i210, %read_dtor.i214, %call_dtor.i217, %do_free.i225, %lookup_desc.i229, %read_dtor.i233, %call_dtor.i236
  %hdr.i222.sink = phi ptr [ %hdr.i222, %do_free.i225 ], [ %hdr.i222, %call_dtor.i236 ], [ %hdr.i222, %read_dtor.i233 ], [ %hdr.i222, %lookup_desc.i229 ], [ %hdr.i203, %call_dtor.i217 ], [ %hdr.i203, %read_dtor.i214 ], [ %hdr.i203, %lookup_desc.i210 ], [ %hdr.i203, %do_free.i206 ]
  tail call void @free(ptr %hdr.i222.sink)
  br label %if.merge41

if.merge41:                                       ; preds = %if.merge41.sink.split, %if.else42, %if.then40
  store i64 2, ptr @__bucle.src.1.n, align 8
  %128 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i219 = tail call i32 @putchar(i32 10)
  store i64 7, ptr @__bucle.src.1.n, align 8
  %129 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i220 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %if.merge32
  %130 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 12)
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !14
  %133 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %132) #15
  %putchar.i221 = tail call i32 @putchar(i32 10)
  %hdr.i222 = getelementptr i8, ptr %130, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 8
  %rc1.i224 = add i64 %rc.i223, -1
  store i64 %rc1.i224, ptr %hdr.i222, align 8
  %134 = icmp eq i64 %rc1.i224, 0
  br i1 %134, label %do_free.i225, label %if.merge41

do_free.i225:                                     ; preds = %if.else42
  %tidp.i226 = getelementptr i8, ptr %130, i64 -8
  %tid.i227 = load i32, ptr %tidp.i226, align 4
  %135 = add i32 %tid.i227, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i229, label %if.merge41.sink.split

lookup_desc.i229:                                 ; preds = %do_free.i225
  %idx.i230 = zext nneg i32 %tid.i227 to i64
  %slot.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i230
  %desc.i232 = load ptr, ptr %slot.i231, align 8
  %137 = icmp eq ptr %desc.i232, null
  br i1 %137, label %if.merge41.sink.split, label %read_dtor.i233

read_dtor.i233:                                   ; preds = %lookup_desc.i229
  %dtorp.i234 = getelementptr inbounds nuw i8, ptr %desc.i232, i64 16
  %dtor.i235 = load ptr, ptr %dtorp.i234, align 8
  %138 = icmp eq ptr %dtor.i235, null
  br i1 %138, label %if.merge41.sink.split, label %call_dtor.i236

call_dtor.i236:                                   ; preds = %read_dtor.i233
  tail call void %dtor.i235(ptr nonnull %130)
  br label %if.merge41.sink.split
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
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
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #15
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #15
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #16
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #15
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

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
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #15
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #15
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #15
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #17
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #15
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #15
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #15
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #15
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #17
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #14

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nounwind }
attributes #16 = { allocsize(0) }
attributes #17 = { cold noreturn nounwind }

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
