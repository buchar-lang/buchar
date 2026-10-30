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
@.str.lit.223 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.277 = private unnamed_addr constant [6 x i8] c"again\00", align 1
@.str.lit.293 = private unnamed_addr constant [5 x i8] c"last\00", align 1
@.str.lit.345 = private unnamed_addr constant [6 x i8] c"seven\00", align 1
@.str.lit.380 = private unnamed_addr constant [7 x i8] c"twelve\00", align 1
@.str.lit.401 = private unnamed_addr constant [8 x i8] c"fifteen\00", align 1
@.str.lit.456 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.486 = private unnamed_addr constant [6 x i8] c"tuple\00", align 1
@.str.lit.581 = private unnamed_addr constant [6 x i8] c"array\00", align 1
@.str.lit.668 = private unnamed_addr constant [5 x i8] c"tail\00", align 1
@.str.lit.441 = private unnamed_addr constant [9 x i8] c"fallback\00", align 1
@.str.lit.437 = private unnamed_addr constant [11 x i8] c"unexpected\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.30 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.1.43 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.44 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.81, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.75 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.76 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.78 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.79 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.80 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.81 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.82 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.78, ptr @.str.4.79, ptr @.str.5.80, ptr @.str.6.81], align 8
@.str.3.101 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.105, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.105 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.106 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.23.121 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.136 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.138 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.139 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.141 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.142 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str.148 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.149 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.150 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.78, i64 noundef 3) #28
  %7 = load i64, ptr @__bucle.src.13.default_value, align 16
  %8 = icmp eq i64 %7, 0
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.default_value)
  %putchar.i = tail call i32 @putchar(i32 32)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !22
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %10) #28
  %putchar.i42 = tail call i32 @putchar(i32 32)
  %12 = select i1 %8, ptr @.str.3, ptr @.str.4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %12) #28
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
  %19 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.78, i64 noundef 3) #28
  %20 = load i64, ptr @__bucle.src.5.value, align 16
  %21 = icmp eq i64 %20, 0
  %22 = icmp eq i64 %20, 1
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i45 = tail call i32 @putchar(i32 32)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !22
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %24) #28
  %putchar.i46 = tail call i32 @putchar(i32 32)
  %26 = select i1 %21, ptr @.str.3, ptr @.str.4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %26) #28
  %putchar.i47 = tail call i32 @putchar(i32 32)
  %28 = select i1 %22, ptr @.str.3, ptr @.str.4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %28) #28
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
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8
  %44 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  store i64 3, ptr @__bucle.src.12.string_value, align 16
  store ptr %44, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.9.int_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.11.float_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.13.complex_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.12.string_value)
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
  tail call void %dtor.i.i.i(ptr nonnull %49) #28
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit66

buchar_variant_typename.exit66:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %47, %do_release.i.i.i, %skip_dtor.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 1, ptr @__bucle.src.5.value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %56 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.4.79, i64 noundef 5) #28
  %57 = load i64, ptr @__bucle.src.5.value, align 16
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %variant_as_ok_13, label %variant_as_fail_14

variant_as_ok_11:                                 ; preds = %bucle_arc_release.exit64
  %59 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %60 = add i64 %59, 1
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %60) #28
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
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %64) #28
  %putchar.i69 = tail call i32 @putchar(i32 32)
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %62) #28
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
  tail call void %dtor.i.i.i101(ptr nonnull %76) #28
  br label %skip_dtor.i.i.i94

skip_dtor.i.i.i94:                                ; preds = %call_dtor.i.i.i102, %read_dtor.i.i.i99, %lookup_desc.i.i.i95, %do_free.i.i.i91
  tail call void @free(ptr %hdr.i.i4.i88)
  br label %buchar_variant_typename.exit104

buchar_variant_typename.exit104:                  ; preds = %bucle_arc_release.exit86, %74, %do_release.i.i.i87, %skip_dtor.i.i.i94
  store i64 2, ptr @__bucle.src.5.value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %83 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.5.80, i64 noundef 7) #28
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
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %87) #28
  %putchar.i106 = tail call i32 @putchar(i32 32)
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack) #28
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack18) #28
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
  %96 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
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
  tail call void %dtor.i.i.i139(ptr nonnull %101) #28
  br label %skip_dtor.i.i.i132

skip_dtor.i.i.i132:                               ; preds = %call_dtor.i.i.i140, %read_dtor.i.i.i137, %lookup_desc.i.i.i133, %do_free.i.i.i129
  tail call void @free(ptr %hdr.i.i4.i126)
  br label %buchar_variant_typename.exit142

buchar_variant_typename.exit142:                  ; preds = %bucle_arc_release.exit124, %99, %do_release.i.i.i125, %skip_dtor.i.i.i132
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 3, ptr @__bucle.src.5.value, align 16
  store ptr %96, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %108 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.6.81, i64 noundef 6) #28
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
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %115) #28
  %putchar.i146 = tail call i32 @putchar(i32 32)
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !22
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %118) #28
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
    i64 0, label %.thread981
    i64 1, label %.thread984
    i64 2, label %.thread
    i64 3, label %150
  ]

.thread981:                                       ; preds = %140
  %141 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %142 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %143 = icmp eq i64 %141, %142
  %cond.fr1033 = freeze i1 %143
  br i1 %cond.fr1033, label %170, label %buchar_variant_eq.exit186.thread

.thread984:                                       ; preds = %140
  %144 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %145 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %146 = fcmp oeq double %144, %145
  %cond.fr1032 = freeze i1 %146
  br i1 %cond.fr1032, label %170, label %buchar_variant_eq.exit186.thread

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
  %cond.fr1029 = freeze i1 %161
  br i1 %cond.fr1029, label %170, label %buchar_variant_eq.exit186.thread

162:                                              ; preds = %150
  %163 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %164 = load ptr, ptr %163, align 8, !tbaa !22
  %165 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %166 = load ptr, ptr %165, align 8, !tbaa !22
  %167 = tail call i32 @memcmp(ptr noundef %164, ptr noundef %166, i64 noundef %155)
  %.fr1035 = freeze i32 %167
  %168 = icmp eq i32 %.fr1035, 0
  %169 = icmp eq i32 %.fr1035, 0
  br i1 %168, label %170, label %buchar_variant_eq.exit186.thread

170:                                              ; preds = %.thread981, %.thread984, %162, %158
  %.shrunk.i1851030 = phi i1 [ true, %158 ], [ true, %.thread981 ], [ %169, %162 ], [ true, %.thread984 ]
  br label %buchar_variant_eq.exit186.thread

buchar_variant_eq.exit186.thread:                 ; preds = %.thread, %150, %140, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184, %.thread981, %.thread984, %162, %158, %170
  %.shrunk.i1851028 = phi i1 [ %.shrunk.i1851030, %170 ], [ false, %150 ], [ false, %.thread981 ], [ false, %158 ], [ %169, %162 ], [ false, %.thread984 ], [ false, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184 ], [ false, %140 ], [ false, %.thread ]
  %171 = phi ptr [ @.str.3, %170 ], [ @.str.4, %150 ], [ @.str.4, %.thread981 ], [ @.str.4, %158 ], [ @.str.4, %162 ], [ @.str.4, %.thread984 ], [ @.str.4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit184 ], [ @.str.4, %140 ], [ @.str.4, %.thread ]
  %172 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %171) #28
  %putchar.i187 = tail call i32 @putchar(i32 32)
  %spec.select = select i1 %.shrunk.i1851028, ptr @.str.4, ptr @.str.3
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %spec.select) #28
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %174 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %175 = icmp eq i64 %174, 3
  br i1 %175, label %176, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

176:                                              ; preds = %buchar_variant_eq.exit186.thread
  %177 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %178 = inttoptr i64 %177 to ptr
  %179 = icmp eq i64 %177, 0
  br i1 %179, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205, label %do_release.i.i.i189

do_release.i.i.i189:                              ; preds = %176
  %hdr.i.i4.i190 = getelementptr i8, ptr %178, i64 -16
  %rc.i.i5.i191 = load i64, ptr %hdr.i.i4.i190, align 4
  %rc1.i.i.i192 = add i64 %rc.i.i5.i191, -1
  store i64 %rc1.i.i.i192, ptr %hdr.i.i4.i190, align 4
  %180 = icmp eq i64 %rc1.i.i.i192, 0
  br i1 %180, label %do_free.i.i.i193, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

do_free.i.i.i193:                                 ; preds = %do_release.i.i.i189
  %tidp.i.i.i194 = getelementptr i8, ptr %178, i64 -8
  %tid.i.i.i195 = load i32, ptr %tidp.i.i.i194, align 4
  %181 = add i32 %tid.i.i.i195, -1
  %182 = icmp ult i32 %181, 63
  br i1 %182, label %lookup_desc.i.i.i197, label %skip_dtor.i.i.i196

lookup_desc.i.i.i197:                             ; preds = %do_free.i.i.i193
  %idx.i.i.i198 = zext nneg i32 %tid.i.i.i195 to i64
  %slot.i.i.i199 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i198
  %desc.i.i.i200 = load ptr, ptr %slot.i.i.i199, align 8
  %183 = icmp eq ptr %desc.i.i.i200, null
  br i1 %183, label %skip_dtor.i.i.i196, label %read_dtor.i.i.i201

read_dtor.i.i.i201:                               ; preds = %lookup_desc.i.i.i197
  %dtorp.i.i.i202 = getelementptr inbounds nuw i8, ptr %desc.i.i.i200, i64 16
  %dtor.i.i.i203 = load ptr, ptr %dtorp.i.i.i202, align 8
  %184 = icmp eq ptr %dtor.i.i.i203, null
  br i1 %184, label %skip_dtor.i.i.i196, label %call_dtor.i.i.i204

call_dtor.i.i.i204:                               ; preds = %read_dtor.i.i.i201
  tail call void %dtor.i.i.i203(ptr nonnull %178) #28
  br label %skip_dtor.i.i.i196

skip_dtor.i.i.i196:                               ; preds = %call_dtor.i.i.i204, %read_dtor.i.i.i201, %lookup_desc.i.i.i197, %do_free.i.i.i193
  tail call void @free(ptr %hdr.i.i4.i190)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit205

__arc_elem_witness_tagged_union_int_float_complex_string.exit205: ; preds = %buchar_variant_eq.exit186.thread, %176, %do_release.i.i.i189, %skip_dtor.i.i.i196
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %185 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %186 = icmp eq i64 %185, 0
  %187 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.fr = freeze i64 %187
  %188 = icmp eq i64 %.fr, 7
  %189 = and i1 %186, %188
  %190 = select i1 %189, ptr @.str.3, ptr @.str.4
  %191 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %190) #28
  %putchar.i208 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i209 = tail call i32 @putchar(i32 10)
  %192 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.277, i64 5)
  %193 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %194 = icmp eq i64 %193, 3
  br i1 %194, label %195, label %do_release.i.i.i227

195:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit205
  %196 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %197 = inttoptr i64 %196 to ptr
  %198 = icmp eq i64 %196, 0
  br i1 %198, label %do_release.i.i.i227, label %do_release.i.i.i210

do_release.i.i.i210:                              ; preds = %195
  %hdr.i.i4.i211 = getelementptr i8, ptr %197, i64 -16
  %rc.i.i5.i212 = load i64, ptr %hdr.i.i4.i211, align 4
  %rc1.i.i.i213 = add i64 %rc.i.i5.i212, -1
  store i64 %rc1.i.i.i213, ptr %hdr.i.i4.i211, align 4
  %199 = icmp eq i64 %rc1.i.i.i213, 0
  br i1 %199, label %do_free.i.i.i214, label %do_release.i.i.i227

do_free.i.i.i214:                                 ; preds = %do_release.i.i.i210
  %tidp.i.i.i215 = getelementptr i8, ptr %197, i64 -8
  %tid.i.i.i216 = load i32, ptr %tidp.i.i.i215, align 4
  %200 = add i32 %tid.i.i.i216, -1
  %201 = icmp ult i32 %200, 63
  br i1 %201, label %lookup_desc.i.i.i218, label %skip_dtor.i.i.i217

lookup_desc.i.i.i218:                             ; preds = %do_free.i.i.i214
  %idx.i.i.i219 = zext nneg i32 %tid.i.i.i216 to i64
  %slot.i.i.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i219
  %desc.i.i.i221 = load ptr, ptr %slot.i.i.i220, align 8
  %202 = icmp eq ptr %desc.i.i.i221, null
  br i1 %202, label %skip_dtor.i.i.i217, label %read_dtor.i.i.i222

read_dtor.i.i.i222:                               ; preds = %lookup_desc.i.i.i218
  %dtorp.i.i.i223 = getelementptr inbounds nuw i8, ptr %desc.i.i.i221, i64 16
  %dtor.i.i.i224 = load ptr, ptr %dtorp.i.i.i223, align 8
  %203 = icmp eq ptr %dtor.i.i.i224, null
  br i1 %203, label %skip_dtor.i.i.i217, label %call_dtor.i.i.i225

call_dtor.i.i.i225:                               ; preds = %read_dtor.i.i.i222
  tail call void %dtor.i.i.i224(ptr nonnull %197) #28
  br label %skip_dtor.i.i.i217

skip_dtor.i.i.i217:                               ; preds = %call_dtor.i.i.i225, %read_dtor.i.i.i222, %lookup_desc.i.i.i218, %do_free.i.i.i214
  tail call void @free(ptr %hdr.i.i4.i211)
  br label %do_release.i.i.i227

do_release.i.i.i227:                              ; preds = %skip_dtor.i.i.i217, %do_release.i.i.i210, %195, %__arc_elem_witness_tagged_union_int_float_complex_string.exit205
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %192, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %hdr.i.i4.i228 = getelementptr i8, ptr %192, i64 -16
  %rc.i.i5.i229 = load i64, ptr %hdr.i.i4.i228, align 4
  %rc1.i.i.i230 = add i64 %rc.i.i5.i229, -1
  store i64 %rc1.i.i.i230, ptr %hdr.i.i4.i228, align 4
  %204 = icmp eq i64 %rc1.i.i.i230, 0
  br i1 %204, label %do_free.i.i.i231, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit243

do_free.i.i.i231:                                 ; preds = %do_release.i.i.i227
  %tidp.i.i.i232 = getelementptr i8, ptr %192, i64 -8
  %tid.i.i.i233 = load i32, ptr %tidp.i.i.i232, align 4
  %205 = add i32 %tid.i.i.i233, -1
  %206 = icmp ult i32 %205, 63
  br i1 %206, label %lookup_desc.i.i.i235, label %skip_dtor.i.i.i234

lookup_desc.i.i.i235:                             ; preds = %do_free.i.i.i231
  %idx.i.i.i236 = zext nneg i32 %tid.i.i.i233 to i64
  %slot.i.i.i237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i236
  %desc.i.i.i238 = load ptr, ptr %slot.i.i.i237, align 8
  %207 = icmp eq ptr %desc.i.i.i238, null
  br i1 %207, label %skip_dtor.i.i.i234, label %read_dtor.i.i.i239

read_dtor.i.i.i239:                               ; preds = %lookup_desc.i.i.i235
  %dtorp.i.i.i240 = getelementptr inbounds nuw i8, ptr %desc.i.i.i238, i64 16
  %dtor.i.i.i241 = load ptr, ptr %dtorp.i.i.i240, align 8
  %208 = icmp eq ptr %dtor.i.i.i241, null
  br i1 %208, label %skip_dtor.i.i.i234, label %call_dtor.i.i.i242

call_dtor.i.i.i242:                               ; preds = %read_dtor.i.i.i239
  tail call void %dtor.i.i.i241(ptr nonnull %192) #28
  br label %skip_dtor.i.i.i234

skip_dtor.i.i.i234:                               ; preds = %call_dtor.i.i.i242, %read_dtor.i.i.i239, %lookup_desc.i.i.i235, %do_free.i.i.i231
  tail call void @free(ptr %hdr.i.i4.i228)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit243

__arc_elem_witness_tagged_union_int_float_complex_string.exit243: ; preds = %do_release.i.i.i227, %skip_dtor.i.i.i234
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %209 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.293, i64 4)
  %210 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %211 = icmp eq i64 %210, 3
  br i1 %211, label %212, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

212:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit243
  %213 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %214 = inttoptr i64 %213 to ptr
  %215 = icmp eq i64 %213, 0
  br i1 %215, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329, label %do_release.i.i.i244

do_release.i.i.i244:                              ; preds = %212
  %hdr.i.i4.i245 = getelementptr i8, ptr %214, i64 -16
  %rc.i.i5.i246 = load i64, ptr %hdr.i.i4.i245, align 4
  %rc1.i.i.i247 = add i64 %rc.i.i5.i246, -1
  store i64 %rc1.i.i.i247, ptr %hdr.i.i4.i245, align 4
  %216 = icmp eq i64 %rc1.i.i.i247, 0
  br i1 %216, label %do_free.i.i.i248, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

do_free.i.i.i248:                                 ; preds = %do_release.i.i.i244
  %tidp.i.i.i249 = getelementptr i8, ptr %214, i64 -8
  %tid.i.i.i250 = load i32, ptr %tidp.i.i.i249, align 4
  %217 = add i32 %tid.i.i.i250, -1
  %218 = icmp ult i32 %217, 63
  br i1 %218, label %lookup_desc.i.i.i252, label %skip_dtor.i.i.i251

lookup_desc.i.i.i252:                             ; preds = %do_free.i.i.i248
  %idx.i.i.i253 = zext nneg i32 %tid.i.i.i250 to i64
  %slot.i.i.i254 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i253
  %desc.i.i.i255 = load ptr, ptr %slot.i.i.i254, align 8
  %219 = icmp eq ptr %desc.i.i.i255, null
  br i1 %219, label %skip_dtor.i.i.i251, label %read_dtor.i.i.i256

read_dtor.i.i.i256:                               ; preds = %lookup_desc.i.i.i252
  %dtorp.i.i.i257 = getelementptr inbounds nuw i8, ptr %desc.i.i.i255, i64 16
  %dtor.i.i.i258 = load ptr, ptr %dtorp.i.i.i257, align 8
  %220 = icmp eq ptr %dtor.i.i.i258, null
  br i1 %220, label %skip_dtor.i.i.i251, label %call_dtor.i.i.i259

call_dtor.i.i.i259:                               ; preds = %read_dtor.i.i.i256
  tail call void %dtor.i.i.i258(ptr nonnull %214) #28
  br label %skip_dtor.i.i.i251

skip_dtor.i.i.i251:                               ; preds = %call_dtor.i.i.i259, %read_dtor.i.i.i256, %lookup_desc.i.i.i252, %do_free.i.i.i248
  tail call void @free(ptr %hdr.i.i4.i245)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit329

__arc_elem_witness_tagged_union_int_float_complex_string.exit329: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit243, %212, %do_release.i.i.i244, %skip_dtor.i.i.i251
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %209, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i261 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %221 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.345, i64 5)
  %222 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %223 = icmp eq i64 %222, 3
  br i1 %223, label %224, label %do_release.i.i.i347

224:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit329
  %225 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %226 = inttoptr i64 %225 to ptr
  %227 = icmp eq i64 %225, 0
  br i1 %227, label %do_release.i.i.i347, label %do_release.i.i.i330

do_release.i.i.i330:                              ; preds = %224
  %hdr.i.i4.i331 = getelementptr i8, ptr %226, i64 -16
  %rc.i.i5.i332 = load i64, ptr %hdr.i.i4.i331, align 4
  %rc1.i.i.i333 = add i64 %rc.i.i5.i332, -1
  store i64 %rc1.i.i.i333, ptr %hdr.i.i4.i331, align 4
  %228 = icmp eq i64 %rc1.i.i.i333, 0
  br i1 %228, label %do_free.i.i.i334, label %do_release.i.i.i347

do_free.i.i.i334:                                 ; preds = %do_release.i.i.i330
  %tidp.i.i.i335 = getelementptr i8, ptr %226, i64 -8
  %tid.i.i.i336 = load i32, ptr %tidp.i.i.i335, align 4
  %229 = add i32 %tid.i.i.i336, -1
  %230 = icmp ult i32 %229, 63
  br i1 %230, label %lookup_desc.i.i.i338, label %skip_dtor.i.i.i337

lookup_desc.i.i.i338:                             ; preds = %do_free.i.i.i334
  %idx.i.i.i339 = zext nneg i32 %tid.i.i.i336 to i64
  %slot.i.i.i340 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i339
  %desc.i.i.i341 = load ptr, ptr %slot.i.i.i340, align 8
  %231 = icmp eq ptr %desc.i.i.i341, null
  br i1 %231, label %skip_dtor.i.i.i337, label %read_dtor.i.i.i342

read_dtor.i.i.i342:                               ; preds = %lookup_desc.i.i.i338
  %dtorp.i.i.i343 = getelementptr inbounds nuw i8, ptr %desc.i.i.i341, i64 16
  %dtor.i.i.i344 = load ptr, ptr %dtorp.i.i.i343, align 8
  %232 = icmp eq ptr %dtor.i.i.i344, null
  br i1 %232, label %skip_dtor.i.i.i337, label %call_dtor.i.i.i345

call_dtor.i.i.i345:                               ; preds = %read_dtor.i.i.i342
  tail call void %dtor.i.i.i344(ptr nonnull %226) #28
  br label %skip_dtor.i.i.i337

skip_dtor.i.i.i337:                               ; preds = %call_dtor.i.i.i345, %read_dtor.i.i.i342, %lookup_desc.i.i.i338, %do_free.i.i.i334
  tail call void @free(ptr %hdr.i.i4.i331)
  br label %do_release.i.i.i347

do_release.i.i.i347:                              ; preds = %skip_dtor.i.i.i337, %do_release.i.i.i330, %224, %__arc_elem_witness_tagged_union_int_float_complex_string.exit329
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %221, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i348 = getelementptr i8, ptr %221, i64 -16
  %rc.i.i5.i349 = load i64, ptr %hdr.i.i4.i348, align 4
  %rc1.i.i.i350 = add i64 %rc.i.i5.i349, -1
  store i64 %rc1.i.i.i350, ptr %hdr.i.i4.i348, align 4
  %233 = icmp eq i64 %rc1.i.i.i350, 0
  br i1 %233, label %do_free.i.i.i351, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit397

do_free.i.i.i351:                                 ; preds = %do_release.i.i.i347
  %tidp.i.i.i352 = getelementptr i8, ptr %221, i64 -8
  %tid.i.i.i353 = load i32, ptr %tidp.i.i.i352, align 4
  %234 = add i32 %tid.i.i.i353, -1
  %235 = icmp ult i32 %234, 63
  br i1 %235, label %lookup_desc.i.i.i355, label %skip_dtor.i.i.i354

lookup_desc.i.i.i355:                             ; preds = %do_free.i.i.i351
  %idx.i.i.i356 = zext nneg i32 %tid.i.i.i353 to i64
  %slot.i.i.i357 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i356
  %desc.i.i.i358 = load ptr, ptr %slot.i.i.i357, align 8
  %236 = icmp eq ptr %desc.i.i.i358, null
  br i1 %236, label %skip_dtor.i.i.i354, label %read_dtor.i.i.i359

read_dtor.i.i.i359:                               ; preds = %lookup_desc.i.i.i355
  %dtorp.i.i.i360 = getelementptr inbounds nuw i8, ptr %desc.i.i.i358, i64 16
  %dtor.i.i.i361 = load ptr, ptr %dtorp.i.i.i360, align 8
  %237 = icmp eq ptr %dtor.i.i.i361, null
  br i1 %237, label %skip_dtor.i.i.i354, label %call_dtor.i.i.i362

call_dtor.i.i.i362:                               ; preds = %read_dtor.i.i.i359
  tail call void %dtor.i.i.i361(ptr nonnull %221) #28
  br label %skip_dtor.i.i.i354

skip_dtor.i.i.i354:                               ; preds = %call_dtor.i.i.i362, %read_dtor.i.i.i359, %lookup_desc.i.i.i355, %do_free.i.i.i351
  tail call void @free(ptr %hdr.i.i4.i348)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit397

__arc_elem_witness_tagged_union_int_float_complex_string.exit397: ; preds = %do_release.i.i.i347, %skip_dtor.i.i.i354
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.transitions, align 16
  store double 1.100000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %238 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.380, i64 6)
  %239 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %240 = icmp eq i64 %239, 3
  br i1 %240, label %241, label %do_release.i.i.i415

241:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit397
  %242 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %243 = inttoptr i64 %242 to ptr
  %244 = icmp eq i64 %242, 0
  br i1 %244, label %do_release.i.i.i415, label %do_release.i.i.i398

do_release.i.i.i398:                              ; preds = %241
  %hdr.i.i4.i399 = getelementptr i8, ptr %243, i64 -16
  %rc.i.i5.i400 = load i64, ptr %hdr.i.i4.i399, align 4
  %rc1.i.i.i401 = add i64 %rc.i.i5.i400, -1
  store i64 %rc1.i.i.i401, ptr %hdr.i.i4.i399, align 4
  %245 = icmp eq i64 %rc1.i.i.i401, 0
  br i1 %245, label %do_free.i.i.i402, label %do_release.i.i.i415

do_free.i.i.i402:                                 ; preds = %do_release.i.i.i398
  %tidp.i.i.i403 = getelementptr i8, ptr %243, i64 -8
  %tid.i.i.i404 = load i32, ptr %tidp.i.i.i403, align 4
  %246 = add i32 %tid.i.i.i404, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i.i.i406, label %skip_dtor.i.i.i405

lookup_desc.i.i.i406:                             ; preds = %do_free.i.i.i402
  %idx.i.i.i407 = zext nneg i32 %tid.i.i.i404 to i64
  %slot.i.i.i408 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i407
  %desc.i.i.i409 = load ptr, ptr %slot.i.i.i408, align 8
  %248 = icmp eq ptr %desc.i.i.i409, null
  br i1 %248, label %skip_dtor.i.i.i405, label %read_dtor.i.i.i410

read_dtor.i.i.i410:                               ; preds = %lookup_desc.i.i.i406
  %dtorp.i.i.i411 = getelementptr inbounds nuw i8, ptr %desc.i.i.i409, i64 16
  %dtor.i.i.i412 = load ptr, ptr %dtorp.i.i.i411, align 8
  %249 = icmp eq ptr %dtor.i.i.i412, null
  br i1 %249, label %skip_dtor.i.i.i405, label %call_dtor.i.i.i413

call_dtor.i.i.i413:                               ; preds = %read_dtor.i.i.i410
  tail call void %dtor.i.i.i412(ptr nonnull %243) #28
  br label %skip_dtor.i.i.i405

skip_dtor.i.i.i405:                               ; preds = %call_dtor.i.i.i413, %read_dtor.i.i.i410, %lookup_desc.i.i.i406, %do_free.i.i.i402
  tail call void @free(ptr %hdr.i.i4.i399)
  br label %do_release.i.i.i415

do_release.i.i.i415:                              ; preds = %skip_dtor.i.i.i405, %do_release.i.i.i398, %241, %__arc_elem_witness_tagged_union_int_float_complex_string.exit397
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %238, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i416 = getelementptr i8, ptr %238, i64 -16
  %rc.i.i5.i417 = load i64, ptr %hdr.i.i4.i416, align 4
  %rc1.i.i.i418 = add i64 %rc.i.i5.i417, -1
  store i64 %rc1.i.i.i418, ptr %hdr.i.i4.i416, align 4
  %250 = icmp eq i64 %rc1.i.i.i418, 0
  br i1 %250, label %do_free.i.i.i419, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit431

do_free.i.i.i419:                                 ; preds = %do_release.i.i.i415
  %tidp.i.i.i420 = getelementptr i8, ptr %238, i64 -8
  %tid.i.i.i421 = load i32, ptr %tidp.i.i.i420, align 4
  %251 = add i32 %tid.i.i.i421, -1
  %252 = icmp ult i32 %251, 63
  br i1 %252, label %lookup_desc.i.i.i423, label %skip_dtor.i.i.i422

lookup_desc.i.i.i423:                             ; preds = %do_free.i.i.i419
  %idx.i.i.i424 = zext nneg i32 %tid.i.i.i421 to i64
  %slot.i.i.i425 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i424
  %desc.i.i.i426 = load ptr, ptr %slot.i.i.i425, align 8
  %253 = icmp eq ptr %desc.i.i.i426, null
  br i1 %253, label %skip_dtor.i.i.i422, label %read_dtor.i.i.i427

read_dtor.i.i.i427:                               ; preds = %lookup_desc.i.i.i423
  %dtorp.i.i.i428 = getelementptr inbounds nuw i8, ptr %desc.i.i.i426, i64 16
  %dtor.i.i.i429 = load ptr, ptr %dtorp.i.i.i428, align 8
  %254 = icmp eq ptr %dtor.i.i.i429, null
  br i1 %254, label %skip_dtor.i.i.i422, label %call_dtor.i.i.i430

call_dtor.i.i.i430:                               ; preds = %read_dtor.i.i.i427
  tail call void %dtor.i.i.i429(ptr nonnull %238) #28
  br label %skip_dtor.i.i.i422

skip_dtor.i.i.i422:                               ; preds = %call_dtor.i.i.i430, %read_dtor.i.i.i427, %lookup_desc.i.i.i423, %do_free.i.i.i419
  tail call void @free(ptr %hdr.i.i4.i416)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit431

__arc_elem_witness_tagged_union_int_float_complex_string.exit431: ; preds = %do_release.i.i.i415, %skip_dtor.i.i.i422
  store i64 2, ptr @__bucle.src.11.transitions, align 16
  store <2 x double> <double 1.300000e+01, double 1.400000e+01>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %255 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.401, i64 7)
  %256 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %257 = icmp eq i64 %256, 3
  br i1 %257, label %258, label %do_release.i.i.i449

258:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit431
  %259 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %260 = inttoptr i64 %259 to ptr
  %261 = icmp eq i64 %259, 0
  br i1 %261, label %do_release.i.i.i449, label %do_release.i.i.i432

do_release.i.i.i432:                              ; preds = %258
  %hdr.i.i4.i433 = getelementptr i8, ptr %260, i64 -16
  %rc.i.i5.i434 = load i64, ptr %hdr.i.i4.i433, align 4
  %rc1.i.i.i435 = add i64 %rc.i.i5.i434, -1
  store i64 %rc1.i.i.i435, ptr %hdr.i.i4.i433, align 4
  %262 = icmp eq i64 %rc1.i.i.i435, 0
  br i1 %262, label %do_free.i.i.i436, label %do_release.i.i.i449

do_free.i.i.i436:                                 ; preds = %do_release.i.i.i432
  %tidp.i.i.i437 = getelementptr i8, ptr %260, i64 -8
  %tid.i.i.i438 = load i32, ptr %tidp.i.i.i437, align 4
  %263 = add i32 %tid.i.i.i438, -1
  %264 = icmp ult i32 %263, 63
  br i1 %264, label %lookup_desc.i.i.i440, label %skip_dtor.i.i.i439

lookup_desc.i.i.i440:                             ; preds = %do_free.i.i.i436
  %idx.i.i.i441 = zext nneg i32 %tid.i.i.i438 to i64
  %slot.i.i.i442 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i441
  %desc.i.i.i443 = load ptr, ptr %slot.i.i.i442, align 8
  %265 = icmp eq ptr %desc.i.i.i443, null
  br i1 %265, label %skip_dtor.i.i.i439, label %read_dtor.i.i.i444

read_dtor.i.i.i444:                               ; preds = %lookup_desc.i.i.i440
  %dtorp.i.i.i445 = getelementptr inbounds nuw i8, ptr %desc.i.i.i443, i64 16
  %dtor.i.i.i446 = load ptr, ptr %dtorp.i.i.i445, align 8
  %266 = icmp eq ptr %dtor.i.i.i446, null
  br i1 %266, label %skip_dtor.i.i.i439, label %call_dtor.i.i.i447

call_dtor.i.i.i447:                               ; preds = %read_dtor.i.i.i444
  tail call void %dtor.i.i.i446(ptr nonnull %260) #28
  br label %skip_dtor.i.i.i439

skip_dtor.i.i.i439:                               ; preds = %call_dtor.i.i.i447, %read_dtor.i.i.i444, %lookup_desc.i.i.i440, %do_free.i.i.i436
  tail call void @free(ptr %hdr.i.i4.i433)
  br label %do_release.i.i.i449

do_release.i.i.i449:                              ; preds = %skip_dtor.i.i.i439, %do_release.i.i.i432, %258, %__arc_elem_witness_tagged_union_int_float_complex_string.exit431
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %255, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i450 = getelementptr i8, ptr %255, i64 -16
  %rc.i.i5.i451 = load i64, ptr %hdr.i.i4.i450, align 4
  %rc1.i.i.i452 = add i64 %rc.i.i5.i451, -1
  store i64 %rc1.i.i.i452, ptr %hdr.i.i4.i450, align 4
  %267 = icmp eq i64 %rc1.i.i.i452, 0
  br i1 %267, label %do_free.i.i.i453, label %buchar_variant_typename.exit466

do_free.i.i.i453:                                 ; preds = %do_release.i.i.i449
  %tidp.i.i.i454 = getelementptr i8, ptr %255, i64 -8
  %tid.i.i.i455 = load i32, ptr %tidp.i.i.i454, align 4
  %268 = add i32 %tid.i.i.i455, -1
  %269 = icmp ult i32 %268, 63
  br i1 %269, label %lookup_desc.i.i.i457, label %skip_dtor.i.i.i456

lookup_desc.i.i.i457:                             ; preds = %do_free.i.i.i453
  %idx.i.i.i458 = zext nneg i32 %tid.i.i.i455 to i64
  %slot.i.i.i459 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i458
  %desc.i.i.i460 = load ptr, ptr %slot.i.i.i459, align 8
  %270 = icmp eq ptr %desc.i.i.i460, null
  br i1 %270, label %skip_dtor.i.i.i456, label %read_dtor.i.i.i461

read_dtor.i.i.i461:                               ; preds = %lookup_desc.i.i.i457
  %dtorp.i.i.i462 = getelementptr inbounds nuw i8, ptr %desc.i.i.i460, i64 16
  %dtor.i.i.i463 = load ptr, ptr %dtorp.i.i.i462, align 8
  %271 = icmp eq ptr %dtor.i.i.i463, null
  br i1 %271, label %skip_dtor.i.i.i456, label %call_dtor.i.i.i464

call_dtor.i.i.i464:                               ; preds = %read_dtor.i.i.i461
  tail call void %dtor.i.i.i463(ptr nonnull %255) #28
  br label %skip_dtor.i.i.i456

skip_dtor.i.i.i456:                               ; preds = %call_dtor.i.i.i464, %read_dtor.i.i.i461, %lookup_desc.i.i.i457, %do_free.i.i.i453
  tail call void @free(ptr %hdr.i.i4.i450)
  br label %buchar_variant_typename.exit466

buchar_variant_typename.exit466:                  ; preds = %do_release.i.i.i449, %skip_dtor.i.i.i456
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 16, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %272 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.78, i64 noundef 3) #28
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.11.transitions)
  %putchar.i467 = tail call i32 @putchar(i32 32)
  %273 = getelementptr inbounds nuw i8, ptr %272, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !22
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %274) #28
  %putchar.i468 = tail call i32 @putchar(i32 10)
  %hdr.i470 = getelementptr i8, ptr %272, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 8
  %rc1.i472 = add i64 %rc.i471, -1
  store i64 %rc1.i472, ptr %hdr.i470, align 8
  %276 = icmp eq i64 %rc1.i472, 0
  br i1 %276, label %do_free.i473, label %bucle_arc_release.exit485

do_free.i473:                                     ; preds = %buchar_variant_typename.exit466
  %tidp.i474 = getelementptr i8, ptr %272, i64 -8
  %tid.i475 = load i32, ptr %tidp.i474, align 4
  %277 = add i32 %tid.i475, -1
  %278 = icmp ult i32 %277, 63
  br i1 %278, label %lookup_desc.i477, label %skip_dtor.i476

lookup_desc.i477:                                 ; preds = %do_free.i473
  %idx.i478 = zext nneg i32 %tid.i475 to i64
  %slot.i479 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i478
  %desc.i480 = load ptr, ptr %slot.i479, align 8
  %279 = icmp eq ptr %desc.i480, null
  br i1 %279, label %skip_dtor.i476, label %read_dtor.i481

read_dtor.i481:                                   ; preds = %lookup_desc.i477
  %dtorp.i482 = getelementptr inbounds nuw i8, ptr %desc.i480, i64 16
  %dtor.i483 = load ptr, ptr %dtorp.i482, align 8
  %280 = icmp eq ptr %dtor.i483, null
  br i1 %280, label %skip_dtor.i476, label %call_dtor.i484

call_dtor.i484:                                   ; preds = %read_dtor.i481
  tail call void %dtor.i483(ptr nonnull %272)
  br label %skip_dtor.i476

skip_dtor.i476:                                   ; preds = %call_dtor.i484, %read_dtor.i481, %lookup_desc.i477, %do_free.i473
  tail call void @free(ptr %hdr.i470)
  br label %bucle_arc_release.exit485

bucle_arc_release.exit485:                        ; preds = %buchar_variant_typename.exit466, %skip_dtor.i476
  %281 = alloca { i64, [2 x i64] }, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %281, i8 0, i64 24, i1 false)
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.12.string_value, align 16
  %.sroa.4.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  %.sroa.6.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  %282 = icmp eq i64 %.sroa.0.0.copyload.i, 3
  br i1 %282, label %283, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit1.i

283:                                              ; preds = %bucle_arc_release.exit485
  %284 = icmp eq i64 %.sroa.4.0.copyload.i, 0
  br i1 %284, label %.thread12.i, label %do_release.i.i.i.i

.thread12.i:                                      ; preds = %283
  store i64 3, ptr %281, align 8
  %.sroa.6.0..sroa_idx911.i = getelementptr inbounds nuw i8, ptr %281, i64 16
  store i64 %.sroa.6.0.copyload.i, ptr %.sroa.6.0..sroa_idx911.i, align 8
  br label %__bucle.src.4.echo.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit1.i: ; preds = %bucle_arc_release.exit485
  store i64 %.sroa.0.0.copyload.i, ptr %281, align 8
  %.sroa.4.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %281, i64 8
  store i64 %.sroa.4.0.copyload.i, ptr %.sroa.4.0..sroa_idx.i, align 8
  %.sroa.6.0..sroa_idx.i = getelementptr inbounds nuw i8, ptr %281, i64 16
  store i64 %.sroa.6.0.copyload.i, ptr %.sroa.6.0..sroa_idx.i, align 8
  br label %__bucle.src.4.echo.exit

do_release.i.i.i.i:                               ; preds = %283
  %285 = inttoptr i64 %.sroa.4.0.copyload.i to ptr
  %hdr.i.i2.i.i = getelementptr i8, ptr %285, i64 -16
  %rc.i.i3.i.i = load i64, ptr %hdr.i.i2.i.i, align 4
  %286 = add i64 %rc.i.i3.i.i, 1
  store i64 %286, ptr %hdr.i.i2.i.i, align 4
  store i64 3, ptr %281, align 8
  %.sroa.4.0..sroa_idx8.i = getelementptr inbounds nuw i8, ptr %281, i64 8
  store i64 %.sroa.4.0.copyload.i, ptr %.sroa.4.0..sroa_idx8.i, align 8
  %.sroa.6.0..sroa_idx9.i = getelementptr inbounds nuw i8, ptr %281, i64 16
  store i64 %.sroa.6.0.copyload.i, ptr %.sroa.6.0..sroa_idx9.i, align 8
  %287 = icmp eq i64 %286, 0
  br i1 %287, label %do_free.i.i.i.i, label %__bucle.src.4.echo.exit

do_free.i.i.i.i:                                  ; preds = %do_release.i.i.i.i
  %tidp.i.i.i.i = getelementptr i8, ptr %285, i64 -8
  %tid.i.i.i.i = load i32, ptr %tidp.i.i.i.i, align 4
  %288 = add i32 %tid.i.i.i.i, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i.i.i.i, label %skip_dtor.i.i.i.i

lookup_desc.i.i.i.i:                              ; preds = %do_free.i.i.i.i
  %idx.i.i.i.i = zext nneg i32 %tid.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  %desc.i.i.i.i = load ptr, ptr %slot.i.i.i.i, align 8
  %290 = icmp eq ptr %desc.i.i.i.i, null
  br i1 %290, label %skip_dtor.i.i.i.i, label %read_dtor.i.i.i.i

read_dtor.i.i.i.i:                                ; preds = %lookup_desc.i.i.i.i
  %dtorp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 16
  %dtor.i.i.i.i = load ptr, ptr %dtorp.i.i.i.i, align 8
  %291 = icmp eq ptr %dtor.i.i.i.i, null
  br i1 %291, label %skip_dtor.i.i.i.i, label %call_dtor.i.i.i.i

call_dtor.i.i.i.i:                                ; preds = %read_dtor.i.i.i.i
  tail call void %dtor.i.i.i.i(ptr nonnull %285) #28
  br label %skip_dtor.i.i.i.i

skip_dtor.i.i.i.i:                                ; preds = %call_dtor.i.i.i.i, %read_dtor.i.i.i.i, %lookup_desc.i.i.i.i, %do_free.i.i.i.i
  tail call void @free(ptr %hdr.i.i2.i.i)
  br label %__bucle.src.4.echo.exit

__bucle.src.4.echo.exit:                          ; preds = %.thread12.i, %__arc_elem_witness_tagged_union_int_float_complex_string.exit1.i, %do_release.i.i.i.i, %skip_dtor.i.i.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.8.returned, ptr noundef nonnull align 8 dereferenceable(24) %281, i64 24, i1 false)
  %292 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !27
  %293 = icmp ult i64 %292, 4
  br i1 %293, label %294, label %buchar_variant_typename.exit486

294:                                              ; preds = %__bucle.src.4.echo.exit
  %295 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %292
  %296 = load ptr, ptr %295, align 8
  br label %buchar_variant_typename.exit486

buchar_variant_typename.exit486:                  ; preds = %__bucle.src.4.echo.exit, %294
  %297 = phi ptr [ %296, %294 ], [ @.str.7.82, %__bucle.src.4.echo.exit ]
  %298 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %297)
  %299 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull %297, i64 noundef %298) #28
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.8.returned)
  %putchar.i487 = tail call i32 @putchar(i32 32)
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 16
  %301 = load ptr, ptr %300, align 8, !tbaa !22
  %302 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %301) #28
  %putchar.i488 = tail call i32 @putchar(i32 10)
  %hdr.i490 = getelementptr i8, ptr %299, i64 -16
  %rc.i491 = load i64, ptr %hdr.i490, align 8
  %rc1.i492 = add i64 %rc.i491, -1
  store i64 %rc1.i492, ptr %hdr.i490, align 8
  %303 = icmp eq i64 %rc1.i492, 0
  br i1 %303, label %do_free.i493, label %bucle_arc_release.exit505

do_free.i493:                                     ; preds = %buchar_variant_typename.exit486
  %tidp.i494 = getelementptr i8, ptr %299, i64 -8
  %tid.i495 = load i32, ptr %tidp.i494, align 4
  %304 = add i32 %tid.i495, -1
  %305 = icmp ult i32 %304, 63
  br i1 %305, label %lookup_desc.i497, label %skip_dtor.i496

lookup_desc.i497:                                 ; preds = %do_free.i493
  %idx.i498 = zext nneg i32 %tid.i495 to i64
  %slot.i499 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i498
  %desc.i500 = load ptr, ptr %slot.i499, align 8
  %306 = icmp eq ptr %desc.i500, null
  br i1 %306, label %skip_dtor.i496, label %read_dtor.i501

read_dtor.i501:                                   ; preds = %lookup_desc.i497
  %dtorp.i502 = getelementptr inbounds nuw i8, ptr %desc.i500, i64 16
  %dtor.i503 = load ptr, ptr %dtorp.i502, align 8
  %307 = icmp eq ptr %dtor.i503, null
  br i1 %307, label %skip_dtor.i496, label %call_dtor.i504

call_dtor.i504:                                   ; preds = %read_dtor.i501
  tail call void %dtor.i503(ptr nonnull %299)
  br label %skip_dtor.i496

skip_dtor.i496:                                   ; preds = %call_dtor.i504, %read_dtor.i501, %lookup_desc.i497, %do_free.i493
  tail call void @free(ptr %hdr.i490)
  br label %bucle_arc_release.exit505

bucle_arc_release.exit505:                        ; preds = %buchar_variant_typename.exit486, %skip_dtor.i496
  %308 = load i64, ptr @__bucle.src.8.returned, align 16
  %309 = icmp eq i64 %308, 0
  br i1 %309, label %variant.match.body.22, label %variant.match.otherwise.20

__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split: ; preds = %do_free.i936, %lookup_desc.i940, %read_dtor.i944, %call_dtor.i947, %do_free.i917, %lookup_desc.i921, %read_dtor.i925, %call_dtor.i928
  %hdr.i933.sink = phi ptr [ %hdr.i914, %do_free.i917 ], [ %hdr.i914, %call_dtor.i928 ], [ %hdr.i914, %read_dtor.i925 ], [ %hdr.i914, %lookup_desc.i921 ], [ %hdr.i933, %call_dtor.i947 ], [ %hdr.i933, %read_dtor.i944 ], [ %hdr.i933, %lookup_desc.i940 ], [ %hdr.i933, %do_free.i936 ]
  tail call void @free(ptr %hdr.i933.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527

__arc_elem_witness_tagged_union_int_float_complex_string.exit527: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split, %variant.match.body.22, %variant.match.otherwise.20
  %310 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.456, i64 6)
  store i64 3, ptr @__bucle.src.12.record_value, align 16
  store ptr %310, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.12.record_value)
  %putchar.i506 = tail call i32 @putchar(i32 10)
  %311 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.486, i64 5)
  %312 = ptrtoint ptr %311 to i64
  store i64 3, ptr @__bucle.src.11.tuple_value, align 16
  store i64 %312, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 16), align 16
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 24), align 8
  store i64 0, ptr @__bucle.src.12.tuple_number, align 8
  store i64 3, ptr @__bucle.src.13.tuple_payload, align 16
  store i64 %312, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 16), align 16
  %hdr.i.i.i525 = getelementptr i8, ptr %311, i64 -16
  %rc.i.i.i526 = load i64, ptr %hdr.i.i.i525, align 4
  %313 = add i64 %rc.i.i.i526, 1
  store i64 %313, ptr %hdr.i.i.i525, align 4
  store i64 9, ptr @__bucle.src.12.tuple_number, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.tuple_payload)
  %putchar.i528 = tail call i32 @putchar(i32 32)
  %314 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef 9) #28
  %putchar.i529 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) @__bucle.src.6.values, i8 0, i64 96, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), i8 0, i64 16, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8
  %315 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.581, i64 5)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), i8 0, i64 16, i1 false)
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8
  store ptr %315, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.values)
  %putchar.i530 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24))
  %putchar.i531 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48))
  %putchar.i532 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72))
  %putchar.i533 = tail call i32 @putchar(i32 10)
  %316 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.105, i64 4)
  %317 = tail call ptr @buchar_list_new(i64 24)
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %318, align 8, !tbaa !31
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %.8..8..8..sroa_idx1041 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 1, ptr %.8..8..8..sroa_idx1041, align 8
  %319 = getelementptr inbounds nuw i8, ptr %317, i64 8
  %320 = load i64, ptr %319, align 8, !tbaa !34
  %321 = add i64 %320, 1
  %322 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %323 = load i64, ptr %322, align 8, !tbaa !35
  %324 = icmp slt i64 %323, %321
  br i1 %324, label %325, label %326

325:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit527
  tail call fastcc void @list_grow(ptr noundef nonnull %317, i64 noundef %321) #29
  br label %326

326:                                              ; preds = %325, %__arc_elem_witness_tagged_union_int_float_complex_string.exit527
  %327 = load ptr, ptr %317, align 8, !tbaa !36
  %328 = getelementptr inbounds nuw i8, ptr %317, i64 24
  %329 = load i64, ptr %328, align 8, !tbaa !37
  %330 = mul i64 %329, %320
  %331 = getelementptr inbounds i8, ptr %327, i64 %330
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %331, ptr nonnull readonly align 8 %0, i64 %329, i1 false)
  %332 = load ptr, ptr %318, align 8, !tbaa !31
  %.not.i.i = icmp eq ptr %332, null
  br i1 %.not.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit550, label %do.i.i

do.i.i:                                           ; preds = %326
  tail call void %332(i64 0, ptr %331) #28
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit550

__arc_elem_witness_tagged_union_int_float_complex_string.exit550: ; preds = %do.i.i, %326
  store i64 %321, ptr %319, align 8, !tbaa !34
  %.16..sroa_idx1040 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %.16..sroa_idx1040, align 8
  store i64 1, ptr %1, align 8
  %.8..8..8..sroa_idx1039 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 2.500000e+00, ptr %.8..8..8..sroa_idx1039, align 8
  %333 = add i64 %320, 2
  %334 = load i64, ptr %322, align 8, !tbaa !35
  %335 = icmp slt i64 %334, %333
  br i1 %335, label %336, label %337

336:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit550
  tail call fastcc void @list_grow(ptr noundef nonnull %317, i64 noundef %333) #29
  br label %337

337:                                              ; preds = %336, %__arc_elem_witness_tagged_union_int_float_complex_string.exit550
  %338 = load ptr, ptr %317, align 8, !tbaa !36
  %339 = load i64, ptr %328, align 8, !tbaa !37
  %340 = mul i64 %339, %321
  %341 = getelementptr inbounds i8, ptr %338, i64 %340
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %341, ptr nonnull readonly align 8 %1, i64 %339, i1 false)
  %342 = load ptr, ptr %318, align 8, !tbaa !31
  %.not.i.i551 = icmp eq ptr %342, null
  br i1 %.not.i.i551, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit570, label %do.i.i552

do.i.i552:                                        ; preds = %337
  tail call void %342(i64 0, ptr %341) #28
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit570

__arc_elem_witness_tagged_union_int_float_complex_string.exit570: ; preds = %do.i.i552, %337
  store i64 %333, ptr %319, align 8, !tbaa !34
  store i64 2, ptr %2, align 8
  %.8..8..8..sroa_idx1038 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %.8..8..8..sroa_idx1038, align 8
  %343 = add i64 %320, 3
  %344 = load i64, ptr %322, align 8, !tbaa !35
  %345 = icmp slt i64 %344, %343
  br i1 %345, label %346, label %347

346:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit570
  tail call fastcc void @list_grow(ptr noundef nonnull %317, i64 noundef %343) #29
  br label %347

347:                                              ; preds = %346, %__arc_elem_witness_tagged_union_int_float_complex_string.exit570
  %348 = load ptr, ptr %317, align 8, !tbaa !36
  %349 = load i64, ptr %328, align 8, !tbaa !37
  %350 = mul i64 %349, %333
  %351 = getelementptr inbounds i8, ptr %348, i64 %350
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %351, ptr nonnull readonly align 8 %2, i64 %349, i1 false)
  %352 = load ptr, ptr %318, align 8, !tbaa !31
  %.not.i.i571 = icmp eq ptr %352, null
  br i1 %.not.i.i571, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit590, label %do.i.i572

do.i.i572:                                        ; preds = %347
  tail call void %352(i64 0, ptr %351) #28
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit590

__arc_elem_witness_tagged_union_int_float_complex_string.exit590: ; preds = %do.i.i572, %347
  store i64 %343, ptr %319, align 8, !tbaa !34
  %.16..sroa_idx1037 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %.16..sroa_idx1037, align 8
  store i64 3, ptr %3, align 8
  %.8..8..8..sroa_idx1036 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %316, ptr %.8..8..8..sroa_idx1036, align 8
  %353 = add i64 %320, 4
  %354 = load i64, ptr %322, align 8, !tbaa !35
  %355 = icmp slt i64 %354, %353
  br i1 %355, label %356, label %357

356:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit590
  tail call fastcc void @list_grow(ptr noundef nonnull %317, i64 noundef %353) #29
  br label %357

357:                                              ; preds = %356, %__arc_elem_witness_tagged_union_int_float_complex_string.exit590
  %358 = load ptr, ptr %317, align 8, !tbaa !36
  %359 = load i64, ptr %328, align 8, !tbaa !37
  %360 = mul i64 %359, %343
  %361 = getelementptr inbounds i8, ptr %358, i64 %360
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %361, ptr nonnull readonly align 8 %3, i64 %359, i1 false)
  %362 = load ptr, ptr %318, align 8, !tbaa !31
  %.not.i.i591 = icmp eq ptr %362, null
  br i1 %.not.i.i591, label %do_release.i.i.i594, label %do.i.i592

do.i.i592:                                        ; preds = %357
  tail call void %362(i64 0, ptr %361) #28
  br label %do_release.i.i.i594

do_release.i.i.i594:                              ; preds = %357, %do.i.i592
  store i64 %353, ptr %319, align 8, !tbaa !34
  %hdr.i.i4.i595 = getelementptr i8, ptr %316, i64 -16
  %rc.i.i5.i596 = load i64, ptr %hdr.i.i4.i595, align 4
  %rc1.i.i.i597 = add i64 %rc.i.i5.i596, -1
  store i64 %rc1.i.i.i597, ptr %hdr.i.i4.i595, align 4
  %363 = icmp eq i64 %rc1.i.i.i597, 0
  br i1 %363, label %do_free.i.i.i598, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit610

do_free.i.i.i598:                                 ; preds = %do_release.i.i.i594
  %tidp.i.i.i599 = getelementptr i8, ptr %316, i64 -8
  %tid.i.i.i600 = load i32, ptr %tidp.i.i.i599, align 4
  %364 = add i32 %tid.i.i.i600, -1
  %365 = icmp ult i32 %364, 63
  br i1 %365, label %lookup_desc.i.i.i602, label %skip_dtor.i.i.i601

lookup_desc.i.i.i602:                             ; preds = %do_free.i.i.i598
  %idx.i.i.i603 = zext nneg i32 %tid.i.i.i600 to i64
  %slot.i.i.i604 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i603
  %desc.i.i.i605 = load ptr, ptr %slot.i.i.i604, align 8
  %366 = icmp eq ptr %desc.i.i.i605, null
  br i1 %366, label %skip_dtor.i.i.i601, label %read_dtor.i.i.i606

read_dtor.i.i.i606:                               ; preds = %lookup_desc.i.i.i602
  %dtorp.i.i.i607 = getelementptr inbounds nuw i8, ptr %desc.i.i.i605, i64 16
  %dtor.i.i.i608 = load ptr, ptr %dtorp.i.i.i607, align 8
  %367 = icmp eq ptr %dtor.i.i.i608, null
  br i1 %367, label %skip_dtor.i.i.i601, label %call_dtor.i.i.i609

call_dtor.i.i.i609:                               ; preds = %read_dtor.i.i.i606
  tail call void %dtor.i.i.i608(ptr nonnull %316) #28
  br label %skip_dtor.i.i.i601

skip_dtor.i.i.i601:                               ; preds = %call_dtor.i.i.i609, %read_dtor.i.i.i606, %lookup_desc.i.i.i602, %do_free.i.i.i598
  tail call void @free(ptr %hdr.i.i4.i595)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit610

__arc_elem_witness_tagged_union_int_float_complex_string.exit610: ; preds = %do_release.i.i.i594, %skip_dtor.i.i.i601
  store ptr %317, ptr @__bucle.src.5.items, align 8
  %368 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.105, i64 4)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.target, align 16
  store ptr %368, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8
  %369 = load ptr, ptr @__bucle.src.5.items, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i64 24, i1 false)
  %370 = load i64, ptr %4, align 8, !tbaa !27
  %371 = icmp eq i64 %370, 3
  br i1 %371, label %372, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit614

372:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit610
  %373 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %374 = load i64, ptr %373, align 8, !tbaa !29
  %375 = icmp eq i64 %374, 0
  br i1 %375, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit631.critedge, label %do_retain.i.i.i611

do_retain.i.i.i611:                               ; preds = %372
  %376 = inttoptr i64 %374 to ptr
  %hdr.i.i.i612 = getelementptr i8, ptr %376, i64 -16
  %rc.i.i.i613 = load i64, ptr %hdr.i.i.i612, align 4
  %377 = add i64 %rc.i.i.i613, 1
  store i64 %377, ptr %hdr.i.i.i612, align 4
  call void @buchar_list_remove_variant(ptr %369, ptr nonnull %4)
  %rc.i.i5.i617 = load i64, ptr %hdr.i.i.i612, align 4
  %rc1.i.i.i618 = add i64 %rc.i.i5.i617, -1
  store i64 %rc1.i.i.i618, ptr %hdr.i.i.i612, align 4
  %378 = icmp eq i64 %rc1.i.i.i618, 0
  br i1 %378, label %do_free.i.i.i619, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit631

__arc_elem_witness_tagged_union_int_float_complex_string.exit614: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit610
  call void @buchar_list_remove_variant(ptr %369, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit631

do_free.i.i.i619:                                 ; preds = %do_retain.i.i.i611
  %tidp.i.i.i620 = getelementptr i8, ptr %376, i64 -8
  %tid.i.i.i621 = load i32, ptr %tidp.i.i.i620, align 4
  %379 = add i32 %tid.i.i.i621, -1
  %380 = icmp ult i32 %379, 63
  br i1 %380, label %lookup_desc.i.i.i623, label %skip_dtor.i.i.i622

lookup_desc.i.i.i623:                             ; preds = %do_free.i.i.i619
  %idx.i.i.i624 = zext nneg i32 %tid.i.i.i621 to i64
  %slot.i.i.i625 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i624
  %desc.i.i.i626 = load ptr, ptr %slot.i.i.i625, align 8
  %381 = icmp eq ptr %desc.i.i.i626, null
  br i1 %381, label %skip_dtor.i.i.i622, label %read_dtor.i.i.i627

read_dtor.i.i.i627:                               ; preds = %lookup_desc.i.i.i623
  %dtorp.i.i.i628 = getelementptr inbounds nuw i8, ptr %desc.i.i.i626, i64 16
  %dtor.i.i.i629 = load ptr, ptr %dtorp.i.i.i628, align 8
  %382 = icmp eq ptr %dtor.i.i.i629, null
  br i1 %382, label %skip_dtor.i.i.i622, label %call_dtor.i.i.i630

call_dtor.i.i.i630:                               ; preds = %read_dtor.i.i.i627
  tail call void %dtor.i.i.i629(ptr nonnull %376) #28
  br label %skip_dtor.i.i.i622

skip_dtor.i.i.i622:                               ; preds = %call_dtor.i.i.i630, %read_dtor.i.i.i627, %lookup_desc.i.i.i623, %do_free.i.i.i619
  tail call void @free(ptr %hdr.i.i.i612)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit631

__arc_elem_witness_tagged_union_int_float_complex_string.exit631.critedge: ; preds = %372
  call void @buchar_list_remove_variant(ptr %369, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit631

__arc_elem_witness_tagged_union_int_float_complex_string.exit631: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit631.critedge, %__arc_elem_witness_tagged_union_int_float_complex_string.exit614, %do_retain.i.i.i611, %skip_dtor.i.i.i622
  %383 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.668, i64 4)
  %384 = load ptr, ptr @__bucle.src.5.items, align 8
  %.16..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %.16..sroa_idx, align 8
  store i64 3, ptr %5, align 8
  %.8..8..8..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %383, ptr %.8..8..8..sroa_idx, align 8
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 8
  %386 = load i64, ptr %385, align 8, !tbaa !34
  %387 = add i64 %386, 1
  %388 = getelementptr inbounds nuw i8, ptr %384, i64 16
  %389 = load i64, ptr %388, align 8, !tbaa !35
  %390 = icmp slt i64 %389, %387
  br i1 %390, label %391, label %392

391:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit631
  tail call fastcc void @list_grow(ptr noundef nonnull %384, i64 noundef %387) #29
  br label %392

392:                                              ; preds = %391, %__arc_elem_witness_tagged_union_int_float_complex_string.exit631
  %393 = load ptr, ptr %384, align 8, !tbaa !36
  %394 = getelementptr inbounds nuw i8, ptr %384, i64 24
  %395 = load i64, ptr %394, align 8, !tbaa !37
  %396 = mul i64 %395, %386
  %397 = getelementptr inbounds i8, ptr %393, i64 %396
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %397, ptr nonnull readonly align 8 %5, i64 %395, i1 false)
  %398 = getelementptr inbounds nuw i8, ptr %384, i64 32
  %399 = load ptr, ptr %398, align 8, !tbaa !31
  %.not.i.i632 = icmp eq ptr %399, null
  br i1 %.not.i.i632, label %do_release.i.i.i635, label %do.i.i633

do.i.i633:                                        ; preds = %392
  tail call void %399(i64 0, ptr %397) #28
  br label %do_release.i.i.i635

do_release.i.i.i635:                              ; preds = %392, %do.i.i633
  store i64 %387, ptr %385, align 8, !tbaa !34
  %hdr.i.i4.i636 = getelementptr i8, ptr %383, i64 -16
  %rc.i.i5.i637 = load i64, ptr %hdr.i.i4.i636, align 4
  %rc1.i.i.i638 = add i64 %rc.i.i5.i637, -1
  store i64 %rc1.i.i.i638, ptr %hdr.i.i4.i636, align 4
  %400 = icmp eq i64 %rc1.i.i.i638, 0
  br i1 %400, label %do_free.i.i.i639, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit651

do_free.i.i.i639:                                 ; preds = %do_release.i.i.i635
  %tidp.i.i.i640 = getelementptr i8, ptr %383, i64 -8
  %tid.i.i.i641 = load i32, ptr %tidp.i.i.i640, align 4
  %401 = add i32 %tid.i.i.i641, -1
  %402 = icmp ult i32 %401, 63
  br i1 %402, label %lookup_desc.i.i.i643, label %skip_dtor.i.i.i642

lookup_desc.i.i.i643:                             ; preds = %do_free.i.i.i639
  %idx.i.i.i644 = zext nneg i32 %tid.i.i.i641 to i64
  %slot.i.i.i645 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i644
  %desc.i.i.i646 = load ptr, ptr %slot.i.i.i645, align 8
  %403 = icmp eq ptr %desc.i.i.i646, null
  br i1 %403, label %skip_dtor.i.i.i642, label %read_dtor.i.i.i647

read_dtor.i.i.i647:                               ; preds = %lookup_desc.i.i.i643
  %dtorp.i.i.i648 = getelementptr inbounds nuw i8, ptr %desc.i.i.i646, i64 16
  %dtor.i.i.i649 = load ptr, ptr %dtorp.i.i.i648, align 8
  %404 = icmp eq ptr %dtor.i.i.i649, null
  br i1 %404, label %skip_dtor.i.i.i642, label %call_dtor.i.i.i650

call_dtor.i.i.i650:                               ; preds = %read_dtor.i.i.i647
  tail call void %dtor.i.i.i649(ptr nonnull %383) #28
  br label %skip_dtor.i.i.i642

skip_dtor.i.i.i642:                               ; preds = %call_dtor.i.i.i650, %read_dtor.i.i.i647, %lookup_desc.i.i.i643, %do_free.i.i.i639
  tail call void @free(ptr %hdr.i.i4.i636)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit651

__arc_elem_witness_tagged_union_int_float_complex_string.exit651: ; preds = %do_release.i.i.i635, %skip_dtor.i.i.i642
  %405 = load ptr, ptr @__bucle.src.5.items, align 8
  %406 = getelementptr inbounds nuw i8, ptr %405, i64 8
  %407 = load i64, ptr %406, align 8, !tbaa !34
  %408 = icmp sgt i64 %407, 0
  br i1 %408, label %buchar_list_addr.exit, label %409

409:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit651
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %407)
  unreachable

buchar_list_addr.exit:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit651
  %410 = load ptr, ptr %405, align 8, !tbaa !36
  %.not = icmp eq i64 %407, 1
  br i1 %.not, label %411, label %buchar_list_addr.exit652

411:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit652:                         ; preds = %buchar_list_addr.exit
  %412 = getelementptr inbounds nuw i8, ptr %405, i64 24
  %413 = load i64, ptr %412, align 8, !tbaa !37
  %414 = getelementptr inbounds i8, ptr %410, i64 %413
  %415 = icmp samesign ugt i64 %407, 2
  br i1 %415, label %buchar_list_addr.exit653, label %416

416:                                              ; preds = %buchar_list_addr.exit652
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit653:                         ; preds = %buchar_list_addr.exit652
  %.not989 = icmp eq i64 %407, 3
  br i1 %.not989, label %417, label %buchar_list_addr.exit654

417:                                              ; preds = %buchar_list_addr.exit653
  tail call fastcc void @buchar_list_oob(i64 noundef 3, i64 noundef 3)
  unreachable

buchar_list_addr.exit654:                         ; preds = %buchar_list_addr.exit653
  %418 = shl i64 %413, 1
  %419 = getelementptr inbounds i8, ptr %410, i64 %418
  %420 = mul i64 %413, 3
  %421 = getelementptr inbounds i8, ptr %410, i64 %420
  %422 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %407) #28
  %putchar.i655 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %410)
  %putchar.i656 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %414)
  %putchar.i657 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %419)
  %putchar.i658 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %421)
  %putchar.i659 = tail call i32 @putchar(i32 10)
  %423 = load i64, ptr @__bucle.src.13.default_value, align 16, !tbaa !27
  %424 = icmp eq i64 %423, 3
  br i1 %424, label %425, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit676

425:                                              ; preds = %buchar_list_addr.exit654
  %426 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.default_value, i64 8), align 8, !tbaa !29
  %427 = inttoptr i64 %426 to ptr
  %428 = icmp eq i64 %426, 0
  br i1 %428, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit676, label %do_release.i.i.i660

do_release.i.i.i660:                              ; preds = %425
  %hdr.i.i4.i661 = getelementptr i8, ptr %427, i64 -16
  %rc.i.i5.i662 = load i64, ptr %hdr.i.i4.i661, align 4
  %rc1.i.i.i663 = add i64 %rc.i.i5.i662, -1
  store i64 %rc1.i.i.i663, ptr %hdr.i.i4.i661, align 4
  %429 = icmp eq i64 %rc1.i.i.i663, 0
  br i1 %429, label %do_free.i.i.i664, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit676

do_free.i.i.i664:                                 ; preds = %do_release.i.i.i660
  %tidp.i.i.i665 = getelementptr i8, ptr %427, i64 -8
  %tid.i.i.i666 = load i32, ptr %tidp.i.i.i665, align 4
  %430 = add i32 %tid.i.i.i666, -1
  %431 = icmp ult i32 %430, 63
  br i1 %431, label %lookup_desc.i.i.i668, label %skip_dtor.i.i.i667

lookup_desc.i.i.i668:                             ; preds = %do_free.i.i.i664
  %idx.i.i.i669 = zext nneg i32 %tid.i.i.i666 to i64
  %slot.i.i.i670 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i669
  %desc.i.i.i671 = load ptr, ptr %slot.i.i.i670, align 8
  %432 = icmp eq ptr %desc.i.i.i671, null
  br i1 %432, label %skip_dtor.i.i.i667, label %read_dtor.i.i.i672

read_dtor.i.i.i672:                               ; preds = %lookup_desc.i.i.i668
  %dtorp.i.i.i673 = getelementptr inbounds nuw i8, ptr %desc.i.i.i671, i64 16
  %dtor.i.i.i674 = load ptr, ptr %dtorp.i.i.i673, align 8
  %433 = icmp eq ptr %dtor.i.i.i674, null
  br i1 %433, label %skip_dtor.i.i.i667, label %call_dtor.i.i.i675

call_dtor.i.i.i675:                               ; preds = %read_dtor.i.i.i672
  tail call void %dtor.i.i.i674(ptr nonnull %427) #28
  br label %skip_dtor.i.i.i667

skip_dtor.i.i.i667:                               ; preds = %call_dtor.i.i.i675, %read_dtor.i.i.i672, %lookup_desc.i.i.i668, %do_free.i.i.i664
  tail call void @free(ptr %hdr.i.i4.i661)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit676

__arc_elem_witness_tagged_union_int_float_complex_string.exit676: ; preds = %buchar_list_addr.exit654, %425, %do_release.i.i.i660, %skip_dtor.i.i.i667
  %434 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !27
  %435 = icmp eq i64 %434, 3
  br i1 %435, label %436, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit693

436:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit676
  %437 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !29
  %438 = inttoptr i64 %437 to ptr
  %439 = icmp eq i64 %437, 0
  br i1 %439, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit693, label %do_release.i.i.i677

do_release.i.i.i677:                              ; preds = %436
  %hdr.i.i4.i678 = getelementptr i8, ptr %438, i64 -16
  %rc.i.i5.i679 = load i64, ptr %hdr.i.i4.i678, align 4
  %rc1.i.i.i680 = add i64 %rc.i.i5.i679, -1
  store i64 %rc1.i.i.i680, ptr %hdr.i.i4.i678, align 4
  %440 = icmp eq i64 %rc1.i.i.i680, 0
  br i1 %440, label %do_free.i.i.i681, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit693

do_free.i.i.i681:                                 ; preds = %do_release.i.i.i677
  %tidp.i.i.i682 = getelementptr i8, ptr %438, i64 -8
  %tid.i.i.i683 = load i32, ptr %tidp.i.i.i682, align 4
  %441 = add i32 %tid.i.i.i683, -1
  %442 = icmp ult i32 %441, 63
  br i1 %442, label %lookup_desc.i.i.i685, label %skip_dtor.i.i.i684

lookup_desc.i.i.i685:                             ; preds = %do_free.i.i.i681
  %idx.i.i.i686 = zext nneg i32 %tid.i.i.i683 to i64
  %slot.i.i.i687 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i686
  %desc.i.i.i688 = load ptr, ptr %slot.i.i.i687, align 8
  %443 = icmp eq ptr %desc.i.i.i688, null
  br i1 %443, label %skip_dtor.i.i.i684, label %read_dtor.i.i.i689

read_dtor.i.i.i689:                               ; preds = %lookup_desc.i.i.i685
  %dtorp.i.i.i690 = getelementptr inbounds nuw i8, ptr %desc.i.i.i688, i64 16
  %dtor.i.i.i691 = load ptr, ptr %dtorp.i.i.i690, align 8
  %444 = icmp eq ptr %dtor.i.i.i691, null
  br i1 %444, label %skip_dtor.i.i.i684, label %call_dtor.i.i.i692

call_dtor.i.i.i692:                               ; preds = %read_dtor.i.i.i689
  tail call void %dtor.i.i.i691(ptr nonnull %438) #28
  br label %skip_dtor.i.i.i684

skip_dtor.i.i.i684:                               ; preds = %call_dtor.i.i.i692, %read_dtor.i.i.i689, %lookup_desc.i.i.i685, %do_free.i.i.i681
  tail call void @free(ptr %hdr.i.i4.i678)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit693

__arc_elem_witness_tagged_union_int_float_complex_string.exit693: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit676, %436, %do_release.i.i.i677, %skip_dtor.i.i.i684
  %445 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !27
  %446 = icmp eq i64 %445, 3
  br i1 %446, label %447, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit710

447:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit693
  %448 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !29
  %449 = inttoptr i64 %448 to ptr
  %450 = icmp eq i64 %448, 0
  br i1 %450, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit710, label %do_release.i.i.i694

do_release.i.i.i694:                              ; preds = %447
  %hdr.i.i4.i695 = getelementptr i8, ptr %449, i64 -16
  %rc.i.i5.i696 = load i64, ptr %hdr.i.i4.i695, align 4
  %rc1.i.i.i697 = add i64 %rc.i.i5.i696, -1
  store i64 %rc1.i.i.i697, ptr %hdr.i.i4.i695, align 4
  %451 = icmp eq i64 %rc1.i.i.i697, 0
  br i1 %451, label %do_free.i.i.i698, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit710

do_free.i.i.i698:                                 ; preds = %do_release.i.i.i694
  %tidp.i.i.i699 = getelementptr i8, ptr %449, i64 -8
  %tid.i.i.i700 = load i32, ptr %tidp.i.i.i699, align 4
  %452 = add i32 %tid.i.i.i700, -1
  %453 = icmp ult i32 %452, 63
  br i1 %453, label %lookup_desc.i.i.i702, label %skip_dtor.i.i.i701

lookup_desc.i.i.i702:                             ; preds = %do_free.i.i.i698
  %idx.i.i.i703 = zext nneg i32 %tid.i.i.i700 to i64
  %slot.i.i.i704 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i703
  %desc.i.i.i705 = load ptr, ptr %slot.i.i.i704, align 8
  %454 = icmp eq ptr %desc.i.i.i705, null
  br i1 %454, label %skip_dtor.i.i.i701, label %read_dtor.i.i.i706

read_dtor.i.i.i706:                               ; preds = %lookup_desc.i.i.i702
  %dtorp.i.i.i707 = getelementptr inbounds nuw i8, ptr %desc.i.i.i705, i64 16
  %dtor.i.i.i708 = load ptr, ptr %dtorp.i.i.i707, align 8
  %455 = icmp eq ptr %dtor.i.i.i708, null
  br i1 %455, label %skip_dtor.i.i.i701, label %call_dtor.i.i.i709

call_dtor.i.i.i709:                               ; preds = %read_dtor.i.i.i706
  tail call void %dtor.i.i.i708(ptr nonnull %449) #28
  br label %skip_dtor.i.i.i701

skip_dtor.i.i.i701:                               ; preds = %call_dtor.i.i.i709, %read_dtor.i.i.i706, %lookup_desc.i.i.i702, %do_free.i.i.i698
  tail call void @free(ptr %hdr.i.i4.i695)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit710

__arc_elem_witness_tagged_union_int_float_complex_string.exit710: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit693, %447, %do_release.i.i.i694, %skip_dtor.i.i.i701
  %456 = load i64, ptr @__bucle.src.11.float_value, align 16, !tbaa !27
  %457 = icmp eq i64 %456, 3
  br i1 %457, label %458, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit727

458:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit710
  %459 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8, !tbaa !29
  %460 = inttoptr i64 %459 to ptr
  %461 = icmp eq i64 %459, 0
  br i1 %461, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit727, label %do_release.i.i.i711

do_release.i.i.i711:                              ; preds = %458
  %hdr.i.i4.i712 = getelementptr i8, ptr %460, i64 -16
  %rc.i.i5.i713 = load i64, ptr %hdr.i.i4.i712, align 4
  %rc1.i.i.i714 = add i64 %rc.i.i5.i713, -1
  store i64 %rc1.i.i.i714, ptr %hdr.i.i4.i712, align 4
  %462 = icmp eq i64 %rc1.i.i.i714, 0
  br i1 %462, label %do_free.i.i.i715, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit727

do_free.i.i.i715:                                 ; preds = %do_release.i.i.i711
  %tidp.i.i.i716 = getelementptr i8, ptr %460, i64 -8
  %tid.i.i.i717 = load i32, ptr %tidp.i.i.i716, align 4
  %463 = add i32 %tid.i.i.i717, -1
  %464 = icmp ult i32 %463, 63
  br i1 %464, label %lookup_desc.i.i.i719, label %skip_dtor.i.i.i718

lookup_desc.i.i.i719:                             ; preds = %do_free.i.i.i715
  %idx.i.i.i720 = zext nneg i32 %tid.i.i.i717 to i64
  %slot.i.i.i721 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i720
  %desc.i.i.i722 = load ptr, ptr %slot.i.i.i721, align 8
  %465 = icmp eq ptr %desc.i.i.i722, null
  br i1 %465, label %skip_dtor.i.i.i718, label %read_dtor.i.i.i723

read_dtor.i.i.i723:                               ; preds = %lookup_desc.i.i.i719
  %dtorp.i.i.i724 = getelementptr inbounds nuw i8, ptr %desc.i.i.i722, i64 16
  %dtor.i.i.i725 = load ptr, ptr %dtorp.i.i.i724, align 8
  %466 = icmp eq ptr %dtor.i.i.i725, null
  br i1 %466, label %skip_dtor.i.i.i718, label %call_dtor.i.i.i726

call_dtor.i.i.i726:                               ; preds = %read_dtor.i.i.i723
  tail call void %dtor.i.i.i725(ptr nonnull %460) #28
  br label %skip_dtor.i.i.i718

skip_dtor.i.i.i718:                               ; preds = %call_dtor.i.i.i726, %read_dtor.i.i.i723, %lookup_desc.i.i.i719, %do_free.i.i.i715
  tail call void @free(ptr %hdr.i.i4.i712)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit727

__arc_elem_witness_tagged_union_int_float_complex_string.exit727: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit710, %458, %do_release.i.i.i711, %skip_dtor.i.i.i718
  %467 = load i64, ptr @__bucle.src.13.complex_value, align 16, !tbaa !27
  %468 = icmp eq i64 %467, 3
  br i1 %468, label %469, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit744

469:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit727
  %470 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8, !tbaa !29
  %471 = inttoptr i64 %470 to ptr
  %472 = icmp eq i64 %470, 0
  br i1 %472, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit744, label %do_release.i.i.i728

do_release.i.i.i728:                              ; preds = %469
  %hdr.i.i4.i729 = getelementptr i8, ptr %471, i64 -16
  %rc.i.i5.i730 = load i64, ptr %hdr.i.i4.i729, align 4
  %rc1.i.i.i731 = add i64 %rc.i.i5.i730, -1
  store i64 %rc1.i.i.i731, ptr %hdr.i.i4.i729, align 4
  %473 = icmp eq i64 %rc1.i.i.i731, 0
  br i1 %473, label %do_free.i.i.i732, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit744

do_free.i.i.i732:                                 ; preds = %do_release.i.i.i728
  %tidp.i.i.i733 = getelementptr i8, ptr %471, i64 -8
  %tid.i.i.i734 = load i32, ptr %tidp.i.i.i733, align 4
  %474 = add i32 %tid.i.i.i734, -1
  %475 = icmp ult i32 %474, 63
  br i1 %475, label %lookup_desc.i.i.i736, label %skip_dtor.i.i.i735

lookup_desc.i.i.i736:                             ; preds = %do_free.i.i.i732
  %idx.i.i.i737 = zext nneg i32 %tid.i.i.i734 to i64
  %slot.i.i.i738 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i737
  %desc.i.i.i739 = load ptr, ptr %slot.i.i.i738, align 8
  %476 = icmp eq ptr %desc.i.i.i739, null
  br i1 %476, label %skip_dtor.i.i.i735, label %read_dtor.i.i.i740

read_dtor.i.i.i740:                               ; preds = %lookup_desc.i.i.i736
  %dtorp.i.i.i741 = getelementptr inbounds nuw i8, ptr %desc.i.i.i739, i64 16
  %dtor.i.i.i742 = load ptr, ptr %dtorp.i.i.i741, align 8
  %477 = icmp eq ptr %dtor.i.i.i742, null
  br i1 %477, label %skip_dtor.i.i.i735, label %call_dtor.i.i.i743

call_dtor.i.i.i743:                               ; preds = %read_dtor.i.i.i740
  tail call void %dtor.i.i.i742(ptr nonnull %471) #28
  br label %skip_dtor.i.i.i735

skip_dtor.i.i.i735:                               ; preds = %call_dtor.i.i.i743, %read_dtor.i.i.i740, %lookup_desc.i.i.i736, %do_free.i.i.i732
  tail call void @free(ptr %hdr.i.i4.i729)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit744

__arc_elem_witness_tagged_union_int_float_complex_string.exit744: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit727, %469, %do_release.i.i.i728, %skip_dtor.i.i.i735
  %478 = load i64, ptr @__bucle.src.12.string_value, align 16, !tbaa !27
  %479 = icmp eq i64 %478, 3
  br i1 %479, label %480, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit761

480:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit744
  %481 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8, !tbaa !29
  %482 = inttoptr i64 %481 to ptr
  %483 = icmp eq i64 %481, 0
  br i1 %483, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit761, label %do_release.i.i.i745

do_release.i.i.i745:                              ; preds = %480
  %hdr.i.i4.i746 = getelementptr i8, ptr %482, i64 -16
  %rc.i.i5.i747 = load i64, ptr %hdr.i.i4.i746, align 4
  %rc1.i.i.i748 = add i64 %rc.i.i5.i747, -1
  store i64 %rc1.i.i.i748, ptr %hdr.i.i4.i746, align 4
  %484 = icmp eq i64 %rc1.i.i.i748, 0
  br i1 %484, label %do_free.i.i.i749, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit761

do_free.i.i.i749:                                 ; preds = %do_release.i.i.i745
  %tidp.i.i.i750 = getelementptr i8, ptr %482, i64 -8
  %tid.i.i.i751 = load i32, ptr %tidp.i.i.i750, align 4
  %485 = add i32 %tid.i.i.i751, -1
  %486 = icmp ult i32 %485, 63
  br i1 %486, label %lookup_desc.i.i.i753, label %skip_dtor.i.i.i752

lookup_desc.i.i.i753:                             ; preds = %do_free.i.i.i749
  %idx.i.i.i754 = zext nneg i32 %tid.i.i.i751 to i64
  %slot.i.i.i755 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i754
  %desc.i.i.i756 = load ptr, ptr %slot.i.i.i755, align 8
  %487 = icmp eq ptr %desc.i.i.i756, null
  br i1 %487, label %skip_dtor.i.i.i752, label %read_dtor.i.i.i757

read_dtor.i.i.i757:                               ; preds = %lookup_desc.i.i.i753
  %dtorp.i.i.i758 = getelementptr inbounds nuw i8, ptr %desc.i.i.i756, i64 16
  %dtor.i.i.i759 = load ptr, ptr %dtorp.i.i.i758, align 8
  %488 = icmp eq ptr %dtor.i.i.i759, null
  br i1 %488, label %skip_dtor.i.i.i752, label %call_dtor.i.i.i760

call_dtor.i.i.i760:                               ; preds = %read_dtor.i.i.i757
  tail call void %dtor.i.i.i759(ptr nonnull %482) #28
  br label %skip_dtor.i.i.i752

skip_dtor.i.i.i752:                               ; preds = %call_dtor.i.i.i760, %read_dtor.i.i.i757, %lookup_desc.i.i.i753, %do_free.i.i.i749
  tail call void @free(ptr %hdr.i.i4.i746)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit761

__arc_elem_witness_tagged_union_int_float_complex_string.exit761: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit744, %480, %do_release.i.i.i745, %skip_dtor.i.i.i752
  %489 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !27
  %490 = icmp eq i64 %489, 3
  br i1 %490, label %491, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit778

491:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit761
  %492 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !29
  %493 = inttoptr i64 %492 to ptr
  %494 = icmp eq i64 %492, 0
  br i1 %494, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit778, label %do_release.i.i.i762

do_release.i.i.i762:                              ; preds = %491
  %hdr.i.i4.i763 = getelementptr i8, ptr %493, i64 -16
  %rc.i.i5.i764 = load i64, ptr %hdr.i.i4.i763, align 4
  %rc1.i.i.i765 = add i64 %rc.i.i5.i764, -1
  store i64 %rc1.i.i.i765, ptr %hdr.i.i4.i763, align 4
  %495 = icmp eq i64 %rc1.i.i.i765, 0
  br i1 %495, label %do_free.i.i.i766, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit778

do_free.i.i.i766:                                 ; preds = %do_release.i.i.i762
  %tidp.i.i.i767 = getelementptr i8, ptr %493, i64 -8
  %tid.i.i.i768 = load i32, ptr %tidp.i.i.i767, align 4
  %496 = add i32 %tid.i.i.i768, -1
  %497 = icmp ult i32 %496, 63
  br i1 %497, label %lookup_desc.i.i.i770, label %skip_dtor.i.i.i769

lookup_desc.i.i.i770:                             ; preds = %do_free.i.i.i766
  %idx.i.i.i771 = zext nneg i32 %tid.i.i.i768 to i64
  %slot.i.i.i772 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i771
  %desc.i.i.i773 = load ptr, ptr %slot.i.i.i772, align 8
  %498 = icmp eq ptr %desc.i.i.i773, null
  br i1 %498, label %skip_dtor.i.i.i769, label %read_dtor.i.i.i774

read_dtor.i.i.i774:                               ; preds = %lookup_desc.i.i.i770
  %dtorp.i.i.i775 = getelementptr inbounds nuw i8, ptr %desc.i.i.i773, i64 16
  %dtor.i.i.i776 = load ptr, ptr %dtorp.i.i.i775, align 8
  %499 = icmp eq ptr %dtor.i.i.i776, null
  br i1 %499, label %skip_dtor.i.i.i769, label %call_dtor.i.i.i777

call_dtor.i.i.i777:                               ; preds = %read_dtor.i.i.i774
  tail call void %dtor.i.i.i776(ptr nonnull %493) #28
  br label %skip_dtor.i.i.i769

skip_dtor.i.i.i769:                               ; preds = %call_dtor.i.i.i777, %read_dtor.i.i.i774, %lookup_desc.i.i.i770, %do_free.i.i.i766
  tail call void @free(ptr %hdr.i.i4.i763)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit778

__arc_elem_witness_tagged_union_int_float_complex_string.exit778: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit761, %491, %do_release.i.i.i762, %skip_dtor.i.i.i769
  %500 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !27
  %501 = icmp eq i64 %500, 3
  br i1 %501, label %502, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit795

502:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit778
  %503 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !29
  %504 = inttoptr i64 %503 to ptr
  %505 = icmp eq i64 %503, 0
  br i1 %505, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit795, label %do_release.i.i.i779

do_release.i.i.i779:                              ; preds = %502
  %hdr.i.i4.i780 = getelementptr i8, ptr %504, i64 -16
  %rc.i.i5.i781 = load i64, ptr %hdr.i.i4.i780, align 4
  %rc1.i.i.i782 = add i64 %rc.i.i5.i781, -1
  store i64 %rc1.i.i.i782, ptr %hdr.i.i4.i780, align 4
  %506 = icmp eq i64 %rc1.i.i.i782, 0
  br i1 %506, label %do_free.i.i.i783, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit795

do_free.i.i.i783:                                 ; preds = %do_release.i.i.i779
  %tidp.i.i.i784 = getelementptr i8, ptr %504, i64 -8
  %tid.i.i.i785 = load i32, ptr %tidp.i.i.i784, align 4
  %507 = add i32 %tid.i.i.i785, -1
  %508 = icmp ult i32 %507, 63
  br i1 %508, label %lookup_desc.i.i.i787, label %skip_dtor.i.i.i786

lookup_desc.i.i.i787:                             ; preds = %do_free.i.i.i783
  %idx.i.i.i788 = zext nneg i32 %tid.i.i.i785 to i64
  %slot.i.i.i789 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i788
  %desc.i.i.i790 = load ptr, ptr %slot.i.i.i789, align 8
  %509 = icmp eq ptr %desc.i.i.i790, null
  br i1 %509, label %skip_dtor.i.i.i786, label %read_dtor.i.i.i791

read_dtor.i.i.i791:                               ; preds = %lookup_desc.i.i.i787
  %dtorp.i.i.i792 = getelementptr inbounds nuw i8, ptr %desc.i.i.i790, i64 16
  %dtor.i.i.i793 = load ptr, ptr %dtorp.i.i.i792, align 8
  %510 = icmp eq ptr %dtor.i.i.i793, null
  br i1 %510, label %skip_dtor.i.i.i786, label %call_dtor.i.i.i794

call_dtor.i.i.i794:                               ; preds = %read_dtor.i.i.i791
  tail call void %dtor.i.i.i793(ptr nonnull %504) #28
  br label %skip_dtor.i.i.i786

skip_dtor.i.i.i786:                               ; preds = %call_dtor.i.i.i794, %read_dtor.i.i.i791, %lookup_desc.i.i.i787, %do_free.i.i.i783
  tail call void @free(ptr %hdr.i.i4.i780)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit795

__arc_elem_witness_tagged_union_int_float_complex_string.exit795: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit778, %502, %do_release.i.i.i779, %skip_dtor.i.i.i786
  %511 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !27
  %512 = icmp eq i64 %511, 3
  br i1 %512, label %513, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit812

513:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit795
  %514 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8, !tbaa !29
  %515 = inttoptr i64 %514 to ptr
  %516 = icmp eq i64 %514, 0
  br i1 %516, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit812, label %do_release.i.i.i796

do_release.i.i.i796:                              ; preds = %513
  %hdr.i.i4.i797 = getelementptr i8, ptr %515, i64 -16
  %rc.i.i5.i798 = load i64, ptr %hdr.i.i4.i797, align 4
  %rc1.i.i.i799 = add i64 %rc.i.i5.i798, -1
  store i64 %rc1.i.i.i799, ptr %hdr.i.i4.i797, align 4
  %517 = icmp eq i64 %rc1.i.i.i799, 0
  br i1 %517, label %do_free.i.i.i800, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit812

do_free.i.i.i800:                                 ; preds = %do_release.i.i.i796
  %tidp.i.i.i801 = getelementptr i8, ptr %515, i64 -8
  %tid.i.i.i802 = load i32, ptr %tidp.i.i.i801, align 4
  %518 = add i32 %tid.i.i.i802, -1
  %519 = icmp ult i32 %518, 63
  br i1 %519, label %lookup_desc.i.i.i804, label %skip_dtor.i.i.i803

lookup_desc.i.i.i804:                             ; preds = %do_free.i.i.i800
  %idx.i.i.i805 = zext nneg i32 %tid.i.i.i802 to i64
  %slot.i.i.i806 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i805
  %desc.i.i.i807 = load ptr, ptr %slot.i.i.i806, align 8
  %520 = icmp eq ptr %desc.i.i.i807, null
  br i1 %520, label %skip_dtor.i.i.i803, label %read_dtor.i.i.i808

read_dtor.i.i.i808:                               ; preds = %lookup_desc.i.i.i804
  %dtorp.i.i.i809 = getelementptr inbounds nuw i8, ptr %desc.i.i.i807, i64 16
  %dtor.i.i.i810 = load ptr, ptr %dtorp.i.i.i809, align 8
  %521 = icmp eq ptr %dtor.i.i.i810, null
  br i1 %521, label %skip_dtor.i.i.i803, label %call_dtor.i.i.i811

call_dtor.i.i.i811:                               ; preds = %read_dtor.i.i.i808
  tail call void %dtor.i.i.i810(ptr nonnull %515) #28
  br label %skip_dtor.i.i.i803

skip_dtor.i.i.i803:                               ; preds = %call_dtor.i.i.i811, %read_dtor.i.i.i808, %lookup_desc.i.i.i804, %do_free.i.i.i800
  tail call void @free(ptr %hdr.i.i4.i797)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit812

__arc_elem_witness_tagged_union_int_float_complex_string.exit812: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit795, %513, %do_release.i.i.i796, %skip_dtor.i.i.i803
  %522 = load i64, ptr @__bucle.src.12.record_value, align 16, !tbaa !27
  %523 = icmp eq i64 %522, 3
  br i1 %523, label %524, label %__arc_elem_witness_holder.exit

524:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit812
  %525 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8, !tbaa !29
  %526 = inttoptr i64 %525 to ptr
  %527 = icmp eq i64 %525, 0
  br i1 %527, label %__arc_elem_witness_holder.exit, label %do_release.i.i.i813

do_release.i.i.i813:                              ; preds = %524
  %hdr.i.i.i814 = getelementptr i8, ptr %526, i64 -16
  %rc.i.i.i815 = load i64, ptr %hdr.i.i.i814, align 4
  %rc1.i.i.i816 = add i64 %rc.i.i.i815, -1
  store i64 %rc1.i.i.i816, ptr %hdr.i.i.i814, align 4
  %528 = icmp eq i64 %rc1.i.i.i816, 0
  br i1 %528, label %do_free.i.i.i817, label %__arc_elem_witness_holder.exit

do_free.i.i.i817:                                 ; preds = %do_release.i.i.i813
  %tidp.i.i.i818 = getelementptr i8, ptr %526, i64 -8
  %tid.i.i.i819 = load i32, ptr %tidp.i.i.i818, align 4
  %529 = add i32 %tid.i.i.i819, -1
  %530 = icmp ult i32 %529, 63
  br i1 %530, label %lookup_desc.i.i.i821, label %skip_dtor.i.i.i820

lookup_desc.i.i.i821:                             ; preds = %do_free.i.i.i817
  %idx.i.i.i822 = zext nneg i32 %tid.i.i.i819 to i64
  %slot.i.i.i823 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i822
  %desc.i.i.i824 = load ptr, ptr %slot.i.i.i823, align 8
  %531 = icmp eq ptr %desc.i.i.i824, null
  br i1 %531, label %skip_dtor.i.i.i820, label %read_dtor.i.i.i825

read_dtor.i.i.i825:                               ; preds = %lookup_desc.i.i.i821
  %dtorp.i.i.i826 = getelementptr inbounds nuw i8, ptr %desc.i.i.i824, i64 16
  %dtor.i.i.i827 = load ptr, ptr %dtorp.i.i.i826, align 8
  %532 = icmp eq ptr %dtor.i.i.i827, null
  br i1 %532, label %skip_dtor.i.i.i820, label %call_dtor.i.i.i828

call_dtor.i.i.i828:                               ; preds = %read_dtor.i.i.i825
  tail call void %dtor.i.i.i827(ptr nonnull %526) #28
  br label %skip_dtor.i.i.i820

skip_dtor.i.i.i820:                               ; preds = %call_dtor.i.i.i828, %read_dtor.i.i.i825, %lookup_desc.i.i.i821, %do_free.i.i.i817
  tail call void @free(ptr %hdr.i.i.i814)
  br label %__arc_elem_witness_holder.exit

__arc_elem_witness_holder.exit:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit812, %524, %do_release.i.i.i813, %skip_dtor.i.i.i820
  %533 = load i64, ptr @__bucle.src.11.tuple_value, align 16, !tbaa !27
  %534 = icmp eq i64 %533, 3
  br i1 %534, label %535, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

535:                                              ; preds = %__arc_elem_witness_holder.exit
  %536 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8, !tbaa !29
  %537 = inttoptr i64 %536 to ptr
  %538 = icmp eq i64 %536, 0
  br i1 %538, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, label %do_release.i.i.i829

do_release.i.i.i829:                              ; preds = %535
  %hdr.i.i.i830 = getelementptr i8, ptr %537, i64 -16
  %rc.i.i.i831 = load i64, ptr %hdr.i.i.i830, align 4
  %rc1.i.i.i832 = add i64 %rc.i.i.i831, -1
  store i64 %rc1.i.i.i832, ptr %hdr.i.i.i830, align 4
  %539 = icmp eq i64 %rc1.i.i.i832, 0
  br i1 %539, label %do_free.i.i.i833, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

do_free.i.i.i833:                                 ; preds = %do_release.i.i.i829
  %tidp.i.i.i834 = getelementptr i8, ptr %537, i64 -8
  %tid.i.i.i835 = load i32, ptr %tidp.i.i.i834, align 4
  %540 = add i32 %tid.i.i.i835, -1
  %541 = icmp ult i32 %540, 63
  br i1 %541, label %lookup_desc.i.i.i837, label %skip_dtor.i.i.i836

lookup_desc.i.i.i837:                             ; preds = %do_free.i.i.i833
  %idx.i.i.i838 = zext nneg i32 %tid.i.i.i835 to i64
  %slot.i.i.i839 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i838
  %desc.i.i.i840 = load ptr, ptr %slot.i.i.i839, align 8
  %542 = icmp eq ptr %desc.i.i.i840, null
  br i1 %542, label %skip_dtor.i.i.i836, label %read_dtor.i.i.i841

read_dtor.i.i.i841:                               ; preds = %lookup_desc.i.i.i837
  %dtorp.i.i.i842 = getelementptr inbounds nuw i8, ptr %desc.i.i.i840, i64 16
  %dtor.i.i.i843 = load ptr, ptr %dtorp.i.i.i842, align 8
  %543 = icmp eq ptr %dtor.i.i.i843, null
  br i1 %543, label %skip_dtor.i.i.i836, label %call_dtor.i.i.i844

call_dtor.i.i.i844:                               ; preds = %read_dtor.i.i.i841
  tail call void %dtor.i.i.i843(ptr nonnull %537) #28
  br label %skip_dtor.i.i.i836

skip_dtor.i.i.i836:                               ; preds = %call_dtor.i.i.i844, %read_dtor.i.i.i841, %lookup_desc.i.i.i837, %do_free.i.i.i833
  tail call void @free(ptr %hdr.i.i.i830)
  br label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit: ; preds = %__arc_elem_witness_holder.exit, %535, %do_release.i.i.i829, %skip_dtor.i.i.i836
  %544 = load i64, ptr @__bucle.src.13.tuple_payload, align 16, !tbaa !27
  %545 = icmp eq i64 %544, 3
  br i1 %545, label %546, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit861

546:                                              ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit
  %547 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8, !tbaa !29
  %548 = inttoptr i64 %547 to ptr
  %549 = icmp eq i64 %547, 0
  br i1 %549, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit861, label %do_release.i.i.i845

do_release.i.i.i845:                              ; preds = %546
  %hdr.i.i4.i846 = getelementptr i8, ptr %548, i64 -16
  %rc.i.i5.i847 = load i64, ptr %hdr.i.i4.i846, align 4
  %rc1.i.i.i848 = add i64 %rc.i.i5.i847, -1
  store i64 %rc1.i.i.i848, ptr %hdr.i.i4.i846, align 4
  %550 = icmp eq i64 %rc1.i.i.i848, 0
  br i1 %550, label %do_free.i.i.i849, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit861

do_free.i.i.i849:                                 ; preds = %do_release.i.i.i845
  %tidp.i.i.i850 = getelementptr i8, ptr %548, i64 -8
  %tid.i.i.i851 = load i32, ptr %tidp.i.i.i850, align 4
  %551 = add i32 %tid.i.i.i851, -1
  %552 = icmp ult i32 %551, 63
  br i1 %552, label %lookup_desc.i.i.i853, label %skip_dtor.i.i.i852

lookup_desc.i.i.i853:                             ; preds = %do_free.i.i.i849
  %idx.i.i.i854 = zext nneg i32 %tid.i.i.i851 to i64
  %slot.i.i.i855 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i854
  %desc.i.i.i856 = load ptr, ptr %slot.i.i.i855, align 8
  %553 = icmp eq ptr %desc.i.i.i856, null
  br i1 %553, label %skip_dtor.i.i.i852, label %read_dtor.i.i.i857

read_dtor.i.i.i857:                               ; preds = %lookup_desc.i.i.i853
  %dtorp.i.i.i858 = getelementptr inbounds nuw i8, ptr %desc.i.i.i856, i64 16
  %dtor.i.i.i859 = load ptr, ptr %dtorp.i.i.i858, align 8
  %554 = icmp eq ptr %dtor.i.i.i859, null
  br i1 %554, label %skip_dtor.i.i.i852, label %call_dtor.i.i.i860

call_dtor.i.i.i860:                               ; preds = %read_dtor.i.i.i857
  tail call void %dtor.i.i.i859(ptr nonnull %548) #28
  br label %skip_dtor.i.i.i852

skip_dtor.i.i.i852:                               ; preds = %call_dtor.i.i.i860, %read_dtor.i.i.i857, %lookup_desc.i.i.i853, %do_free.i.i.i849
  tail call void @free(ptr %hdr.i.i4.i846)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit861

__arc_elem_witness_tagged_union_int_float_complex_string.exit861: ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, %546, %do_release.i.i.i845, %skip_dtor.i.i.i852
  %555 = load i64, ptr @__bucle.src.6.values, align 16, !tbaa !27
  %556 = icmp eq i64 %555, 3
  br i1 %556, label %557, label %buchar_variant_destroy.exit.i

557:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit861
  %558 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8, !tbaa !29
  %559 = inttoptr i64 %558 to ptr
  %560 = icmp eq i64 %558, 0
  br i1 %560, label %buchar_variant_destroy.exit.i, label %do_release.i.i.i862

do_release.i.i.i862:                              ; preds = %557
  %hdr.i.i.i863 = getelementptr i8, ptr %559, i64 -16
  %rc.i.i.i864 = load i64, ptr %hdr.i.i.i863, align 4
  %rc1.i.i.i865 = add i64 %rc.i.i.i864, -1
  store i64 %rc1.i.i.i865, ptr %hdr.i.i.i863, align 4
  %561 = icmp eq i64 %rc1.i.i.i865, 0
  br i1 %561, label %do_free.i.i.i866, label %buchar_variant_destroy.exit.i

do_free.i.i.i866:                                 ; preds = %do_release.i.i.i862
  %tidp.i.i.i867 = getelementptr i8, ptr %559, i64 -8
  %tid.i.i.i868 = load i32, ptr %tidp.i.i.i867, align 4
  %562 = add i32 %tid.i.i.i868, -1
  %563 = icmp ult i32 %562, 63
  br i1 %563, label %lookup_desc.i.i.i870, label %skip_dtor.i.i.i869

lookup_desc.i.i.i870:                             ; preds = %do_free.i.i.i866
  %idx.i.i.i871 = zext nneg i32 %tid.i.i.i868 to i64
  %slot.i.i.i872 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i871
  %desc.i.i.i873 = load ptr, ptr %slot.i.i.i872, align 8
  %564 = icmp eq ptr %desc.i.i.i873, null
  br i1 %564, label %skip_dtor.i.i.i869, label %read_dtor.i.i.i874

read_dtor.i.i.i874:                               ; preds = %lookup_desc.i.i.i870
  %dtorp.i.i.i875 = getelementptr inbounds nuw i8, ptr %desc.i.i.i873, i64 16
  %dtor.i.i.i876 = load ptr, ptr %dtorp.i.i.i875, align 8
  %565 = icmp eq ptr %dtor.i.i.i876, null
  br i1 %565, label %skip_dtor.i.i.i869, label %call_dtor.i.i.i877

call_dtor.i.i.i877:                               ; preds = %read_dtor.i.i.i874
  tail call void %dtor.i.i.i876(ptr nonnull %559) #28
  br label %skip_dtor.i.i.i869

skip_dtor.i.i.i869:                               ; preds = %call_dtor.i.i.i877, %read_dtor.i.i.i874, %lookup_desc.i.i.i870, %do_free.i.i.i866
  tail call void @free(ptr %hdr.i.i.i863)
  br label %buchar_variant_destroy.exit.i

buchar_variant_destroy.exit.i:                    ; preds = %skip_dtor.i.i.i869, %do_release.i.i.i862, %557, %__arc_elem_witness_tagged_union_int_float_complex_string.exit861
  %566 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8, !tbaa !27
  %567 = icmp eq i64 %566, 3
  br i1 %567, label %568, label %buchar_variant_destroy.exit17.i

568:                                              ; preds = %buchar_variant_destroy.exit.i
  %569 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16, !tbaa !29
  %570 = inttoptr i64 %569 to ptr
  %571 = icmp eq i64 %569, 0
  br i1 %571, label %buchar_variant_destroy.exit17.i, label %do_release.i.i1.i

do_release.i.i1.i:                                ; preds = %568
  %hdr.i.i2.i = getelementptr i8, ptr %570, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %rc1.i.i4.i = add i64 %rc.i.i3.i, -1
  store i64 %rc1.i.i4.i, ptr %hdr.i.i2.i, align 4
  %572 = icmp eq i64 %rc1.i.i4.i, 0
  br i1 %572, label %do_free.i.i5.i, label %buchar_variant_destroy.exit17.i

do_free.i.i5.i:                                   ; preds = %do_release.i.i1.i
  %tidp.i.i6.i = getelementptr i8, ptr %570, i64 -8
  %tid.i.i7.i = load i32, ptr %tidp.i.i6.i, align 4
  %573 = add i32 %tid.i.i7.i, -1
  %574 = icmp ult i32 %573, 63
  br i1 %574, label %lookup_desc.i.i9.i, label %skip_dtor.i.i8.i

lookup_desc.i.i9.i:                               ; preds = %do_free.i.i5.i
  %idx.i.i10.i = zext nneg i32 %tid.i.i7.i to i64
  %slot.i.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i10.i
  %desc.i.i12.i = load ptr, ptr %slot.i.i11.i, align 8
  %575 = icmp eq ptr %desc.i.i12.i, null
  br i1 %575, label %skip_dtor.i.i8.i, label %read_dtor.i.i13.i

read_dtor.i.i13.i:                                ; preds = %lookup_desc.i.i9.i
  %dtorp.i.i14.i = getelementptr inbounds nuw i8, ptr %desc.i.i12.i, i64 16
  %dtor.i.i15.i = load ptr, ptr %dtorp.i.i14.i, align 8
  %576 = icmp eq ptr %dtor.i.i15.i, null
  br i1 %576, label %skip_dtor.i.i8.i, label %call_dtor.i.i16.i

call_dtor.i.i16.i:                                ; preds = %read_dtor.i.i13.i
  tail call void %dtor.i.i15.i(ptr nonnull %570) #28
  br label %skip_dtor.i.i8.i

skip_dtor.i.i8.i:                                 ; preds = %call_dtor.i.i16.i, %read_dtor.i.i13.i, %lookup_desc.i.i9.i, %do_free.i.i5.i
  tail call void @free(ptr %hdr.i.i2.i)
  br label %buchar_variant_destroy.exit17.i

buchar_variant_destroy.exit17.i:                  ; preds = %skip_dtor.i.i8.i, %do_release.i.i1.i, %568, %buchar_variant_destroy.exit.i
  %577 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16, !tbaa !27
  %578 = icmp eq i64 %577, 3
  br i1 %578, label %579, label %buchar_variant_destroy.exit34.i

579:                                              ; preds = %buchar_variant_destroy.exit17.i
  %580 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8, !tbaa !29
  %581 = inttoptr i64 %580 to ptr
  %582 = icmp eq i64 %580, 0
  br i1 %582, label %buchar_variant_destroy.exit34.i, label %do_release.i.i18.i

do_release.i.i18.i:                               ; preds = %579
  %hdr.i.i19.i = getelementptr i8, ptr %581, i64 -16
  %rc.i.i20.i = load i64, ptr %hdr.i.i19.i, align 4
  %rc1.i.i21.i = add i64 %rc.i.i20.i, -1
  store i64 %rc1.i.i21.i, ptr %hdr.i.i19.i, align 4
  %583 = icmp eq i64 %rc1.i.i21.i, 0
  br i1 %583, label %do_free.i.i22.i, label %buchar_variant_destroy.exit34.i

do_free.i.i22.i:                                  ; preds = %do_release.i.i18.i
  %tidp.i.i23.i = getelementptr i8, ptr %581, i64 -8
  %tid.i.i24.i = load i32, ptr %tidp.i.i23.i, align 4
  %584 = add i32 %tid.i.i24.i, -1
  %585 = icmp ult i32 %584, 63
  br i1 %585, label %lookup_desc.i.i26.i, label %skip_dtor.i.i25.i

lookup_desc.i.i26.i:                              ; preds = %do_free.i.i22.i
  %idx.i.i27.i = zext nneg i32 %tid.i.i24.i to i64
  %slot.i.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i27.i
  %desc.i.i29.i = load ptr, ptr %slot.i.i28.i, align 8
  %586 = icmp eq ptr %desc.i.i29.i, null
  br i1 %586, label %skip_dtor.i.i25.i, label %read_dtor.i.i30.i

read_dtor.i.i30.i:                                ; preds = %lookup_desc.i.i26.i
  %dtorp.i.i31.i = getelementptr inbounds nuw i8, ptr %desc.i.i29.i, i64 16
  %dtor.i.i32.i = load ptr, ptr %dtorp.i.i31.i, align 8
  %587 = icmp eq ptr %dtor.i.i32.i, null
  br i1 %587, label %skip_dtor.i.i25.i, label %call_dtor.i.i33.i

call_dtor.i.i33.i:                                ; preds = %read_dtor.i.i30.i
  tail call void %dtor.i.i32.i(ptr nonnull %581) #28
  br label %skip_dtor.i.i25.i

skip_dtor.i.i25.i:                                ; preds = %call_dtor.i.i33.i, %read_dtor.i.i30.i, %lookup_desc.i.i26.i, %do_free.i.i22.i
  tail call void @free(ptr %hdr.i.i19.i)
  br label %buchar_variant_destroy.exit34.i

buchar_variant_destroy.exit34.i:                  ; preds = %skip_dtor.i.i25.i, %do_release.i.i18.i, %579, %buchar_variant_destroy.exit17.i
  %588 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8, !tbaa !27
  %589 = icmp eq i64 %588, 3
  br i1 %589, label %590, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

590:                                              ; preds = %buchar_variant_destroy.exit34.i
  %591 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16, !tbaa !29
  %592 = inttoptr i64 %591 to ptr
  %593 = icmp eq i64 %591, 0
  br i1 %593, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, label %do_release.i.i35.i

do_release.i.i35.i:                               ; preds = %590
  %hdr.i.i36.i = getelementptr i8, ptr %592, i64 -16
  %rc.i.i37.i = load i64, ptr %hdr.i.i36.i, align 4
  %rc1.i.i38.i = add i64 %rc.i.i37.i, -1
  store i64 %rc1.i.i38.i, ptr %hdr.i.i36.i, align 4
  %594 = icmp eq i64 %rc1.i.i38.i, 0
  br i1 %594, label %do_free.i.i39.i, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

do_free.i.i39.i:                                  ; preds = %do_release.i.i35.i
  %tidp.i.i40.i = getelementptr i8, ptr %592, i64 -8
  %tid.i.i41.i = load i32, ptr %tidp.i.i40.i, align 4
  %595 = add i32 %tid.i.i41.i, -1
  %596 = icmp ult i32 %595, 63
  br i1 %596, label %lookup_desc.i.i43.i, label %skip_dtor.i.i42.i

lookup_desc.i.i43.i:                              ; preds = %do_free.i.i39.i
  %idx.i.i44.i = zext nneg i32 %tid.i.i41.i to i64
  %slot.i.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i44.i
  %desc.i.i46.i = load ptr, ptr %slot.i.i45.i, align 8
  %597 = icmp eq ptr %desc.i.i46.i, null
  br i1 %597, label %skip_dtor.i.i42.i, label %read_dtor.i.i47.i

read_dtor.i.i47.i:                                ; preds = %lookup_desc.i.i43.i
  %dtorp.i.i48.i = getelementptr inbounds nuw i8, ptr %desc.i.i46.i, i64 16
  %dtor.i.i49.i = load ptr, ptr %dtorp.i.i48.i, align 8
  %598 = icmp eq ptr %dtor.i.i49.i, null
  br i1 %598, label %skip_dtor.i.i42.i, label %call_dtor.i.i50.i

call_dtor.i.i50.i:                                ; preds = %read_dtor.i.i47.i
  tail call void %dtor.i.i49.i(ptr nonnull %592) #28
  br label %skip_dtor.i.i42.i

skip_dtor.i.i42.i:                                ; preds = %call_dtor.i.i50.i, %read_dtor.i.i47.i, %lookup_desc.i.i43.i, %do_free.i.i39.i
  tail call void @free(ptr %hdr.i.i36.i)
  br label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit: ; preds = %buchar_variant_destroy.exit34.i, %590, %do_release.i.i35.i, %skip_dtor.i.i42.i
  %599 = load ptr, ptr @__bucle.src.5.items, align 8
  %600 = icmp eq ptr %599, null
  br i1 %600, label %bucle_arc_release.exit894, label %do_release.i878

do_release.i878:                                  ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit
  %hdr.i879 = getelementptr i8, ptr %599, i64 -16
  %rc.i880 = load i64, ptr %hdr.i879, align 4
  %rc1.i881 = add i64 %rc.i880, -1
  store i64 %rc1.i881, ptr %hdr.i879, align 4
  %601 = icmp eq i64 %rc1.i881, 0
  br i1 %601, label %do_free.i882, label %bucle_arc_release.exit894

do_free.i882:                                     ; preds = %do_release.i878
  %tidp.i883 = getelementptr i8, ptr %599, i64 -8
  %tid.i884 = load i32, ptr %tidp.i883, align 4
  %602 = add i32 %tid.i884, -1
  %603 = icmp ult i32 %602, 63
  br i1 %603, label %lookup_desc.i886, label %skip_dtor.i885

lookup_desc.i886:                                 ; preds = %do_free.i882
  %idx.i887 = zext nneg i32 %tid.i884 to i64
  %slot.i888 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i887
  %desc.i889 = load ptr, ptr %slot.i888, align 8
  %604 = icmp eq ptr %desc.i889, null
  br i1 %604, label %skip_dtor.i885, label %read_dtor.i890

read_dtor.i890:                                   ; preds = %lookup_desc.i886
  %dtorp.i891 = getelementptr inbounds nuw i8, ptr %desc.i889, i64 16
  %dtor.i892 = load ptr, ptr %dtorp.i891, align 8
  %605 = icmp eq ptr %dtor.i892, null
  br i1 %605, label %skip_dtor.i885, label %call_dtor.i893

call_dtor.i893:                                   ; preds = %read_dtor.i890
  tail call void %dtor.i892(ptr nonnull %599)
  br label %skip_dtor.i885

skip_dtor.i885:                                   ; preds = %call_dtor.i893, %read_dtor.i890, %lookup_desc.i886, %do_free.i882
  tail call void @free(ptr %hdr.i879)
  br label %bucle_arc_release.exit894

bucle_arc_release.exit894:                        ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, %do_release.i878, %skip_dtor.i885
  %606 = load i64, ptr @__bucle.src.6.target, align 16, !tbaa !27
  %607 = icmp eq i64 %606, 3
  br i1 %607, label %608, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit911

608:                                              ; preds = %bucle_arc_release.exit894
  %609 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8, !tbaa !29
  %610 = inttoptr i64 %609 to ptr
  %611 = icmp eq i64 %609, 0
  br i1 %611, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit911, label %do_release.i.i.i895

do_release.i.i.i895:                              ; preds = %608
  %hdr.i.i4.i896 = getelementptr i8, ptr %610, i64 -16
  %rc.i.i5.i897 = load i64, ptr %hdr.i.i4.i896, align 4
  %rc1.i.i.i898 = add i64 %rc.i.i5.i897, -1
  store i64 %rc1.i.i.i898, ptr %hdr.i.i4.i896, align 4
  %612 = icmp eq i64 %rc1.i.i.i898, 0
  br i1 %612, label %do_free.i.i.i899, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit911

do_free.i.i.i899:                                 ; preds = %do_release.i.i.i895
  %tidp.i.i.i900 = getelementptr i8, ptr %610, i64 -8
  %tid.i.i.i901 = load i32, ptr %tidp.i.i.i900, align 4
  %613 = add i32 %tid.i.i.i901, -1
  %614 = icmp ult i32 %613, 63
  br i1 %614, label %lookup_desc.i.i.i903, label %skip_dtor.i.i.i902

lookup_desc.i.i.i903:                             ; preds = %do_free.i.i.i899
  %idx.i.i.i904 = zext nneg i32 %tid.i.i.i901 to i64
  %slot.i.i.i905 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i904
  %desc.i.i.i906 = load ptr, ptr %slot.i.i.i905, align 8
  %615 = icmp eq ptr %desc.i.i.i906, null
  br i1 %615, label %skip_dtor.i.i.i902, label %read_dtor.i.i.i907

read_dtor.i.i.i907:                               ; preds = %lookup_desc.i.i.i903
  %dtorp.i.i.i908 = getelementptr inbounds nuw i8, ptr %desc.i.i.i906, i64 16
  %dtor.i.i.i909 = load ptr, ptr %dtorp.i.i.i908, align 8
  %616 = icmp eq ptr %dtor.i.i.i909, null
  br i1 %616, label %skip_dtor.i.i.i902, label %call_dtor.i.i.i910

call_dtor.i.i.i910:                               ; preds = %read_dtor.i.i.i907
  tail call void %dtor.i.i.i909(ptr nonnull %610) #28
  br label %skip_dtor.i.i.i902

skip_dtor.i.i.i902:                               ; preds = %call_dtor.i.i.i910, %read_dtor.i.i.i907, %lookup_desc.i.i.i903, %do_free.i.i.i899
  tail call void @free(ptr %hdr.i.i4.i896)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit911

__arc_elem_witness_tagged_union_int_float_complex_string.exit911: ; preds = %bucle_arc_release.exit894, %608, %do_release.i.i.i895, %skip_dtor.i.i.i902
  ret i64 0

variant.match.otherwise.20:                       ; preds = %bucle_arc_release.exit505
  %617 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.441, i64 8)
  %618 = getelementptr inbounds nuw i8, ptr %617, i64 16
  %619 = load ptr, ptr %618, align 8, !tbaa !22
  %620 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %619) #28
  %putchar.i912 = tail call i32 @putchar(i32 10)
  %hdr.i914 = getelementptr i8, ptr %617, i64 -16
  %rc.i915 = load i64, ptr %hdr.i914, align 8
  %rc1.i916 = add i64 %rc.i915, -1
  store i64 %rc1.i916, ptr %hdr.i914, align 8
  %621 = icmp eq i64 %rc1.i916, 0
  br i1 %621, label %do_free.i917, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527

do_free.i917:                                     ; preds = %variant.match.otherwise.20
  %tidp.i918 = getelementptr i8, ptr %617, i64 -8
  %tid.i919 = load i32, ptr %tidp.i918, align 4
  %622 = add i32 %tid.i919, -1
  %623 = icmp ult i32 %622, 63
  br i1 %623, label %lookup_desc.i921, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split

lookup_desc.i921:                                 ; preds = %do_free.i917
  %idx.i922 = zext nneg i32 %tid.i919 to i64
  %slot.i923 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i922
  %desc.i924 = load ptr, ptr %slot.i923, align 8
  %624 = icmp eq ptr %desc.i924, null
  br i1 %624, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split, label %read_dtor.i925

read_dtor.i925:                                   ; preds = %lookup_desc.i921
  %dtorp.i926 = getelementptr inbounds nuw i8, ptr %desc.i924, i64 16
  %dtor.i927 = load ptr, ptr %dtorp.i926, align 8
  %625 = icmp eq ptr %dtor.i927, null
  br i1 %625, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split, label %call_dtor.i928

call_dtor.i928:                                   ; preds = %read_dtor.i925
  tail call void %dtor.i927(ptr nonnull %617)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split

variant.match.body.22:                            ; preds = %bucle_arc_release.exit505
  %626 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  %627 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.437, i64 10)
  %628 = getelementptr inbounds nuw i8, ptr %627, i64 16
  %629 = load ptr, ptr %628, align 8, !tbaa !22
  %630 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %629) #28
  %putchar.i930 = tail call i32 @putchar(i32 32)
  %631 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %626) #28
  %putchar.i931 = tail call i32 @putchar(i32 10)
  %hdr.i933 = getelementptr i8, ptr %627, i64 -16
  %rc.i934 = load i64, ptr %hdr.i933, align 8
  %rc1.i935 = add i64 %rc.i934, -1
  store i64 %rc1.i935, ptr %hdr.i933, align 8
  %632 = icmp eq i64 %rc1.i935, 0
  br i1 %632, label %do_free.i936, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527

do_free.i936:                                     ; preds = %variant.match.body.22
  %tidp.i937 = getelementptr i8, ptr %627, i64 -8
  %tid.i938 = load i32, ptr %tidp.i937, align 4
  %633 = add i32 %tid.i938, -1
  %634 = icmp ult i32 %633, 63
  br i1 %634, label %lookup_desc.i940, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split

lookup_desc.i940:                                 ; preds = %do_free.i936
  %idx.i941 = zext nneg i32 %tid.i938 to i64
  %slot.i942 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i941
  %desc.i943 = load ptr, ptr %slot.i942, align 8
  %635 = icmp eq ptr %desc.i943, null
  br i1 %635, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split, label %read_dtor.i944

read_dtor.i944:                                   ; preds = %lookup_desc.i940
  %dtorp.i945 = getelementptr inbounds nuw i8, ptr %desc.i943, i64 16
  %dtor.i946 = load ptr, ptr %dtorp.i945, align 8
  %636 = icmp eq ptr %dtor.i946, null
  br i1 %636, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split, label %call_dtor.i947

call_dtor.i947:                                   ; preds = %read_dtor.i944
  tail call void %dtor.i946(ptr nonnull %627)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit527.sink.split
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.8.describe(ptr readonly captures(none) %0) unnamed_addr #0 {
entry:
  %.sroa.0.0.copyload = load i64, ptr %0, align 1
  %.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.sroa.4.0.copyload = load i64, ptr %.sroa.4.0..sroa_idx, align 1
  switch i64 %.sroa.0.0.copyload, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13 [
    i64 3, label %1
    i64 0, label %variant.match.body.2
    i64 1, label %variant.match.body.4
    i64 2, label %variant.match.body.6
  ]

1:                                                ; preds = %entry
  %2 = icmp eq i64 %.sroa.4.0.copyload, 0
  br i1 %2, label %bucle_arc_retain.exit, label %do_retain.i.i1.i

do_retain.i.i1.i:                                 ; preds = %1
  %3 = inttoptr i64 %.sroa.4.0.copyload to ptr
  %hdr.i.i2.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %4 = add i64 %rc.i.i3.i, 2
  store i64 %4, ptr %hdr.i.i2.i, align 4
  br label %bucle_arc_retain.exit

variant.match.merge.0:                            ; preds = %do_release.i, %skip_dtor.i78
  %5 = inttoptr i64 %.sroa.4.0.copyload to ptr
  br i1 %2, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %variant.match.merge.0
  %hdr.i.i4.i = getelementptr i8, ptr %5, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %6 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %6, label %do_free.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %5, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %7 = add i32 %tid.i.i.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %9 = icmp eq ptr %desc.i.i.i, null
  br i1 %9, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %10 = icmp eq ptr %dtor.i.i.i, null
  br i1 %10, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %5) #28
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split: ; preds = %do_free.i.i.i, %lookup_desc.i.i.i, %read_dtor.i.i.i, %call_dtor.i.i.i, %do_free.i39, %lookup_desc.i43, %read_dtor.i47, %call_dtor.i50, %do_free.i20, %lookup_desc.i24, %read_dtor.i28, %call_dtor.i31, %do_free.i, %lookup_desc.i, %read_dtor.i, %call_dtor.i
  %hdr.i36.sink = phi ptr [ %hdr.i17, %do_free.i20 ], [ %hdr.i, %do_free.i ], [ %hdr.i36, %do_free.i39 ], [ %hdr.i, %call_dtor.i ], [ %hdr.i, %read_dtor.i ], [ %hdr.i, %lookup_desc.i ], [ %hdr.i17, %call_dtor.i31 ], [ %hdr.i17, %read_dtor.i28 ], [ %hdr.i17, %lookup_desc.i24 ], [ %hdr.i36, %call_dtor.i50 ], [ %hdr.i36, %read_dtor.i47 ], [ %hdr.i36, %lookup_desc.i43 ], [ %hdr.i.i4.i, %call_dtor.i.i.i ], [ %hdr.i.i4.i, %read_dtor.i.i.i ], [ %hdr.i.i4.i, %lookup_desc.i.i.i ], [ %hdr.i.i4.i, %do_free.i.i.i ]
  tail call void @free(ptr %hdr.i36.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

__arc_elem_witness_tagged_union_int_float_complex_string.exit13: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, %entry, %variant.match.body.6, %variant.match.body.4, %variant.match.body.2, %variant.match.merge.0, %do_release.i.i.i
  ret void

variant.match.body.2:                             ; preds = %entry
  %11 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.3.78, i64 3)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !22
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %13) #28
  %putchar.i = tail call i32 @putchar(i32 32)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %.sroa.4.0.copyload) #28
  %putchar.i14 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %11, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i:                                        ; preds = %variant.match.body.2
  %tidp.i = getelementptr i8, ptr %11, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %11)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.4:                             ; preds = %entry
  %21 = bitcast i64 %.sroa.4.0.copyload to double
  %22 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.4.79, i64 5)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !22
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %24) #28
  %putchar.i15 = tail call i32 @putchar(i32 32)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %21) #28
  %putchar.i16 = tail call i32 @putchar(i32 10)
  %hdr.i17 = getelementptr i8, ptr %22, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 8
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 8
  %27 = icmp eq i64 %rc1.i19, 0
  br i1 %27, label %do_free.i20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i20:                                      ; preds = %variant.match.body.4
  %tidp.i21 = getelementptr i8, ptr %22, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %28 = add i32 %tid.i22, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i24, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %30 = icmp eq ptr %desc.i27, null
  br i1 %30, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %31 = icmp eq ptr %dtor.i30, null
  br i1 %31, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %22)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.6:                             ; preds = %entry
  %.sroa.10.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  %.sroa.10.0.copyload = load double, ptr %.sroa.10.0..sroa_idx, align 1
  %32 = bitcast i64 %.sroa.4.0.copyload to double
  %33 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.5.80, i64 7)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !22
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %35) #28
  %putchar.i33 = tail call i32 @putchar(i32 32)
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %32) #28
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.sroa.10.0.copyload) #28
  %putchar.i34 = tail call i32 @putchar(i32 105)
  %putchar.i35 = tail call i32 @putchar(i32 10)
  %hdr.i36 = getelementptr i8, ptr %33, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 8
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 8
  %39 = icmp eq i64 %rc1.i38, 0
  br i1 %39, label %do_free.i39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i39:                                      ; preds = %variant.match.body.6
  %tidp.i40 = getelementptr i8, ptr %33, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %40 = add i32 %tid.i41, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %42 = icmp eq ptr %desc.i46, null
  br i1 %42, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %43 = icmp eq ptr %dtor.i49, null
  br i1 %43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  tail call void %dtor.i49(ptr nonnull %33)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

bucle_arc_retain.exit:                            ; preds = %1, %do_retain.i.i1.i
  %44 = phi ptr [ %3, %do_retain.i.i1.i ], [ null, %1 ]
  %45 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.6.81, i64 6)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !22
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %47) #28
  %putchar.i54 = tail call i32 @putchar(i32 32)
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !22
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %50) #28
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i56 = getelementptr i8, ptr %45, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 8
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 8
  %52 = icmp eq i64 %rc1.i58, 0
  br i1 %52, label %do_free.i59, label %do_release.i

do_free.i59:                                      ; preds = %bucle_arc_retain.exit
  %tidp.i60 = getelementptr i8, ptr %45, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %53 = add i32 %tid.i61, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %55 = icmp eq ptr %desc.i66, null
  br i1 %55, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %56 = icmp eq ptr %dtor.i69, null
  br i1 %56, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  tail call void %dtor.i69(ptr nonnull %45)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  tail call void @free(ptr %hdr.i56)
  br label %do_release.i

do_release.i:                                     ; preds = %skip_dtor.i62, %bucle_arc_retain.exit
  %hdr.i72 = getelementptr i8, ptr %44, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %57 = icmp eq i64 %rc1.i74, 0
  br i1 %57, label %do_free.i75, label %variant.match.merge.0

do_free.i75:                                      ; preds = %do_release.i
  %tidp.i76 = getelementptr i8, ptr %44, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %58 = add i32 %tid.i77, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %60 = icmp eq ptr %desc.i82, null
  br i1 %60, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %61 = icmp eq ptr %dtor.i85, null
  br i1 %61, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %44)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @free(ptr %hdr.i72)
  br label %variant.match.merge.0
}

; Function Attrs: nounwind uwtable
define internal void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) #1 {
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
  tail call void %dtor.i.i(ptr nonnull %19) #28
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %0) #28
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #28
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #7 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %2) #28
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #7 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #8

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #9

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_array_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.30) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.3.101) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.148)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 9223372036854775807) i64 @buchar_array_index(i64 noundef returned %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %0, -1
  %4 = icmp slt i64 %0, %1
  %5 = and i1 %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @buchar_array_oob(i64 noundef %0, i64 noundef %1)
  unreachable

7:                                                ; preds = %2
  ret i64 %0
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #7 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %1) #28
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
declare i64 @llvm.umax.i64(i64, i64) #8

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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.81) #28
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !38
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.81, i64 noundef %21) #28
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #31
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.81) #28
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !22
  store i8 0, ptr %26, align 1, !tbaa !39
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !39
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
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %3) #28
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
  tail call void %dtor.i(ptr nonnull %7) #28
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
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i64, ptr %0, align 8, !tbaa !27
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.82, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #28
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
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
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %5) #28
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %9) #28
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %13) #28
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %15) #28
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !29
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !22
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %23) #28
  br label %26

25:                                               ; preds = %1
  tail call void @buchar_variant_type_error(i64 noundef %2, i64 noundef -1)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_variant_type_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.75) #28
  %4 = icmp ult i64 %0, 4
  br i1 %4, label %5, label %variant_type_name.exit

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %7 = load ptr, ptr %6, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %2, %5
  %8 = phi ptr [ %7, %5 ], [ @.str.7.82, %2 ]
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %8) #28
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.1.76) #28
  %11 = icmp ult i64 %1, 4
  br i1 %11, label %12, label %variant_type_name.exit1

12:                                               ; preds = %variant_type_name.exit
  %13 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %1
  %14 = load ptr, ptr %13, align 8
  br label %variant_type_name.exit1

variant_type_name.exit1:                          ; preds = %variant_type_name.exit, %12
  %15 = phi ptr [ %14, %12 ], [ @.str.7.82, %variant_type_name.exit ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull %15) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.149)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !31
  %4 = load ptr, ptr %0, align 8, !tbaa !36
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !34
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !37
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #28
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !36
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #21 {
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #22

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #23 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.105) #28
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !37
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !31
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !34
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !35
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !40

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !36
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !37
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.121, i64 noundef %7) #28
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.121, i64 noundef %7) #28
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @realloc(ptr noundef %11, i64 noundef %24) #32
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.121) #28
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !36
  store i64 %7, ptr %3, align 8, !tbaa !35
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.8.106) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.3.101) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.148)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !34
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !36
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !37
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !34
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !35
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #29
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !36
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !37
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !31
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #28
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !34
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_remove_variant(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #20 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !37
  %7 = load ptr, ptr %0, align 8, !tbaa !36
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %2
  %9 = load i64, ptr %1, align 8, !tbaa !27
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %12

12:                                               ; preds = %.preheader, %buchar_variant_eq.exit.thread
  %13 = phi i64 [ %63, %buchar_variant_eq.exit.thread ], [ 0, %.preheader ]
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
    i64 3, label %39
  ]

19:                                               ; preds = %18
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !29
  %22 = load i64, ptr %10, align 8, !tbaa !29
  %23 = icmp eq i64 %21, %22
  br label %buchar_variant_eq.exit

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %26 = load double, ptr %25, align 1
  %27 = load double, ptr %10, align 1
  %28 = fcmp oeq double %26, %27
  br label %buchar_variant_eq.exit

29:                                               ; preds = %18
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %31 = load double, ptr %30, align 1
  %32 = load double, ptr %10, align 1
  %33 = fcmp oeq double %31, %32
  br i1 %33, label %34, label %buchar_variant_eq.exit.thread

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %36 = load double, ptr %35, align 1
  %37 = load double, ptr %11, align 1
  %38 = fcmp oeq double %36, %37
  br label %buchar_variant_eq.exit

39:                                               ; preds = %18
  %40 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !29
  %42 = inttoptr i64 %41 to ptr
  %43 = load i64, ptr %10, align 8, !tbaa !29
  %44 = inttoptr i64 %43 to ptr
  %45 = load i64, ptr %42, align 8, !tbaa !30
  %46 = load i64, ptr %44, align 8, !tbaa !30
  %47 = icmp eq i64 %45, %46
  br i1 %47, label %48, label %buchar_variant_eq.exit.thread

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !22
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !22
  %53 = tail call i32 @memcmp(ptr noundef %50, ptr noundef %52, i64 noundef %45)
  %54 = icmp eq i32 %53, 0
  br label %buchar_variant_eq.exit

buchar_variant_eq.exit:                           ; preds = %19, %24, %34, %48
  %.shrunk.i = phi i1 [ %54, %48 ], [ %38, %34 ], [ %23, %19 ], [ %28, %24 ]
  br i1 %.shrunk.i, label %55, label %buchar_variant_eq.exit.thread

55:                                               ; preds = %buchar_variant_eq.exit
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %57 = load ptr, ptr %56, align 8, !tbaa !31
  %.not.i = icmp eq ptr %57, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %55
  tail call void %57(i64 2, ptr nonnull %15) #28
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %55, %do.i
  %58 = getelementptr inbounds i8, ptr %15, i64 %6
  %59 = xor i64 %13, -1
  %60 = add nsw i64 %4, %59
  %61 = mul i64 %60, %6
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %15, ptr nonnull align 1 %58, i64 %61, i1 false)
  %62 = add nsw i64 %4, -1
  store i64 %62, ptr %3, align 8, !tbaa !34
  br label %.loopexit

buchar_variant_eq.exit.thread:                    ; preds = %39, %29, %12, %18, %buchar_variant_eq.exit
  %63 = add nuw nsw i64 %13, 1
  %64 = icmp eq i64 %63, %4
  br i1 %64, label %.loopexit, label %12, !llvm.loop !45

.loopexit:                                        ; preds = %buchar_variant_eq.exit.thread, %2, %buchar_arc_elem_release.exit
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !31
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #10 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.136) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.149)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.2.138) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.141, ptr noundef nonnull @.str.3.139) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.142, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.150)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
attributes #21 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { cold }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { allocsize(0) }
attributes #32 = { allocsize(1) }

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
!32 = !{!"BucharList", !26, i64 0, !33, i64 8, !33, i64 16, !33, i64 24, !26, i64 32}
!33 = !{!"_BitInt(64)", !15, i64 0}
!34 = !{!32, !33, i64 8}
!35 = !{!32, !33, i64 16}
!36 = !{!32, !26, i64 0}
!37 = !{!32, !33, i64 24}
!38 = !{!23, !24, i64 8}
!39 = !{!15, !15, i64 0}
!40 = distinct !{!40, !41, !42, !43, !44}
!41 = !{!"llvm.loop.mustprogress"}
!42 = !{!"llvm.loop.vectorize.width", i32 1}
!43 = !{!"llvm.loop.interleave.count", i32 1}
!44 = !{!"llvm.loop.unroll.runtime.disable"}
!45 = distinct !{!45, !41, !42, !43, !44}
