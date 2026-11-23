; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.n = global [3 x ptr] zeroinitializer
@__bucle.src.1.m = global [2 x ptr] zeroinitializer
@.str.lit.191 = private unnamed_addr constant [4 x i8] c"run\00", align 1
@.str.lit.63 = private unnamed_addr constant [7 x i8] c"-alpha\00", align 1
@.str.lit.80 = private unnamed_addr constant [6 x i8] c"-beta\00", align 1
@.str.lit.97 = private unnamed_addr constant [7 x i8] c"-gamma\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.76, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.76 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.10.79 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@.str.23.92 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.103 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.6.123 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.124 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8.125 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.132 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.135 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.138 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.179 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.180 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.181 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.183 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.192 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.193 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.194 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca [2 x ptr], align 8
  %1 = alloca [3 x ptr], align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.1.n, i8 0, i64 24, i1 false)
  %2 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %4, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.191, i64 3, i1 false)
  %5 = load ptr, ptr %3, align 8, !tbaa !46
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 3
  store i8 0, ptr %6, align 1, !tbaa !51
  store i64 3, ptr %2, align 8, !tbaa !52
  %7 = alloca [3 x ptr], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %hdr.i.i = getelementptr i8, ptr %2, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %8 = add i64 %rc.i.i, 1
  store i64 %8, ptr %hdr.i.i, align 8
  %9 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 0)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %11 = load ptr, ptr %10, align 8, !tbaa !46
  store i8 0, ptr %11, align 1, !tbaa !51
  store i64 0, ptr %9, align 8, !tbaa !52
  store ptr %9, ptr %1, align 8
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 0)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !46
  store i8 0, ptr %15, align 1, !tbaa !51
  store i64 0, ptr %13, align 8, !tbaa !52
  store ptr %13, ptr %12, align 8
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 0)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !46
  store i8 0, ptr %19, align 1, !tbaa !51
  store i64 0, ptr %17, align 8, !tbaa !52
  store ptr %17, ptr %16, align 8
  %20 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %22, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.63, i64 6, i1 false)
  %23 = load ptr, ptr %21, align 8, !tbaa !46
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 6
  store i8 0, ptr %24, align 1, !tbaa !51
  store i64 6, ptr %20, align 8, !tbaa !52
  %25 = load ptr, ptr %3, align 8, !tbaa !46
  %26 = load i64, ptr %2, align 8, !tbaa !52
  %27 = load ptr, ptr %21, align 8, !tbaa !46
  %28 = add i64 %26, 6
  %29 = add i64 %26, 7
  %30 = icmp slt i64 %29, 0
  br i1 %30, label %31, label %32

31:                                               ; preds = %entry
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.103, i64 noundef %29) #28
  unreachable

32:                                               ; preds = %entry
  %33 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %34 = tail call ptr @bucle_pool_malloc(i64 noundef %33) #29
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %do_release.i.i

36:                                               ; preds = %32
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.103) #28
  unreachable

do_release.i.i:                                   ; preds = %32
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %34, ptr readonly align 1 %25, i64 %26, i1 false)
  %37 = getelementptr inbounds i8, ptr %34, i64 %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %37, ptr noundef nonnull readonly align 1 dereferenceable(6) %27, i64 6, i1 false)
  %38 = getelementptr inbounds i8, ptr %34, i64 %28
  store i8 0, ptr %38, align 1, !tbaa !51
  %39 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %28)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr nonnull readonly align 1 %34, i64 %28, i1 false)
  %42 = load ptr, ptr %40, align 8, !tbaa !46
  %43 = getelementptr inbounds i8, ptr %42, i64 %28
  store i8 0, ptr %43, align 1, !tbaa !51
  store i64 %28, ptr %39, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef nonnull %34)
  %hdr.i4.i = getelementptr i8, ptr %39, i64 -16
  %rc.i5.i = load i64, ptr %hdr.i4.i, align 8
  %44 = add i64 %rc.i5.i, 1
  store i64 %44, ptr %hdr.i4.i, align 8
  %hdr.i6.i = getelementptr i8, ptr %9, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %rc1.i.i = add i64 %rc.i7.i, -1
  store i64 %rc1.i.i, ptr %hdr.i6.i, align 4
  %45 = icmp eq i64 %rc1.i.i, 0
  br i1 %45, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %9, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %46 = add i32 %tid.i.i, -1
  %47 = icmp ult i32 %46, 63
  br i1 %47, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %48 = icmp eq ptr %desc.i.i, null
  br i1 %48, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %49 = icmp eq ptr %dtor.i.i, null
  br i1 %49, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %9)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i
  store ptr %39, ptr %1, align 8
  %rc.i10.i = load i64, ptr %hdr.i4.i, align 4
  %rc1.i11.i = add i64 %rc.i10.i, -1
  store i64 %rc1.i11.i, ptr %hdr.i4.i, align 4
  %50 = icmp eq i64 %rc1.i11.i, 0
  br i1 %50, label %do_free.i12.i, label %bucle_arc_release.exit24.i

do_free.i12.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i13.i = getelementptr i8, ptr %39, i64 -8
  %tid.i14.i = load i32, ptr %tidp.i13.i, align 4
  %51 = add i32 %tid.i14.i, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i16.i, label %skip_dtor.i15.i

lookup_desc.i16.i:                                ; preds = %do_free.i12.i
  %idx.i17.i = zext nneg i32 %tid.i14.i to i64
  %slot.i18.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i17.i
  %desc.i19.i = load ptr, ptr %slot.i18.i, align 8
  %53 = icmp eq ptr %desc.i19.i, null
  br i1 %53, label %skip_dtor.i15.i, label %read_dtor.i20.i

read_dtor.i20.i:                                  ; preds = %lookup_desc.i16.i
  %dtorp.i21.i = getelementptr inbounds nuw i8, ptr %desc.i19.i, i64 16
  %dtor.i22.i = load ptr, ptr %dtorp.i21.i, align 8
  %54 = icmp eq ptr %dtor.i22.i, null
  br i1 %54, label %skip_dtor.i15.i, label %call_dtor.i23.i

call_dtor.i23.i:                                  ; preds = %read_dtor.i20.i
  tail call void %dtor.i22.i(ptr nonnull %39)
  br label %skip_dtor.i15.i

skip_dtor.i15.i:                                  ; preds = %call_dtor.i23.i, %read_dtor.i20.i, %lookup_desc.i16.i, %do_free.i12.i
  tail call void @bucle_pool_free(ptr %hdr.i4.i)
  br label %bucle_arc_release.exit24.i

bucle_arc_release.exit24.i:                       ; preds = %skip_dtor.i15.i, %bucle_arc_release.exit.i
  %hdr.i26.i = getelementptr i8, ptr %20, i64 -16
  %rc.i27.i = load i64, ptr %hdr.i26.i, align 4
  %rc1.i28.i = add i64 %rc.i27.i, -1
  store i64 %rc1.i28.i, ptr %hdr.i26.i, align 4
  %55 = icmp eq i64 %rc1.i28.i, 0
  br i1 %55, label %do_free.i29.i, label %bucle_arc_release.exit41.i

do_free.i29.i:                                    ; preds = %bucle_arc_release.exit24.i
  %tidp.i30.i = getelementptr i8, ptr %20, i64 -8
  %tid.i31.i = load i32, ptr %tidp.i30.i, align 4
  %56 = add i32 %tid.i31.i, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i33.i, label %skip_dtor.i32.i

lookup_desc.i33.i:                                ; preds = %do_free.i29.i
  %idx.i34.i = zext nneg i32 %tid.i31.i to i64
  %slot.i35.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34.i
  %desc.i36.i = load ptr, ptr %slot.i35.i, align 8
  %58 = icmp eq ptr %desc.i36.i, null
  br i1 %58, label %skip_dtor.i32.i, label %read_dtor.i37.i

read_dtor.i37.i:                                  ; preds = %lookup_desc.i33.i
  %dtorp.i38.i = getelementptr inbounds nuw i8, ptr %desc.i36.i, i64 16
  %dtor.i39.i = load ptr, ptr %dtorp.i38.i, align 8
  %59 = icmp eq ptr %dtor.i39.i, null
  br i1 %59, label %skip_dtor.i32.i, label %call_dtor.i40.i

call_dtor.i40.i:                                  ; preds = %read_dtor.i37.i
  tail call void %dtor.i39.i(ptr nonnull %20)
  br label %skip_dtor.i32.i

skip_dtor.i32.i:                                  ; preds = %call_dtor.i40.i, %read_dtor.i37.i, %lookup_desc.i33.i, %do_free.i29.i
  tail call void @bucle_pool_free(ptr %hdr.i26.i)
  br label %bucle_arc_release.exit41.i

bucle_arc_release.exit41.i:                       ; preds = %skip_dtor.i32.i, %bucle_arc_release.exit24.i
  %60 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %62, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.80, i64 5, i1 false)
  %63 = load ptr, ptr %61, align 8, !tbaa !46
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 5
  store i8 0, ptr %64, align 1, !tbaa !51
  store i64 5, ptr %60, align 8, !tbaa !52
  %65 = load ptr, ptr %3, align 8, !tbaa !46
  %66 = load i64, ptr %2, align 8, !tbaa !52
  %67 = load ptr, ptr %61, align 8, !tbaa !46
  %68 = add i64 %66, 5
  %69 = add i64 %66, 6
  %70 = icmp slt i64 %69, 0
  br i1 %70, label %71, label %72

71:                                               ; preds = %bucle_arc_release.exit41.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.103, i64 noundef %69) #28
  unreachable

72:                                               ; preds = %bucle_arc_release.exit41.i
  %73 = tail call i64 @llvm.umax.i64(i64 %69, i64 1)
  %74 = tail call ptr @bucle_pool_malloc(i64 noundef %73) #29
  %75 = icmp eq ptr %74, null
  br i1 %75, label %76, label %do_release.i45.i

76:                                               ; preds = %72
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.103) #28
  unreachable

do_release.i45.i:                                 ; preds = %72
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %74, ptr readonly align 1 %65, i64 %66, i1 false)
  %77 = getelementptr inbounds i8, ptr %74, i64 %66
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %77, ptr noundef nonnull readonly align 1 dereferenceable(5) %67, i64 5, i1 false)
  %78 = getelementptr inbounds i8, ptr %74, i64 %68
  store i8 0, ptr %78, align 1, !tbaa !51
  %79 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %68)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 16
  %81 = load ptr, ptr %80, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %81, ptr nonnull readonly align 1 %74, i64 %68, i1 false)
  %82 = load ptr, ptr %80, align 8, !tbaa !46
  %83 = getelementptr inbounds i8, ptr %82, i64 %68
  store i8 0, ptr %83, align 1, !tbaa !51
  store i64 %68, ptr %79, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef nonnull %74)
  %hdr.i43.i = getelementptr i8, ptr %79, i64 -16
  %rc.i44.i = load i64, ptr %hdr.i43.i, align 8
  %84 = add i64 %rc.i44.i, 1
  store i64 %84, ptr %hdr.i43.i, align 8
  %hdr.i46.i = getelementptr i8, ptr %13, i64 -16
  %rc.i47.i = load i64, ptr %hdr.i46.i, align 4
  %rc1.i48.i = add i64 %rc.i47.i, -1
  store i64 %rc1.i48.i, ptr %hdr.i46.i, align 4
  %85 = icmp eq i64 %rc1.i48.i, 0
  br i1 %85, label %do_free.i49.i, label %bucle_arc_release.exit61.i

do_free.i49.i:                                    ; preds = %do_release.i45.i
  %tidp.i50.i = getelementptr i8, ptr %13, i64 -8
  %tid.i51.i = load i32, ptr %tidp.i50.i, align 4
  %86 = add i32 %tid.i51.i, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i53.i, label %skip_dtor.i52.i

lookup_desc.i53.i:                                ; preds = %do_free.i49.i
  %idx.i54.i = zext nneg i32 %tid.i51.i to i64
  %slot.i55.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i54.i
  %desc.i56.i = load ptr, ptr %slot.i55.i, align 8
  %88 = icmp eq ptr %desc.i56.i, null
  br i1 %88, label %skip_dtor.i52.i, label %read_dtor.i57.i

read_dtor.i57.i:                                  ; preds = %lookup_desc.i53.i
  %dtorp.i58.i = getelementptr inbounds nuw i8, ptr %desc.i56.i, i64 16
  %dtor.i59.i = load ptr, ptr %dtorp.i58.i, align 8
  %89 = icmp eq ptr %dtor.i59.i, null
  br i1 %89, label %skip_dtor.i52.i, label %call_dtor.i60.i

call_dtor.i60.i:                                  ; preds = %read_dtor.i57.i
  tail call void %dtor.i59.i(ptr nonnull %13)
  br label %skip_dtor.i52.i

skip_dtor.i52.i:                                  ; preds = %call_dtor.i60.i, %read_dtor.i57.i, %lookup_desc.i53.i, %do_free.i49.i
  tail call void @bucle_pool_free(ptr %hdr.i46.i)
  br label %bucle_arc_release.exit61.i

bucle_arc_release.exit61.i:                       ; preds = %skip_dtor.i52.i, %do_release.i45.i
  store ptr %79, ptr %12, align 8
  %rc.i64.i = load i64, ptr %hdr.i43.i, align 4
  %rc1.i65.i = add i64 %rc.i64.i, -1
  store i64 %rc1.i65.i, ptr %hdr.i43.i, align 4
  %90 = icmp eq i64 %rc1.i65.i, 0
  br i1 %90, label %do_free.i66.i, label %bucle_arc_release.exit78.i

do_free.i66.i:                                    ; preds = %bucle_arc_release.exit61.i
  %tidp.i67.i = getelementptr i8, ptr %79, i64 -8
  %tid.i68.i = load i32, ptr %tidp.i67.i, align 4
  %91 = add i32 %tid.i68.i, -1
  %92 = icmp ult i32 %91, 63
  br i1 %92, label %lookup_desc.i70.i, label %skip_dtor.i69.i

lookup_desc.i70.i:                                ; preds = %do_free.i66.i
  %idx.i71.i = zext nneg i32 %tid.i68.i to i64
  %slot.i72.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i71.i
  %desc.i73.i = load ptr, ptr %slot.i72.i, align 8
  %93 = icmp eq ptr %desc.i73.i, null
  br i1 %93, label %skip_dtor.i69.i, label %read_dtor.i74.i

read_dtor.i74.i:                                  ; preds = %lookup_desc.i70.i
  %dtorp.i75.i = getelementptr inbounds nuw i8, ptr %desc.i73.i, i64 16
  %dtor.i76.i = load ptr, ptr %dtorp.i75.i, align 8
  %94 = icmp eq ptr %dtor.i76.i, null
  br i1 %94, label %skip_dtor.i69.i, label %call_dtor.i77.i

call_dtor.i77.i:                                  ; preds = %read_dtor.i74.i
  tail call void %dtor.i76.i(ptr nonnull %79)
  br label %skip_dtor.i69.i

skip_dtor.i69.i:                                  ; preds = %call_dtor.i77.i, %read_dtor.i74.i, %lookup_desc.i70.i, %do_free.i66.i
  tail call void @bucle_pool_free(ptr %hdr.i43.i)
  br label %bucle_arc_release.exit78.i

bucle_arc_release.exit78.i:                       ; preds = %skip_dtor.i69.i, %bucle_arc_release.exit61.i
  %hdr.i80.i = getelementptr i8, ptr %60, i64 -16
  %rc.i81.i = load i64, ptr %hdr.i80.i, align 4
  %rc1.i82.i = add i64 %rc.i81.i, -1
  store i64 %rc1.i82.i, ptr %hdr.i80.i, align 4
  %95 = icmp eq i64 %rc1.i82.i, 0
  br i1 %95, label %do_free.i83.i, label %bucle_arc_release.exit95.i

do_free.i83.i:                                    ; preds = %bucle_arc_release.exit78.i
  %tidp.i84.i = getelementptr i8, ptr %60, i64 -8
  %tid.i85.i = load i32, ptr %tidp.i84.i, align 4
  %96 = add i32 %tid.i85.i, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i87.i, label %skip_dtor.i86.i

lookup_desc.i87.i:                                ; preds = %do_free.i83.i
  %idx.i88.i = zext nneg i32 %tid.i85.i to i64
  %slot.i89.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i88.i
  %desc.i90.i = load ptr, ptr %slot.i89.i, align 8
  %98 = icmp eq ptr %desc.i90.i, null
  br i1 %98, label %skip_dtor.i86.i, label %read_dtor.i91.i

read_dtor.i91.i:                                  ; preds = %lookup_desc.i87.i
  %dtorp.i92.i = getelementptr inbounds nuw i8, ptr %desc.i90.i, i64 16
  %dtor.i93.i = load ptr, ptr %dtorp.i92.i, align 8
  %99 = icmp eq ptr %dtor.i93.i, null
  br i1 %99, label %skip_dtor.i86.i, label %call_dtor.i94.i

call_dtor.i94.i:                                  ; preds = %read_dtor.i91.i
  tail call void %dtor.i93.i(ptr nonnull %60)
  br label %skip_dtor.i86.i

skip_dtor.i86.i:                                  ; preds = %call_dtor.i94.i, %read_dtor.i91.i, %lookup_desc.i87.i, %do_free.i83.i
  tail call void @bucle_pool_free(ptr %hdr.i80.i)
  br label %bucle_arc_release.exit95.i

bucle_arc_release.exit95.i:                       ; preds = %skip_dtor.i86.i, %bucle_arc_release.exit78.i
  %100 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 6)
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load ptr, ptr %101, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %102, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.97, i64 6, i1 false)
  %103 = load ptr, ptr %101, align 8, !tbaa !46
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 6
  store i8 0, ptr %104, align 1, !tbaa !51
  store i64 6, ptr %100, align 8, !tbaa !52
  %105 = load ptr, ptr %3, align 8, !tbaa !46
  %106 = load i64, ptr %2, align 8, !tbaa !52
  %107 = load ptr, ptr %101, align 8, !tbaa !46
  %108 = add i64 %106, 6
  %109 = add i64 %106, 7
  %110 = icmp slt i64 %109, 0
  br i1 %110, label %111, label %112

111:                                              ; preds = %bucle_arc_release.exit95.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.103, i64 noundef %109) #28
  unreachable

112:                                              ; preds = %bucle_arc_release.exit95.i
  %113 = tail call i64 @llvm.umax.i64(i64 %109, i64 1)
  %114 = tail call ptr @bucle_pool_malloc(i64 noundef %113) #29
  %115 = icmp eq ptr %114, null
  br i1 %115, label %116, label %bucle_string_view_concat.exit96.i

116:                                              ; preds = %112
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.103) #28
  unreachable

bucle_string_view_concat.exit96.i:                ; preds = %112
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %114, ptr readonly align 1 %105, i64 %106, i1 false)
  %117 = getelementptr inbounds i8, ptr %114, i64 %106
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %117, ptr noundef nonnull readonly align 1 dereferenceable(6) %107, i64 6, i1 false)
  %118 = getelementptr inbounds i8, ptr %114, i64 %108
  store i8 0, ptr %118, align 1, !tbaa !51
  %119 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %108)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 16
  %121 = load ptr, ptr %120, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %121, ptr nonnull readonly align 1 %114, i64 %108, i1 false)
  %122 = load ptr, ptr %120, align 8, !tbaa !46
  %123 = getelementptr inbounds i8, ptr %122, i64 %108
  store i8 0, ptr %123, align 1, !tbaa !51
  store i64 %108, ptr %119, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef nonnull %114)
  %hdr.i97.i = getelementptr i8, ptr %119, i64 -16
  %rc.i98.i = load i64, ptr %hdr.i97.i, align 8
  %124 = add i64 %rc.i98.i, 1
  store i64 %124, ptr %hdr.i97.i, align 8
  %hdr.i100.i = getelementptr i8, ptr %17, i64 -16
  %rc.i101.i = load i64, ptr %hdr.i100.i, align 4
  %rc1.i102.i = add i64 %rc.i101.i, -1
  store i64 %rc1.i102.i, ptr %hdr.i100.i, align 4
  %125 = icmp eq i64 %rc1.i102.i, 0
  br i1 %125, label %do_free.i103.i, label %bucle_arc_release.exit115.i

do_free.i103.i:                                   ; preds = %bucle_string_view_concat.exit96.i
  %tidp.i104.i = getelementptr i8, ptr %17, i64 -8
  %tid.i105.i = load i32, ptr %tidp.i104.i, align 4
  %126 = add i32 %tid.i105.i, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i107.i, label %skip_dtor.i106.i

lookup_desc.i107.i:                               ; preds = %do_free.i103.i
  %idx.i108.i = zext nneg i32 %tid.i105.i to i64
  %slot.i109.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i108.i
  %desc.i110.i = load ptr, ptr %slot.i109.i, align 8
  %128 = icmp eq ptr %desc.i110.i, null
  br i1 %128, label %skip_dtor.i106.i, label %read_dtor.i111.i

read_dtor.i111.i:                                 ; preds = %lookup_desc.i107.i
  %dtorp.i112.i = getelementptr inbounds nuw i8, ptr %desc.i110.i, i64 16
  %dtor.i113.i = load ptr, ptr %dtorp.i112.i, align 8
  %129 = icmp eq ptr %dtor.i113.i, null
  br i1 %129, label %skip_dtor.i106.i, label %call_dtor.i114.i

call_dtor.i114.i:                                 ; preds = %read_dtor.i111.i
  tail call void %dtor.i113.i(ptr nonnull %17)
  br label %skip_dtor.i106.i

skip_dtor.i106.i:                                 ; preds = %call_dtor.i114.i, %read_dtor.i111.i, %lookup_desc.i107.i, %do_free.i103.i
  tail call void @bucle_pool_free(ptr %hdr.i100.i)
  br label %bucle_arc_release.exit115.i

bucle_arc_release.exit115.i:                      ; preds = %skip_dtor.i106.i, %bucle_string_view_concat.exit96.i
  store ptr %119, ptr %16, align 8
  %rc.i118.i = load i64, ptr %hdr.i97.i, align 4
  %rc1.i119.i = add i64 %rc.i118.i, -1
  store i64 %rc1.i119.i, ptr %hdr.i97.i, align 4
  %130 = icmp eq i64 %rc1.i119.i, 0
  br i1 %130, label %do_free.i120.i, label %bucle_arc_release.exit132.i

do_free.i120.i:                                   ; preds = %bucle_arc_release.exit115.i
  %tidp.i121.i = getelementptr i8, ptr %119, i64 -8
  %tid.i122.i = load i32, ptr %tidp.i121.i, align 4
  %131 = add i32 %tid.i122.i, -1
  %132 = icmp ult i32 %131, 63
  br i1 %132, label %lookup_desc.i124.i, label %skip_dtor.i123.i

lookup_desc.i124.i:                               ; preds = %do_free.i120.i
  %idx.i125.i = zext nneg i32 %tid.i122.i to i64
  %slot.i126.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i125.i
  %desc.i127.i = load ptr, ptr %slot.i126.i, align 8
  %133 = icmp eq ptr %desc.i127.i, null
  br i1 %133, label %skip_dtor.i123.i, label %read_dtor.i128.i

read_dtor.i128.i:                                 ; preds = %lookup_desc.i124.i
  %dtorp.i129.i = getelementptr inbounds nuw i8, ptr %desc.i127.i, i64 16
  %dtor.i130.i = load ptr, ptr %dtorp.i129.i, align 8
  %134 = icmp eq ptr %dtor.i130.i, null
  br i1 %134, label %skip_dtor.i123.i, label %call_dtor.i131.i

call_dtor.i131.i:                                 ; preds = %read_dtor.i128.i
  tail call void %dtor.i130.i(ptr nonnull %119)
  br label %skip_dtor.i123.i

skip_dtor.i123.i:                                 ; preds = %call_dtor.i131.i, %read_dtor.i128.i, %lookup_desc.i124.i, %do_free.i120.i
  tail call void @bucle_pool_free(ptr %hdr.i97.i)
  br label %bucle_arc_release.exit132.i

bucle_arc_release.exit132.i:                      ; preds = %skip_dtor.i123.i, %bucle_arc_release.exit115.i
  %hdr.i134.i = getelementptr i8, ptr %100, i64 -16
  %rc.i135.i = load i64, ptr %hdr.i134.i, align 4
  %rc1.i136.i = add i64 %rc.i135.i, -1
  store i64 %rc1.i136.i, ptr %hdr.i134.i, align 4
  %135 = icmp eq i64 %rc1.i136.i, 0
  br i1 %135, label %do_free.i137.i, label %bucle_arc_release.exit149.i

do_free.i137.i:                                   ; preds = %bucle_arc_release.exit132.i
  %tidp.i138.i = getelementptr i8, ptr %100, i64 -8
  %tid.i139.i = load i32, ptr %tidp.i138.i, align 4
  %136 = add i32 %tid.i139.i, -1
  %137 = icmp ult i32 %136, 63
  br i1 %137, label %lookup_desc.i141.i, label %skip_dtor.i140.i

lookup_desc.i141.i:                               ; preds = %do_free.i137.i
  %idx.i142.i = zext nneg i32 %tid.i139.i to i64
  %slot.i143.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i142.i
  %desc.i144.i = load ptr, ptr %slot.i143.i, align 8
  %138 = icmp eq ptr %desc.i144.i, null
  br i1 %138, label %skip_dtor.i140.i, label %read_dtor.i145.i

read_dtor.i145.i:                                 ; preds = %lookup_desc.i141.i
  %dtorp.i146.i = getelementptr inbounds nuw i8, ptr %desc.i144.i, i64 16
  %dtor.i147.i = load ptr, ptr %dtorp.i146.i, align 8
  %139 = icmp eq ptr %dtor.i147.i, null
  br i1 %139, label %skip_dtor.i140.i, label %call_dtor.i148.i

call_dtor.i148.i:                                 ; preds = %read_dtor.i145.i
  tail call void %dtor.i147.i(ptr nonnull %100)
  br label %skip_dtor.i140.i

skip_dtor.i140.i:                                 ; preds = %call_dtor.i148.i, %read_dtor.i145.i, %lookup_desc.i141.i, %do_free.i137.i
  tail call void @bucle_pool_free(ptr %hdr.i134.i)
  br label %bucle_arc_release.exit149.i

bucle_arc_release.exit149.i:                      ; preds = %skip_dtor.i140.i, %bucle_arc_release.exit132.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false)
  %140 = load ptr, ptr %7, align 8
  %141 = icmp eq ptr %140, null
  br i1 %141, label %bucle_arc_retain.exit.i.i, label %do_retain.i.i.i

do_retain.i.i.i:                                  ; preds = %bucle_arc_release.exit149.i
  %hdr.i.i.i = getelementptr i8, ptr %140, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %142 = add i64 %rc.i.i.i, 1
  store i64 %142, ptr %hdr.i.i.i, align 4
  br label %bucle_arc_retain.exit.i.i

bucle_arc_retain.exit.i.i:                        ; preds = %do_retain.i.i.i, %bucle_arc_release.exit149.i
  %143 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %144 = load ptr, ptr %143, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %bucle_arc_retain.exit4.i.i, label %do_retain.i1.i.i

do_retain.i1.i.i:                                 ; preds = %bucle_arc_retain.exit.i.i
  %hdr.i2.i.i = getelementptr i8, ptr %144, i64 -16
  %rc.i3.i.i = load i64, ptr %hdr.i2.i.i, align 4
  %146 = add i64 %rc.i3.i.i, 1
  store i64 %146, ptr %hdr.i2.i.i, align 4
  br label %bucle_arc_retain.exit4.i.i

bucle_arc_retain.exit4.i.i:                       ; preds = %do_retain.i1.i.i, %bucle_arc_retain.exit.i.i
  %147 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %148 = load ptr, ptr %147, align 8
  %149 = icmp eq ptr %148, null
  br i1 %149, label %__arc_elem_witness_array_string_3.exit.i, label %do_retain.i5.i.i

do_retain.i5.i.i:                                 ; preds = %bucle_arc_retain.exit4.i.i
  %hdr.i6.i.i = getelementptr i8, ptr %148, i64 -16
  %rc.i7.i.i = load i64, ptr %hdr.i6.i.i, align 4
  %150 = add i64 %rc.i7.i.i, 1
  store i64 %150, ptr %hdr.i6.i.i, align 4
  br label %__arc_elem_witness_array_string_3.exit.i

__arc_elem_witness_array_string_3.exit.i:         ; preds = %do_retain.i5.i.i, %bucle_arc_retain.exit4.i.i
  call fastcc void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull %1)
  %rc.i152.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i153.i = add i64 %rc.i152.i, -1
  store i64 %rc1.i153.i, ptr %hdr.i.i, align 4
  %151 = icmp eq i64 %rc1.i153.i, 0
  br i1 %151, label %do_free.i154.i, label %__bucle.src.5.names.exit

do_free.i154.i:                                   ; preds = %__arc_elem_witness_array_string_3.exit.i
  %tidp.i155.i = getelementptr i8, ptr %2, i64 -8
  %tid.i156.i = load i32, ptr %tidp.i155.i, align 4
  %152 = add i32 %tid.i156.i, -1
  %153 = icmp ult i32 %152, 63
  br i1 %153, label %lookup_desc.i158.i, label %skip_dtor.i157.i

lookup_desc.i158.i:                               ; preds = %do_free.i154.i
  %idx.i159.i = zext nneg i32 %tid.i156.i to i64
  %slot.i160.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i159.i
  %desc.i161.i = load ptr, ptr %slot.i160.i, align 8
  %154 = icmp eq ptr %desc.i161.i, null
  br i1 %154, label %skip_dtor.i157.i, label %read_dtor.i162.i

read_dtor.i162.i:                                 ; preds = %lookup_desc.i158.i
  %dtorp.i163.i = getelementptr inbounds nuw i8, ptr %desc.i161.i, i64 16
  %dtor.i164.i = load ptr, ptr %dtorp.i163.i, align 8
  %155 = icmp eq ptr %dtor.i164.i, null
  br i1 %155, label %skip_dtor.i157.i, label %call_dtor.i165.i

call_dtor.i165.i:                                 ; preds = %read_dtor.i162.i
  tail call void %dtor.i164.i(ptr nonnull %2)
  br label %skip_dtor.i157.i

skip_dtor.i157.i:                                 ; preds = %call_dtor.i165.i, %read_dtor.i162.i, %lookup_desc.i158.i, %do_free.i154.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.5.names.exit

__bucle.src.5.names.exit:                         ; preds = %__arc_elem_witness_array_string_3.exit.i, %skip_dtor.i157.i
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.1.n, ptr noundef nonnull align 8 dereferenceable(24) %7, i64 24, i1 false)
  %156 = load ptr, ptr @__bucle.src.1.n, align 16
  %157 = icmp eq ptr %156, null
  br i1 %157, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %__bucle.src.5.names.exit
  %hdr.i.i1 = getelementptr i8, ptr %156, i64 -16
  %rc.i.i2 = load i64, ptr %hdr.i.i1, align 4
  %158 = add i64 %rc.i.i2, 1
  store i64 %158, ptr %hdr.i.i1, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %__bucle.src.5.names.exit
  %159 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.n, i64 8), align 8
  %160 = icmp eq ptr %159, null
  br i1 %160, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %159, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %161 = add i64 %rc.i3.i, 1
  store i64 %161, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %162 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.n, i64 16), align 16
  %163 = icmp eq ptr %162, null
  br i1 %163, label %__arc_elem_witness_array_string_3.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i3 = getelementptr i8, ptr %162, i64 -16
  %rc.i7.i4 = load i64, ptr %hdr.i6.i3, align 4
  %164 = add i64 %rc.i7.i4, 1
  store i64 %164, ptr %hdr.i6.i3, align 4
  br label %__arc_elem_witness_array_string_3.exit

__arc_elem_witness_array_string_3.exit:           ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  call fastcc void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull %7)
  %rc.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i.i, align 4
  %165 = icmp eq i64 %rc1.i, 0
  br i1 %165, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %__arc_elem_witness_array_string_3.exit
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %166 = add i32 %tid.i, -1
  %167 = icmp ult i32 %166, 63
  br i1 %167, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %168 = icmp eq ptr %desc.i, null
  br i1 %168, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %169 = icmp eq ptr %dtor.i, null
  br i1 %169, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %2)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %__arc_elem_witness_array_string_3.exit, %skip_dtor.i
  %170 = load ptr, ptr @__bucle.src.1.n, align 16
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 16
  %172 = load ptr, ptr %171, align 8, !tbaa !46
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %172) #28
  %putchar.i = tail call i32 @putchar(i32 10)
  %174 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.n, i64 8), align 8
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 16
  %176 = load ptr, ptr %175, align 8, !tbaa !46
  %177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %176) #28
  %putchar.i5 = tail call i32 @putchar(i32 10)
  %178 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.n, i64 16), align 16
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 16
  %180 = load ptr, ptr %179, align 8, !tbaa !46
  %181 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %180) #28
  %putchar.i6 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.m, i8 0, i64 16, i1 false)
  %182 = alloca [2 x ptr], align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %183 = tail call ptr @buchar_list_new(i64 8)
  store ptr %183, ptr %0, align 8
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %185 = tail call ptr @buchar_list_new(i64 8)
  store ptr %185, ptr %184, align 8
  %186 = tail call ptr @buchar_list_new(i64 8)
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 8
  %188 = load i64, ptr %187, align 8, !tbaa !53
  %189 = add i64 %188, 1
  %190 = getelementptr inbounds nuw i8, ptr %186, i64 16
  %191 = load i64, ptr %190, align 8, !tbaa !56
  %192 = icmp slt i64 %191, %189
  br i1 %192, label %193, label %buchar_list_append_slot.exit.i

193:                                              ; preds = %bucle_arc_release.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %186, i64 noundef %189) #30
  %.pre.i = load i64, ptr %190, align 8, !tbaa !56
  br label %buchar_list_append_slot.exit.i

buchar_list_append_slot.exit.i:                   ; preds = %193, %bucle_arc_release.exit
  %194 = phi i64 [ %191, %bucle_arc_release.exit ], [ %.pre.i, %193 ]
  store i64 %189, ptr %187, align 8, !tbaa !53
  %195 = load ptr, ptr %186, align 8, !tbaa !57
  %196 = getelementptr inbounds nuw i8, ptr %186, i64 24
  %197 = load i64, ptr %196, align 8, !tbaa !58
  %198 = mul i64 %197, %188
  %199 = getelementptr inbounds i8, ptr %195, i64 %198
  store i64 1, ptr %199, align 4, !tbaa !59
  %200 = add i64 %188, 2
  %201 = icmp slt i64 %194, %200
  br i1 %201, label %202, label %buchar_list_append_slot.exit1.i

202:                                              ; preds = %buchar_list_append_slot.exit.i
  tail call fastcc void @list_grow(ptr noundef nonnull %186, i64 noundef %200) #30
  %.pre22.i = load ptr, ptr %186, align 8, !tbaa !57
  %.pre23.i = load i64, ptr %196, align 8, !tbaa !58
  %.pre24.i = load i64, ptr %190, align 8, !tbaa !56
  br label %buchar_list_append_slot.exit1.i

buchar_list_append_slot.exit1.i:                  ; preds = %202, %buchar_list_append_slot.exit.i
  %203 = phi i64 [ %194, %buchar_list_append_slot.exit.i ], [ %.pre24.i, %202 ]
  %204 = phi i64 [ %197, %buchar_list_append_slot.exit.i ], [ %.pre23.i, %202 ]
  %205 = phi ptr [ %195, %buchar_list_append_slot.exit.i ], [ %.pre22.i, %202 ]
  store i64 %200, ptr %187, align 8, !tbaa !53
  %206 = mul i64 %204, %189
  %207 = getelementptr inbounds i8, ptr %205, i64 %206
  store i64 2, ptr %207, align 4, !tbaa !59
  %208 = add i64 %188, 3
  %209 = icmp slt i64 %203, %208
  br i1 %209, label %210, label %do_release.i.i7

210:                                              ; preds = %buchar_list_append_slot.exit1.i
  tail call fastcc void @list_grow(ptr noundef nonnull %186, i64 noundef %208) #30
  %.pre25.i = load ptr, ptr %186, align 8, !tbaa !57
  %.pre26.i = load i64, ptr %196, align 8, !tbaa !58
  br label %do_release.i.i7

do_release.i.i7:                                  ; preds = %210, %buchar_list_append_slot.exit1.i
  %211 = phi i64 [ %.pre26.i, %210 ], [ %204, %buchar_list_append_slot.exit1.i ]
  %212 = phi ptr [ %.pre25.i, %210 ], [ %205, %buchar_list_append_slot.exit1.i ]
  store i64 %208, ptr %187, align 8, !tbaa !53
  %213 = mul i64 %211, %200
  %214 = getelementptr inbounds i8, ptr %212, i64 %213
  store i64 3, ptr %214, align 4, !tbaa !59
  %hdr.i.i8 = getelementptr i8, ptr %183, i64 -16
  %rc.i.i9 = load i64, ptr %hdr.i.i8, align 4
  %rc1.i.i10 = add i64 %rc.i.i9, -1
  store i64 %rc1.i.i10, ptr %hdr.i.i8, align 4
  %215 = icmp eq i64 %rc1.i.i10, 0
  br i1 %215, label %do_free.i.i14, label %bucle_arc_release.exit.i11

do_free.i.i14:                                    ; preds = %do_release.i.i7
  %tidp.i.i15 = getelementptr i8, ptr %183, i64 -8
  %tid.i.i16 = load i32, ptr %tidp.i.i15, align 4
  %216 = add i32 %tid.i.i16, -1
  %217 = icmp ult i32 %216, 63
  br i1 %217, label %lookup_desc.i.i18, label %skip_dtor.i.i17

lookup_desc.i.i18:                                ; preds = %do_free.i.i14
  %idx.i.i19 = zext nneg i32 %tid.i.i16 to i64
  %slot.i.i20 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i19
  %desc.i.i21 = load ptr, ptr %slot.i.i20, align 8
  %218 = icmp eq ptr %desc.i.i21, null
  br i1 %218, label %skip_dtor.i.i17, label %read_dtor.i.i22

read_dtor.i.i22:                                  ; preds = %lookup_desc.i.i18
  %dtorp.i.i23 = getelementptr inbounds nuw i8, ptr %desc.i.i21, i64 16
  %dtor.i.i24 = load ptr, ptr %dtorp.i.i23, align 8
  %219 = icmp eq ptr %dtor.i.i24, null
  br i1 %219, label %skip_dtor.i.i17, label %call_dtor.i.i25

call_dtor.i.i25:                                  ; preds = %read_dtor.i.i22
  tail call void %dtor.i.i24(ptr nonnull %183)
  br label %skip_dtor.i.i17

skip_dtor.i.i17:                                  ; preds = %call_dtor.i.i25, %read_dtor.i.i22, %lookup_desc.i.i18, %do_free.i.i14
  tail call void @bucle_pool_free(ptr %hdr.i.i8)
  br label %bucle_arc_release.exit.i11

bucle_arc_release.exit.i11:                       ; preds = %skip_dtor.i.i17, %do_release.i.i7
  store ptr %186, ptr %0, align 8
  %220 = tail call ptr @buchar_list_new(i64 8)
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 8
  %222 = load i64, ptr %221, align 8, !tbaa !53
  %223 = add i64 %222, 1
  %224 = getelementptr inbounds nuw i8, ptr %220, i64 16
  %225 = load i64, ptr %224, align 8, !tbaa !56
  %226 = icmp slt i64 %225, %223
  br i1 %226, label %227, label %buchar_list_append_slot.exit3.i

227:                                              ; preds = %bucle_arc_release.exit.i11
  tail call fastcc void @list_grow(ptr noundef nonnull %220, i64 noundef %223) #30
  %.pre27.i = load i64, ptr %224, align 8, !tbaa !56
  br label %buchar_list_append_slot.exit3.i

buchar_list_append_slot.exit3.i:                  ; preds = %227, %bucle_arc_release.exit.i11
  %228 = phi i64 [ %225, %bucle_arc_release.exit.i11 ], [ %.pre27.i, %227 ]
  store i64 %223, ptr %221, align 8, !tbaa !53
  %229 = load ptr, ptr %220, align 8, !tbaa !57
  %230 = getelementptr inbounds nuw i8, ptr %220, i64 24
  %231 = load i64, ptr %230, align 8, !tbaa !58
  %232 = mul i64 %231, %222
  %233 = getelementptr inbounds i8, ptr %229, i64 %232
  store i64 4, ptr %233, align 4, !tbaa !59
  %234 = add i64 %222, 2
  %235 = icmp slt i64 %228, %234
  br i1 %235, label %236, label %do_release.i5.i

236:                                              ; preds = %buchar_list_append_slot.exit3.i
  tail call fastcc void @list_grow(ptr noundef nonnull %220, i64 noundef %234) #30
  %.pre28.i = load ptr, ptr %220, align 8, !tbaa !57
  %.pre29.i = load i64, ptr %230, align 8, !tbaa !58
  br label %do_release.i5.i

do_release.i5.i:                                  ; preds = %236, %buchar_list_append_slot.exit3.i
  %237 = phi i64 [ %.pre29.i, %236 ], [ %231, %buchar_list_append_slot.exit3.i ]
  %238 = phi ptr [ %.pre28.i, %236 ], [ %229, %buchar_list_append_slot.exit3.i ]
  store i64 %234, ptr %221, align 8, !tbaa !53
  %239 = mul i64 %237, %223
  %240 = getelementptr inbounds i8, ptr %238, i64 %239
  store i64 5, ptr %240, align 4, !tbaa !59
  %hdr.i6.i12 = getelementptr i8, ptr %185, i64 -16
  %rc.i7.i13 = load i64, ptr %hdr.i6.i12, align 4
  %rc1.i8.i = add i64 %rc.i7.i13, -1
  store i64 %rc1.i8.i, ptr %hdr.i6.i12, align 4
  %241 = icmp eq i64 %rc1.i8.i, 0
  br i1 %241, label %do_free.i9.i, label %__bucle.src.5.sizes.exit

do_free.i9.i:                                     ; preds = %do_release.i5.i
  %tidp.i10.i = getelementptr i8, ptr %185, i64 -8
  %tid.i11.i = load i32, ptr %tidp.i10.i, align 4
  %242 = add i32 %tid.i11.i, -1
  %243 = icmp ult i32 %242, 63
  br i1 %243, label %lookup_desc.i13.i, label %skip_dtor.i12.i

lookup_desc.i13.i:                                ; preds = %do_free.i9.i
  %idx.i14.i = zext nneg i32 %tid.i11.i to i64
  %slot.i15.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i14.i
  %desc.i16.i = load ptr, ptr %slot.i15.i, align 8
  %244 = icmp eq ptr %desc.i16.i, null
  br i1 %244, label %skip_dtor.i12.i, label %read_dtor.i17.i

read_dtor.i17.i:                                  ; preds = %lookup_desc.i13.i
  %dtorp.i18.i = getelementptr inbounds nuw i8, ptr %desc.i16.i, i64 16
  %dtor.i19.i = load ptr, ptr %dtorp.i18.i, align 8
  %245 = icmp eq ptr %dtor.i19.i, null
  br i1 %245, label %skip_dtor.i12.i, label %call_dtor.i20.i

call_dtor.i20.i:                                  ; preds = %read_dtor.i17.i
  tail call void %dtor.i19.i(ptr nonnull %185)
  br label %skip_dtor.i12.i

skip_dtor.i12.i:                                  ; preds = %call_dtor.i20.i, %read_dtor.i17.i, %lookup_desc.i13.i, %do_free.i9.i
  tail call void @bucle_pool_free(ptr %hdr.i6.i12)
  br label %__bucle.src.5.sizes.exit

__bucle.src.5.sizes.exit:                         ; preds = %do_release.i5.i, %skip_dtor.i12.i
  store ptr %220, ptr %184, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %182, ptr noundef nonnull align 8 dereferenceable(16) %0, i64 16, i1 false)
  %246 = load ptr, ptr %182, align 8
  %247 = tail call ptr @buchar_list_clone(ptr %246)
  store ptr %247, ptr %182, align 8
  %248 = getelementptr inbounds nuw i8, ptr %182, i64 8
  %249 = load ptr, ptr %248, align 8
  %250 = tail call ptr @buchar_list_clone(ptr %249)
  store ptr %250, ptr %248, align 8
  call fastcc void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.m, ptr noundef nonnull align 8 dereferenceable(16) %182, i64 16, i1 false)
  %251 = load ptr, ptr @__bucle.src.1.m, align 8
  %252 = tail call ptr @buchar_list_clone(ptr %251)
  store ptr %252, ptr @__bucle.src.1.m, align 8
  %253 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 8), align 8
  %254 = tail call ptr @buchar_list_clone(ptr %253)
  store ptr %254, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 8), align 8
  call fastcc void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull %182)
  %255 = load ptr, ptr @__bucle.src.1.m, align 8
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 8
  %257 = load i64, ptr %256, align 8, !tbaa !53
  %258 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %257) #28
  %putchar.i26 = tail call i32 @putchar(i32 10)
  %259 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 8), align 8
  %260 = getelementptr inbounds nuw i8, ptr %259, i64 8
  %261 = load i64, ptr %260, align 8, !tbaa !53
  %262 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %261) #28
  %putchar.i27 = tail call i32 @putchar(i32 10)
  %263 = load ptr, ptr @__bucle.src.1.m, align 8
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %265 = load i64, ptr %264, align 8, !tbaa !53
  %266 = add i64 %265, 1
  %267 = getelementptr inbounds nuw i8, ptr %263, i64 16
  %268 = load i64, ptr %267, align 8, !tbaa !56
  %269 = icmp slt i64 %268, %266
  br i1 %269, label %270, label %buchar_list_append_slot.exit

270:                                              ; preds = %__bucle.src.5.sizes.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %263, i64 noundef %266) #30
  br label %buchar_list_append_slot.exit

buchar_list_append_slot.exit:                     ; preds = %__bucle.src.5.sizes.exit, %270
  store i64 %266, ptr %264, align 8, !tbaa !53
  %271 = load ptr, ptr %263, align 8, !tbaa !57
  %272 = getelementptr inbounds nuw i8, ptr %263, i64 24
  %273 = load i64, ptr %272, align 8, !tbaa !58
  %274 = mul i64 %273, %265
  %275 = getelementptr inbounds i8, ptr %271, i64 %274
  store i64 99, ptr %275, align 4, !tbaa !59
  %276 = load ptr, ptr @__bucle.src.1.m, align 8
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 8
  %278 = load i64, ptr %277, align 8, !tbaa !53
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %278) #28
  %putchar.i28 = tail call i32 @putchar(i32 10)
  %280 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 8), align 8
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 8
  %282 = load i64, ptr %281, align 8, !tbaa !53
  %283 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %282) #28
  %putchar.i29 = tail call i32 @putchar(i32 10)
  tail call fastcc void @__arc_elem_witness_array_string_3(i64 2, ptr nonnull @__bucle.src.1.n)
  tail call fastcc void @__arc_elem_witness_array_list_int_2(i64 2, ptr nonnull @__bucle.src.1.m)
  ret i64 0
}

; Function Attrs: uwtable
define internal fastcc void @__arc_elem_witness_array_string_3(i64 range(i64 0, 3) %0, ptr readonly captures(none) %1) unnamed_addr #0 {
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
  tail call void @bucle_pool_free(ptr %hdr.i21)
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
  tail call void @bucle_pool_free(ptr %hdr.i24)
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
  tail call void @bucle_pool_free(ptr %hdr.i41)
  br label %common.ret
}

; Function Attrs: uwtable
define internal fastcc void @__arc_elem_witness_array_list_int_2(i64 range(i64 0, 3) %0, ptr captures(none) %1) unnamed_addr #0 {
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
  tail call void @bucle_pool_free(ptr %hdr.i5)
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
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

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
  tail call void @bucle_pool_free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %0) #28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !46
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = icmp eq ptr %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  tail call void @bucle_pool_free(ptr noundef %3)
  br label %7

7:                                                ; preds = %1, %6
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #11 {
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
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #11 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !33
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4, !tbaa !33
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %0) #28
  unreachable

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %0, 56
  %14 = and i64 %13, 9223372036854775792
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %15 = icmp eq i32 %9, 0
  %16 = icmp uge i32 %9, %count.i5
  %17 = or i1 %15, %16
  br i1 %17, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %9 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %14)
  %19 = icmp eq ptr %hdr.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %21, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %22 = icmp eq ptr %payload.i, null
  br i1 %22, label %bucle_arc_alloc_sized.exit.thread, label %23

bucle_arc_alloc_sized.exit.thread:                ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #28
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !52
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !60
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !46
  store i8 0, ptr %26, align 8, !tbaa !51
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #12 {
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
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %10, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !46
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !51
  store i64 %1, ptr %3, align 8, !tbaa !52
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !46
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %3) #28
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #15 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !46
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #15 {
  %2 = load i64, ptr %0, align 8, !tbaa !52
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !46
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !51
  store i64 %1, ptr %3, align 8, !tbaa !52
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !61
  %4 = load ptr, ptr %0, align 8, !tbaa !57
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !53
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !58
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !57
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #11 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !33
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
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !33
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
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.76) #28
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !58
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !61
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #12 {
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
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #15 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !53
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #18 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !56
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !62

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !57
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !58
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.92, i64 noundef %7) #28
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.92, i64 noundef %7) #28
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #31
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.92) #28
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !57
  store i64 %7, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_append_slot(ptr noundef captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !53
  %4 = add i64 %3, 1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !56
  %7 = icmp slt i64 %6, %4
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #30
  br label %9

9:                                                ; preds = %1, %8
  store i64 %4, ptr %2, align 8, !tbaa !53
  %10 = load ptr, ptr %0, align 8, !tbaa !57
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !58
  %13 = mul i64 %12, %3
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_list_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !58
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !53
  %6 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !33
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
  store i32 %count.i5.pre, ptr @kBucharListTypeId, align 4, !tbaa !33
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
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.76) #28
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !58
  %24 = getelementptr i8, ptr %hdr.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !61
  store ptr %26, ptr %24, align 8, !tbaa !61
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10.79, i64 noundef %5) #28
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #29
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10.79) #28
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %0, align 8, !tbaa !57
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i, align 8, !tbaa !57
  %42 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !53
  %43 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !56
  %44 = load ptr, ptr %25, align 8, !tbaa !61
  %.not.i = icmp eq ptr %44, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %40, %body.i
  %j1.i = phi i64 [ %46, %body.i ], [ 0, %40 ]
  %45 = mul i64 %j1.i, %3
  %slot.i8 = getelementptr i8, ptr %37, i64 %45
  tail call void %44(i64 0, ptr %slot.i8) #28
  %46 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %46, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %40, %22
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #19 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.103, i64 noundef %6) #28
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #29
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.103) #28
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !51
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !46
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !46
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !51
  store i64 %5, ptr %17, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #20 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.6.123) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %0) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.7.124) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %1) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.8.125) #28
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %9) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.132) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.2.181) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.3.135) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.138, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.193)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #21 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !67
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !69
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !72
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !73
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !67
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !74
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !75
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !75
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !76
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !67
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !74
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !67
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !75
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !67
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !33
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !33
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !72
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !77
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !76
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !69
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !73
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !78
  store ptr %58, ptr %9, align 8, !tbaa !67
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !77
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !69
  store ptr %27, ptr %9, align 8, !tbaa !67
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !73
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !79
  store ptr %75, ptr %74, align 8, !tbaa !69
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !73
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !78
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !78
  store ptr %82, ptr %83, align 8, !tbaa !81
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #29
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !81
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !83
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !83
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !84

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.179) #33
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !81
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !69
  store ptr %15, ptr %9, align 8, !tbaa !79
  store ptr %9, ptr %14, align 8, !tbaa !69
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !78
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !78
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !76
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !67
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !69
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !73
  store i32 0, ptr %16, align 8, !tbaa !78
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !77
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !74
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !75
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !75
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !67
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !74
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !77
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !33
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !67
  store ptr %53, ptr %10, align 8, !tbaa !75
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !67
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !33
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !67
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !74
  store ptr %58, ptr %10, align 8, !tbaa !75
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !74
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !67
  store i32 1, ptr %31, align 8, !tbaa !77
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef nonnull @.str.2.181) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.183, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.194)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %23, label %7

7:                                                ; preds = %4, %2
  %8 = mul i64 %1, %0
  %9 = icmp ult i64 %8, 257
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %8)
  %12 = icmp eq ptr %11, null
  br i1 %12, label %23, label %13

13:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %11, i8 0, i64 range(i64 0, 257) %8, i1 false)
  br label %23

14:                                               ; preds = %7
  %15 = icmp ugt i64 %8, -17
  br i1 %15, label %23, label %16

16:                                               ; preds = %14
  %17 = add nuw i64 %8, 16
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #34
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !83
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !83
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !84

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.180) #33
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !81
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #31
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !76
  %29 = zext i32 %28 to i64
  %30 = shl nuw nsw i64 %29, 4
  %31 = icmp ugt i64 %1, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %26
  %33 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  %34 = icmp eq ptr %33, null
  br i1 %34, label %36, label %35

35:                                               ; preds = %32
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr nonnull align 1 %0, i64 range(i64 0, 68719476721) %30, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

36:                                               ; preds = %14, %26, %32, %35, %18, %20, %4
  %37 = phi ptr [ %5, %4 ], [ null, %14 ], [ null, %18 ], [ %25, %20 ], [ %0, %26 ], [ %33, %35 ], [ null, %32 ]
  ret ptr %37
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #27

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #27

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #28 = { nounwind }
attributes #29 = { allocsize(0) }
attributes #30 = { cold }
attributes #31 = { allocsize(1) }
attributes #32 = { cold noreturn nounwind }
attributes #33 = { cold noreturn }
attributes #34 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30}
!llvm.ident = !{!32}
!llvm.errno.tbaa = !{!33, !37}
!llvm.module.flags = !{!41, !42, !43, !44, !45}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C11, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!28 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !29, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!29 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!30 = distinct !DICompileUnit(language: DW_LANG_C11, file: !31, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!31 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!32 = !{!"clang version 22.1.8"}
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !39, i64 0}
!39 = !{!"omnipotent char", !40, i64 0}
!40 = !{!"Simple C++ TBAA"}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 2}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"uwtable", i32 2}
!45 = !{i32 1, !"MaxTLSAlign", i32 65536}
!46 = !{!47, !49, i64 16}
!47 = !{!"BucleString", !48, i64 0, !48, i64 8, !49, i64 16}
!48 = !{!"long long", !35, i64 0}
!49 = !{!"p1 omnipotent char", !50, i64 0}
!50 = !{!"any pointer", !35, i64 0}
!51 = !{!35, !35, i64 0}
!52 = !{!47, !48, i64 0}
!53 = !{!54, !55, i64 8}
!54 = !{!"BucharList", !50, i64 0, !55, i64 8, !55, i64 16, !55, i64 24, !50, i64 32}
!55 = !{!"_BitInt(64)", !35, i64 0}
!56 = !{!54, !55, i64 16}
!57 = !{!54, !50, i64 0}
!58 = !{!54, !55, i64 24}
!59 = !{!48, !48, i64 0}
!60 = !{!47, !48, i64 8}
!61 = !{!54, !50, i64 32}
!62 = distinct !{!62, !63, !64, !65, !66}
!63 = !{!"llvm.loop.mustprogress"}
!64 = !{!"llvm.loop.vectorize.width", i32 1}
!65 = !{!"llvm.loop.interleave.count", i32 1}
!66 = !{!"llvm.loop.unroll.runtime.disable"}
!67 = !{!68, !68, i64 0}
!68 = !{!"p1 _ZTS8PoolPage", !50, i64 0}
!69 = !{!70, !71, i64 16}
!70 = !{!"PoolPage", !68, i64 0, !68, i64 8, !71, i64 16, !49, i64 24, !49, i64 32, !34, i64 40, !34, i64 44, !34, i64 48}
!71 = !{!"p1 _ZTS8PoolFree", !50, i64 0}
!72 = !{!70, !49, i64 32}
!73 = !{!70, !49, i64 24}
!74 = !{!70, !68, i64 8}
!75 = !{!70, !68, i64 0}
!76 = !{!70, !34, i64 44}
!77 = !{!70, !34, i64 48}
!78 = !{!70, !34, i64 40}
!79 = !{!80, !71, i64 0}
!80 = !{!"PoolFree", !71, i64 0}
!81 = !{!82, !68, i64 0}
!82 = !{!"PoolHeader", !68, i64 0, !48, i64 8}
!83 = !{!82, !48, i64 8}
!84 = !{!"branch_weights", !"expected", i32 2000, i32 1}
