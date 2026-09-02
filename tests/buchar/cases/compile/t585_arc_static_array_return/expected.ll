; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@n = global [3 x ptr] zeroinitializer
@m = global [2 x ptr] zeroinitializer
@.str.lit.165 = private unnamed_addr constant [4 x i8] c"run\00", align 1
@.str.lit.53 = private unnamed_addr constant [7 x i8] c"-alpha\00", align 1
@.str.lit.67 = private unnamed_addr constant [6 x i8] c"-beta\00", align 1
@.str.lit.81 = private unnamed_addr constant [7 x i8] c"-gamma\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.66, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.66 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.67 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.11.70 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@.str.93 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.102 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.104 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.105 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.107 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.108 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.125 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.126 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.130 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i64 @main() local_unnamed_addr {
entry:
  %0 = alloca i64, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, i8 0, i64 24, i1 false)
  %1 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %3, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.165, i64 3, i1 false)
  %4 = load ptr, ptr %2, align 8, !tbaa !24
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 3
  store i8 0, ptr %5, align 1, !tbaa !29
  store i64 3, ptr %1, align 8, !tbaa !30
  %6 = alloca [3 x ptr], align 8
  call void @names(ptr nonnull %6, ptr nonnull %1)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false)
  %7 = load ptr, ptr @n, align 16
  %8 = icmp eq ptr %7, null
  br i1 %8, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %entry
  %hdr.i.i = getelementptr i8, ptr %7, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %entry
  %10 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %10, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %12 = add i64 %rc.i3.i, 1
  store i64 %12, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %13 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %14 = icmp eq ptr %13, null
  br i1 %14, label %__arc_elem_witness_array_string_3.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %13, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %15 = add i64 %rc.i7.i, 1
  store i64 %15, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_array_string_3.exit

__arc_elem_witness_array_string_3.exit:           ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  call void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull %6)
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %__arc_elem_witness_array_string_3.exit
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %__arc_elem_witness_array_string_3.exit, %skip_dtor.i
  %21 = load ptr, ptr @n, align 16
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !24
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %23) #20
  %putchar.i = tail call i32 @putchar(i32 10)
  %25 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !24
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %27) #20
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %29 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !24
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %31) #20
  %putchar.i2 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, i8 0, i64 16, i1 false)
  %33 = alloca [2 x ptr], align 8
  call void @sizes(ptr nonnull %33)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, ptr noundef nonnull align 8 dereferenceable(16) %33, i64 16, i1 false)
  %34 = load ptr, ptr @m, align 8
  %35 = tail call ptr @buchar_list_clone(ptr %34)
  store ptr %35, ptr @m, align 8
  %36 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %37 = tail call ptr @buchar_list_clone(ptr %36)
  store ptr %37, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  call void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull %33)
  %38 = load ptr, ptr @m, align 8
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %40 = load i64, ptr %39, align 8, !tbaa !31
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %40) #20
  %putchar.i3 = tail call i32 @putchar(i32 10)
  %42 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !31
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %44) #20
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %46 = load ptr, ptr @m, align 8
  store i64 99, ptr %0, align 8
  call void @buchar_list_append(ptr %46, ptr nonnull %0)
  %47 = load ptr, ptr @m, align 8
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %49 = load i64, ptr %48, align 8, !tbaa !31
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %49) #20
  %putchar.i5 = tail call i32 @putchar(i32 10)
  %51 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %53 = load i64, ptr %52, align 8, !tbaa !31
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %53) #20
  %putchar.i6 = tail call i32 @putchar(i32 10)
  tail call void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull @n)
  tail call void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull @m)
  ret i64 0
}

define void @names(ptr captures(none) %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = alloca [3 x ptr], align 8
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, i8 0, i64 16, i1 false)
  %4 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %6, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.53, i64 6, i1 false)
  %7 = load ptr, ptr %5, align 8, !tbaa !24
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6
  store i8 0, ptr %8, align 1, !tbaa !29
  store i64 6, ptr %4, align 8, !tbaa !30
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = load i64, ptr %1, align 8, !tbaa !30
  %12 = load ptr, ptr %5, align 8, !tbaa !24
  %13 = add i64 %11, 6
  %14 = add i64 %11, 7
  %15 = icmp slt i64 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %entry
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %14) #20
  unreachable

17:                                               ; preds = %entry
  %18 = tail call i64 @llvm.umax.i64(i64 %14, i64 1)
  %19 = tail call ptr @malloc(i64 noundef %18) #21
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %bucle_arc_release.exit

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #20
  unreachable

bucle_arc_release.exit:                           ; preds = %17
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr readonly align 1 %10, i64 %11, i1 false)
  %22 = getelementptr inbounds i8, ptr %19, i64 %11
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %22, ptr noundef nonnull readonly align 1 dereferenceable(6) %12, i64 6, i1 false)
  %23 = getelementptr inbounds i8, ptr %19, i64 %13
  store i8 0, ptr %23, align 1, !tbaa !29
  %24 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %13)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %26, ptr nonnull readonly align 1 %19, i64 %13, i1 false)
  %27 = load ptr, ptr %25, align 8, !tbaa !24
  %28 = getelementptr inbounds i8, ptr %27, i64 %13
  store i8 0, ptr %28, align 1, !tbaa !29
  store i64 %13, ptr %24, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %19)
  %hdr.i = getelementptr i8, ptr %24, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  store ptr %24, ptr %2, align 8
  store i64 %rc.i, ptr %hdr.i, align 8
  %29 = icmp eq i64 %rc.i, 0
  br i1 %29, label %do_free.i9, label %bucle_arc_release.exit21

do_free.i9:                                       ; preds = %bucle_arc_release.exit
  %tidp.i10 = getelementptr i8, ptr %24, i64 -8
  %tid.i11 = load i32, ptr %tidp.i10, align 4
  %30 = add i32 %tid.i11, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i13, label %skip_dtor.i12

lookup_desc.i13:                                  ; preds = %do_free.i9
  %idx.i14 = zext nneg i32 %tid.i11 to i64
  %slot.i15 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %32 = icmp eq ptr %desc.i16, null
  br i1 %32, label %skip_dtor.i12, label %read_dtor.i17

read_dtor.i17:                                    ; preds = %lookup_desc.i13
  %dtorp.i18 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i19 = load ptr, ptr %dtorp.i18, align 8
  %33 = icmp eq ptr %dtor.i19, null
  br i1 %33, label %skip_dtor.i12, label %call_dtor.i20

call_dtor.i20:                                    ; preds = %read_dtor.i17
  tail call void %dtor.i19(ptr nonnull %24)
  br label %skip_dtor.i12

skip_dtor.i12:                                    ; preds = %call_dtor.i20, %read_dtor.i17, %lookup_desc.i13, %do_free.i9
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit21

bucle_arc_release.exit21:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i12
  %hdr.i23 = getelementptr i8, ptr %4, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %34 = icmp eq i64 %rc1.i25, 0
  br i1 %34, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %bucle_arc_release.exit21
  %tidp.i27 = getelementptr i8, ptr %4, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %35 = add i32 %tid.i28, -1
  %36 = icmp ult i32 %35, 63
  br i1 %36, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %37 = icmp eq ptr %desc.i33, null
  br i1 %37, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %38 = icmp eq ptr %dtor.i36, null
  br i1 %38, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %4)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_release.exit21, %skip_dtor.i29
  %39 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %41, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.67, i64 5, i1 false)
  %42 = load ptr, ptr %40, align 8, !tbaa !24
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 5
  store i8 0, ptr %43, align 1, !tbaa !29
  store i64 5, ptr %39, align 8, !tbaa !30
  %44 = load ptr, ptr %9, align 8, !tbaa !24
  %45 = load i64, ptr %1, align 8, !tbaa !30
  %46 = load ptr, ptr %40, align 8, !tbaa !24
  %47 = add i64 %45, 5
  %48 = add i64 %45, 6
  %49 = icmp slt i64 %48, 0
  br i1 %49, label %50, label %51

50:                                               ; preds = %bucle_arc_release.exit38
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %48) #20
  unreachable

51:                                               ; preds = %bucle_arc_release.exit38
  %52 = tail call i64 @llvm.umax.i64(i64 %48, i64 1)
  %53 = tail call ptr @malloc(i64 noundef %52) #21
  %54 = icmp eq ptr %53, null
  br i1 %54, label %55, label %bucle_arc_release.exit58

55:                                               ; preds = %51
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #20
  unreachable

bucle_arc_release.exit58:                         ; preds = %51
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %53, ptr readonly align 1 %44, i64 %45, i1 false)
  %56 = getelementptr inbounds i8, ptr %53, i64 %45
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %56, ptr noundef nonnull readonly align 1 dereferenceable(5) %46, i64 5, i1 false)
  %57 = getelementptr inbounds i8, ptr %53, i64 %47
  store i8 0, ptr %57, align 1, !tbaa !29
  %58 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %47)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr nonnull readonly align 1 %53, i64 %47, i1 false)
  %61 = load ptr, ptr %59, align 8, !tbaa !24
  %62 = getelementptr inbounds i8, ptr %61, i64 %47
  store i8 0, ptr %62, align 1, !tbaa !29
  store i64 %47, ptr %58, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %53)
  %hdr.i40 = getelementptr i8, ptr %58, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 8
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store ptr %58, ptr %63, align 8
  store i64 %rc.i41, ptr %hdr.i40, align 8
  %64 = icmp eq i64 %rc.i41, 0
  br i1 %64, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %bucle_arc_release.exit58
  %tidp.i64 = getelementptr i8, ptr %58, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %65 = add i32 %tid.i65, -1
  %66 = icmp ult i32 %65, 63
  br i1 %66, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %67 = icmp eq ptr %desc.i70, null
  br i1 %67, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %68 = icmp eq ptr %dtor.i73, null
  br i1 %68, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %58)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %bucle_arc_release.exit58, %skip_dtor.i66
  %hdr.i77 = getelementptr i8, ptr %39, i64 -16
  %rc.i78 = load i64, ptr %hdr.i77, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i77, align 4
  %69 = icmp eq i64 %rc1.i79, 0
  br i1 %69, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i81 = getelementptr i8, ptr %39, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %70 = add i32 %tid.i82, -1
  %71 = icmp ult i32 %70, 63
  br i1 %71, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %72 = icmp eq ptr %desc.i87, null
  br i1 %72, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %73 = icmp eq ptr %dtor.i90, null
  br i1 %73, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %39)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @free(ptr %hdr.i77)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i83
  %74 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %76, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.81, i64 6, i1 false)
  %77 = load ptr, ptr %75, align 8, !tbaa !24
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 6
  store i8 0, ptr %78, align 1, !tbaa !29
  store i64 6, ptr %74, align 8, !tbaa !30
  %79 = load ptr, ptr %9, align 8, !tbaa !24
  %80 = load i64, ptr %1, align 8, !tbaa !30
  %81 = load ptr, ptr %75, align 8, !tbaa !24
  %82 = add i64 %80, 6
  %83 = add i64 %80, 7
  %84 = icmp slt i64 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %bucle_arc_release.exit92
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %83) #20
  unreachable

86:                                               ; preds = %bucle_arc_release.exit92
  %87 = tail call i64 @llvm.umax.i64(i64 %83, i64 1)
  %88 = tail call ptr @malloc(i64 noundef %87) #21
  %89 = icmp eq ptr %88, null
  br i1 %89, label %90, label %bucle_arc_release.exit112

90:                                               ; preds = %86
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #20
  unreachable

bucle_arc_release.exit112:                        ; preds = %86
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %88, ptr readonly align 1 %79, i64 %80, i1 false)
  %91 = getelementptr inbounds i8, ptr %88, i64 %80
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %91, ptr noundef nonnull readonly align 1 dereferenceable(6) %81, i64 6, i1 false)
  %92 = getelementptr inbounds i8, ptr %88, i64 %82
  store i8 0, ptr %92, align 1, !tbaa !29
  %93 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %82)
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %95 = load ptr, ptr %94, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %95, ptr nonnull readonly align 1 %88, i64 %82, i1 false)
  %96 = load ptr, ptr %94, align 8, !tbaa !24
  %97 = getelementptr inbounds i8, ptr %96, i64 %82
  store i8 0, ptr %97, align 1, !tbaa !29
  store i64 %82, ptr %93, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %88)
  %hdr.i94 = getelementptr i8, ptr %93, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 8
  %98 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr %93, ptr %98, align 8
  store i64 %rc.i95, ptr %hdr.i94, align 8
  %99 = icmp eq i64 %rc.i95, 0
  br i1 %99, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit112
  %tidp.i118 = getelementptr i8, ptr %93, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %100 = add i32 %tid.i119, -1
  %101 = icmp ult i32 %100, 63
  br i1 %101, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %102 = icmp eq ptr %desc.i124, null
  br i1 %102, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %103 = icmp eq ptr %dtor.i127, null
  br i1 %103, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %93)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @free(ptr %hdr.i94)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit112, %skip_dtor.i120
  %hdr.i131 = getelementptr i8, ptr %74, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %104 = icmp eq i64 %rc1.i133, 0
  br i1 %104, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i135 = getelementptr i8, ptr %74, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %105 = add i32 %tid.i136, -1
  %106 = icmp ult i32 %105, 63
  br i1 %106, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %107 = icmp eq ptr %desc.i141, null
  br i1 %107, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %108 = icmp eq ptr %dtor.i144, null
  br i1 %108, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %74)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i137
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false)
  %109 = load ptr, ptr %0, align 8
  %110 = icmp eq ptr %109, null
  br i1 %110, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %bucle_arc_release.exit146
  %hdr.i.i = getelementptr i8, ptr %109, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %111 = add i64 %rc.i.i, 1
  store i64 %111, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %bucle_arc_release.exit146
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %113 = load ptr, ptr %112, align 8
  %114 = icmp eq ptr %113, null
  br i1 %114, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %113, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %115 = add i64 %rc.i3.i, 1
  store i64 %115, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %117 = load ptr, ptr %116, align 8
  %118 = icmp eq ptr %117, null
  br i1 %118, label %__arc_elem_witness_array_string_3.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %117, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %119 = add i64 %rc.i7.i, 1
  store i64 %119, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_array_string_3.exit

__arc_elem_witness_array_string_3.exit:           ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  call void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull %2)
  ret void
}

define void @__arc_elem_witness_array_string_3(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i47, %do_release.i40, %bucle_arc_release.exit39, %do_retain.i17, %bucle_arc_retain.exit16, %do_retain.i5, %bucle_arc_retain.exit4
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %4 = add i64 %rc.i, 1
  store i64 %4, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %copyin, %do_retain.i
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %bucle_arc_retain.exit4, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %6, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %8 = add i64 %rc.i3, 1
  store i64 %8, ptr %hdr.i2, align 4
  br label %bucle_arc_retain.exit4

bucle_arc_retain.exit4:                           ; preds = %bucle_arc_retain.exit, %do_retain.i1
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %do_retain.i5

do_retain.i5:                                     ; preds = %bucle_arc_retain.exit4
  %hdr.i6 = getelementptr i8, ptr %10, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %12 = add i64 %rc.i7, 1
  store i64 %12, ptr %hdr.i6, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit12, label %do_retain.i9

do_retain.i9:                                     ; preds = %retain
  %hdr.i10 = getelementptr i8, ptr %2, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %13 = add i64 %rc.i11, 1
  store i64 %13, ptr %hdr.i10, align 4
  br label %bucle_arc_retain.exit12

bucle_arc_retain.exit12:                          ; preds = %retain, %do_retain.i9
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_retain.exit16, label %do_retain.i13

do_retain.i13:                                    ; preds = %bucle_arc_retain.exit12
  %hdr.i14 = getelementptr i8, ptr %15, i64 -16
  %rc.i15 = load i64, ptr %hdr.i14, align 4
  %17 = add i64 %rc.i15, 1
  store i64 %17, ptr %hdr.i14, align 4
  br label %bucle_arc_retain.exit16

bucle_arc_retain.exit16:                          ; preds = %bucle_arc_retain.exit12, %do_retain.i13
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = icmp eq ptr %19, null
  br i1 %20, label %common.ret, label %do_retain.i17

do_retain.i17:                                    ; preds = %bucle_arc_retain.exit16
  %hdr.i18 = getelementptr i8, ptr %19, i64 -16
  %rc.i19 = load i64, ptr %hdr.i18, align 4
  %21 = add i64 %rc.i19, 1
  store i64 %21, ptr %hdr.i18, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i21 = getelementptr i8, ptr %2, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i = add i64 %rc.i22, -1
  store i64 %rc1.i, ptr %hdr.i21, align 4
  %22 = icmp eq i64 %rc1.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %23 = add i32 %tid.i, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %25 = icmp eq ptr %desc.i, null
  br i1 %25, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %26 = icmp eq ptr %dtor.i, null
  br i1 %26, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %2)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %28 = load ptr, ptr %27, align 8
  %29 = icmp eq ptr %28, null
  br i1 %29, label %bucle_arc_release.exit39, label %do_release.i23

do_release.i23:                                   ; preds = %bucle_arc_release.exit
  %hdr.i24 = getelementptr i8, ptr %28, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %30 = icmp eq i64 %rc1.i26, 0
  br i1 %30, label %do_free.i27, label %bucle_arc_release.exit39

do_free.i27:                                      ; preds = %do_release.i23
  %tidp.i28 = getelementptr i8, ptr %28, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %31 = add i32 %tid.i29, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i31, label %skip_dtor.i30

lookup_desc.i31:                                  ; preds = %do_free.i27
  %idx.i32 = zext nneg i32 %tid.i29 to i64
  %slot.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32
  %desc.i34 = load ptr, ptr %slot.i33, align 8
  %33 = icmp eq ptr %desc.i34, null
  br i1 %33, label %skip_dtor.i30, label %read_dtor.i35

read_dtor.i35:                                    ; preds = %lookup_desc.i31
  %dtorp.i36 = getelementptr inbounds nuw i8, ptr %desc.i34, i64 16
  %dtor.i37 = load ptr, ptr %dtorp.i36, align 8
  %34 = icmp eq ptr %dtor.i37, null
  br i1 %34, label %skip_dtor.i30, label %call_dtor.i38

call_dtor.i38:                                    ; preds = %read_dtor.i35
  tail call void %dtor.i37(ptr nonnull %28)
  br label %skip_dtor.i30

skip_dtor.i30:                                    ; preds = %call_dtor.i38, %read_dtor.i35, %lookup_desc.i31, %do_free.i27
  tail call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit39

bucle_arc_release.exit39:                         ; preds = %bucle_arc_release.exit, %do_release.i23, %skip_dtor.i30
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %36 = load ptr, ptr %35, align 8
  %37 = icmp eq ptr %36, null
  br i1 %37, label %common.ret, label %do_release.i40

do_release.i40:                                   ; preds = %bucle_arc_release.exit39
  %hdr.i41 = getelementptr i8, ptr %36, i64 -16
  %rc.i42 = load i64, ptr %hdr.i41, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i41, align 4
  %38 = icmp eq i64 %rc1.i43, 0
  br i1 %38, label %do_free.i44, label %common.ret

do_free.i44:                                      ; preds = %do_release.i40
  %tidp.i45 = getelementptr i8, ptr %36, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %39 = add i32 %tid.i46, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %41 = icmp eq ptr %desc.i51, null
  br i1 %41, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %42 = icmp eq ptr %dtor.i54, null
  br i1 %42, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %36)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @free(ptr %hdr.i41)
  br label %common.ret
}

define void @sizes(ptr captures(none) initializes((0, 16)) %0) local_unnamed_addr {
do_release.i:
  %1 = alloca [2 x ptr], align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = tail call ptr @buchar_list_new(i64 8)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = tail call ptr @buchar_list_new(i64 8)
  store ptr %9, ptr %8, align 8
  %10 = tail call ptr @buchar_list_new(i64 8)
  store i64 1, ptr %2, align 8
  call void @buchar_list_append(ptr nonnull %10, ptr nonnull %2)
  store i64 2, ptr %3, align 8
  call void @buchar_list_append(ptr nonnull %10, ptr nonnull %3)
  store i64 3, ptr %4, align 8
  call void @buchar_list_append(ptr nonnull %10, ptr nonnull %4)
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %11 = icmp eq i64 %rc1.i, 0
  br i1 %11, label %do_free.i, label %do_release.i1

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %7, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %12 = add i32 %tid.i, -1
  %13 = icmp ult i32 %12, 63
  br i1 %13, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %7)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %do_release.i1

do_release.i1:                                    ; preds = %skip_dtor.i, %do_release.i
  store ptr %10, ptr %1, align 8
  %16 = tail call ptr @buchar_list_new(i64 8)
  store i64 4, ptr %5, align 8
  call void @buchar_list_append(ptr nonnull %16, ptr nonnull %5)
  store i64 5, ptr %6, align 8
  call void @buchar_list_append(ptr nonnull %16, ptr nonnull %6)
  %hdr.i2 = getelementptr i8, ptr %9, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 4
  %17 = icmp eq i64 %rc1.i4, 0
  br i1 %17, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %do_release.i1
  %tidp.i6 = getelementptr i8, ptr %9, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %18 = add i32 %tid.i7, -1
  %19 = icmp ult i32 %18, 63
  br i1 %19, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %20 = icmp eq ptr %desc.i12, null
  br i1 %20, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %21 = icmp eq ptr %dtor.i15, null
  br i1 %21, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  tail call void %dtor.i15(ptr nonnull %9)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %do_release.i1, %skip_dtor.i8
  store ptr %16, ptr %8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1, i64 16, i1 false)
  %22 = load ptr, ptr %0, align 8
  %23 = tail call ptr @buchar_list_clone(ptr %22)
  store ptr %23, ptr %0, align 8
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = tail call ptr @buchar_list_clone(ptr %25)
  store ptr %26, ptr %24, align 8
  call void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull %1)
  ret void
}

define void @__arc_elem_witness_array_list_int_2(i64 %0, ptr captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i14, %do_release.i7, %bucle_arc_release.exit, %do_retain.i1, %bucle_arc_retain.exit, %copyin
  ret void

copyin:                                           ; preds = %entry
  %3 = tail call ptr @buchar_list_clone(ptr %2)
  store ptr %3, ptr %1, align 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load ptr, ptr %4, align 8
  %6 = tail call ptr @buchar_list_clone(ptr %5)
  store ptr %6, ptr %4, align 8
  br label %common.ret

retain:                                           ; preds = %entry
  %7 = icmp eq ptr %2, null
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %8 = add i64 %rc.i, 1
  store i64 %8, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %retain, %do_retain.i
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %10, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %12 = add i64 %rc.i3, 1
  store i64 %12, ptr %hdr.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  %13 = icmp eq ptr %2, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %2, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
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
  tail call void %dtor.i(ptr nonnull %2)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %20 = load ptr, ptr %19, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %common.ret, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %20, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %22 = icmp eq i64 %rc1.i10, 0
  br i1 %22, label %do_free.i11, label %common.ret

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %20, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %23 = add i32 %tid.i13, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %25 = icmp eq ptr %desc.i18, null
  br i1 %25, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %26 = icmp eq ptr %dtor.i21, null
  br i1 %26, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %20)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @free(ptr %hdr.i8)
  br label %common.ret
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %0) #20
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #20
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #9 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #20
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !30
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !33
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %20) #20
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #21
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #20
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !24
  store i8 0, ptr %25, align 1, !tbaa !29
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #10 {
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
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !29
  store i64 %1, ptr %3, align 8, !tbaa !30
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #13 {
  %3 = load i64, ptr %0, align 8, !tbaa !30
  %4 = load i64, ptr %1, align 8, !tbaa !30
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !24
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #11

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %3) #20
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = load i64, ptr %0, align 8, !tbaa !30
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !29
  store i64 %1, ptr %3, align 8, !tbaa !30
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !34
  %4 = load ptr, ptr %0, align 8, !tbaa !35
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !31
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !36
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #20
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !35
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #9 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !15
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
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !15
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.66) #20
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !36
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !34
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !31
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !31
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !37
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !35
  br label %36

11:                                               ; preds = %2
  %12 = tail call i64 @llvm.smax.i64(i64 %7, i64 4)
  br label %13

13:                                               ; preds = %13, %11
  %14 = phi i64 [ %12, %11 ], [ %16, %13 ]
  %15 = icmp slt i64 %14, %5
  %16 = shl i64 %14, 1
  br i1 %15, label %13, label %17, !llvm.loop !38

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8, !tbaa !35
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !36
  %21 = icmp slt i64 %14, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.67, i64 noundef %14) #20
  unreachable

23:                                               ; preds = %17
  %24 = icmp eq i64 %20, 0
  br i1 %24, label %29, label %25

25:                                               ; preds = %23
  %26 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %20, i64 %14)
  %27 = extractvalue { i64, i1 } %26, 1
  br i1 %27, label %28, label %29

28:                                               ; preds = %25
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.67, i64 noundef %14) #20
  unreachable

29:                                               ; preds = %25, %23
  %30 = mul i64 %20, %14
  %31 = tail call i64 @llvm.umax.i64(i64 %30, i64 1)
  %32 = tail call ptr @realloc(ptr noundef %18, i64 noundef %31) #22
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %29
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.8.67) #20
  unreachable

35:                                               ; preds = %29
  store ptr %32, ptr %0, align 8, !tbaa !35
  store i64 %14, ptr %6, align 8, !tbaa !37
  br label %36

36:                                               ; preds = %9, %35
  %37 = phi ptr [ %10, %9 ], [ %32, %35 ]
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i64, ptr %38, align 8, !tbaa !36
  %40 = mul i64 %39, %4
  %41 = getelementptr inbounds i8, ptr %37, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %1, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %43 = load ptr, ptr %42, align 8, !tbaa !34
  %.not.i = icmp eq ptr %43, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %36
  tail call void %43(i64 0, ptr %41) #20
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %36, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_list_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !36
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !15
  %7 = icmp eq i32 %6, 0
  %count.i5.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = icmp ugt i32 %count.i5.pre, 63
  br i1 %9, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %8
  %10 = sext i32 %count.i5.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %8
  %idx.i = zext nneg i32 %count.i5.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %11 = add nuw nsw i32 %count.i5.pre, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i5.pre, ptr @kBucharListTypeId, align 4, !tbaa !15
  br label %12

12:                                               ; preds = %bucle_arc_register_type.exit, %1
  %count.i5 = phi i32 [ %count.i5.pre, %1 ], [ %11, %bucle_arc_register_type.exit ]
  %13 = phi i32 [ %6, %1 ], [ %count.i5.pre, %bucle_arc_register_type.exit ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i5
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %13 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %18 = icmp eq ptr %hdr.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %19 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %13, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %20, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %21 = icmp eq ptr %payload.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread, label %22

bucle_arc_alloc.exit.thread:                      ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.66) #20
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !36
  %24 = getelementptr i8, ptr %hdr.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !34
  store ptr %26, ptr %24, align 8, !tbaa !34
  %27 = icmp sgt i64 %5, 0
  br i1 %27, label %28, label %buchar_arc_elems_copyin_n.exit

28:                                               ; preds = %22
  %29 = mul i64 %5, %3
  %30 = icmp eq i64 %3, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %28
  %32 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %3, i64 %5)
  %33 = extractvalue { i64, i1 } %32, 1
  br i1 %33, label %34, label %35

34:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11.70, i64 noundef %5) #20
  unreachable

35:                                               ; preds = %28, %31
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #21
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11.70) #20
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %0, align 8, !tbaa !35
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i, align 8, !tbaa !35
  %42 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !31
  %43 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !37
  %.not.i.not = icmp eq ptr %26, null
  br i1 %.not.i.not, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %40, %body.i
  %j1.i = phi i64 [ %45, %body.i ], [ 0, %40 ]
  %44 = mul i64 %j1.i, %3
  %slot.i8 = getelementptr i8, ptr %37, i64 %44
  tail call void %26(i64 0, ptr %slot.i8) #20
  %45 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %45, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %40, %22
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #18 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %6) #20
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #21
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #20
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !29
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !24
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !29
  store i64 %5, ptr %17, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef nonnull @.str.102) #20
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %0) #20
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef nonnull @.str.2.104) #20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef %0) #20
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.107, ptr noundef nonnull @.str.3.105) #20
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %1) #20
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #13 {
  %3 = load i64, ptr %0, align 8, !tbaa !40
  %4 = load i64, ptr %1, align 8, !tbaa !40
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
  %9 = load i64, ptr %8, align 8, !tbaa !42
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !42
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
  %33 = load i64, ptr %32, align 8, !tbaa !42
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !42
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !30
  %39 = load i64, ptr %37, align 8, !tbaa !30
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !24
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !24
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.125, double noundef %0) #20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.126, double noundef %1) #20
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind }
attributes #21 = { allocsize(0) }
attributes #22 = { allocsize(1) }
attributes #23 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_collections_rt.c", directory: "<build>")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_string_rt.c", directory: "<build>")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_variant_rt.c", directory: "<build>")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_complex_rt.c", directory: "<build>")
!14 = !{!"clang version 22.1.8"}
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C/C++ TBAA"}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 2}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"uwtable", i32 2}
!23 = !{i32 1, !"MaxTLSAlign", i32 65536}
!24 = !{!25, !27, i64 16}
!25 = !{!"BucleString", !26, i64 0, !26, i64 8, !27, i64 16}
!26 = !{!"long long", !17, i64 0}
!27 = !{!"p1 omnipotent char", !28, i64 0}
!28 = !{!"any pointer", !17, i64 0}
!29 = !{!17, !17, i64 0}
!30 = !{!25, !26, i64 0}
!31 = !{!32, !26, i64 8}
!32 = !{!"BucharList", !28, i64 0, !26, i64 8, !26, i64 16, !26, i64 24, !28, i64 32}
!33 = !{!25, !26, i64 8}
!34 = !{!32, !28, i64 32}
!35 = !{!32, !28, i64 0}
!36 = !{!32, !26, i64 24}
!37 = !{!32, !26, i64 16}
!38 = distinct !{!38, !39}
!39 = !{!"llvm.loop.mustprogress"}
!40 = !{!41, !26, i64 0}
!41 = !{!"BucharVariant", !26, i64 0, !17, i64 8}
!42 = !{!26, !26, i64 0}
