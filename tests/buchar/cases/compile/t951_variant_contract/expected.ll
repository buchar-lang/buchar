; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.13.default_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.5.value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.9.int_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.float_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.13.complex_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.string_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.4.copy = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.transitions = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.8.returned = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.record_value = global { { i64, [2 x i64] } } zeroinitializer
@__bucle.src.11.tuple_value = local_unnamed_addr global { { i64, [2 x i64] }, i64 } zeroinitializer
@__bucle.src.13.tuple_payload = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.tuple_number = local_unnamed_addr global i64 0
@__bucle.src.6.values = global [4 x { i64, [2 x i64] }] zeroinitializer
@__bucle.src.5.items = local_unnamed_addr global ptr null
@__bucle.src.6.target = local_unnamed_addr global { i64, [2 x i64] } zeroinitializer
@.str.lit.219 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.273 = private unnamed_addr constant [6 x i8] c"again\00", align 1
@.str.lit.289 = private unnamed_addr constant [5 x i8] c"last\00", align 1
@.str.lit.341 = private unnamed_addr constant [6 x i8] c"seven\00", align 1
@.str.lit.376 = private unnamed_addr constant [7 x i8] c"twelve\00", align 1
@.str.lit.397 = private unnamed_addr constant [8 x i8] c"fifteen\00", align 1
@.str.lit.452 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.482 = private unnamed_addr constant [6 x i8] c"tuple\00", align 1
@.str.lit.577 = private unnamed_addr constant [6 x i8] c"array\00", align 1
@.str.lit.656 = private unnamed_addr constant [5 x i8] c"tail\00", align 1
@.str.lit.437 = private unnamed_addr constant [9 x i8] c"fallback\00", align 1
@.str.lit.433 = private unnamed_addr constant [11 x i8] c"unexpected\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.74, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.68 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.69 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.71 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.72 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.73 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.74 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.75 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.71, ptr @.str.4.72, ptr @.str.5.73, ptr @.str.6.74], align 8
@.str.3.94 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.98, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.98 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.99 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.9.100 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.129 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.131 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.132 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.134 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.135 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str.140 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.141 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.142 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
buchar_variant_typename.exit:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.float_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.complex_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.string_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.8.returned, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.record_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) @__bucle.src.11.tuple_value, i8 0, i64 32, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.tuple_payload, i8 0, i64 24, i1 false)
  store ptr null, ptr @__bucle.src.5.items, align 8
  %0 = alloca { i64, [2 x i64] }, align 8
  %1 = alloca { i64, [2 x i64] }, align 8
  %2 = alloca { i64, [2 x i64] }, align 8
  %3 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i8 0, i64 24, i1 false)
  %4 = alloca { i64, [2 x i64] }, align 8
  %5 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.default_value, i8 0, i64 24, i1 false)
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.71, i64 noundef 3) #27
  %7 = load i64, ptr @__bucle.src.13.default_value, align 16
  %8 = icmp eq i64 %7, 0
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.default_value)
  %putchar.i = tail call i32 @putchar(i32 32)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !22
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %10) #27
  %putchar.i42 = tail call i32 @putchar(i32 32)
  %12 = select i1 %8, ptr @.str.3, ptr @.str.4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %12) #27
  %putchar.i43 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %buchar_variant_typename.exit44

do_free.i:                                        ; preds = %buchar_variant_typename.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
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
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %buchar_variant_typename.exit44

buchar_variant_typename.exit44:                   ; preds = %buchar_variant_typename.exit, %skip_dtor.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %19 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.71, i64 noundef 3) #27
  %20 = load i64, ptr @__bucle.src.5.value, align 16
  %21 = icmp eq i64 %20, 0
  %22 = icmp eq i64 %20, 1
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i45 = tail call i32 @putchar(i32 32)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !22
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %24) #27
  %putchar.i46 = tail call i32 @putchar(i32 32)
  %26 = select i1 %21, ptr @.str.3, ptr @.str.4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %26) #27
  %putchar.i47 = tail call i32 @putchar(i32 32)
  %28 = select i1 %22, ptr @.str.3, ptr @.str.4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %28) #27
  %putchar.i48 = tail call i32 @putchar(i32 10)
  %hdr.i49 = getelementptr i8, ptr %19, i64 -16
  %rc.i50 = load i64, ptr %hdr.i49, align 8
  %rc1.i51 = add i64 %rc.i50, -1
  store i64 %rc1.i51, ptr %hdr.i49, align 8
  %30 = icmp eq i64 %rc1.i51, 0
  br i1 %30, label %do_free.i52, label %bucle_arc_release.exit64

do_free.i52:                                      ; preds = %buchar_variant_typename.exit44
  %tidp.i53 = getelementptr i8, ptr %19, i64 -8
  %tid.i54 = load i32, ptr %tidp.i53, align 4
  %31 = add i32 %tid.i54, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i56, label %skip_dtor.i55

lookup_desc.i56:                                  ; preds = %do_free.i52
  %idx.i57 = zext nneg i32 %tid.i54 to i64
  %slot.i58 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i57
  %desc.i59 = load ptr, ptr %slot.i58, align 8
  %33 = icmp eq ptr %desc.i59, null
  br i1 %33, label %skip_dtor.i55, label %read_dtor.i60

read_dtor.i60:                                    ; preds = %lookup_desc.i56
  %dtorp.i61 = getelementptr inbounds nuw i8, ptr %desc.i59, i64 16
  %dtor.i62 = load ptr, ptr %dtorp.i61, align 8
  %34 = icmp eq ptr %dtor.i62, null
  br i1 %34, label %skip_dtor.i55, label %call_dtor.i63

call_dtor.i63:                                    ; preds = %read_dtor.i60
  tail call void %dtor.i62(ptr nonnull %19)
  br label %skip_dtor.i55

skip_dtor.i55:                                    ; preds = %call_dtor.i63, %read_dtor.i60, %lookup_desc.i56, %do_free.i52
  tail call void @free(ptr %hdr.i49)
  br label %bucle_arc_release.exit64

bucle_arc_release.exit64:                         ; preds = %buchar_variant_typename.exit44, %skip_dtor.i55
  %35 = load i64, ptr @__bucle.src.5.value, align 16
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %variant_as_ok_11, label %if.merge10

if.merge10:                                       ; preds = %variant_as_ok_11, %bucle_arc_release.exit64
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %37 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !27
  %38 = icmp eq i64 %37, 3
  br i1 %38, label %39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

39:                                               ; preds = %if.merge10
  %40 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !29
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit, label %do_retain.i.i.i

do_retain.i.i.i:                                  ; preds = %39
  %42 = inttoptr i64 %40 to ptr
  %hdr.i.i.i = getelementptr i8, ptr %42, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %43 = add i64 %rc.i.i.i, 1
  store i64 %43, ptr %hdr.i.i.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %if.merge10, %39, %do_retain.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.float_value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8
  store i64 2, ptr @__bucle.src.13.complex_value, align 16
  store double 3.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8
  store double -4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 16), align 16
  %44 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.219, i64 5)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  store i64 3, ptr @__bucle.src.12.string_value, align 16
  store ptr %44, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  tail call void @__bucle.src.8.describe(ptr nonnull @__bucle.src.9.int_value)
  tail call void @__bucle.src.8.describe(ptr nonnull @__bucle.src.11.float_value)
  tail call void @__bucle.src.8.describe(ptr nonnull @__bucle.src.13.complex_value)
  tail call void @__bucle.src.8.describe(ptr nonnull @__bucle.src.12.string_value)
  %45 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %46 = icmp eq i64 %45, 3
  br i1 %46, label %47, label %buchar_variant_typename.exit66

47:                                               ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  %48 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %49 = inttoptr i64 %48 to ptr
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %buchar_variant_typename.exit66, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %47
  %hdr.i.i4.i = getelementptr i8, ptr %49, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %51 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %51, label %do_free.i.i.i, label %buchar_variant_typename.exit66

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %49, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %52 = add i32 %tid.i.i.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %54 = icmp eq ptr %desc.i.i.i, null
  br i1 %54, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %55 = icmp eq ptr %dtor.i.i.i, null
  br i1 %55, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %49) #27
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit66

buchar_variant_typename.exit66:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %47, %do_release.i.i.i, %skip_dtor.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 1, ptr @__bucle.src.5.value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %56 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.4.72, i64 noundef 5) #27
  %57 = load i64, ptr @__bucle.src.5.value, align 16
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %variant_as_ok_13, label %variant_as_fail_14

variant_as_ok_11:                                 ; preds = %bucle_arc_release.exit64
  %59 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %60 = add i64 %59, 1
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %60) #27
  %putchar.i67 = tail call i32 @putchar(i32 10)
  br label %if.merge10

variant_as_fail_14:                               ; preds = %buchar_variant_typename.exit66
  tail call void @buchar_variant_type_error(i64 %57, i64 1)
  unreachable

variant_as_ok_13:                                 ; preds = %buchar_variant_typename.exit66
  %62 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i68 = tail call i32 @putchar(i32 32)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !22
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %64) #27
  %putchar.i69 = tail call i32 @putchar(i32 32)
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %62) #27
  %putchar.i70 = tail call i32 @putchar(i32 10)
  %hdr.i71 = getelementptr i8, ptr %56, i64 -16
  %rc.i72 = load i64, ptr %hdr.i71, align 8
  %rc1.i73 = add i64 %rc.i72, -1
  store i64 %rc1.i73, ptr %hdr.i71, align 8
  %67 = icmp eq i64 %rc1.i73, 0
  br i1 %67, label %do_free.i74, label %bucle_arc_release.exit86

do_free.i74:                                      ; preds = %variant_as_ok_13
  %tidp.i75 = getelementptr i8, ptr %56, i64 -8
  %tid.i76 = load i32, ptr %tidp.i75, align 4
  %68 = add i32 %tid.i76, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i78, label %skip_dtor.i77

lookup_desc.i78:                                  ; preds = %do_free.i74
  %idx.i79 = zext nneg i32 %tid.i76 to i64
  %slot.i80 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i79
  %desc.i81 = load ptr, ptr %slot.i80, align 8
  %70 = icmp eq ptr %desc.i81, null
  br i1 %70, label %skip_dtor.i77, label %read_dtor.i82

read_dtor.i82:                                    ; preds = %lookup_desc.i78
  %dtorp.i83 = getelementptr inbounds nuw i8, ptr %desc.i81, i64 16
  %dtor.i84 = load ptr, ptr %dtorp.i83, align 8
  %71 = icmp eq ptr %dtor.i84, null
  br i1 %71, label %skip_dtor.i77, label %call_dtor.i85

call_dtor.i85:                                    ; preds = %read_dtor.i82
  tail call void %dtor.i84(ptr nonnull %56)
  br label %skip_dtor.i77

skip_dtor.i77:                                    ; preds = %call_dtor.i85, %read_dtor.i82, %lookup_desc.i78, %do_free.i74
  tail call void @free(ptr %hdr.i71)
  br label %bucle_arc_release.exit86

bucle_arc_release.exit86:                         ; preds = %variant_as_ok_13, %skip_dtor.i77
  %72 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %73 = icmp eq i64 %72, 3
  br i1 %73, label %74, label %buchar_variant_typename.exit104

74:                                               ; preds = %bucle_arc_release.exit86
  %75 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %76 = inttoptr i64 %75 to ptr
  %77 = icmp eq i64 %75, 0
  br i1 %77, label %buchar_variant_typename.exit104, label %do_release.i.i.i87

do_release.i.i.i87:                               ; preds = %74
  %hdr.i.i4.i88 = getelementptr i8, ptr %76, i64 -16
  %rc.i.i5.i89 = load i64, ptr %hdr.i.i4.i88, align 4
  %rc1.i.i.i90 = add i64 %rc.i.i5.i89, -1
  store i64 %rc1.i.i.i90, ptr %hdr.i.i4.i88, align 4
  %78 = icmp eq i64 %rc1.i.i.i90, 0
  br i1 %78, label %do_free.i.i.i91, label %buchar_variant_typename.exit104

do_free.i.i.i91:                                  ; preds = %do_release.i.i.i87
  %tidp.i.i.i92 = getelementptr i8, ptr %76, i64 -8
  %tid.i.i.i93 = load i32, ptr %tidp.i.i.i92, align 4
  %79 = add i32 %tid.i.i.i93, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i.i.i95, label %skip_dtor.i.i.i94

lookup_desc.i.i.i95:                              ; preds = %do_free.i.i.i91
  %idx.i.i.i96 = zext nneg i32 %tid.i.i.i93 to i64
  %slot.i.i.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i96
  %desc.i.i.i98 = load ptr, ptr %slot.i.i.i97, align 8
  %81 = icmp eq ptr %desc.i.i.i98, null
  br i1 %81, label %skip_dtor.i.i.i94, label %read_dtor.i.i.i99

read_dtor.i.i.i99:                                ; preds = %lookup_desc.i.i.i95
  %dtorp.i.i.i100 = getelementptr inbounds nuw i8, ptr %desc.i.i.i98, i64 16
  %dtor.i.i.i101 = load ptr, ptr %dtorp.i.i.i100, align 8
  %82 = icmp eq ptr %dtor.i.i.i101, null
  br i1 %82, label %skip_dtor.i.i.i94, label %call_dtor.i.i.i102

call_dtor.i.i.i102:                               ; preds = %read_dtor.i.i.i99
  tail call void %dtor.i.i.i101(ptr nonnull %76) #27
  br label %skip_dtor.i.i.i94

skip_dtor.i.i.i94:                                ; preds = %call_dtor.i.i.i102, %read_dtor.i.i.i99, %lookup_desc.i.i.i95, %do_free.i.i.i91
  tail call void @free(ptr %hdr.i.i4.i88)
  br label %buchar_variant_typename.exit104

buchar_variant_typename.exit104:                  ; preds = %bucle_arc_release.exit86, %74, %do_release.i.i.i87, %skip_dtor.i.i.i94
  store i64 2, ptr @__bucle.src.5.value, align 16
  store double 3.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  store double -4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %83 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.5.73, i64 noundef 7) #27
  %84 = load i64, ptr @__bucle.src.5.value, align 16
  %85 = icmp eq i64 %84, 2
  br i1 %85, label %variant_as_ok_15, label %variant_as_fail_16

variant_as_fail_16:                               ; preds = %buchar_variant_typename.exit104
  tail call void @buchar_variant_type_error(i64 %84, i64 2)
  unreachable

variant_as_ok_15:                                 ; preds = %buchar_variant_typename.exit104
  %.unpack = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %.unpack18 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i105 = tail call i32 @putchar(i32 32)
  %86 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !22
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %87) #27
  %putchar.i106 = tail call i32 @putchar(i32 32)
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #27
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack18) #27
  %putchar.i107 = tail call i32 @putchar(i32 105)
  %putchar.i108 = tail call i32 @putchar(i32 10)
  %hdr.i109 = getelementptr i8, ptr %83, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 8
  %rc1.i111 = add i64 %rc.i110, -1
  store i64 %rc1.i111, ptr %hdr.i109, align 8
  %91 = icmp eq i64 %rc1.i111, 0
  br i1 %91, label %do_free.i112, label %bucle_arc_release.exit124

do_free.i112:                                     ; preds = %variant_as_ok_15
  %tidp.i113 = getelementptr i8, ptr %83, i64 -8
  %tid.i114 = load i32, ptr %tidp.i113, align 4
  %92 = add i32 %tid.i114, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i116, label %skip_dtor.i115

lookup_desc.i116:                                 ; preds = %do_free.i112
  %idx.i117 = zext nneg i32 %tid.i114 to i64
  %slot.i118 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i117
  %desc.i119 = load ptr, ptr %slot.i118, align 8
  %94 = icmp eq ptr %desc.i119, null
  br i1 %94, label %skip_dtor.i115, label %read_dtor.i120

read_dtor.i120:                                   ; preds = %lookup_desc.i116
  %dtorp.i121 = getelementptr inbounds nuw i8, ptr %desc.i119, i64 16
  %dtor.i122 = load ptr, ptr %dtorp.i121, align 8
  %95 = icmp eq ptr %dtor.i122, null
  br i1 %95, label %skip_dtor.i115, label %call_dtor.i123

call_dtor.i123:                                   ; preds = %read_dtor.i120
  tail call void %dtor.i122(ptr nonnull %83)
  br label %skip_dtor.i115

skip_dtor.i115:                                   ; preds = %call_dtor.i123, %read_dtor.i120, %lookup_desc.i116, %do_free.i112
  tail call void @free(ptr %hdr.i109)
  br label %bucle_arc_release.exit124

bucle_arc_release.exit124:                        ; preds = %variant_as_ok_15, %skip_dtor.i115
  %96 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.219, i64 5)
  %97 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %98 = icmp eq i64 %97, 3
  br i1 %98, label %99, label %buchar_variant_typename.exit142

99:                                               ; preds = %bucle_arc_release.exit124
  %100 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %101 = inttoptr i64 %100 to ptr
  %102 = icmp eq i64 %100, 0
  br i1 %102, label %buchar_variant_typename.exit142, label %do_release.i.i.i125

do_release.i.i.i125:                              ; preds = %99
  %hdr.i.i4.i126 = getelementptr i8, ptr %101, i64 -16
  %rc.i.i5.i127 = load i64, ptr %hdr.i.i4.i126, align 4
  %rc1.i.i.i128 = add i64 %rc.i.i5.i127, -1
  store i64 %rc1.i.i.i128, ptr %hdr.i.i4.i126, align 4
  %103 = icmp eq i64 %rc1.i.i.i128, 0
  br i1 %103, label %do_free.i.i.i129, label %buchar_variant_typename.exit142

do_free.i.i.i129:                                 ; preds = %do_release.i.i.i125
  %tidp.i.i.i130 = getelementptr i8, ptr %101, i64 -8
  %tid.i.i.i131 = load i32, ptr %tidp.i.i.i130, align 4
  %104 = add i32 %tid.i.i.i131, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i.i.i133, label %skip_dtor.i.i.i132

lookup_desc.i.i.i133:                             ; preds = %do_free.i.i.i129
  %idx.i.i.i134 = zext nneg i32 %tid.i.i.i131 to i64
  %slot.i.i.i135 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i134
  %desc.i.i.i136 = load ptr, ptr %slot.i.i.i135, align 8
  %106 = icmp eq ptr %desc.i.i.i136, null
  br i1 %106, label %skip_dtor.i.i.i132, label %read_dtor.i.i.i137

read_dtor.i.i.i137:                               ; preds = %lookup_desc.i.i.i133
  %dtorp.i.i.i138 = getelementptr inbounds nuw i8, ptr %desc.i.i.i136, i64 16
  %dtor.i.i.i139 = load ptr, ptr %dtorp.i.i.i138, align 8
  %107 = icmp eq ptr %dtor.i.i.i139, null
  br i1 %107, label %skip_dtor.i.i.i132, label %call_dtor.i.i.i140

call_dtor.i.i.i140:                               ; preds = %read_dtor.i.i.i137
  tail call void %dtor.i.i.i139(ptr nonnull %101) #27
  br label %skip_dtor.i.i.i132

skip_dtor.i.i.i132:                               ; preds = %call_dtor.i.i.i140, %read_dtor.i.i.i137, %lookup_desc.i.i.i133, %do_free.i.i.i129
  tail call void @free(ptr %hdr.i.i4.i126)
  br label %buchar_variant_typename.exit142

buchar_variant_typename.exit142:                  ; preds = %bucle_arc_release.exit124, %99, %do_release.i.i.i125, %skip_dtor.i.i.i132
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 3, ptr @__bucle.src.5.value, align 16
  store ptr %96, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %108 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.6.74, i64 noundef 6) #27
  %109 = load i64, ptr @__bucle.src.5.value, align 16
  %110 = icmp eq i64 %109, 3
  br i1 %110, label %variant_as_ok_17, label %variant_as_fail_18

variant_as_fail_18:                               ; preds = %buchar_variant_typename.exit142
  tail call void @buchar_variant_type_error(i64 %109, i64 3)
  unreachable

variant_as_ok_17:                                 ; preds = %buchar_variant_typename.exit142
  %111 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %do_release.i, label %do_retain.i

do_retain.i:                                      ; preds = %variant_as_ok_17
  %hdr.i143 = getelementptr i8, ptr %111, i64 -16
  %rc.i144 = load i64, ptr %hdr.i143, align 4
  %113 = add i64 %rc.i144, 1
  store i64 %113, ptr %hdr.i143, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %do_retain.i, %variant_as_ok_17
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i145 = tail call i32 @putchar(i32 32)
  %114 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !22
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %115) #27
  %putchar.i146 = tail call i32 @putchar(i32 32)
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !22
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %118) #27
  %putchar.i147 = tail call i32 @putchar(i32 10)
  %hdr.i148 = getelementptr i8, ptr %111, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 8
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 8
  %120 = icmp eq i64 %rc1.i150, 0
  br i1 %120, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %do_release.i
  %tidp.i152 = getelementptr i8, ptr %111, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %121 = add i32 %tid.i153, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %123 = icmp eq ptr %desc.i158, null
  br i1 %123, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %124 = icmp eq ptr %dtor.i161, null
  br i1 %124, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %111)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %do_release.i, %skip_dtor.i154
  %hdr.i165 = getelementptr i8, ptr %108, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 4
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 4
  %125 = icmp eq i64 %rc1.i167, 0
  br i1 %125, label %do_free.i168, label %bucle_arc_release.exit180

do_free.i168:                                     ; preds = %bucle_arc_release.exit163
  %tidp.i169 = getelementptr i8, ptr %108, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %126 = add i32 %tid.i170, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %128 = icmp eq ptr %desc.i175, null
  br i1 %128, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %129 = icmp eq ptr %dtor.i178, null
  br i1 %129, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %108)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @free(ptr %hdr.i165)
  br label %bucle_arc_release.exit180

bucle_arc_release.exit180:                        ; preds = %bucle_arc_release.exit163, %skip_dtor.i171
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %130 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %131 = icmp eq i64 %130, 3
  br i1 %131, label %132, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit184

132:                                              ; preds = %bucle_arc_release.exit180
  %133 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %134 = icmp eq i64 %133, 0
  br i1 %134, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit184, label %do_retain.i.i.i181

do_retain.i.i.i181:                               ; preds = %132
  %135 = inttoptr i64 %133 to ptr
  %hdr.i.i.i182 = getelementptr i8, ptr %135, i64 -16
  %rc.i.i.i183 = load i64, ptr %hdr.i.i.i182, align 4
  %136 = add i64 %rc.i.i.i183, 1
  store i64 %136, ptr %hdr.i.i.i182, align 4
  %.pr = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit184

__arc_elem_witness_tagged_union_int_float_complex_string.exit184: ; preds = %bucle_arc_release.exit180, %132, %do_retain.i.i.i181
  %137 = phi i64 [ %130, %bucle_arc_release.exit180 ], [ 3, %132 ], [ %.pr, %do_retain.i.i.i181 ]
  %138 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %139 = icmp eq i64 %137, %138
  br i1 %139, label %140, label %buchar_variant_eq.exit186.thread

140:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit184
  switch i64 %137, label %buchar_variant_eq.exit186.thread [
    i64 0, label %.thread931
    i64 1, label %.thread934
    i64 2, label %.thread
    i64 3, label %150
  ]

.thread931:                                       ; preds = %140
  %141 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %142 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %143 = icmp eq i64 %141, %142
  %cond.fr963 = freeze i1 %143
  br i1 %cond.fr963, label %171, label %buchar_variant_eq.exit186.thread

.thread934:                                       ; preds = %140
  %144 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %145 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %146 = fcmp oeq double %144, %145
  %cond.fr962 = freeze i1 %146
  br i1 %cond.fr962, label %171, label %buchar_variant_eq.exit186.thread

.thread:                                          ; preds = %140
  %147 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %148 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %149 = fcmp oeq double %147, %148
  br i1 %149, label %158, label %buchar_variant_eq.exit186.thread

150:                                              ; preds = %140
  %151 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %152 = inttoptr i64 %151 to ptr
  %153 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %154 = inttoptr i64 %153 to ptr
  %155 = load i64, ptr %152, align 8, !tbaa !30
  %156 = load i64, ptr %154, align 8, !tbaa !30
  %157 = icmp eq i64 %155, %156
  br i1 %157, label %162, label %buchar_variant_eq.exit186.thread

158:                                              ; preds = %.thread
  %159 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %160 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %161 = fcmp oeq double %159, %160
  %cond.fr959 = freeze i1 %161
  br i1 %cond.fr959, label %171, label %buchar_variant_eq.exit186.thread

162:                                              ; preds = %150
  %163 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %164 = load ptr, ptr %163, align 8, !tbaa !22
  %165 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %166 = load ptr, ptr %165, align 8, !tbaa !22
  %167 = tail call i32 @memcmp(ptr noundef %164, ptr noundef %166, i64 noundef %155)
  %.fr966 = freeze i32 %167
  %168 = icmp eq i32 %.fr966, 0
  %169 = tail call i32 @memcmp(ptr noundef %164, ptr noundef %166, i64 noundef %155)
  %170 = icmp eq i32 %169, 0
  br i1 %168, label %171, label %buchar_variant_eq.exit186.thread

171:                                              ; preds = %.thread931, %.thread934, %162, %158
  %.shrunk.i185960 = phi i1 [ true, %158 ], [ true, %.thread931 ], [ %170, %162 ], [ true, %.thread934 ]
  br label %buchar_variant_eq.exit186.thread

buchar_variant_eq.exit186.thread:                 ; preds = %.thread, %150, %140, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184, %.thread931, %.thread934, %162, %158, %171
  %.shrunk.i185958 = phi i1 [ %.shrunk.i185960, %171 ], [ false, %150 ], [ false, %.thread931 ], [ false, %158 ], [ %170, %162 ], [ false, %.thread934 ], [ false, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184 ], [ false, %140 ], [ false, %.thread ]
  %172 = phi ptr [ @.str.3, %171 ], [ @.str.4, %150 ], [ @.str.4, %.thread931 ], [ @.str.4, %158 ], [ @.str.4, %162 ], [ @.str.4, %.thread934 ], [ @.str.4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184 ], [ @.str.4, %140 ], [ @.str.4, %.thread ]
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %172) #27
  %putchar.i187 = tail call i32 @putchar(i32 32)
  %cond.fr964 = freeze i1 %.shrunk.i185958
  %spec.select = select i1 %cond.fr964, ptr @.str.4, ptr @.str.3
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %spec.select) #27
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %175 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %176 = icmp eq i64 %175, 3
  br i1 %176, label %177, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

177:                                              ; preds = %buchar_variant_eq.exit186.thread
  %178 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %179 = inttoptr i64 %178 to ptr
  %180 = icmp eq i64 %178, 0
  br i1 %180, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205, label %do_release.i.i.i189

do_release.i.i.i189:                              ; preds = %177
  %hdr.i.i4.i190 = getelementptr i8, ptr %179, i64 -16
  %rc.i.i5.i191 = load i64, ptr %hdr.i.i4.i190, align 4
  %rc1.i.i.i192 = add i64 %rc.i.i5.i191, -1
  store i64 %rc1.i.i.i192, ptr %hdr.i.i4.i190, align 4
  %181 = icmp eq i64 %rc1.i.i.i192, 0
  br i1 %181, label %do_free.i.i.i193, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

do_free.i.i.i193:                                 ; preds = %do_release.i.i.i189
  %tidp.i.i.i194 = getelementptr i8, ptr %179, i64 -8
  %tid.i.i.i195 = load i32, ptr %tidp.i.i.i194, align 4
  %182 = add i32 %tid.i.i.i195, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i.i.i197, label %skip_dtor.i.i.i196

lookup_desc.i.i.i197:                             ; preds = %do_free.i.i.i193
  %idx.i.i.i198 = zext nneg i32 %tid.i.i.i195 to i64
  %slot.i.i.i199 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i198
  %desc.i.i.i200 = load ptr, ptr %slot.i.i.i199, align 8
  %184 = icmp eq ptr %desc.i.i.i200, null
  br i1 %184, label %skip_dtor.i.i.i196, label %read_dtor.i.i.i201

read_dtor.i.i.i201:                               ; preds = %lookup_desc.i.i.i197
  %dtorp.i.i.i202 = getelementptr inbounds nuw i8, ptr %desc.i.i.i200, i64 16
  %dtor.i.i.i203 = load ptr, ptr %dtorp.i.i.i202, align 8
  %185 = icmp eq ptr %dtor.i.i.i203, null
  br i1 %185, label %skip_dtor.i.i.i196, label %call_dtor.i.i.i204

call_dtor.i.i.i204:                               ; preds = %read_dtor.i.i.i201
  tail call void %dtor.i.i.i203(ptr nonnull %179) #27
  br label %skip_dtor.i.i.i196

skip_dtor.i.i.i196:                               ; preds = %call_dtor.i.i.i204, %read_dtor.i.i.i201, %lookup_desc.i.i.i197, %do_free.i.i.i193
  tail call void @free(ptr %hdr.i.i4.i190)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

__arc_elem_witness_tagged_union_int_float_complex_string.exit205: ; preds = %buchar_variant_eq.exit186.thread, %177, %do_release.i.i.i189, %skip_dtor.i.i.i196
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %186 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %187 = icmp eq i64 %186, 0
  %188 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.fr = freeze i64 %188
  %189 = icmp eq i64 %.fr, 7
  %190 = and i1 %187, %189
  %191 = select i1 %190, ptr @.str.3, ptr @.str.4
  %192 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %191) #27
  %putchar.i208 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i209 = tail call i32 @putchar(i32 10)
  %193 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.273, i64 5)
  %194 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %195 = icmp eq i64 %194, 3
  br i1 %195, label %196, label %do_release.i.i.i227

196:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit205
  %197 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %198 = inttoptr i64 %197 to ptr
  %199 = icmp eq i64 %197, 0
  br i1 %199, label %do_release.i.i.i227, label %do_release.i.i.i210

do_release.i.i.i210:                              ; preds = %196
  %hdr.i.i4.i211 = getelementptr i8, ptr %198, i64 -16
  %rc.i.i5.i212 = load i64, ptr %hdr.i.i4.i211, align 4
  %rc1.i.i.i213 = add i64 %rc.i.i5.i212, -1
  store i64 %rc1.i.i.i213, ptr %hdr.i.i4.i211, align 4
  %200 = icmp eq i64 %rc1.i.i.i213, 0
  br i1 %200, label %do_free.i.i.i214, label %do_release.i.i.i227

do_free.i.i.i214:                                 ; preds = %do_release.i.i.i210
  %tidp.i.i.i215 = getelementptr i8, ptr %198, i64 -8
  %tid.i.i.i216 = load i32, ptr %tidp.i.i.i215, align 4
  %201 = add i32 %tid.i.i.i216, -1
  %202 = icmp ult i32 %201, 63
  br i1 %202, label %lookup_desc.i.i.i218, label %skip_dtor.i.i.i217

lookup_desc.i.i.i218:                             ; preds = %do_free.i.i.i214
  %idx.i.i.i219 = zext nneg i32 %tid.i.i.i216 to i64
  %slot.i.i.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i219
  %desc.i.i.i221 = load ptr, ptr %slot.i.i.i220, align 8
  %203 = icmp eq ptr %desc.i.i.i221, null
  br i1 %203, label %skip_dtor.i.i.i217, label %read_dtor.i.i.i222

read_dtor.i.i.i222:                               ; preds = %lookup_desc.i.i.i218
  %dtorp.i.i.i223 = getelementptr inbounds nuw i8, ptr %desc.i.i.i221, i64 16
  %dtor.i.i.i224 = load ptr, ptr %dtorp.i.i.i223, align 8
  %204 = icmp eq ptr %dtor.i.i.i224, null
  br i1 %204, label %skip_dtor.i.i.i217, label %call_dtor.i.i.i225

call_dtor.i.i.i225:                               ; preds = %read_dtor.i.i.i222
  tail call void %dtor.i.i.i224(ptr nonnull %198) #27
  br label %skip_dtor.i.i.i217

skip_dtor.i.i.i217:                               ; preds = %call_dtor.i.i.i225, %read_dtor.i.i.i222, %lookup_desc.i.i.i218, %do_free.i.i.i214
  tail call void @free(ptr %hdr.i.i4.i211)
  br label %do_release.i.i.i227

do_release.i.i.i227:                              ; preds = %skip_dtor.i.i.i217, %do_release.i.i.i210, %196, %__arc_elem_witness_tagged_union_int_float_complex_string.exit205
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %193, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %hdr.i.i4.i228 = getelementptr i8, ptr %193, i64 -16
  %rc.i.i5.i229 = load i64, ptr %hdr.i.i4.i228, align 4
  %rc1.i.i.i230 = add i64 %rc.i.i5.i229, -1
  store i64 %rc1.i.i.i230, ptr %hdr.i.i4.i228, align 4
  %205 = icmp eq i64 %rc1.i.i.i230, 0
  br i1 %205, label %do_free.i.i.i231, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit243

do_free.i.i.i231:                                 ; preds = %do_release.i.i.i227
  %tidp.i.i.i232 = getelementptr i8, ptr %193, i64 -8
  %tid.i.i.i233 = load i32, ptr %tidp.i.i.i232, align 4
  %206 = add i32 %tid.i.i.i233, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i.i.i235, label %skip_dtor.i.i.i234

lookup_desc.i.i.i235:                             ; preds = %do_free.i.i.i231
  %idx.i.i.i236 = zext nneg i32 %tid.i.i.i233 to i64
  %slot.i.i.i237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i236
  %desc.i.i.i238 = load ptr, ptr %slot.i.i.i237, align 8
  %208 = icmp eq ptr %desc.i.i.i238, null
  br i1 %208, label %skip_dtor.i.i.i234, label %read_dtor.i.i.i239

read_dtor.i.i.i239:                               ; preds = %lookup_desc.i.i.i235
  %dtorp.i.i.i240 = getelementptr inbounds nuw i8, ptr %desc.i.i.i238, i64 16
  %dtor.i.i.i241 = load ptr, ptr %dtorp.i.i.i240, align 8
  %209 = icmp eq ptr %dtor.i.i.i241, null
  br i1 %209, label %skip_dtor.i.i.i234, label %call_dtor.i.i.i242

call_dtor.i.i.i242:                               ; preds = %read_dtor.i.i.i239
  tail call void %dtor.i.i.i241(ptr nonnull %193) #27
  br label %skip_dtor.i.i.i234

skip_dtor.i.i.i234:                               ; preds = %call_dtor.i.i.i242, %read_dtor.i.i.i239, %lookup_desc.i.i.i235, %do_free.i.i.i231
  tail call void @free(ptr %hdr.i.i4.i228)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit243

__arc_elem_witness_tagged_union_int_float_complex_string.exit243: ; preds = %do_release.i.i.i227, %skip_dtor.i.i.i234
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %210 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.289, i64 4)
  %211 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %212 = icmp eq i64 %211, 3
  br i1 %212, label %213, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

213:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit243
  %214 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %215 = inttoptr i64 %214 to ptr
  %216 = icmp eq i64 %214, 0
  br i1 %216, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329, label %do_release.i.i.i244

do_release.i.i.i244:                              ; preds = %213
  %hdr.i.i4.i245 = getelementptr i8, ptr %215, i64 -16
  %rc.i.i5.i246 = load i64, ptr %hdr.i.i4.i245, align 4
  %rc1.i.i.i247 = add i64 %rc.i.i5.i246, -1
  store i64 %rc1.i.i.i247, ptr %hdr.i.i4.i245, align 4
  %217 = icmp eq i64 %rc1.i.i.i247, 0
  br i1 %217, label %do_free.i.i.i248, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

do_free.i.i.i248:                                 ; preds = %do_release.i.i.i244
  %tidp.i.i.i249 = getelementptr i8, ptr %215, i64 -8
  %tid.i.i.i250 = load i32, ptr %tidp.i.i.i249, align 4
  %218 = add i32 %tid.i.i.i250, -1
  %219 = icmp ult i32 %218, 63
  br i1 %219, label %lookup_desc.i.i.i252, label %skip_dtor.i.i.i251

lookup_desc.i.i.i252:                             ; preds = %do_free.i.i.i248
  %idx.i.i.i253 = zext nneg i32 %tid.i.i.i250 to i64
  %slot.i.i.i254 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i253
  %desc.i.i.i255 = load ptr, ptr %slot.i.i.i254, align 8
  %220 = icmp eq ptr %desc.i.i.i255, null
  br i1 %220, label %skip_dtor.i.i.i251, label %read_dtor.i.i.i256

read_dtor.i.i.i256:                               ; preds = %lookup_desc.i.i.i252
  %dtorp.i.i.i257 = getelementptr inbounds nuw i8, ptr %desc.i.i.i255, i64 16
  %dtor.i.i.i258 = load ptr, ptr %dtorp.i.i.i257, align 8
  %221 = icmp eq ptr %dtor.i.i.i258, null
  br i1 %221, label %skip_dtor.i.i.i251, label %call_dtor.i.i.i259

call_dtor.i.i.i259:                               ; preds = %read_dtor.i.i.i256
  tail call void %dtor.i.i.i258(ptr nonnull %215) #27
  br label %skip_dtor.i.i.i251

skip_dtor.i.i.i251:                               ; preds = %call_dtor.i.i.i259, %read_dtor.i.i.i256, %lookup_desc.i.i.i252, %do_free.i.i.i248
  tail call void @free(ptr %hdr.i.i4.i245)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

__arc_elem_witness_tagged_union_int_float_complex_string.exit329: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit243, %213, %do_release.i.i.i244, %skip_dtor.i.i.i251
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %210, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i261 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %222 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.341, i64 5)
  %223 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %224 = icmp eq i64 %223, 3
  br i1 %224, label %225, label %do_release.i.i.i347

225:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit329
  %226 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %227 = inttoptr i64 %226 to ptr
  %228 = icmp eq i64 %226, 0
  br i1 %228, label %do_release.i.i.i347, label %do_release.i.i.i330

do_release.i.i.i330:                              ; preds = %225
  %hdr.i.i4.i331 = getelementptr i8, ptr %227, i64 -16
  %rc.i.i5.i332 = load i64, ptr %hdr.i.i4.i331, align 4
  %rc1.i.i.i333 = add i64 %rc.i.i5.i332, -1
  store i64 %rc1.i.i.i333, ptr %hdr.i.i4.i331, align 4
  %229 = icmp eq i64 %rc1.i.i.i333, 0
  br i1 %229, label %do_free.i.i.i334, label %do_release.i.i.i347

do_free.i.i.i334:                                 ; preds = %do_release.i.i.i330
  %tidp.i.i.i335 = getelementptr i8, ptr %227, i64 -8
  %tid.i.i.i336 = load i32, ptr %tidp.i.i.i335, align 4
  %230 = add i32 %tid.i.i.i336, -1
  %231 = icmp ult i32 %230, 63
  br i1 %231, label %lookup_desc.i.i.i338, label %skip_dtor.i.i.i337

lookup_desc.i.i.i338:                             ; preds = %do_free.i.i.i334
  %idx.i.i.i339 = zext nneg i32 %tid.i.i.i336 to i64
  %slot.i.i.i340 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i339
  %desc.i.i.i341 = load ptr, ptr %slot.i.i.i340, align 8
  %232 = icmp eq ptr %desc.i.i.i341, null
  br i1 %232, label %skip_dtor.i.i.i337, label %read_dtor.i.i.i342

read_dtor.i.i.i342:                               ; preds = %lookup_desc.i.i.i338
  %dtorp.i.i.i343 = getelementptr inbounds nuw i8, ptr %desc.i.i.i341, i64 16
  %dtor.i.i.i344 = load ptr, ptr %dtorp.i.i.i343, align 8
  %233 = icmp eq ptr %dtor.i.i.i344, null
  br i1 %233, label %skip_dtor.i.i.i337, label %call_dtor.i.i.i345

call_dtor.i.i.i345:                               ; preds = %read_dtor.i.i.i342
  tail call void %dtor.i.i.i344(ptr nonnull %227) #27
  br label %skip_dtor.i.i.i337

skip_dtor.i.i.i337:                               ; preds = %call_dtor.i.i.i345, %read_dtor.i.i.i342, %lookup_desc.i.i.i338, %do_free.i.i.i334
  tail call void @free(ptr %hdr.i.i4.i331)
  br label %do_release.i.i.i347

do_release.i.i.i347:                              ; preds = %skip_dtor.i.i.i337, %do_release.i.i.i330, %225, %__arc_elem_witness_tagged_union_int_float_complex_string.exit329
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %222, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i348 = getelementptr i8, ptr %222, i64 -16
  %rc.i.i5.i349 = load i64, ptr %hdr.i.i4.i348, align 4
  %rc1.i.i.i350 = add i64 %rc.i.i5.i349, -1
  store i64 %rc1.i.i.i350, ptr %hdr.i.i4.i348, align 4
  %234 = icmp eq i64 %rc1.i.i.i350, 0
  br i1 %234, label %do_free.i.i.i351, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit397

do_free.i.i.i351:                                 ; preds = %do_release.i.i.i347
  %tidp.i.i.i352 = getelementptr i8, ptr %222, i64 -8
  %tid.i.i.i353 = load i32, ptr %tidp.i.i.i352, align 4
  %235 = add i32 %tid.i.i.i353, -1
  %236 = icmp ult i32 %235, 63
  br i1 %236, label %lookup_desc.i.i.i355, label %skip_dtor.i.i.i354

lookup_desc.i.i.i355:                             ; preds = %do_free.i.i.i351
  %idx.i.i.i356 = zext nneg i32 %tid.i.i.i353 to i64
  %slot.i.i.i357 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i356
  %desc.i.i.i358 = load ptr, ptr %slot.i.i.i357, align 8
  %237 = icmp eq ptr %desc.i.i.i358, null
  br i1 %237, label %skip_dtor.i.i.i354, label %read_dtor.i.i.i359

read_dtor.i.i.i359:                               ; preds = %lookup_desc.i.i.i355
  %dtorp.i.i.i360 = getelementptr inbounds nuw i8, ptr %desc.i.i.i358, i64 16
  %dtor.i.i.i361 = load ptr, ptr %dtorp.i.i.i360, align 8
  %238 = icmp eq ptr %dtor.i.i.i361, null
  br i1 %238, label %skip_dtor.i.i.i354, label %call_dtor.i.i.i362

call_dtor.i.i.i362:                               ; preds = %read_dtor.i.i.i359
  tail call void %dtor.i.i.i361(ptr nonnull %222) #27
  br label %skip_dtor.i.i.i354

skip_dtor.i.i.i354:                               ; preds = %call_dtor.i.i.i362, %read_dtor.i.i.i359, %lookup_desc.i.i.i355, %do_free.i.i.i351
  tail call void @free(ptr %hdr.i.i4.i348)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit397

__arc_elem_witness_tagged_union_int_float_complex_string.exit397: ; preds = %do_release.i.i.i347, %skip_dtor.i.i.i354
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.transitions, align 16
  store double 1.100000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %239 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.376, i64 6)
  %240 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %241 = icmp eq i64 %240, 3
  br i1 %241, label %242, label %do_release.i.i.i415

242:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit397
  %243 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %244 = inttoptr i64 %243 to ptr
  %245 = icmp eq i64 %243, 0
  br i1 %245, label %do_release.i.i.i415, label %do_release.i.i.i398

do_release.i.i.i398:                              ; preds = %242
  %hdr.i.i4.i399 = getelementptr i8, ptr %244, i64 -16
  %rc.i.i5.i400 = load i64, ptr %hdr.i.i4.i399, align 4
  %rc1.i.i.i401 = add i64 %rc.i.i5.i400, -1
  store i64 %rc1.i.i.i401, ptr %hdr.i.i4.i399, align 4
  %246 = icmp eq i64 %rc1.i.i.i401, 0
  br i1 %246, label %do_free.i.i.i402, label %do_release.i.i.i415

do_free.i.i.i402:                                 ; preds = %do_release.i.i.i398
  %tidp.i.i.i403 = getelementptr i8, ptr %244, i64 -8
  %tid.i.i.i404 = load i32, ptr %tidp.i.i.i403, align 4
  %247 = add i32 %tid.i.i.i404, -1
  %248 = icmp ult i32 %247, 63
  br i1 %248, label %lookup_desc.i.i.i406, label %skip_dtor.i.i.i405

lookup_desc.i.i.i406:                             ; preds = %do_free.i.i.i402
  %idx.i.i.i407 = zext nneg i32 %tid.i.i.i404 to i64
  %slot.i.i.i408 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i407
  %desc.i.i.i409 = load ptr, ptr %slot.i.i.i408, align 8
  %249 = icmp eq ptr %desc.i.i.i409, null
  br i1 %249, label %skip_dtor.i.i.i405, label %read_dtor.i.i.i410

read_dtor.i.i.i410:                               ; preds = %lookup_desc.i.i.i406
  %dtorp.i.i.i411 = getelementptr inbounds nuw i8, ptr %desc.i.i.i409, i64 16
  %dtor.i.i.i412 = load ptr, ptr %dtorp.i.i.i411, align 8
  %250 = icmp eq ptr %dtor.i.i.i412, null
  br i1 %250, label %skip_dtor.i.i.i405, label %call_dtor.i.i.i413

call_dtor.i.i.i413:                               ; preds = %read_dtor.i.i.i410
  tail call void %dtor.i.i.i412(ptr nonnull %244) #27
  br label %skip_dtor.i.i.i405

skip_dtor.i.i.i405:                               ; preds = %call_dtor.i.i.i413, %read_dtor.i.i.i410, %lookup_desc.i.i.i406, %do_free.i.i.i402
  tail call void @free(ptr %hdr.i.i4.i399)
  br label %do_release.i.i.i415

do_release.i.i.i415:                              ; preds = %skip_dtor.i.i.i405, %do_release.i.i.i398, %242, %__arc_elem_witness_tagged_union_int_float_complex_string.exit397
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %239, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i416 = getelementptr i8, ptr %239, i64 -16
  %rc.i.i5.i417 = load i64, ptr %hdr.i.i4.i416, align 4
  %rc1.i.i.i418 = add i64 %rc.i.i5.i417, -1
  store i64 %rc1.i.i.i418, ptr %hdr.i.i4.i416, align 4
  %251 = icmp eq i64 %rc1.i.i.i418, 0
  br i1 %251, label %do_free.i.i.i419, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit431

do_free.i.i.i419:                                 ; preds = %do_release.i.i.i415
  %tidp.i.i.i420 = getelementptr i8, ptr %239, i64 -8
  %tid.i.i.i421 = load i32, ptr %tidp.i.i.i420, align 4
  %252 = add i32 %tid.i.i.i421, -1
  %253 = icmp ult i32 %252, 63
  br i1 %253, label %lookup_desc.i.i.i423, label %skip_dtor.i.i.i422

lookup_desc.i.i.i423:                             ; preds = %do_free.i.i.i419
  %idx.i.i.i424 = zext nneg i32 %tid.i.i.i421 to i64
  %slot.i.i.i425 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i424
  %desc.i.i.i426 = load ptr, ptr %slot.i.i.i425, align 8
  %254 = icmp eq ptr %desc.i.i.i426, null
  br i1 %254, label %skip_dtor.i.i.i422, label %read_dtor.i.i.i427

read_dtor.i.i.i427:                               ; preds = %lookup_desc.i.i.i423
  %dtorp.i.i.i428 = getelementptr inbounds nuw i8, ptr %desc.i.i.i426, i64 16
  %dtor.i.i.i429 = load ptr, ptr %dtorp.i.i.i428, align 8
  %255 = icmp eq ptr %dtor.i.i.i429, null
  br i1 %255, label %skip_dtor.i.i.i422, label %call_dtor.i.i.i430

call_dtor.i.i.i430:                               ; preds = %read_dtor.i.i.i427
  tail call void %dtor.i.i.i429(ptr nonnull %239) #27
  br label %skip_dtor.i.i.i422

skip_dtor.i.i.i422:                               ; preds = %call_dtor.i.i.i430, %read_dtor.i.i.i427, %lookup_desc.i.i.i423, %do_free.i.i.i419
  tail call void @free(ptr %hdr.i.i4.i416)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit431

__arc_elem_witness_tagged_union_int_float_complex_string.exit431: ; preds = %do_release.i.i.i415, %skip_dtor.i.i.i422
  store i64 2, ptr @__bucle.src.11.transitions, align 16
  store double 1.300000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  store double 1.400000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  %256 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.397, i64 7)
  %257 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %258 = icmp eq i64 %257, 3
  br i1 %258, label %259, label %do_release.i.i.i449

259:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit431
  %260 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %261 = inttoptr i64 %260 to ptr
  %262 = icmp eq i64 %260, 0
  br i1 %262, label %do_release.i.i.i449, label %do_release.i.i.i432

do_release.i.i.i432:                              ; preds = %259
  %hdr.i.i4.i433 = getelementptr i8, ptr %261, i64 -16
  %rc.i.i5.i434 = load i64, ptr %hdr.i.i4.i433, align 4
  %rc1.i.i.i435 = add i64 %rc.i.i5.i434, -1
  store i64 %rc1.i.i.i435, ptr %hdr.i.i4.i433, align 4
  %263 = icmp eq i64 %rc1.i.i.i435, 0
  br i1 %263, label %do_free.i.i.i436, label %do_release.i.i.i449

do_free.i.i.i436:                                 ; preds = %do_release.i.i.i432
  %tidp.i.i.i437 = getelementptr i8, ptr %261, i64 -8
  %tid.i.i.i438 = load i32, ptr %tidp.i.i.i437, align 4
  %264 = add i32 %tid.i.i.i438, -1
  %265 = icmp ult i32 %264, 63
  br i1 %265, label %lookup_desc.i.i.i440, label %skip_dtor.i.i.i439

lookup_desc.i.i.i440:                             ; preds = %do_free.i.i.i436
  %idx.i.i.i441 = zext nneg i32 %tid.i.i.i438 to i64
  %slot.i.i.i442 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i441
  %desc.i.i.i443 = load ptr, ptr %slot.i.i.i442, align 8
  %266 = icmp eq ptr %desc.i.i.i443, null
  br i1 %266, label %skip_dtor.i.i.i439, label %read_dtor.i.i.i444

read_dtor.i.i.i444:                               ; preds = %lookup_desc.i.i.i440
  %dtorp.i.i.i445 = getelementptr inbounds nuw i8, ptr %desc.i.i.i443, i64 16
  %dtor.i.i.i446 = load ptr, ptr %dtorp.i.i.i445, align 8
  %267 = icmp eq ptr %dtor.i.i.i446, null
  br i1 %267, label %skip_dtor.i.i.i439, label %call_dtor.i.i.i447

call_dtor.i.i.i447:                               ; preds = %read_dtor.i.i.i444
  tail call void %dtor.i.i.i446(ptr nonnull %261) #27
  br label %skip_dtor.i.i.i439

skip_dtor.i.i.i439:                               ; preds = %call_dtor.i.i.i447, %read_dtor.i.i.i444, %lookup_desc.i.i.i440, %do_free.i.i.i436
  tail call void @free(ptr %hdr.i.i4.i433)
  br label %do_release.i.i.i449

do_release.i.i.i449:                              ; preds = %skip_dtor.i.i.i439, %do_release.i.i.i432, %259, %__arc_elem_witness_tagged_union_int_float_complex_string.exit431
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %256, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i450 = getelementptr i8, ptr %256, i64 -16
  %rc.i.i5.i451 = load i64, ptr %hdr.i.i4.i450, align 4
  %rc1.i.i.i452 = add i64 %rc.i.i5.i451, -1
  store i64 %rc1.i.i.i452, ptr %hdr.i.i4.i450, align 4
  %268 = icmp eq i64 %rc1.i.i.i452, 0
  br i1 %268, label %do_free.i.i.i453, label %buchar_variant_typename.exit466

do_free.i.i.i453:                                 ; preds = %do_release.i.i.i449
  %tidp.i.i.i454 = getelementptr i8, ptr %256, i64 -8
  %tid.i.i.i455 = load i32, ptr %tidp.i.i.i454, align 4
  %269 = add i32 %tid.i.i.i455, -1
  %270 = icmp ult i32 %269, 63
  br i1 %270, label %lookup_desc.i.i.i457, label %skip_dtor.i.i.i456

lookup_desc.i.i.i457:                             ; preds = %do_free.i.i.i453
  %idx.i.i.i458 = zext nneg i32 %tid.i.i.i455 to i64
  %slot.i.i.i459 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i458
  %desc.i.i.i460 = load ptr, ptr %slot.i.i.i459, align 8
  %271 = icmp eq ptr %desc.i.i.i460, null
  br i1 %271, label %skip_dtor.i.i.i456, label %read_dtor.i.i.i461

read_dtor.i.i.i461:                               ; preds = %lookup_desc.i.i.i457
  %dtorp.i.i.i462 = getelementptr inbounds nuw i8, ptr %desc.i.i.i460, i64 16
  %dtor.i.i.i463 = load ptr, ptr %dtorp.i.i.i462, align 8
  %272 = icmp eq ptr %dtor.i.i.i463, null
  br i1 %272, label %skip_dtor.i.i.i456, label %call_dtor.i.i.i464

call_dtor.i.i.i464:                               ; preds = %read_dtor.i.i.i461
  tail call void %dtor.i.i.i463(ptr nonnull %256) #27
  br label %skip_dtor.i.i.i456

skip_dtor.i.i.i456:                               ; preds = %call_dtor.i.i.i464, %read_dtor.i.i.i461, %lookup_desc.i.i.i457, %do_free.i.i.i453
  tail call void @free(ptr %hdr.i.i4.i450)
  br label %buchar_variant_typename.exit466

buchar_variant_typename.exit466:                  ; preds = %do_release.i.i.i449, %skip_dtor.i.i.i456
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 16, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %273 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.71, i64 noundef 3) #27
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.11.transitions)
  %putchar.i467 = tail call i32 @putchar(i32 32)
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !22
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %275) #27
  %putchar.i468 = tail call i32 @putchar(i32 10)
  %hdr.i470 = getelementptr i8, ptr %273, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 8
  %rc1.i472 = add i64 %rc.i471, -1
  store i64 %rc1.i472, ptr %hdr.i470, align 8
  %277 = icmp eq i64 %rc1.i472, 0
  br i1 %277, label %do_free.i473, label %bucle_arc_release.exit485

do_free.i473:                                     ; preds = %buchar_variant_typename.exit466
  %tidp.i474 = getelementptr i8, ptr %273, i64 -8
  %tid.i475 = load i32, ptr %tidp.i474, align 4
  %278 = add i32 %tid.i475, -1
  %279 = icmp ult i32 %278, 63
  br i1 %279, label %lookup_desc.i477, label %skip_dtor.i476

lookup_desc.i477:                                 ; preds = %do_free.i473
  %idx.i478 = zext nneg i32 %tid.i475 to i64
  %slot.i479 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i478
  %desc.i480 = load ptr, ptr %slot.i479, align 8
  %280 = icmp eq ptr %desc.i480, null
  br i1 %280, label %skip_dtor.i476, label %read_dtor.i481

read_dtor.i481:                                   ; preds = %lookup_desc.i477
  %dtorp.i482 = getelementptr inbounds nuw i8, ptr %desc.i480, i64 16
  %dtor.i483 = load ptr, ptr %dtorp.i482, align 8
  %281 = icmp eq ptr %dtor.i483, null
  br i1 %281, label %skip_dtor.i476, label %call_dtor.i484

call_dtor.i484:                                   ; preds = %read_dtor.i481
  tail call void %dtor.i483(ptr nonnull %273)
  br label %skip_dtor.i476

skip_dtor.i476:                                   ; preds = %call_dtor.i484, %read_dtor.i481, %lookup_desc.i477, %do_free.i473
  tail call void @free(ptr %hdr.i470)
  br label %bucle_arc_release.exit485

bucle_arc_release.exit485:                        ; preds = %buchar_variant_typename.exit466, %skip_dtor.i476
  %282 = alloca { i64, [2 x i64] }, align 8
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.12.string_value, align 16
  %.sroa.3.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  %.sroa.4.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  store i64 %.sroa.0.0.copyload.i, ptr %282, align 8
  %.sroa.3.0..sroa_idx2.i = getelementptr inbounds nuw i8, ptr %282, i64 8
  store i64 %.sroa.3.0.copyload.i, ptr %.sroa.3.0..sroa_idx2.i, align 8
  %.sroa.4.0..sroa_idx4.i = getelementptr inbounds nuw i8, ptr %282, i64 16
  store i64 %.sroa.4.0.copyload.i, ptr %.sroa.4.0..sroa_idx4.i, align 8
  %283 = icmp ne i64 %.sroa.0.0.copyload.i, 3
  %284 = icmp eq i64 %.sroa.3.0.copyload.i, 0
  %or.cond.i = select i1 %283, i1 true, i1 %284
  br i1 %or.cond.i, label %__bucle.src.4.echo.exit, label %do_retain.i.i.i.i

do_retain.i.i.i.i:                                ; preds = %bucle_arc_release.exit485
  %285 = inttoptr i64 %.sroa.3.0.copyload.i to ptr
  %hdr.i.i.i.i = getelementptr i8, ptr %285, i64 -16
  %rc.i.i.i.i = load i64, ptr %hdr.i.i.i.i, align 4
  %286 = add i64 %rc.i.i.i.i, 1
  store i64 %286, ptr %hdr.i.i.i.i, align 4
  br label %__bucle.src.4.echo.exit

__bucle.src.4.echo.exit:                          ; preds = %bucle_arc_release.exit485, %do_retain.i.i.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.8.returned, ptr noundef nonnull align 8 dereferenceable(24) %282, i64 24, i1 false)
  %287 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !27
  %288 = icmp ult i64 %287, 4
  br i1 %288, label %289, label %buchar_variant_typename.exit486

289:                                              ; preds = %__bucle.src.4.echo.exit
  %290 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %287
  %291 = load ptr, ptr %290, align 8
  br label %buchar_variant_typename.exit486

buchar_variant_typename.exit486:                  ; preds = %__bucle.src.4.echo.exit, %289
  %292 = phi ptr [ %291, %289 ], [ @.str.7.75, %__bucle.src.4.echo.exit ]
  %293 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %292)
  %294 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull %292, i64 noundef %293) #27
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.8.returned)
  %putchar.i487 = tail call i32 @putchar(i32 32)
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 16
  %296 = load ptr, ptr %295, align 8, !tbaa !22
  %297 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %296) #27
  %putchar.i488 = tail call i32 @putchar(i32 10)
  %hdr.i490 = getelementptr i8, ptr %294, i64 -16
  %rc.i491 = load i64, ptr %hdr.i490, align 8
  %rc1.i492 = add i64 %rc.i491, -1
  store i64 %rc1.i492, ptr %hdr.i490, align 8
  %298 = icmp eq i64 %rc1.i492, 0
  br i1 %298, label %do_free.i493, label %bucle_arc_release.exit505

do_free.i493:                                     ; preds = %buchar_variant_typename.exit486
  %tidp.i494 = getelementptr i8, ptr %294, i64 -8
  %tid.i495 = load i32, ptr %tidp.i494, align 4
  %299 = add i32 %tid.i495, -1
  %300 = icmp ult i32 %299, 63
  br i1 %300, label %lookup_desc.i497, label %skip_dtor.i496

lookup_desc.i497:                                 ; preds = %do_free.i493
  %idx.i498 = zext nneg i32 %tid.i495 to i64
  %slot.i499 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i498
  %desc.i500 = load ptr, ptr %slot.i499, align 8
  %301 = icmp eq ptr %desc.i500, null
  br i1 %301, label %skip_dtor.i496, label %read_dtor.i501

read_dtor.i501:                                   ; preds = %lookup_desc.i497
  %dtorp.i502 = getelementptr inbounds nuw i8, ptr %desc.i500, i64 16
  %dtor.i503 = load ptr, ptr %dtorp.i502, align 8
  %302 = icmp eq ptr %dtor.i503, null
  br i1 %302, label %skip_dtor.i496, label %call_dtor.i504

call_dtor.i504:                                   ; preds = %read_dtor.i501
  tail call void %dtor.i503(ptr nonnull %294)
  br label %skip_dtor.i496

skip_dtor.i496:                                   ; preds = %call_dtor.i504, %read_dtor.i501, %lookup_desc.i497, %do_free.i493
  tail call void @free(ptr %hdr.i490)
  br label %bucle_arc_release.exit505

bucle_arc_release.exit505:                        ; preds = %buchar_variant_typename.exit486, %skip_dtor.i496
  %303 = load i64, ptr @__bucle.src.8.returned, align 16
  %304 = icmp eq i64 %303, 0
  br i1 %304, label %variant.match.body.22, label %variant.match.otherwise.20

bucle_arc_release.exit901.sink.split:             ; preds = %do_free.i908, %lookup_desc.i912, %read_dtor.i916, %call_dtor.i919, %do_free.i889, %lookup_desc.i893, %read_dtor.i897, %call_dtor.i900
  %hdr.i905.sink = phi ptr [ %hdr.i886, %do_free.i889 ], [ %hdr.i886, %call_dtor.i900 ], [ %hdr.i886, %read_dtor.i897 ], [ %hdr.i886, %lookup_desc.i893 ], [ %hdr.i905, %call_dtor.i919 ], [ %hdr.i905, %read_dtor.i916 ], [ %hdr.i905, %lookup_desc.i912 ], [ %hdr.i905, %do_free.i908 ]
  tail call void @free(ptr %hdr.i905.sink)
  br label %bucle_arc_release.exit901

bucle_arc_release.exit901:                        ; preds = %bucle_arc_release.exit901.sink.split, %variant.match.body.22, %variant.match.otherwise.20
  %305 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.452, i64 6)
  store i64 3, ptr @__bucle.src.12.record_value, align 16
  store ptr %305, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.12.record_value)
  %putchar.i506 = tail call i32 @putchar(i32 10)
  %306 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.482, i64 5)
  %307 = ptrtoint ptr %306 to i64
  store i64 3, ptr @__bucle.src.11.tuple_value, align 16
  store i64 %307, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 16), align 16
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 24), align 8
  store i64 0, ptr @__bucle.src.12.tuple_number, align 8
  store i64 3, ptr @__bucle.src.13.tuple_payload, align 16
  store i64 %307, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 16), align 16
  %hdr.i.i.i525 = getelementptr i8, ptr %306, i64 -16
  %rc.i.i.i526 = load i64, ptr %hdr.i.i.i525, align 4
  %308 = add i64 %rc.i.i.i526, 1
  store i64 %308, ptr %hdr.i.i.i525, align 4
  store i64 9, ptr @__bucle.src.12.tuple_number, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.tuple_payload)
  %putchar.i528 = tail call i32 @putchar(i32 32)
  %309 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef 9) #27
  %putchar.i529 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) @__bucle.src.6.values, i8 0, i64 96, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), i8 0, i64 16, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16
  store double 3.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8
  store double 4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 64), align 16
  %310 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.577, i64 5)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), i8 0, i64 16, i1 false)
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8
  store ptr %310, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.values)
  %putchar.i530 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24))
  %putchar.i531 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48))
  %putchar.i532 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72))
  %putchar.i533 = tail call i32 @putchar(i32 10)
  %311 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.98, i64 4)
  %312 = tail call ptr @buchar_list_new(i64 24)
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %313, align 8, !tbaa !31
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  store i64 1, ptr %314, align 8
  call void @buchar_list_append(ptr nonnull %312, ptr nonnull %0)
  %315 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %316 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %316, align 8
  store i64 1, ptr %1, align 8
  store double 2.500000e+00, ptr %315, align 8
  call void @buchar_list_append(ptr nonnull %312, ptr nonnull %1)
  %317 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 2, ptr %2, align 8
  store double 3.000000e+00, ptr %317, align 8
  %.fca.1.gep = getelementptr inbounds nuw i8, ptr %2, i64 16
  store double 4.000000e+00, ptr %.fca.1.gep, align 8
  call void @buchar_list_append(ptr nonnull %312, ptr nonnull %2)
  %318 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %319 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %319, align 8
  store i64 3, ptr %3, align 8
  store ptr %311, ptr %318, align 8
  call void @buchar_list_append(ptr nonnull %312, ptr nonnull %3)
  %hdr.i.i4.i586 = getelementptr i8, ptr %311, i64 -16
  %rc.i.i5.i587 = load i64, ptr %hdr.i.i4.i586, align 4
  %rc1.i.i.i588 = add i64 %rc.i.i5.i587, -1
  store i64 %rc1.i.i.i588, ptr %hdr.i.i4.i586, align 4
  %320 = icmp eq i64 %rc1.i.i.i588, 0
  br i1 %320, label %do_free.i.i.i589, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit601

do_free.i.i.i589:                                 ; preds = %bucle_arc_release.exit901
  %tidp.i.i.i590 = getelementptr i8, ptr %311, i64 -8
  %tid.i.i.i591 = load i32, ptr %tidp.i.i.i590, align 4
  %321 = add i32 %tid.i.i.i591, -1
  %322 = icmp ult i32 %321, 63
  br i1 %322, label %lookup_desc.i.i.i593, label %skip_dtor.i.i.i592

lookup_desc.i.i.i593:                             ; preds = %do_free.i.i.i589
  %idx.i.i.i594 = zext nneg i32 %tid.i.i.i591 to i64
  %slot.i.i.i595 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i594
  %desc.i.i.i596 = load ptr, ptr %slot.i.i.i595, align 8
  %323 = icmp eq ptr %desc.i.i.i596, null
  br i1 %323, label %skip_dtor.i.i.i592, label %read_dtor.i.i.i597

read_dtor.i.i.i597:                               ; preds = %lookup_desc.i.i.i593
  %dtorp.i.i.i598 = getelementptr inbounds nuw i8, ptr %desc.i.i.i596, i64 16
  %dtor.i.i.i599 = load ptr, ptr %dtorp.i.i.i598, align 8
  %324 = icmp eq ptr %dtor.i.i.i599, null
  br i1 %324, label %skip_dtor.i.i.i592, label %call_dtor.i.i.i600

call_dtor.i.i.i600:                               ; preds = %read_dtor.i.i.i597
  tail call void %dtor.i.i.i599(ptr nonnull %311) #27
  br label %skip_dtor.i.i.i592

skip_dtor.i.i.i592:                               ; preds = %call_dtor.i.i.i600, %read_dtor.i.i.i597, %lookup_desc.i.i.i593, %do_free.i.i.i589
  tail call void @free(ptr %hdr.i.i4.i586)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit601

__arc_elem_witness_tagged_union_int_float_complex_string.exit601: ; preds = %bucle_arc_release.exit901, %skip_dtor.i.i.i592
  store ptr %312, ptr @__bucle.src.5.items, align 8
  %325 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.98, i64 4)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.target, align 16
  store ptr %325, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8
  %326 = load ptr, ptr @__bucle.src.5.items, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i64 24, i1 false)
  %327 = load i64, ptr %4, align 8, !tbaa !27
  %328 = icmp eq i64 %327, 3
  br i1 %328, label %329, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit605

329:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit601
  %330 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %331 = load i64, ptr %330, align 8, !tbaa !29
  %332 = icmp eq i64 %331, 0
  br i1 %332, label %._crit_edge.thread, label %do_release.i.i.i606

._crit_edge.thread:                               ; preds = %329
  call void @buchar_list_remove_variant(ptr %326, ptr nonnull %4)
  br label %do_release.i.i.i623

__arc_elem_witness_tagged_union_int_float_complex_string.exit605: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit601
  call void @buchar_list_remove_variant(ptr %326, ptr nonnull %4)
  br label %do_release.i.i.i623

do_release.i.i.i606:                              ; preds = %329
  %333 = inttoptr i64 %331 to ptr
  %hdr.i.i.i603 = getelementptr i8, ptr %333, i64 -16
  %rc.i.i.i604 = load i64, ptr %hdr.i.i.i603, align 4
  %334 = add i64 %rc.i.i.i604, 1
  store i64 %334, ptr %hdr.i.i.i603, align 4
  call void @buchar_list_remove_variant(ptr %326, ptr nonnull %4)
  %hdr.i.i4.i607 = getelementptr i8, ptr %333, i64 -16
  %rc.i.i5.i608 = load i64, ptr %hdr.i.i4.i607, align 4
  %rc1.i.i.i609 = add i64 %rc.i.i5.i608, -1
  store i64 %rc1.i.i.i609, ptr %hdr.i.i4.i607, align 4
  %335 = icmp eq i64 %rc1.i.i.i609, 0
  br i1 %335, label %do_free.i.i.i610, label %do_release.i.i.i623

do_free.i.i.i610:                                 ; preds = %do_release.i.i.i606
  %tidp.i.i.i611 = getelementptr i8, ptr %333, i64 -8
  %tid.i.i.i612 = load i32, ptr %tidp.i.i.i611, align 4
  %336 = add i32 %tid.i.i.i612, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i.i.i614, label %skip_dtor.i.i.i613

lookup_desc.i.i.i614:                             ; preds = %do_free.i.i.i610
  %idx.i.i.i615 = zext nneg i32 %tid.i.i.i612 to i64
  %slot.i.i.i616 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i615
  %desc.i.i.i617 = load ptr, ptr %slot.i.i.i616, align 8
  %338 = icmp eq ptr %desc.i.i.i617, null
  br i1 %338, label %skip_dtor.i.i.i613, label %read_dtor.i.i.i618

read_dtor.i.i.i618:                               ; preds = %lookup_desc.i.i.i614
  %dtorp.i.i.i619 = getelementptr inbounds nuw i8, ptr %desc.i.i.i617, i64 16
  %dtor.i.i.i620 = load ptr, ptr %dtorp.i.i.i619, align 8
  %339 = icmp eq ptr %dtor.i.i.i620, null
  br i1 %339, label %skip_dtor.i.i.i613, label %call_dtor.i.i.i621

call_dtor.i.i.i621:                               ; preds = %read_dtor.i.i.i618
  tail call void %dtor.i.i.i620(ptr nonnull %333) #27
  br label %skip_dtor.i.i.i613

skip_dtor.i.i.i613:                               ; preds = %call_dtor.i.i.i621, %read_dtor.i.i.i618, %lookup_desc.i.i.i614, %do_free.i.i.i610
  tail call void @free(ptr %hdr.i.i4.i607)
  br label %do_release.i.i.i623

do_release.i.i.i623:                              ; preds = %._crit_edge.thread, %skip_dtor.i.i.i613, %do_release.i.i.i606, %__arc_elem_witness_tagged_union_int_float_complex_string.exit605
  %340 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.656, i64 4)
  %341 = load ptr, ptr @__bucle.src.5.items, align 8
  %342 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %343 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %343, align 8
  store i64 3, ptr %5, align 8
  store ptr %340, ptr %342, align 8
  call void @buchar_list_append(ptr %341, ptr nonnull %5)
  %hdr.i.i4.i624 = getelementptr i8, ptr %340, i64 -16
  %rc.i.i5.i625 = load i64, ptr %hdr.i.i4.i624, align 4
  %rc1.i.i.i626 = add i64 %rc.i.i5.i625, -1
  store i64 %rc1.i.i.i626, ptr %hdr.i.i4.i624, align 4
  %344 = icmp eq i64 %rc1.i.i.i626, 0
  br i1 %344, label %do_free.i.i.i627, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit639

do_free.i.i.i627:                                 ; preds = %do_release.i.i.i623
  %tidp.i.i.i628 = getelementptr i8, ptr %340, i64 -8
  %tid.i.i.i629 = load i32, ptr %tidp.i.i.i628, align 4
  %345 = add i32 %tid.i.i.i629, -1
  %346 = icmp ult i32 %345, 63
  br i1 %346, label %lookup_desc.i.i.i631, label %skip_dtor.i.i.i630

lookup_desc.i.i.i631:                             ; preds = %do_free.i.i.i627
  %idx.i.i.i632 = zext nneg i32 %tid.i.i.i629 to i64
  %slot.i.i.i633 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i632
  %desc.i.i.i634 = load ptr, ptr %slot.i.i.i633, align 8
  %347 = icmp eq ptr %desc.i.i.i634, null
  br i1 %347, label %skip_dtor.i.i.i630, label %read_dtor.i.i.i635

read_dtor.i.i.i635:                               ; preds = %lookup_desc.i.i.i631
  %dtorp.i.i.i636 = getelementptr inbounds nuw i8, ptr %desc.i.i.i634, i64 16
  %dtor.i.i.i637 = load ptr, ptr %dtorp.i.i.i636, align 8
  %348 = icmp eq ptr %dtor.i.i.i637, null
  br i1 %348, label %skip_dtor.i.i.i630, label %call_dtor.i.i.i638

call_dtor.i.i.i638:                               ; preds = %read_dtor.i.i.i635
  tail call void %dtor.i.i.i637(ptr nonnull %340) #27
  br label %skip_dtor.i.i.i630

skip_dtor.i.i.i630:                               ; preds = %call_dtor.i.i.i638, %read_dtor.i.i.i635, %lookup_desc.i.i.i631, %do_free.i.i.i627
  tail call void @free(ptr %hdr.i.i4.i624)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit639

__arc_elem_witness_tagged_union_int_float_complex_string.exit639: ; preds = %do_release.i.i.i623, %skip_dtor.i.i.i630
  %349 = load ptr, ptr @__bucle.src.5.items, align 8
  %350 = getelementptr inbounds nuw i8, ptr %349, i64 8
  %351 = load i64, ptr %350, align 8, !tbaa !33
  %352 = icmp sgt i64 %351, 0
  br i1 %352, label %buchar_list_addr.exit, label %353

353:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit639
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %351)
  unreachable

buchar_list_addr.exit:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit639
  %354 = load ptr, ptr %349, align 8, !tbaa !34
  %.not = icmp eq i64 %351, 1
  br i1 %.not, label %355, label %buchar_list_addr.exit640

355:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit640:                         ; preds = %buchar_list_addr.exit
  %356 = getelementptr inbounds nuw i8, ptr %349, i64 24
  %357 = load i64, ptr %356, align 8, !tbaa !35
  %358 = getelementptr inbounds i8, ptr %354, i64 %357
  %359 = icmp samesign ugt i64 %351, 2
  br i1 %359, label %buchar_list_addr.exit641, label %360

360:                                              ; preds = %buchar_list_addr.exit640
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit641:                         ; preds = %buchar_list_addr.exit640
  %.not939 = icmp eq i64 %351, 3
  br i1 %.not939, label %361, label %buchar_list_addr.exit642

361:                                              ; preds = %buchar_list_addr.exit641
  tail call fastcc void @buchar_list_oob(i64 noundef 3, i64 noundef 3)
  unreachable

buchar_list_addr.exit642:                         ; preds = %buchar_list_addr.exit641
  %362 = shl i64 %357, 1
  %363 = getelementptr inbounds i8, ptr %354, i64 %362
  %364 = mul i64 %357, 3
  %365 = getelementptr inbounds i8, ptr %354, i64 %364
  %366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %351) #27
  %putchar.i643 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %354)
  %putchar.i644 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %358)
  %putchar.i645 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %363)
  %putchar.i646 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %365)
  %putchar.i647 = tail call i32 @putchar(i32 10)
  %367 = load i64, ptr @__bucle.src.13.default_value, align 16, !tbaa !27
  %368 = icmp eq i64 %367, 3
  br i1 %368, label %369, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit664

369:                                              ; preds = %buchar_list_addr.exit642
  %370 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.default_value, i64 8), align 8, !tbaa !29
  %371 = inttoptr i64 %370 to ptr
  %372 = icmp eq i64 %370, 0
  br i1 %372, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit664, label %do_release.i.i.i648

do_release.i.i.i648:                              ; preds = %369
  %hdr.i.i4.i649 = getelementptr i8, ptr %371, i64 -16
  %rc.i.i5.i650 = load i64, ptr %hdr.i.i4.i649, align 4
  %rc1.i.i.i651 = add i64 %rc.i.i5.i650, -1
  store i64 %rc1.i.i.i651, ptr %hdr.i.i4.i649, align 4
  %373 = icmp eq i64 %rc1.i.i.i651, 0
  br i1 %373, label %do_free.i.i.i652, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit664

do_free.i.i.i652:                                 ; preds = %do_release.i.i.i648
  %tidp.i.i.i653 = getelementptr i8, ptr %371, i64 -8
  %tid.i.i.i654 = load i32, ptr %tidp.i.i.i653, align 4
  %374 = add i32 %tid.i.i.i654, -1
  %375 = icmp ult i32 %374, 63
  br i1 %375, label %lookup_desc.i.i.i656, label %skip_dtor.i.i.i655

lookup_desc.i.i.i656:                             ; preds = %do_free.i.i.i652
  %idx.i.i.i657 = zext nneg i32 %tid.i.i.i654 to i64
  %slot.i.i.i658 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i657
  %desc.i.i.i659 = load ptr, ptr %slot.i.i.i658, align 8
  %376 = icmp eq ptr %desc.i.i.i659, null
  br i1 %376, label %skip_dtor.i.i.i655, label %read_dtor.i.i.i660

read_dtor.i.i.i660:                               ; preds = %lookup_desc.i.i.i656
  %dtorp.i.i.i661 = getelementptr inbounds nuw i8, ptr %desc.i.i.i659, i64 16
  %dtor.i.i.i662 = load ptr, ptr %dtorp.i.i.i661, align 8
  %377 = icmp eq ptr %dtor.i.i.i662, null
  br i1 %377, label %skip_dtor.i.i.i655, label %call_dtor.i.i.i663

call_dtor.i.i.i663:                               ; preds = %read_dtor.i.i.i660
  tail call void %dtor.i.i.i662(ptr nonnull %371) #27
  br label %skip_dtor.i.i.i655

skip_dtor.i.i.i655:                               ; preds = %call_dtor.i.i.i663, %read_dtor.i.i.i660, %lookup_desc.i.i.i656, %do_free.i.i.i652
  tail call void @free(ptr %hdr.i.i4.i649)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit664

__arc_elem_witness_tagged_union_int_float_complex_string.exit664: ; preds = %buchar_list_addr.exit642, %369, %do_release.i.i.i648, %skip_dtor.i.i.i655
  %378 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %379 = icmp eq i64 %378, 3
  br i1 %379, label %380, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit681

380:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit664
  %381 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %382 = inttoptr i64 %381 to ptr
  %383 = icmp eq i64 %381, 0
  br i1 %383, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit681, label %do_release.i.i.i665

do_release.i.i.i665:                              ; preds = %380
  %hdr.i.i4.i666 = getelementptr i8, ptr %382, i64 -16
  %rc.i.i5.i667 = load i64, ptr %hdr.i.i4.i666, align 4
  %rc1.i.i.i668 = add i64 %rc.i.i5.i667, -1
  store i64 %rc1.i.i.i668, ptr %hdr.i.i4.i666, align 4
  %384 = icmp eq i64 %rc1.i.i.i668, 0
  br i1 %384, label %do_free.i.i.i669, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit681

do_free.i.i.i669:                                 ; preds = %do_release.i.i.i665
  %tidp.i.i.i670 = getelementptr i8, ptr %382, i64 -8
  %tid.i.i.i671 = load i32, ptr %tidp.i.i.i670, align 4
  %385 = add i32 %tid.i.i.i671, -1
  %386 = icmp ult i32 %385, 63
  br i1 %386, label %lookup_desc.i.i.i673, label %skip_dtor.i.i.i672

lookup_desc.i.i.i673:                             ; preds = %do_free.i.i.i669
  %idx.i.i.i674 = zext nneg i32 %tid.i.i.i671 to i64
  %slot.i.i.i675 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i674
  %desc.i.i.i676 = load ptr, ptr %slot.i.i.i675, align 8
  %387 = icmp eq ptr %desc.i.i.i676, null
  br i1 %387, label %skip_dtor.i.i.i672, label %read_dtor.i.i.i677

read_dtor.i.i.i677:                               ; preds = %lookup_desc.i.i.i673
  %dtorp.i.i.i678 = getelementptr inbounds nuw i8, ptr %desc.i.i.i676, i64 16
  %dtor.i.i.i679 = load ptr, ptr %dtorp.i.i.i678, align 8
  %388 = icmp eq ptr %dtor.i.i.i679, null
  br i1 %388, label %skip_dtor.i.i.i672, label %call_dtor.i.i.i680

call_dtor.i.i.i680:                               ; preds = %read_dtor.i.i.i677
  tail call void %dtor.i.i.i679(ptr nonnull %382) #27
  br label %skip_dtor.i.i.i672

skip_dtor.i.i.i672:                               ; preds = %call_dtor.i.i.i680, %read_dtor.i.i.i677, %lookup_desc.i.i.i673, %do_free.i.i.i669
  tail call void @free(ptr %hdr.i.i4.i666)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit681

__arc_elem_witness_tagged_union_int_float_complex_string.exit681: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit664, %380, %do_release.i.i.i665, %skip_dtor.i.i.i672
  %389 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !27
  %390 = icmp eq i64 %389, 3
  br i1 %390, label %391, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit698

391:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit681
  %392 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !29
  %393 = inttoptr i64 %392 to ptr
  %394 = icmp eq i64 %392, 0
  br i1 %394, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit698, label %do_release.i.i.i682

do_release.i.i.i682:                              ; preds = %391
  %hdr.i.i4.i683 = getelementptr i8, ptr %393, i64 -16
  %rc.i.i5.i684 = load i64, ptr %hdr.i.i4.i683, align 4
  %rc1.i.i.i685 = add i64 %rc.i.i5.i684, -1
  store i64 %rc1.i.i.i685, ptr %hdr.i.i4.i683, align 4
  %395 = icmp eq i64 %rc1.i.i.i685, 0
  br i1 %395, label %do_free.i.i.i686, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit698

do_free.i.i.i686:                                 ; preds = %do_release.i.i.i682
  %tidp.i.i.i687 = getelementptr i8, ptr %393, i64 -8
  %tid.i.i.i688 = load i32, ptr %tidp.i.i.i687, align 4
  %396 = add i32 %tid.i.i.i688, -1
  %397 = icmp ult i32 %396, 63
  br i1 %397, label %lookup_desc.i.i.i690, label %skip_dtor.i.i.i689

lookup_desc.i.i.i690:                             ; preds = %do_free.i.i.i686
  %idx.i.i.i691 = zext nneg i32 %tid.i.i.i688 to i64
  %slot.i.i.i692 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i691
  %desc.i.i.i693 = load ptr, ptr %slot.i.i.i692, align 8
  %398 = icmp eq ptr %desc.i.i.i693, null
  br i1 %398, label %skip_dtor.i.i.i689, label %read_dtor.i.i.i694

read_dtor.i.i.i694:                               ; preds = %lookup_desc.i.i.i690
  %dtorp.i.i.i695 = getelementptr inbounds nuw i8, ptr %desc.i.i.i693, i64 16
  %dtor.i.i.i696 = load ptr, ptr %dtorp.i.i.i695, align 8
  %399 = icmp eq ptr %dtor.i.i.i696, null
  br i1 %399, label %skip_dtor.i.i.i689, label %call_dtor.i.i.i697

call_dtor.i.i.i697:                               ; preds = %read_dtor.i.i.i694
  tail call void %dtor.i.i.i696(ptr nonnull %393) #27
  br label %skip_dtor.i.i.i689

skip_dtor.i.i.i689:                               ; preds = %call_dtor.i.i.i697, %read_dtor.i.i.i694, %lookup_desc.i.i.i690, %do_free.i.i.i686
  tail call void @free(ptr %hdr.i.i4.i683)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit698

__arc_elem_witness_tagged_union_int_float_complex_string.exit698: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit681, %391, %do_release.i.i.i682, %skip_dtor.i.i.i689
  %400 = load i64, ptr @__bucle.src.11.float_value, align 16, !tbaa !27
  %401 = icmp eq i64 %400, 3
  br i1 %401, label %402, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit715

402:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit698
  %403 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8, !tbaa !29
  %404 = inttoptr i64 %403 to ptr
  %405 = icmp eq i64 %403, 0
  br i1 %405, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit715, label %do_release.i.i.i699

do_release.i.i.i699:                              ; preds = %402
  %hdr.i.i4.i700 = getelementptr i8, ptr %404, i64 -16
  %rc.i.i5.i701 = load i64, ptr %hdr.i.i4.i700, align 4
  %rc1.i.i.i702 = add i64 %rc.i.i5.i701, -1
  store i64 %rc1.i.i.i702, ptr %hdr.i.i4.i700, align 4
  %406 = icmp eq i64 %rc1.i.i.i702, 0
  br i1 %406, label %do_free.i.i.i703, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit715

do_free.i.i.i703:                                 ; preds = %do_release.i.i.i699
  %tidp.i.i.i704 = getelementptr i8, ptr %404, i64 -8
  %tid.i.i.i705 = load i32, ptr %tidp.i.i.i704, align 4
  %407 = add i32 %tid.i.i.i705, -1
  %408 = icmp ult i32 %407, 63
  br i1 %408, label %lookup_desc.i.i.i707, label %skip_dtor.i.i.i706

lookup_desc.i.i.i707:                             ; preds = %do_free.i.i.i703
  %idx.i.i.i708 = zext nneg i32 %tid.i.i.i705 to i64
  %slot.i.i.i709 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i708
  %desc.i.i.i710 = load ptr, ptr %slot.i.i.i709, align 8
  %409 = icmp eq ptr %desc.i.i.i710, null
  br i1 %409, label %skip_dtor.i.i.i706, label %read_dtor.i.i.i711

read_dtor.i.i.i711:                               ; preds = %lookup_desc.i.i.i707
  %dtorp.i.i.i712 = getelementptr inbounds nuw i8, ptr %desc.i.i.i710, i64 16
  %dtor.i.i.i713 = load ptr, ptr %dtorp.i.i.i712, align 8
  %410 = icmp eq ptr %dtor.i.i.i713, null
  br i1 %410, label %skip_dtor.i.i.i706, label %call_dtor.i.i.i714

call_dtor.i.i.i714:                               ; preds = %read_dtor.i.i.i711
  tail call void %dtor.i.i.i713(ptr nonnull %404) #27
  br label %skip_dtor.i.i.i706

skip_dtor.i.i.i706:                               ; preds = %call_dtor.i.i.i714, %read_dtor.i.i.i711, %lookup_desc.i.i.i707, %do_free.i.i.i703
  tail call void @free(ptr %hdr.i.i4.i700)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit715

__arc_elem_witness_tagged_union_int_float_complex_string.exit715: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit698, %402, %do_release.i.i.i699, %skip_dtor.i.i.i706
  %411 = load i64, ptr @__bucle.src.13.complex_value, align 16, !tbaa !27
  %412 = icmp eq i64 %411, 3
  br i1 %412, label %413, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit732

413:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit715
  %414 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8, !tbaa !29
  %415 = inttoptr i64 %414 to ptr
  %416 = icmp eq i64 %414, 0
  br i1 %416, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit732, label %do_release.i.i.i716

do_release.i.i.i716:                              ; preds = %413
  %hdr.i.i4.i717 = getelementptr i8, ptr %415, i64 -16
  %rc.i.i5.i718 = load i64, ptr %hdr.i.i4.i717, align 4
  %rc1.i.i.i719 = add i64 %rc.i.i5.i718, -1
  store i64 %rc1.i.i.i719, ptr %hdr.i.i4.i717, align 4
  %417 = icmp eq i64 %rc1.i.i.i719, 0
  br i1 %417, label %do_free.i.i.i720, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit732

do_free.i.i.i720:                                 ; preds = %do_release.i.i.i716
  %tidp.i.i.i721 = getelementptr i8, ptr %415, i64 -8
  %tid.i.i.i722 = load i32, ptr %tidp.i.i.i721, align 4
  %418 = add i32 %tid.i.i.i722, -1
  %419 = icmp ult i32 %418, 63
  br i1 %419, label %lookup_desc.i.i.i724, label %skip_dtor.i.i.i723

lookup_desc.i.i.i724:                             ; preds = %do_free.i.i.i720
  %idx.i.i.i725 = zext nneg i32 %tid.i.i.i722 to i64
  %slot.i.i.i726 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i725
  %desc.i.i.i727 = load ptr, ptr %slot.i.i.i726, align 8
  %420 = icmp eq ptr %desc.i.i.i727, null
  br i1 %420, label %skip_dtor.i.i.i723, label %read_dtor.i.i.i728

read_dtor.i.i.i728:                               ; preds = %lookup_desc.i.i.i724
  %dtorp.i.i.i729 = getelementptr inbounds nuw i8, ptr %desc.i.i.i727, i64 16
  %dtor.i.i.i730 = load ptr, ptr %dtorp.i.i.i729, align 8
  %421 = icmp eq ptr %dtor.i.i.i730, null
  br i1 %421, label %skip_dtor.i.i.i723, label %call_dtor.i.i.i731

call_dtor.i.i.i731:                               ; preds = %read_dtor.i.i.i728
  tail call void %dtor.i.i.i730(ptr nonnull %415) #27
  br label %skip_dtor.i.i.i723

skip_dtor.i.i.i723:                               ; preds = %call_dtor.i.i.i731, %read_dtor.i.i.i728, %lookup_desc.i.i.i724, %do_free.i.i.i720
  tail call void @free(ptr %hdr.i.i4.i717)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit732

__arc_elem_witness_tagged_union_int_float_complex_string.exit732: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit715, %413, %do_release.i.i.i716, %skip_dtor.i.i.i723
  %422 = load i64, ptr @__bucle.src.12.string_value, align 16, !tbaa !27
  %423 = icmp eq i64 %422, 3
  br i1 %423, label %424, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit749

424:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit732
  %425 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8, !tbaa !29
  %426 = inttoptr i64 %425 to ptr
  %427 = icmp eq i64 %425, 0
  br i1 %427, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit749, label %do_release.i.i.i733

do_release.i.i.i733:                              ; preds = %424
  %hdr.i.i4.i734 = getelementptr i8, ptr %426, i64 -16
  %rc.i.i5.i735 = load i64, ptr %hdr.i.i4.i734, align 4
  %rc1.i.i.i736 = add i64 %rc.i.i5.i735, -1
  store i64 %rc1.i.i.i736, ptr %hdr.i.i4.i734, align 4
  %428 = icmp eq i64 %rc1.i.i.i736, 0
  br i1 %428, label %do_free.i.i.i737, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit749

do_free.i.i.i737:                                 ; preds = %do_release.i.i.i733
  %tidp.i.i.i738 = getelementptr i8, ptr %426, i64 -8
  %tid.i.i.i739 = load i32, ptr %tidp.i.i.i738, align 4
  %429 = add i32 %tid.i.i.i739, -1
  %430 = icmp ult i32 %429, 63
  br i1 %430, label %lookup_desc.i.i.i741, label %skip_dtor.i.i.i740

lookup_desc.i.i.i741:                             ; preds = %do_free.i.i.i737
  %idx.i.i.i742 = zext nneg i32 %tid.i.i.i739 to i64
  %slot.i.i.i743 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i742
  %desc.i.i.i744 = load ptr, ptr %slot.i.i.i743, align 8
  %431 = icmp eq ptr %desc.i.i.i744, null
  br i1 %431, label %skip_dtor.i.i.i740, label %read_dtor.i.i.i745

read_dtor.i.i.i745:                               ; preds = %lookup_desc.i.i.i741
  %dtorp.i.i.i746 = getelementptr inbounds nuw i8, ptr %desc.i.i.i744, i64 16
  %dtor.i.i.i747 = load ptr, ptr %dtorp.i.i.i746, align 8
  %432 = icmp eq ptr %dtor.i.i.i747, null
  br i1 %432, label %skip_dtor.i.i.i740, label %call_dtor.i.i.i748

call_dtor.i.i.i748:                               ; preds = %read_dtor.i.i.i745
  tail call void %dtor.i.i.i747(ptr nonnull %426) #27
  br label %skip_dtor.i.i.i740

skip_dtor.i.i.i740:                               ; preds = %call_dtor.i.i.i748, %read_dtor.i.i.i745, %lookup_desc.i.i.i741, %do_free.i.i.i737
  tail call void @free(ptr %hdr.i.i4.i734)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit749

__arc_elem_witness_tagged_union_int_float_complex_string.exit749: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit732, %424, %do_release.i.i.i733, %skip_dtor.i.i.i740
  %433 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %434 = icmp eq i64 %433, 3
  br i1 %434, label %435, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit766

435:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit749
  %436 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %437 = inttoptr i64 %436 to ptr
  %438 = icmp eq i64 %436, 0
  br i1 %438, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit766, label %do_release.i.i.i750

do_release.i.i.i750:                              ; preds = %435
  %hdr.i.i4.i751 = getelementptr i8, ptr %437, i64 -16
  %rc.i.i5.i752 = load i64, ptr %hdr.i.i4.i751, align 4
  %rc1.i.i.i753 = add i64 %rc.i.i5.i752, -1
  store i64 %rc1.i.i.i753, ptr %hdr.i.i4.i751, align 4
  %439 = icmp eq i64 %rc1.i.i.i753, 0
  br i1 %439, label %do_free.i.i.i754, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit766

do_free.i.i.i754:                                 ; preds = %do_release.i.i.i750
  %tidp.i.i.i755 = getelementptr i8, ptr %437, i64 -8
  %tid.i.i.i756 = load i32, ptr %tidp.i.i.i755, align 4
  %440 = add i32 %tid.i.i.i756, -1
  %441 = icmp ult i32 %440, 63
  br i1 %441, label %lookup_desc.i.i.i758, label %skip_dtor.i.i.i757

lookup_desc.i.i.i758:                             ; preds = %do_free.i.i.i754
  %idx.i.i.i759 = zext nneg i32 %tid.i.i.i756 to i64
  %slot.i.i.i760 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i759
  %desc.i.i.i761 = load ptr, ptr %slot.i.i.i760, align 8
  %442 = icmp eq ptr %desc.i.i.i761, null
  br i1 %442, label %skip_dtor.i.i.i757, label %read_dtor.i.i.i762

read_dtor.i.i.i762:                               ; preds = %lookup_desc.i.i.i758
  %dtorp.i.i.i763 = getelementptr inbounds nuw i8, ptr %desc.i.i.i761, i64 16
  %dtor.i.i.i764 = load ptr, ptr %dtorp.i.i.i763, align 8
  %443 = icmp eq ptr %dtor.i.i.i764, null
  br i1 %443, label %skip_dtor.i.i.i757, label %call_dtor.i.i.i765

call_dtor.i.i.i765:                               ; preds = %read_dtor.i.i.i762
  tail call void %dtor.i.i.i764(ptr nonnull %437) #27
  br label %skip_dtor.i.i.i757

skip_dtor.i.i.i757:                               ; preds = %call_dtor.i.i.i765, %read_dtor.i.i.i762, %lookup_desc.i.i.i758, %do_free.i.i.i754
  tail call void @free(ptr %hdr.i.i4.i751)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit766

__arc_elem_witness_tagged_union_int_float_complex_string.exit766: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit749, %435, %do_release.i.i.i750, %skip_dtor.i.i.i757
  %444 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %445 = icmp eq i64 %444, 3
  br i1 %445, label %446, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit783

446:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit766
  %447 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %448 = inttoptr i64 %447 to ptr
  %449 = icmp eq i64 %447, 0
  br i1 %449, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit783, label %do_release.i.i.i767

do_release.i.i.i767:                              ; preds = %446
  %hdr.i.i4.i768 = getelementptr i8, ptr %448, i64 -16
  %rc.i.i5.i769 = load i64, ptr %hdr.i.i4.i768, align 4
  %rc1.i.i.i770 = add i64 %rc.i.i5.i769, -1
  store i64 %rc1.i.i.i770, ptr %hdr.i.i4.i768, align 4
  %450 = icmp eq i64 %rc1.i.i.i770, 0
  br i1 %450, label %do_free.i.i.i771, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit783

do_free.i.i.i771:                                 ; preds = %do_release.i.i.i767
  %tidp.i.i.i772 = getelementptr i8, ptr %448, i64 -8
  %tid.i.i.i773 = load i32, ptr %tidp.i.i.i772, align 4
  %451 = add i32 %tid.i.i.i773, -1
  %452 = icmp ult i32 %451, 63
  br i1 %452, label %lookup_desc.i.i.i775, label %skip_dtor.i.i.i774

lookup_desc.i.i.i775:                             ; preds = %do_free.i.i.i771
  %idx.i.i.i776 = zext nneg i32 %tid.i.i.i773 to i64
  %slot.i.i.i777 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i776
  %desc.i.i.i778 = load ptr, ptr %slot.i.i.i777, align 8
  %453 = icmp eq ptr %desc.i.i.i778, null
  br i1 %453, label %skip_dtor.i.i.i774, label %read_dtor.i.i.i779

read_dtor.i.i.i779:                               ; preds = %lookup_desc.i.i.i775
  %dtorp.i.i.i780 = getelementptr inbounds nuw i8, ptr %desc.i.i.i778, i64 16
  %dtor.i.i.i781 = load ptr, ptr %dtorp.i.i.i780, align 8
  %454 = icmp eq ptr %dtor.i.i.i781, null
  br i1 %454, label %skip_dtor.i.i.i774, label %call_dtor.i.i.i782

call_dtor.i.i.i782:                               ; preds = %read_dtor.i.i.i779
  tail call void %dtor.i.i.i781(ptr nonnull %448) #27
  br label %skip_dtor.i.i.i774

skip_dtor.i.i.i774:                               ; preds = %call_dtor.i.i.i782, %read_dtor.i.i.i779, %lookup_desc.i.i.i775, %do_free.i.i.i771
  tail call void @free(ptr %hdr.i.i4.i768)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit783

__arc_elem_witness_tagged_union_int_float_complex_string.exit783: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit766, %446, %do_release.i.i.i767, %skip_dtor.i.i.i774
  %455 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !27
  %456 = icmp eq i64 %455, 3
  br i1 %456, label %457, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit800

457:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit783
  %458 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8, !tbaa !29
  %459 = inttoptr i64 %458 to ptr
  %460 = icmp eq i64 %458, 0
  br i1 %460, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit800, label %do_release.i.i.i784

do_release.i.i.i784:                              ; preds = %457
  %hdr.i.i4.i785 = getelementptr i8, ptr %459, i64 -16
  %rc.i.i5.i786 = load i64, ptr %hdr.i.i4.i785, align 4
  %rc1.i.i.i787 = add i64 %rc.i.i5.i786, -1
  store i64 %rc1.i.i.i787, ptr %hdr.i.i4.i785, align 4
  %461 = icmp eq i64 %rc1.i.i.i787, 0
  br i1 %461, label %do_free.i.i.i788, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit800

do_free.i.i.i788:                                 ; preds = %do_release.i.i.i784
  %tidp.i.i.i789 = getelementptr i8, ptr %459, i64 -8
  %tid.i.i.i790 = load i32, ptr %tidp.i.i.i789, align 4
  %462 = add i32 %tid.i.i.i790, -1
  %463 = icmp ult i32 %462, 63
  br i1 %463, label %lookup_desc.i.i.i792, label %skip_dtor.i.i.i791

lookup_desc.i.i.i792:                             ; preds = %do_free.i.i.i788
  %idx.i.i.i793 = zext nneg i32 %tid.i.i.i790 to i64
  %slot.i.i.i794 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i793
  %desc.i.i.i795 = load ptr, ptr %slot.i.i.i794, align 8
  %464 = icmp eq ptr %desc.i.i.i795, null
  br i1 %464, label %skip_dtor.i.i.i791, label %read_dtor.i.i.i796

read_dtor.i.i.i796:                               ; preds = %lookup_desc.i.i.i792
  %dtorp.i.i.i797 = getelementptr inbounds nuw i8, ptr %desc.i.i.i795, i64 16
  %dtor.i.i.i798 = load ptr, ptr %dtorp.i.i.i797, align 8
  %465 = icmp eq ptr %dtor.i.i.i798, null
  br i1 %465, label %skip_dtor.i.i.i791, label %call_dtor.i.i.i799

call_dtor.i.i.i799:                               ; preds = %read_dtor.i.i.i796
  tail call void %dtor.i.i.i798(ptr nonnull %459) #27
  br label %skip_dtor.i.i.i791

skip_dtor.i.i.i791:                               ; preds = %call_dtor.i.i.i799, %read_dtor.i.i.i796, %lookup_desc.i.i.i792, %do_free.i.i.i788
  tail call void @free(ptr %hdr.i.i4.i785)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit800

__arc_elem_witness_tagged_union_int_float_complex_string.exit800: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit783, %457, %do_release.i.i.i784, %skip_dtor.i.i.i791
  %466 = load i64, ptr @__bucle.src.12.record_value, align 16, !tbaa !27
  %467 = icmp eq i64 %466, 3
  br i1 %467, label %468, label %__arc_elem_witness_holder.exit

468:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit800
  %469 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8, !tbaa !29
  %470 = inttoptr i64 %469 to ptr
  %471 = icmp eq i64 %469, 0
  br i1 %471, label %__arc_elem_witness_holder.exit, label %do_release.i.i.i801

do_release.i.i.i801:                              ; preds = %468
  %hdr.i.i4.i802 = getelementptr i8, ptr %470, i64 -16
  %rc.i.i5.i803 = load i64, ptr %hdr.i.i4.i802, align 4
  %rc1.i.i.i804 = add i64 %rc.i.i5.i803, -1
  store i64 %rc1.i.i.i804, ptr %hdr.i.i4.i802, align 4
  %472 = icmp eq i64 %rc1.i.i.i804, 0
  br i1 %472, label %do_free.i.i.i805, label %__arc_elem_witness_holder.exit

do_free.i.i.i805:                                 ; preds = %do_release.i.i.i801
  %tidp.i.i.i806 = getelementptr i8, ptr %470, i64 -8
  %tid.i.i.i807 = load i32, ptr %tidp.i.i.i806, align 4
  %473 = add i32 %tid.i.i.i807, -1
  %474 = icmp ult i32 %473, 63
  br i1 %474, label %lookup_desc.i.i.i809, label %skip_dtor.i.i.i808

lookup_desc.i.i.i809:                             ; preds = %do_free.i.i.i805
  %idx.i.i.i810 = zext nneg i32 %tid.i.i.i807 to i64
  %slot.i.i.i811 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i810
  %desc.i.i.i812 = load ptr, ptr %slot.i.i.i811, align 8
  %475 = icmp eq ptr %desc.i.i.i812, null
  br i1 %475, label %skip_dtor.i.i.i808, label %read_dtor.i.i.i813

read_dtor.i.i.i813:                               ; preds = %lookup_desc.i.i.i809
  %dtorp.i.i.i814 = getelementptr inbounds nuw i8, ptr %desc.i.i.i812, i64 16
  %dtor.i.i.i815 = load ptr, ptr %dtorp.i.i.i814, align 8
  %476 = icmp eq ptr %dtor.i.i.i815, null
  br i1 %476, label %skip_dtor.i.i.i808, label %call_dtor.i.i.i816

call_dtor.i.i.i816:                               ; preds = %read_dtor.i.i.i813
  tail call void %dtor.i.i.i815(ptr nonnull %470) #27
  br label %skip_dtor.i.i.i808

skip_dtor.i.i.i808:                               ; preds = %call_dtor.i.i.i816, %read_dtor.i.i.i813, %lookup_desc.i.i.i809, %do_free.i.i.i805
  tail call void @free(ptr %hdr.i.i4.i802)
  br label %__arc_elem_witness_holder.exit

__arc_elem_witness_holder.exit:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit800, %468, %do_release.i.i.i801, %skip_dtor.i.i.i808
  %477 = load i64, ptr @__bucle.src.11.tuple_value, align 16, !tbaa !27
  %478 = icmp eq i64 %477, 3
  br i1 %478, label %479, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

479:                                              ; preds = %__arc_elem_witness_holder.exit
  %480 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8, !tbaa !29
  %481 = inttoptr i64 %480 to ptr
  %482 = icmp eq i64 %480, 0
  br i1 %482, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, label %do_release.i.i.i817

do_release.i.i.i817:                              ; preds = %479
  %hdr.i.i4.i818 = getelementptr i8, ptr %481, i64 -16
  %rc.i.i5.i819 = load i64, ptr %hdr.i.i4.i818, align 4
  %rc1.i.i.i820 = add i64 %rc.i.i5.i819, -1
  store i64 %rc1.i.i.i820, ptr %hdr.i.i4.i818, align 4
  %483 = icmp eq i64 %rc1.i.i.i820, 0
  br i1 %483, label %do_free.i.i.i821, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

do_free.i.i.i821:                                 ; preds = %do_release.i.i.i817
  %tidp.i.i.i822 = getelementptr i8, ptr %481, i64 -8
  %tid.i.i.i823 = load i32, ptr %tidp.i.i.i822, align 4
  %484 = add i32 %tid.i.i.i823, -1
  %485 = icmp ult i32 %484, 63
  br i1 %485, label %lookup_desc.i.i.i825, label %skip_dtor.i.i.i824

lookup_desc.i.i.i825:                             ; preds = %do_free.i.i.i821
  %idx.i.i.i826 = zext nneg i32 %tid.i.i.i823 to i64
  %slot.i.i.i827 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i826
  %desc.i.i.i828 = load ptr, ptr %slot.i.i.i827, align 8
  %486 = icmp eq ptr %desc.i.i.i828, null
  br i1 %486, label %skip_dtor.i.i.i824, label %read_dtor.i.i.i829

read_dtor.i.i.i829:                               ; preds = %lookup_desc.i.i.i825
  %dtorp.i.i.i830 = getelementptr inbounds nuw i8, ptr %desc.i.i.i828, i64 16
  %dtor.i.i.i831 = load ptr, ptr %dtorp.i.i.i830, align 8
  %487 = icmp eq ptr %dtor.i.i.i831, null
  br i1 %487, label %skip_dtor.i.i.i824, label %call_dtor.i.i.i832

call_dtor.i.i.i832:                               ; preds = %read_dtor.i.i.i829
  tail call void %dtor.i.i.i831(ptr nonnull %481) #27
  br label %skip_dtor.i.i.i824

skip_dtor.i.i.i824:                               ; preds = %call_dtor.i.i.i832, %read_dtor.i.i.i829, %lookup_desc.i.i.i825, %do_free.i.i.i821
  tail call void @free(ptr %hdr.i.i4.i818)
  br label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit: ; preds = %__arc_elem_witness_holder.exit, %479, %do_release.i.i.i817, %skip_dtor.i.i.i824
  %488 = load i64, ptr @__bucle.src.13.tuple_payload, align 16, !tbaa !27
  %489 = icmp eq i64 %488, 3
  br i1 %489, label %490, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit849

490:                                              ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit
  %491 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8, !tbaa !29
  %492 = inttoptr i64 %491 to ptr
  %493 = icmp eq i64 %491, 0
  br i1 %493, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit849, label %do_release.i.i.i833

do_release.i.i.i833:                              ; preds = %490
  %hdr.i.i4.i834 = getelementptr i8, ptr %492, i64 -16
  %rc.i.i5.i835 = load i64, ptr %hdr.i.i4.i834, align 4
  %rc1.i.i.i836 = add i64 %rc.i.i5.i835, -1
  store i64 %rc1.i.i.i836, ptr %hdr.i.i4.i834, align 4
  %494 = icmp eq i64 %rc1.i.i.i836, 0
  br i1 %494, label %do_free.i.i.i837, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit849

do_free.i.i.i837:                                 ; preds = %do_release.i.i.i833
  %tidp.i.i.i838 = getelementptr i8, ptr %492, i64 -8
  %tid.i.i.i839 = load i32, ptr %tidp.i.i.i838, align 4
  %495 = add i32 %tid.i.i.i839, -1
  %496 = icmp ult i32 %495, 63
  br i1 %496, label %lookup_desc.i.i.i841, label %skip_dtor.i.i.i840

lookup_desc.i.i.i841:                             ; preds = %do_free.i.i.i837
  %idx.i.i.i842 = zext nneg i32 %tid.i.i.i839 to i64
  %slot.i.i.i843 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i842
  %desc.i.i.i844 = load ptr, ptr %slot.i.i.i843, align 8
  %497 = icmp eq ptr %desc.i.i.i844, null
  br i1 %497, label %skip_dtor.i.i.i840, label %read_dtor.i.i.i845

read_dtor.i.i.i845:                               ; preds = %lookup_desc.i.i.i841
  %dtorp.i.i.i846 = getelementptr inbounds nuw i8, ptr %desc.i.i.i844, i64 16
  %dtor.i.i.i847 = load ptr, ptr %dtorp.i.i.i846, align 8
  %498 = icmp eq ptr %dtor.i.i.i847, null
  br i1 %498, label %skip_dtor.i.i.i840, label %call_dtor.i.i.i848

call_dtor.i.i.i848:                               ; preds = %read_dtor.i.i.i845
  tail call void %dtor.i.i.i847(ptr nonnull %492) #27
  br label %skip_dtor.i.i.i840

skip_dtor.i.i.i840:                               ; preds = %call_dtor.i.i.i848, %read_dtor.i.i.i845, %lookup_desc.i.i.i841, %do_free.i.i.i837
  tail call void @free(ptr %hdr.i.i4.i834)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit849

__arc_elem_witness_tagged_union_int_float_complex_string.exit849: ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, %490, %do_release.i.i.i833, %skip_dtor.i.i.i840
  tail call void @__arc_elem_witness_array_tagged_union_int_float_complex_string_4(i64 2, ptr nonnull @__bucle.src.6.values)
  %499 = load ptr, ptr @__bucle.src.5.items, align 8
  %500 = icmp eq ptr %499, null
  br i1 %500, label %bucle_arc_release.exit866, label %do_release.i850

do_release.i850:                                  ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit849
  %hdr.i851 = getelementptr i8, ptr %499, i64 -16
  %rc.i852 = load i64, ptr %hdr.i851, align 4
  %rc1.i853 = add i64 %rc.i852, -1
  store i64 %rc1.i853, ptr %hdr.i851, align 4
  %501 = icmp eq i64 %rc1.i853, 0
  br i1 %501, label %do_free.i854, label %bucle_arc_release.exit866

do_free.i854:                                     ; preds = %do_release.i850
  %tidp.i855 = getelementptr i8, ptr %499, i64 -8
  %tid.i856 = load i32, ptr %tidp.i855, align 4
  %502 = add i32 %tid.i856, -1
  %503 = icmp ult i32 %502, 63
  br i1 %503, label %lookup_desc.i858, label %skip_dtor.i857

lookup_desc.i858:                                 ; preds = %do_free.i854
  %idx.i859 = zext nneg i32 %tid.i856 to i64
  %slot.i860 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i859
  %desc.i861 = load ptr, ptr %slot.i860, align 8
  %504 = icmp eq ptr %desc.i861, null
  br i1 %504, label %skip_dtor.i857, label %read_dtor.i862

read_dtor.i862:                                   ; preds = %lookup_desc.i858
  %dtorp.i863 = getelementptr inbounds nuw i8, ptr %desc.i861, i64 16
  %dtor.i864 = load ptr, ptr %dtorp.i863, align 8
  %505 = icmp eq ptr %dtor.i864, null
  br i1 %505, label %skip_dtor.i857, label %call_dtor.i865

call_dtor.i865:                                   ; preds = %read_dtor.i862
  tail call void %dtor.i864(ptr nonnull %499)
  br label %skip_dtor.i857

skip_dtor.i857:                                   ; preds = %call_dtor.i865, %read_dtor.i862, %lookup_desc.i858, %do_free.i854
  tail call void @free(ptr %hdr.i851)
  br label %bucle_arc_release.exit866

bucle_arc_release.exit866:                        ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit849, %do_release.i850, %skip_dtor.i857
  %506 = load i64, ptr @__bucle.src.6.target, align 16, !tbaa !27
  %507 = icmp eq i64 %506, 3
  br i1 %507, label %508, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit883

508:                                              ; preds = %bucle_arc_release.exit866
  %509 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8, !tbaa !29
  %510 = inttoptr i64 %509 to ptr
  %511 = icmp eq i64 %509, 0
  br i1 %511, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit883, label %do_release.i.i.i867

do_release.i.i.i867:                              ; preds = %508
  %hdr.i.i4.i868 = getelementptr i8, ptr %510, i64 -16
  %rc.i.i5.i869 = load i64, ptr %hdr.i.i4.i868, align 4
  %rc1.i.i.i870 = add i64 %rc.i.i5.i869, -1
  store i64 %rc1.i.i.i870, ptr %hdr.i.i4.i868, align 4
  %512 = icmp eq i64 %rc1.i.i.i870, 0
  br i1 %512, label %do_free.i.i.i871, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit883

do_free.i.i.i871:                                 ; preds = %do_release.i.i.i867
  %tidp.i.i.i872 = getelementptr i8, ptr %510, i64 -8
  %tid.i.i.i873 = load i32, ptr %tidp.i.i.i872, align 4
  %513 = add i32 %tid.i.i.i873, -1
  %514 = icmp ult i32 %513, 63
  br i1 %514, label %lookup_desc.i.i.i875, label %skip_dtor.i.i.i874

lookup_desc.i.i.i875:                             ; preds = %do_free.i.i.i871
  %idx.i.i.i876 = zext nneg i32 %tid.i.i.i873 to i64
  %slot.i.i.i877 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i876
  %desc.i.i.i878 = load ptr, ptr %slot.i.i.i877, align 8
  %515 = icmp eq ptr %desc.i.i.i878, null
  br i1 %515, label %skip_dtor.i.i.i874, label %read_dtor.i.i.i879

read_dtor.i.i.i879:                               ; preds = %lookup_desc.i.i.i875
  %dtorp.i.i.i880 = getelementptr inbounds nuw i8, ptr %desc.i.i.i878, i64 16
  %dtor.i.i.i881 = load ptr, ptr %dtorp.i.i.i880, align 8
  %516 = icmp eq ptr %dtor.i.i.i881, null
  br i1 %516, label %skip_dtor.i.i.i874, label %call_dtor.i.i.i882

call_dtor.i.i.i882:                               ; preds = %read_dtor.i.i.i879
  tail call void %dtor.i.i.i881(ptr nonnull %510) #27
  br label %skip_dtor.i.i.i874

skip_dtor.i.i.i874:                               ; preds = %call_dtor.i.i.i882, %read_dtor.i.i.i879, %lookup_desc.i.i.i875, %do_free.i.i.i871
  tail call void @free(ptr %hdr.i.i4.i868)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit883

__arc_elem_witness_tagged_union_int_float_complex_string.exit883: ; preds = %bucle_arc_release.exit866, %508, %do_release.i.i.i867, %skip_dtor.i.i.i874
  ret i64 0

variant.match.otherwise.20:                       ; preds = %bucle_arc_release.exit505
  %517 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.437, i64 8)
  %518 = getelementptr inbounds nuw i8, ptr %517, i64 16
  %519 = load ptr, ptr %518, align 8, !tbaa !22
  %520 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %519) #27
  %putchar.i884 = tail call i32 @putchar(i32 10)
  %hdr.i886 = getelementptr i8, ptr %517, i64 -16
  %rc.i887 = load i64, ptr %hdr.i886, align 8
  %rc1.i888 = add i64 %rc.i887, -1
  store i64 %rc1.i888, ptr %hdr.i886, align 8
  %521 = icmp eq i64 %rc1.i888, 0
  br i1 %521, label %do_free.i889, label %bucle_arc_release.exit901

do_free.i889:                                     ; preds = %variant.match.otherwise.20
  %tidp.i890 = getelementptr i8, ptr %517, i64 -8
  %tid.i891 = load i32, ptr %tidp.i890, align 4
  %522 = add i32 %tid.i891, -1
  %523 = icmp ult i32 %522, 63
  br i1 %523, label %lookup_desc.i893, label %bucle_arc_release.exit901.sink.split

lookup_desc.i893:                                 ; preds = %do_free.i889
  %idx.i894 = zext nneg i32 %tid.i891 to i64
  %slot.i895 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i894
  %desc.i896 = load ptr, ptr %slot.i895, align 8
  %524 = icmp eq ptr %desc.i896, null
  br i1 %524, label %bucle_arc_release.exit901.sink.split, label %read_dtor.i897

read_dtor.i897:                                   ; preds = %lookup_desc.i893
  %dtorp.i898 = getelementptr inbounds nuw i8, ptr %desc.i896, i64 16
  %dtor.i899 = load ptr, ptr %dtorp.i898, align 8
  %525 = icmp eq ptr %dtor.i899, null
  br i1 %525, label %bucle_arc_release.exit901.sink.split, label %call_dtor.i900

call_dtor.i900:                                   ; preds = %read_dtor.i897
  tail call void %dtor.i899(ptr nonnull %517)
  br label %bucle_arc_release.exit901.sink.split

variant.match.body.22:                            ; preds = %bucle_arc_release.exit505
  %526 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  %527 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.433, i64 10)
  %528 = getelementptr inbounds nuw i8, ptr %527, i64 16
  %529 = load ptr, ptr %528, align 8, !tbaa !22
  %530 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %529) #27
  %putchar.i902 = tail call i32 @putchar(i32 32)
  %531 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %526) #27
  %putchar.i903 = tail call i32 @putchar(i32 10)
  %hdr.i905 = getelementptr i8, ptr %527, i64 -16
  %rc.i906 = load i64, ptr %hdr.i905, align 8
  %rc1.i907 = add i64 %rc.i906, -1
  store i64 %rc1.i907, ptr %hdr.i905, align 8
  %532 = icmp eq i64 %rc1.i907, 0
  br i1 %532, label %do_free.i908, label %bucle_arc_release.exit901

do_free.i908:                                     ; preds = %variant.match.body.22
  %tidp.i909 = getelementptr i8, ptr %527, i64 -8
  %tid.i910 = load i32, ptr %tidp.i909, align 4
  %533 = add i32 %tid.i910, -1
  %534 = icmp ult i32 %533, 63
  br i1 %534, label %lookup_desc.i912, label %bucle_arc_release.exit901.sink.split

lookup_desc.i912:                                 ; preds = %do_free.i908
  %idx.i913 = zext nneg i32 %tid.i910 to i64
  %slot.i914 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i913
  %desc.i915 = load ptr, ptr %slot.i914, align 8
  %535 = icmp eq ptr %desc.i915, null
  br i1 %535, label %bucle_arc_release.exit901.sink.split, label %read_dtor.i916

read_dtor.i916:                                   ; preds = %lookup_desc.i912
  %dtorp.i917 = getelementptr inbounds nuw i8, ptr %desc.i915, i64 16
  %dtor.i918 = load ptr, ptr %dtorp.i917, align 8
  %536 = icmp eq ptr %dtor.i918, null
  br i1 %536, label %bucle_arc_release.exit901.sink.split, label %call_dtor.i919

call_dtor.i919:                                   ; preds = %read_dtor.i916
  tail call void %dtor.i918(ptr nonnull %527)
  br label %bucle_arc_release.exit901.sink.split
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define void @__bucle.src.4.echo(ptr writeonly captures(none) initializes((0, 24)) %0, ptr readonly captures(none) %1) local_unnamed_addr #1 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %.sroa.0.0.copyload = load i64, ptr %1, align 1
  %.sroa.3.0..sroa_idx = getelementptr inbounds nuw i8, ptr %1, i64 8
  %.sroa.3.0.copyload = load i64, ptr %.sroa.3.0..sroa_idx, align 1
  %.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %1, i64 16
  %.sroa.4.0.copyload = load i64, ptr %.sroa.4.0..sroa_idx, align 1
  store i64 %.sroa.0.0.copyload, ptr %0, align 1
  %.sroa.3.0..sroa_idx2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %.sroa.3.0.copyload, ptr %.sroa.3.0..sroa_idx2, align 1
  %.sroa.4.0..sroa_idx4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %.sroa.4.0.copyload, ptr %.sroa.4.0..sroa_idx4, align 1
  %2 = icmp ne i64 %.sroa.0.0.copyload, 3
  %3 = icmp eq i64 %.sroa.3.0.copyload, 0
  %or.cond = select i1 %2, i1 true, i1 %3
  br i1 %or.cond, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit, label %do_retain.i.i.i

do_retain.i.i.i:                                  ; preds = %entry
  %4 = inttoptr i64 %.sroa.3.0.copyload to ptr
  %hdr.i.i.i = getelementptr i8, ptr %4, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %5 = add i64 %rc.i.i.i, 1
  store i64 %5, ptr %hdr.i.i.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %entry, %do_retain.i.i.i
  ret void
}

; Function Attrs: uwtable
define void @__bucle.src.8.describe(ptr readonly captures(none) %0) local_unnamed_addr #0 {
entry:
  %.sroa.011.0.copyload = load i64, ptr %0, align 1
  %.sroa.3.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.sroa.3.0.copyload = load i64, ptr %.sroa.3.0..sroa_idx, align 1
  switch i64 %.sroa.011.0.copyload, label %variant.match.merge.0 [
    i64 0, label %variant.match.body.2
    i64 1, label %variant.match.body.4
    i64 2, label %variant.match.body.6
    i64 3, label %variant.match.body.8
  ]

variant.match.merge.0.sink.split:                 ; preds = %do_free.i78, %lookup_desc.i82, %read_dtor.i86, %call_dtor.i89, %do_free.i42, %lookup_desc.i46, %read_dtor.i50, %call_dtor.i53, %do_free.i23, %lookup_desc.i27, %read_dtor.i31, %call_dtor.i34, %do_free.i, %lookup_desc.i, %read_dtor.i, %call_dtor.i
  %hdr.i75.sink = phi ptr [ %hdr.i39, %do_free.i42 ], [ %hdr.i20, %do_free.i23 ], [ %hdr.i, %do_free.i ], [ %hdr.i, %call_dtor.i ], [ %hdr.i, %read_dtor.i ], [ %hdr.i, %lookup_desc.i ], [ %hdr.i20, %call_dtor.i34 ], [ %hdr.i20, %read_dtor.i31 ], [ %hdr.i20, %lookup_desc.i27 ], [ %hdr.i39, %call_dtor.i53 ], [ %hdr.i39, %read_dtor.i50 ], [ %hdr.i39, %lookup_desc.i46 ], [ %hdr.i75, %call_dtor.i89 ], [ %hdr.i75, %read_dtor.i86 ], [ %hdr.i75, %lookup_desc.i82 ], [ %hdr.i75, %do_free.i78 ]
  tail call void @free(ptr %hdr.i75.sink)
  br label %variant.match.merge.0

variant.match.merge.0:                            ; preds = %variant.match.merge.0.sink.split, %do_release.i, %variant.match.body.6, %variant.match.body.4, %variant.match.body.2, %entry
  ret void

variant.match.body.2:                             ; preds = %entry
  %1 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.3.71, i64 3)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %3) #27
  %putchar.i = tail call i32 @putchar(i32 32)
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %.sroa.3.0.copyload) #27
  %putchar.i17 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %6 = icmp eq i64 %rc1.i, 0
  br i1 %6, label %do_free.i, label %variant.match.merge.0

do_free.i:                                        ; preds = %variant.match.body.2
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %7 = add i32 %tid.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i, label %variant.match.merge.0.sink.split

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %9 = icmp eq ptr %desc.i, null
  br i1 %9, label %variant.match.merge.0.sink.split, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %10 = icmp eq ptr %dtor.i, null
  br i1 %10, label %variant.match.merge.0.sink.split, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %variant.match.merge.0.sink.split

variant.match.body.4:                             ; preds = %entry
  %11 = bitcast i64 %.sroa.3.0.copyload to double
  %12 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.4.72, i64 5)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !22
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %14) #27
  %putchar.i18 = tail call i32 @putchar(i32 32)
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %11) #27
  %putchar.i19 = tail call i32 @putchar(i32 10)
  %hdr.i20 = getelementptr i8, ptr %12, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 8
  %17 = icmp eq i64 %rc1.i22, 0
  br i1 %17, label %do_free.i23, label %variant.match.merge.0

do_free.i23:                                      ; preds = %variant.match.body.4
  %tidp.i24 = getelementptr i8, ptr %12, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %18 = add i32 %tid.i25, -1
  %19 = icmp ult i32 %18, 63
  br i1 %19, label %lookup_desc.i27, label %variant.match.merge.0.sink.split

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %20 = icmp eq ptr %desc.i30, null
  br i1 %20, label %variant.match.merge.0.sink.split, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %21 = icmp eq ptr %dtor.i33, null
  br i1 %21, label %variant.match.merge.0.sink.split, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %12)
  br label %variant.match.merge.0.sink.split

variant.match.body.6:                             ; preds = %entry
  %.sroa.8.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  %.sroa.8.0.copyload14 = load double, ptr %.sroa.8.0..sroa_idx, align 1
  %22 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.5.73, i64 7)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !22
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %24) #27
  %putchar.i36 = tail call i32 @putchar(i32 32)
  %.cast = bitcast i64 %.sroa.3.0.copyload to double
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.cast) #27
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.8.0.copyload14) #27
  %putchar.i37 = tail call i32 @putchar(i32 105)
  %putchar.i38 = tail call i32 @putchar(i32 10)
  %hdr.i39 = getelementptr i8, ptr %22, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 8
  %rc1.i41 = add i64 %rc.i40, -1
  store i64 %rc1.i41, ptr %hdr.i39, align 8
  %28 = icmp eq i64 %rc1.i41, 0
  br i1 %28, label %do_free.i42, label %variant.match.merge.0

do_free.i42:                                      ; preds = %variant.match.body.6
  %tidp.i43 = getelementptr i8, ptr %22, i64 -8
  %tid.i44 = load i32, ptr %tidp.i43, align 4
  %29 = add i32 %tid.i44, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i46, label %variant.match.merge.0.sink.split

lookup_desc.i46:                                  ; preds = %do_free.i42
  %idx.i47 = zext nneg i32 %tid.i44 to i64
  %slot.i48 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i47
  %desc.i49 = load ptr, ptr %slot.i48, align 8
  %31 = icmp eq ptr %desc.i49, null
  br i1 %31, label %variant.match.merge.0.sink.split, label %read_dtor.i50

read_dtor.i50:                                    ; preds = %lookup_desc.i46
  %dtorp.i51 = getelementptr inbounds nuw i8, ptr %desc.i49, i64 16
  %dtor.i52 = load ptr, ptr %dtorp.i51, align 8
  %32 = icmp eq ptr %dtor.i52, null
  br i1 %32, label %variant.match.merge.0.sink.split, label %call_dtor.i53

call_dtor.i53:                                    ; preds = %read_dtor.i50
  tail call void %dtor.i52(ptr nonnull %22)
  br label %variant.match.merge.0.sink.split

variant.match.body.8:                             ; preds = %entry
  %33 = inttoptr i64 %.sroa.3.0.copyload to ptr
  %34 = icmp eq i64 %.sroa.3.0.copyload, 0
  br i1 %34, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %variant.match.body.8
  %hdr.i55 = getelementptr i8, ptr %33, i64 -16
  %rc.i56 = load i64, ptr %hdr.i55, align 4
  %35 = add i64 %rc.i56, 1
  store i64 %35, ptr %hdr.i55, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %variant.match.body.8, %do_retain.i
  %36 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.6.74, i64 6)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !22
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %38) #27
  %putchar.i57 = tail call i32 @putchar(i32 32)
  %40 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !22
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %41) #27
  %putchar.i58 = tail call i32 @putchar(i32 10)
  %hdr.i59 = getelementptr i8, ptr %36, i64 -16
  %rc.i60 = load i64, ptr %hdr.i59, align 8
  %rc1.i61 = add i64 %rc.i60, -1
  store i64 %rc1.i61, ptr %hdr.i59, align 8
  %43 = icmp eq i64 %rc1.i61, 0
  br i1 %43, label %do_free.i62, label %do_release.i

do_free.i62:                                      ; preds = %bucle_arc_retain.exit
  %tidp.i63 = getelementptr i8, ptr %36, i64 -8
  %tid.i64 = load i32, ptr %tidp.i63, align 4
  %44 = add i32 %tid.i64, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i66, label %skip_dtor.i65

lookup_desc.i66:                                  ; preds = %do_free.i62
  %idx.i67 = zext nneg i32 %tid.i64 to i64
  %slot.i68 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67
  %desc.i69 = load ptr, ptr %slot.i68, align 8
  %46 = icmp eq ptr %desc.i69, null
  br i1 %46, label %skip_dtor.i65, label %read_dtor.i70

read_dtor.i70:                                    ; preds = %lookup_desc.i66
  %dtorp.i71 = getelementptr inbounds nuw i8, ptr %desc.i69, i64 16
  %dtor.i72 = load ptr, ptr %dtorp.i71, align 8
  %47 = icmp eq ptr %dtor.i72, null
  br i1 %47, label %skip_dtor.i65, label %call_dtor.i73

call_dtor.i73:                                    ; preds = %read_dtor.i70
  tail call void %dtor.i72(ptr nonnull %36)
  br label %skip_dtor.i65

skip_dtor.i65:                                    ; preds = %call_dtor.i73, %read_dtor.i70, %lookup_desc.i66, %do_free.i62
  tail call void @free(ptr %hdr.i59)
  br label %do_release.i

do_release.i:                                     ; preds = %skip_dtor.i65, %bucle_arc_retain.exit
  %hdr.i75 = getelementptr i8, ptr %33, i64 -16
  %rc.i76 = load i64, ptr %hdr.i75, align 4
  %rc1.i77 = add i64 %rc.i76, -1
  store i64 %rc1.i77, ptr %hdr.i75, align 4
  %48 = icmp eq i64 %rc1.i77, 0
  br i1 %48, label %do_free.i78, label %variant.match.merge.0

do_free.i78:                                      ; preds = %do_release.i
  %tidp.i79 = getelementptr i8, ptr %33, i64 -8
  %tid.i80 = load i32, ptr %tidp.i79, align 4
  %49 = add i32 %tid.i80, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i82, label %variant.match.merge.0.sink.split

lookup_desc.i82:                                  ; preds = %do_free.i78
  %idx.i83 = zext nneg i32 %tid.i80 to i64
  %slot.i84 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i83
  %desc.i85 = load ptr, ptr %slot.i84, align 8
  %51 = icmp eq ptr %desc.i85, null
  br i1 %51, label %variant.match.merge.0.sink.split, label %read_dtor.i86

read_dtor.i86:                                    ; preds = %lookup_desc.i82
  %dtorp.i87 = getelementptr inbounds nuw i8, ptr %desc.i85, i64 16
  %dtor.i88 = load ptr, ptr %dtorp.i87, align 8
  %52 = icmp eq ptr %dtor.i88, null
  br i1 %52, label %variant.match.merge.0.sink.split, label %call_dtor.i89

call_dtor.i89:                                    ; preds = %read_dtor.i86
  tail call void %dtor.i88(ptr nonnull %33)
  br label %variant.match.merge.0.sink.split
}

; Function Attrs: nounwind uwtable
define void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) #2 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i, %do_release.i.i, %16, %destroy, %do_retain.i.i1, %10, %retain, %do_retain.i.i, %4, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %common.ret

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %common.ret, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %10, label %common.ret

10:                                               ; preds = %retain
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %common.ret, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %10
  %14 = inttoptr i64 %12 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %15 = add i64 %rc.i.i3, 1
  store i64 %15, ptr %hdr.i.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %16, label %common.ret

16:                                               ; preds = %destroy
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !29
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %common.ret, label %do_release.i.i

do_release.i.i:                                   ; preds = %16
  %hdr.i.i4 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5 = load i64, ptr %hdr.i.i4, align 4
  %rc1.i.i = add i64 %rc.i.i5, -1
  store i64 %rc1.i.i, ptr %hdr.i.i4, align 4
  %21 = icmp eq i64 %rc1.i.i, 0
  br i1 %21, label %do_free.i.i, label %common.ret

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %22 = add i32 %tid.i.i, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %24 = icmp eq ptr %desc.i.i, null
  br i1 %24, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %19) #27
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nounwind uwtable
define void @__arc_elem_witness_holder(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr #2 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i, %do_release.i.i, %16, %destroy, %do_retain.i.i1, %10, %retain, %do_retain.i.i, %4, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %common.ret

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %common.ret, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %10, label %common.ret

10:                                               ; preds = %retain
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %common.ret, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %10
  %14 = inttoptr i64 %12 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %15 = add i64 %rc.i.i3, 1
  store i64 %15, ptr %hdr.i.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %16, label %common.ret

16:                                               ; preds = %destroy
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !29
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %common.ret, label %do_release.i.i

do_release.i.i:                                   ; preds = %16
  %hdr.i.i4 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5 = load i64, ptr %hdr.i.i4, align 4
  %rc1.i.i = add i64 %rc.i.i5, -1
  store i64 %rc1.i.i, ptr %hdr.i.i4, align 4
  %21 = icmp eq i64 %rc1.i.i, 0
  br i1 %21, label %do_free.i.i, label %common.ret

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %22 = add i32 %tid.i.i, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %24 = icmp eq ptr %desc.i.i, null
  br i1 %24, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %19) #27
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nounwind uwtable
define void @__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr #2 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i, %do_release.i.i, %16, %destroy, %do_retain.i.i1, %10, %retain, %do_retain.i.i, %4, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %common.ret

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %common.ret, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %10, label %common.ret

10:                                               ; preds = %retain
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %common.ret, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %10
  %14 = inttoptr i64 %12 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %15 = add i64 %rc.i.i3, 1
  store i64 %15, ptr %hdr.i.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %16, label %common.ret

16:                                               ; preds = %destroy
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !29
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %common.ret, label %do_release.i.i

do_release.i.i:                                   ; preds = %16
  %hdr.i.i4 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5 = load i64, ptr %hdr.i.i4, align 4
  %rc1.i.i = add i64 %rc.i.i5, -1
  store i64 %rc1.i.i, ptr %hdr.i.i4, align 4
  %21 = icmp eq i64 %rc1.i.i, 0
  br i1 %21, label %do_free.i.i, label %common.ret

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %22 = add i32 %tid.i.i, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %24 = icmp eq ptr %desc.i.i, null
  br i1 %24, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %19) #27
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nounwind uwtable
define void @__arc_elem_witness_array_tagged_union_int_float_complex_string_4(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr #2 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i71, %do_release.i.i64, %109, %buchar_variant_destroy.exit63, %do_retain.i.i24, %64, %buchar_variant_retain.exit23, %do_retain.i.i9, %31, %buchar_variant_copyin.exit8
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %buchar_variant_copyin.exit

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %buchar_variant_copyin.exit, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %buchar_variant_copyin.exit

buchar_variant_copyin.exit:                       ; preds = %copyin, %4, %do_retain.i.i
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %11 = load i64, ptr %10, align 8, !tbaa !27
  %12 = icmp eq i64 %11, 3
  br i1 %12, label %13, label %buchar_variant_copyin.exit4

13:                                               ; preds = %buchar_variant_copyin.exit
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %15 = load i64, ptr %14, align 8, !tbaa !29
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %buchar_variant_copyin.exit4, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %13
  %17 = inttoptr i64 %15 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %17, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %18 = add i64 %rc.i.i3, 1
  store i64 %18, ptr %hdr.i.i2, align 4
  br label %buchar_variant_copyin.exit4

buchar_variant_copyin.exit4:                      ; preds = %buchar_variant_copyin.exit, %13, %do_retain.i.i1
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %20 = load i64, ptr %19, align 8, !tbaa !27
  %21 = icmp eq i64 %20, 3
  br i1 %21, label %22, label %buchar_variant_copyin.exit8

22:                                               ; preds = %buchar_variant_copyin.exit4
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %24 = load i64, ptr %23, align 8, !tbaa !29
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %buchar_variant_copyin.exit8, label %do_retain.i.i5

do_retain.i.i5:                                   ; preds = %22
  %26 = inttoptr i64 %24 to ptr
  %hdr.i.i6 = getelementptr i8, ptr %26, i64 -16
  %rc.i.i7 = load i64, ptr %hdr.i.i6, align 4
  %27 = add i64 %rc.i.i7, 1
  store i64 %27, ptr %hdr.i.i6, align 4
  br label %buchar_variant_copyin.exit8

buchar_variant_copyin.exit8:                      ; preds = %buchar_variant_copyin.exit4, %22, %do_retain.i.i5
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %29 = load i64, ptr %28, align 8, !tbaa !27
  %30 = icmp eq i64 %29, 3
  br i1 %30, label %31, label %common.ret

31:                                               ; preds = %buchar_variant_copyin.exit8
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %common.ret, label %do_retain.i.i9

do_retain.i.i9:                                   ; preds = %31
  %35 = inttoptr i64 %33 to ptr
  %hdr.i.i10 = getelementptr i8, ptr %35, i64 -16
  %rc.i.i11 = load i64, ptr %hdr.i.i10, align 4
  %36 = add i64 %rc.i.i11, 1
  store i64 %36, ptr %hdr.i.i10, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %37, label %buchar_variant_retain.exit

37:                                               ; preds = %retain
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %39 = load i64, ptr %38, align 8, !tbaa !29
  %40 = icmp eq i64 %39, 0
  br i1 %40, label %buchar_variant_retain.exit, label %do_retain.i.i13

do_retain.i.i13:                                  ; preds = %37
  %41 = inttoptr i64 %39 to ptr
  %hdr.i.i14 = getelementptr i8, ptr %41, i64 -16
  %rc.i.i15 = load i64, ptr %hdr.i.i14, align 4
  %42 = add i64 %rc.i.i15, 1
  store i64 %42, ptr %hdr.i.i14, align 4
  br label %buchar_variant_retain.exit

buchar_variant_retain.exit:                       ; preds = %retain, %37, %do_retain.i.i13
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %44 = load i64, ptr %43, align 8, !tbaa !27
  %45 = icmp eq i64 %44, 3
  br i1 %45, label %46, label %buchar_variant_retain.exit19

46:                                               ; preds = %buchar_variant_retain.exit
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %48 = load i64, ptr %47, align 8, !tbaa !29
  %49 = icmp eq i64 %48, 0
  br i1 %49, label %buchar_variant_retain.exit19, label %do_retain.i.i16

do_retain.i.i16:                                  ; preds = %46
  %50 = inttoptr i64 %48 to ptr
  %hdr.i.i17 = getelementptr i8, ptr %50, i64 -16
  %rc.i.i18 = load i64, ptr %hdr.i.i17, align 4
  %51 = add i64 %rc.i.i18, 1
  store i64 %51, ptr %hdr.i.i17, align 4
  br label %buchar_variant_retain.exit19

buchar_variant_retain.exit19:                     ; preds = %buchar_variant_retain.exit, %46, %do_retain.i.i16
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %53 = load i64, ptr %52, align 8, !tbaa !27
  %54 = icmp eq i64 %53, 3
  br i1 %54, label %55, label %buchar_variant_retain.exit23

55:                                               ; preds = %buchar_variant_retain.exit19
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %57 = load i64, ptr %56, align 8, !tbaa !29
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %buchar_variant_retain.exit23, label %do_retain.i.i20

do_retain.i.i20:                                  ; preds = %55
  %59 = inttoptr i64 %57 to ptr
  %hdr.i.i21 = getelementptr i8, ptr %59, i64 -16
  %rc.i.i22 = load i64, ptr %hdr.i.i21, align 4
  %60 = add i64 %rc.i.i22, 1
  store i64 %60, ptr %hdr.i.i21, align 4
  br label %buchar_variant_retain.exit23

buchar_variant_retain.exit23:                     ; preds = %buchar_variant_retain.exit19, %55, %do_retain.i.i20
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %62 = load i64, ptr %61, align 8, !tbaa !27
  %63 = icmp eq i64 %62, 3
  br i1 %63, label %64, label %common.ret

64:                                               ; preds = %buchar_variant_retain.exit23
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %66 = load i64, ptr %65, align 8, !tbaa !29
  %67 = icmp eq i64 %66, 0
  br i1 %67, label %common.ret, label %do_retain.i.i24

do_retain.i.i24:                                  ; preds = %64
  %68 = inttoptr i64 %66 to ptr
  %hdr.i.i25 = getelementptr i8, ptr %68, i64 -16
  %rc.i.i26 = load i64, ptr %hdr.i.i25, align 4
  %69 = add i64 %rc.i.i26, 1
  store i64 %69, ptr %hdr.i.i25, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %70, label %buchar_variant_destroy.exit

70:                                               ; preds = %destroy
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %72 = load i64, ptr %71, align 8, !tbaa !29
  %73 = inttoptr i64 %72 to ptr
  %74 = icmp eq i64 %72, 0
  br i1 %74, label %buchar_variant_destroy.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %70
  %hdr.i.i28 = getelementptr i8, ptr %73, i64 -16
  %rc.i.i29 = load i64, ptr %hdr.i.i28, align 4
  %rc1.i.i = add i64 %rc.i.i29, -1
  store i64 %rc1.i.i, ptr %hdr.i.i28, align 4
  %75 = icmp eq i64 %rc1.i.i, 0
  br i1 %75, label %do_free.i.i, label %buchar_variant_destroy.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %73, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %76 = add i32 %tid.i.i, -1
  %77 = icmp ult i32 %76, 63
  br i1 %77, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %78 = icmp eq ptr %desc.i.i, null
  br i1 %78, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %79 = icmp eq ptr %dtor.i.i, null
  br i1 %79, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %73) #27
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i28)
  br label %buchar_variant_destroy.exit

buchar_variant_destroy.exit:                      ; preds = %destroy, %70, %do_release.i.i, %skip_dtor.i.i
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %81 = load i64, ptr %80, align 8, !tbaa !27
  %82 = icmp eq i64 %81, 3
  br i1 %82, label %83, label %buchar_variant_destroy.exit46

83:                                               ; preds = %buchar_variant_destroy.exit
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %85 = load i64, ptr %84, align 8, !tbaa !29
  %86 = inttoptr i64 %85 to ptr
  %87 = icmp eq i64 %85, 0
  br i1 %87, label %buchar_variant_destroy.exit46, label %do_release.i.i30

do_release.i.i30:                                 ; preds = %83
  %hdr.i.i31 = getelementptr i8, ptr %86, i64 -16
  %rc.i.i32 = load i64, ptr %hdr.i.i31, align 4
  %rc1.i.i33 = add i64 %rc.i.i32, -1
  store i64 %rc1.i.i33, ptr %hdr.i.i31, align 4
  %88 = icmp eq i64 %rc1.i.i33, 0
  br i1 %88, label %do_free.i.i34, label %buchar_variant_destroy.exit46

do_free.i.i34:                                    ; preds = %do_release.i.i30
  %tidp.i.i35 = getelementptr i8, ptr %86, i64 -8
  %tid.i.i36 = load i32, ptr %tidp.i.i35, align 4
  %89 = add i32 %tid.i.i36, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i.i38, label %skip_dtor.i.i37

lookup_desc.i.i38:                                ; preds = %do_free.i.i34
  %idx.i.i39 = zext nneg i32 %tid.i.i36 to i64
  %slot.i.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i39
  %desc.i.i41 = load ptr, ptr %slot.i.i40, align 8
  %91 = icmp eq ptr %desc.i.i41, null
  br i1 %91, label %skip_dtor.i.i37, label %read_dtor.i.i42

read_dtor.i.i42:                                  ; preds = %lookup_desc.i.i38
  %dtorp.i.i43 = getelementptr inbounds nuw i8, ptr %desc.i.i41, i64 16
  %dtor.i.i44 = load ptr, ptr %dtorp.i.i43, align 8
  %92 = icmp eq ptr %dtor.i.i44, null
  br i1 %92, label %skip_dtor.i.i37, label %call_dtor.i.i45

call_dtor.i.i45:                                  ; preds = %read_dtor.i.i42
  tail call void %dtor.i.i44(ptr nonnull %86) #27
  br label %skip_dtor.i.i37

skip_dtor.i.i37:                                  ; preds = %call_dtor.i.i45, %read_dtor.i.i42, %lookup_desc.i.i38, %do_free.i.i34
  tail call void @free(ptr %hdr.i.i31)
  br label %buchar_variant_destroy.exit46

buchar_variant_destroy.exit46:                    ; preds = %buchar_variant_destroy.exit, %83, %do_release.i.i30, %skip_dtor.i.i37
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %94 = load i64, ptr %93, align 8, !tbaa !27
  %95 = icmp eq i64 %94, 3
  br i1 %95, label %96, label %buchar_variant_destroy.exit63

96:                                               ; preds = %buchar_variant_destroy.exit46
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %98 = load i64, ptr %97, align 8, !tbaa !29
  %99 = inttoptr i64 %98 to ptr
  %100 = icmp eq i64 %98, 0
  br i1 %100, label %buchar_variant_destroy.exit63, label %do_release.i.i47

do_release.i.i47:                                 ; preds = %96
  %hdr.i.i48 = getelementptr i8, ptr %99, i64 -16
  %rc.i.i49 = load i64, ptr %hdr.i.i48, align 4
  %rc1.i.i50 = add i64 %rc.i.i49, -1
  store i64 %rc1.i.i50, ptr %hdr.i.i48, align 4
  %101 = icmp eq i64 %rc1.i.i50, 0
  br i1 %101, label %do_free.i.i51, label %buchar_variant_destroy.exit63

do_free.i.i51:                                    ; preds = %do_release.i.i47
  %tidp.i.i52 = getelementptr i8, ptr %99, i64 -8
  %tid.i.i53 = load i32, ptr %tidp.i.i52, align 4
  %102 = add i32 %tid.i.i53, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i.i55, label %skip_dtor.i.i54

lookup_desc.i.i55:                                ; preds = %do_free.i.i51
  %idx.i.i56 = zext nneg i32 %tid.i.i53 to i64
  %slot.i.i57 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i56
  %desc.i.i58 = load ptr, ptr %slot.i.i57, align 8
  %104 = icmp eq ptr %desc.i.i58, null
  br i1 %104, label %skip_dtor.i.i54, label %read_dtor.i.i59

read_dtor.i.i59:                                  ; preds = %lookup_desc.i.i55
  %dtorp.i.i60 = getelementptr inbounds nuw i8, ptr %desc.i.i58, i64 16
  %dtor.i.i61 = load ptr, ptr %dtorp.i.i60, align 8
  %105 = icmp eq ptr %dtor.i.i61, null
  br i1 %105, label %skip_dtor.i.i54, label %call_dtor.i.i62

call_dtor.i.i62:                                  ; preds = %read_dtor.i.i59
  tail call void %dtor.i.i61(ptr nonnull %99) #27
  br label %skip_dtor.i.i54

skip_dtor.i.i54:                                  ; preds = %call_dtor.i.i62, %read_dtor.i.i59, %lookup_desc.i.i55, %do_free.i.i51
  tail call void @free(ptr %hdr.i.i48)
  br label %buchar_variant_destroy.exit63

buchar_variant_destroy.exit63:                    ; preds = %buchar_variant_destroy.exit46, %96, %do_release.i.i47, %skip_dtor.i.i54
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %107 = load i64, ptr %106, align 8, !tbaa !27
  %108 = icmp eq i64 %107, 3
  br i1 %108, label %109, label %common.ret

109:                                              ; preds = %buchar_variant_destroy.exit63
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %111 = load i64, ptr %110, align 8, !tbaa !29
  %112 = inttoptr i64 %111 to ptr
  %113 = icmp eq i64 %111, 0
  br i1 %113, label %common.ret, label %do_release.i.i64

do_release.i.i64:                                 ; preds = %109
  %hdr.i.i65 = getelementptr i8, ptr %112, i64 -16
  %rc.i.i66 = load i64, ptr %hdr.i.i65, align 4
  %rc1.i.i67 = add i64 %rc.i.i66, -1
  store i64 %rc1.i.i67, ptr %hdr.i.i65, align 4
  %114 = icmp eq i64 %rc1.i.i67, 0
  br i1 %114, label %do_free.i.i68, label %common.ret

do_free.i.i68:                                    ; preds = %do_release.i.i64
  %tidp.i.i69 = getelementptr i8, ptr %112, i64 -8
  %tid.i.i70 = load i32, ptr %tidp.i.i69, align 4
  %115 = add i32 %tid.i.i70, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i.i72, label %skip_dtor.i.i71

lookup_desc.i.i72:                                ; preds = %do_free.i.i68
  %idx.i.i73 = zext nneg i32 %tid.i.i70 to i64
  %slot.i.i74 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i73
  %desc.i.i75 = load ptr, ptr %slot.i.i74, align 8
  %117 = icmp eq ptr %desc.i.i75, null
  br i1 %117, label %skip_dtor.i.i71, label %read_dtor.i.i76

read_dtor.i.i76:                                  ; preds = %lookup_desc.i.i72
  %dtorp.i.i77 = getelementptr inbounds nuw i8, ptr %desc.i.i75, i64 16
  %dtor.i.i78 = load ptr, ptr %dtorp.i.i77, align 8
  %118 = icmp eq ptr %dtor.i.i78, null
  br i1 %118, label %skip_dtor.i.i71, label %call_dtor.i.i79

call_dtor.i.i79:                                  ; preds = %read_dtor.i.i76
  tail call void %dtor.i.i78(ptr nonnull %112) #27
  br label %skip_dtor.i.i71

skip_dtor.i.i71:                                  ; preds = %call_dtor.i.i79, %read_dtor.i.i76, %lookup_desc.i.i72, %do_free.i.i68
  tail call void @free(ptr %hdr.i.i65)
  br label %common.ret
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #6 {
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #8 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #8 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #8 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %2) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #8 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #9

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #8 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #27
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #13 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #14 {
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.74) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !36
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.74, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #28
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.74) #27
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !22
  store i8 0, ptr %26, align 1, !tbaa !37
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !37
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !30
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = load i64, ptr %0, align 8, !tbaa !30
  %4 = load i64, ptr %1, align 8, !tbaa !30
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !22
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !22
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_retain(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_variant_destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_release.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = inttoptr i64 %6 to ptr
  %8 = icmp eq i64 %6, 0
  br i1 %8, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %4
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %9 = icmp eq i64 %rc1.i, 0
  br i1 %9, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %7, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %10 = add i32 %tid.i, -1
  %11 = icmp ult i32 %10, 63
  br i1 %11, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %12 = icmp eq ptr %desc.i, null
  br i1 %12, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %13 = icmp eq ptr %dtor.i, null
  br i1 %13, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %7) #27
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = load i64, ptr %0, align 8, !tbaa !27
  %4 = load i64, ptr %1, align 8, !tbaa !27
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %buchar_string_eq.exit

6:                                                ; preds = %2
  switch i64 %3, label %buchar_string_eq.exit [
    i64 0, label %7
    i64 1, label %13
    i64 2, label %19
    i64 3, label %31
  ]

7:                                                ; preds = %6
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !29
  %12 = icmp eq i64 %9, %11
  br label %buchar_string_eq.exit

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = load double, ptr %14, align 1
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load double, ptr %16, align 1
  %18 = fcmp oeq double %15, %17
  br label %buchar_string_eq.exit

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %21 = load double, ptr %20, align 1
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %23 = load double, ptr %22, align 1
  %24 = fcmp oeq double %21, %23
  br i1 %24, label %25, label %buchar_string_eq.exit

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %27 = load double, ptr %26, align 1
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %29 = load double, ptr %28, align 1
  %30 = fcmp oeq double %27, %29
  br label %buchar_string_eq.exit

31:                                               ; preds = %6
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !30
  %39 = load i64, ptr %37, align 8, !tbaa !30
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !22
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !22
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.75, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #27
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  switch i64 %2, label %25 [
    i64 0, label %3
    i64 1, label %7
    i64 2, label %11
    i64 3, label %18
  ]

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %5) #27
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %9) #27
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %13) #27
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %15) #27
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !29
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !22
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %23) #27
  br label %26

25:                                               ; preds = %1
  tail call void @buchar_variant_type_error(i64 noundef %2, i64 noundef -1)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_variant_type_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.68) #27
  %4 = icmp ult i64 %0, 4
  br i1 %4, label %5, label %variant_type_name.exit

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %7 = load ptr, ptr %6, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %2, %5
  %8 = phi ptr [ %7, %5 ], [ @.str.7.75, %2 ]
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %8) #27
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.1.69) #27
  %11 = icmp ult i64 %1, 4
  br i1 %11, label %12, label %variant_type_name.exit1

12:                                               ; preds = %variant_type_name.exit
  %13 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %1
  %14 = load ptr, ptr %13, align 8
  br label %variant_type_name.exit1

variant_type_name.exit1:                          ; preds = %variant_type_name.exit, %12
  %15 = phi ptr [ %14, %12 ], [ @.str.7.75, %variant_type_name.exit ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull %15) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !31
  %4 = load ptr, ptr %0, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !33
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !35
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #27
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !34
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #22 {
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
  %hdr = tail call ptr @calloc(i64 1, i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #23

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #13 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !13
  %3 = icmp eq i32 %2, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i2.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !13
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i2
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i3 = sext i32 %9 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.98) #27
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !35
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !31
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !33
  ret i64 %3
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.9.100) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.3.94) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !33
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !34
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !35
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !33
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !38
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !34
  br label %36

11:                                               ; preds = %2
  %12 = tail call i64 @llvm.smax.i64(i64 %7, i64 4)
  br label %13

13:                                               ; preds = %13, %11
  %14 = phi i64 [ %12, %11 ], [ %16, %13 ]
  %15 = icmp slt i64 %14, %5
  %16 = shl i64 %14, 1
  br i1 %15, label %13, label %17, !llvm.loop !39

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8, !tbaa !34
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !35
  %21 = icmp slt i64 %14, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.99, i64 noundef %14) #27
  unreachable

23:                                               ; preds = %17
  %24 = icmp eq i64 %20, 0
  br i1 %24, label %29, label %25

25:                                               ; preds = %23
  %26 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %20, i64 %14)
  %27 = extractvalue { i64, i1 } %26, 1
  br i1 %27, label %28, label %29

28:                                               ; preds = %25
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.99, i64 noundef %14) #27
  unreachable

29:                                               ; preds = %25, %23
  %30 = mul i64 %20, %14
  %31 = tail call i64 @llvm.umax.i64(i64 %30, i64 1)
  %32 = tail call ptr @realloc(ptr noundef %18, i64 noundef %31) #30
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %29
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.8.99) #27
  unreachable

35:                                               ; preds = %29
  store ptr %32, ptr %0, align 8, !tbaa !34
  store i64 %14, ptr %6, align 8, !tbaa !38
  br label %36

36:                                               ; preds = %9, %35
  %37 = phi ptr [ %10, %9 ], [ %32, %35 ]
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i64, ptr %38, align 8, !tbaa !35
  %40 = mul i64 %39, %4
  %41 = getelementptr inbounds i8, ptr %37, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %1, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %43 = load ptr, ptr %42, align 8, !tbaa !31
  %.not.i = icmp eq ptr %43, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %36
  tail call void %43(i64 0, ptr %41) #27
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %36, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !33
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_remove_variant(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !33
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !35
  %7 = load ptr, ptr %0, align 8, !tbaa !34
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %2
  %9 = load i64, ptr %1, align 8, !tbaa !27
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %12

12:                                               ; preds = %.preheader, %buchar_variant_eq.exit.thread
  %13 = phi i64 [ %62, %buchar_variant_eq.exit.thread ], [ 0, %.preheader ]
  %14 = mul i64 %13, %6
  %15 = getelementptr inbounds i8, ptr %7, i64 %14
  %16 = load i64, ptr %15, align 8, !tbaa !27
  %17 = icmp eq i64 %16, %9
  br i1 %17, label %18, label %buchar_variant_eq.exit.thread

18:                                               ; preds = %12
  switch i64 %9, label %buchar_variant_eq.exit.thread [
    i64 0, label %19
    i64 1, label %24
    i64 2, label %29
    i64 3, label %34
  ]

19:                                               ; preds = %18
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !29
  %22 = load i64, ptr %10, align 8, !tbaa !29
  %23 = icmp eq i64 %21, %22
  br i1 %23, label %54, label %buchar_variant_eq.exit.thread

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %26 = load double, ptr %25, align 1
  %27 = load double, ptr %10, align 1
  %28 = fcmp oeq double %26, %27
  br i1 %28, label %54, label %buchar_variant_eq.exit.thread

29:                                               ; preds = %18
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %31 = load double, ptr %30, align 1
  %32 = load double, ptr %10, align 1
  %33 = fcmp oeq double %31, %32
  br i1 %33, label %buchar_variant_eq.exit, label %buchar_variant_eq.exit.thread

34:                                               ; preds = %18
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %10, align 8, !tbaa !29
  %39 = inttoptr i64 %38 to ptr
  %40 = load i64, ptr %37, align 8, !tbaa !30
  %41 = load i64, ptr %39, align 8, !tbaa !30
  %42 = icmp eq i64 %40, %41
  br i1 %42, label %43, label %buchar_variant_eq.exit.thread

43:                                               ; preds = %34
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !22
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !22
  %48 = tail call i32 @memcmp(ptr noundef %45, ptr noundef %47, i64 noundef %40)
  %49 = icmp eq i32 %48, 0
  br i1 %49, label %54, label %buchar_variant_eq.exit.thread

buchar_variant_eq.exit:                           ; preds = %29
  %50 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %51 = load double, ptr %50, align 1
  %52 = load double, ptr %11, align 1
  %53 = fcmp oeq double %51, %52
  br i1 %53, label %54, label %buchar_variant_eq.exit.thread

54:                                               ; preds = %19, %24, %43, %buchar_variant_eq.exit
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %56 = load ptr, ptr %55, align 8, !tbaa !31
  %.not.i = icmp eq ptr %56, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %54
  tail call void %56(i64 2, ptr nonnull %15) #27
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %54, %do.i
  %57 = getelementptr inbounds i8, ptr %15, i64 %6
  %58 = xor i64 %13, -1
  %59 = add nsw i64 %4, %58
  %60 = mul i64 %59, %6
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %15, ptr nonnull align 1 %57, i64 %60, i1 false)
  %61 = add nsw i64 %4, -1
  store i64 %61, ptr %3, align 8, !tbaa !33
  br label %.loopexit

buchar_variant_eq.exit.thread:                    ; preds = %19, %24, %43, %34, %29, %12, %18, %buchar_variant_eq.exit
  %62 = add nuw nsw i64 %13, 1
  %63 = icmp eq i64 %62, %4
  br i1 %63, label %.loopexit, label %12, !llvm.loop !41

.loopexit:                                        ; preds = %buchar_variant_eq.exit.thread, %2, %buchar_arc_elem_release.exit
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !31
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.129) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.2.131) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.134, ptr noundef nonnull @.str.3.132) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.142)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable }
attributes #2 = { nounwind uwtable }
attributes #3 = { nofree nounwind uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #7 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { cold noreturn nounwind }
attributes #30 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!12 = !{!"clang version 22.1.8"}
!13 = !{!14, !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C/C++ TBAA"}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{!23, !25, i64 16}
!23 = !{!"BucleString", !24, i64 0, !24, i64 8, !25, i64 16}
!24 = !{!"long long", !15, i64 0}
!25 = !{!"p1 omnipotent char", !26, i64 0}
!26 = !{!"any pointer", !15, i64 0}
!27 = !{!28, !24, i64 0}
!28 = !{!"BucharVariant", !24, i64 0, !15, i64 8}
!29 = !{!24, !24, i64 0}
!30 = !{!23, !24, i64 0}
!31 = !{!32, !26, i64 32}
!32 = !{!"BucharList", !26, i64 0, !24, i64 8, !24, i64 16, !24, i64 24, !26, i64 32}
!33 = !{!32, !24, i64 8}
!34 = !{!32, !26, i64 0}
!35 = !{!32, !24, i64 24}
!36 = !{!23, !24, i64 8}
!37 = !{!15, !15, i64 0}
!38 = !{!32, !24, i64 16}
!39 = distinct !{!39, !40}
!40 = !{!"llvm.loop.mustprogress"}
!41 = distinct !{!41, !40}
