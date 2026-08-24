; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_04BFAHMMK@?$CFlld?$AA@" = comdat any

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_04DONFEANM@list?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@n = global [3 x ptr] zeroinitializer
@m = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.165 = private unnamed_addr constant [4 x i8] c"run\00", align 1
@.str.lit.53 = private unnamed_addr constant [7 x i8] c"-alpha\00", align 1
@.str.lit.67 = private unnamed_addr constant [6 x i8] c"-beta\00", align 1
@.str.lit.81 = private unnamed_addr constant [7 x i8] c"-gamma\00", align 1
@"??_C@_04BFAHMMK@?$CFlld?$AA@.12" = internal unnamed_addr constant [5 x i8] c"%lld\00", comdat($"??_C@_04BFAHMMK@?$CFlld?$AA@"), align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_04DONFEANM@list?$AA@", i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_04DONFEANM@list?$AA@" = internal unnamed_addr constant [5 x i8] c"list\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@"??_C@_04BFAHMMK@?$CFlld?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%lld\00", comdat, align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i64 @main() local_unnamed_addr {
entry:
  %0 = alloca i64, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, i8 0, i64 24, i1 false)
  %1 = load i32, ptr @kBucharStringTypeId, align 4
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %1 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %buchar_string_from_literal.exit

3:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %4 = add i32 %count.i.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit

buchar_string_from_literal.exit:                  ; preds = %._crit_edge.i, %3
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kBucharStringDesc, %3 ]
  %tid.i = phi i32 [ %1, %._crit_edge.i ], [ %count.i.i, %3 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %5 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %6, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %7 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 3, ptr %7, align 8
  %8 = tail call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #20
  %9 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %8, ptr %9, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.165, i64 3, i1 false)
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 3
  store i8 0, ptr %10, align 1
  store i64 3, ptr %payload.i.i, align 8
  %11 = alloca [3 x ptr], align 8
  call void @names(ptr nonnull %11, ptr nonnull %payload.i.i)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, ptr noundef nonnull align 8 dereferenceable(24) %11, i64 24, i1 false)
  %12 = load ptr, ptr @n, align 16
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %buchar_string_from_literal.exit
  %hdr.i.i1 = getelementptr i8, ptr %12, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i1, align 4
  %14 = add i64 %rc.i.i, 1
  store i64 %14, ptr %hdr.i.i1, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %buchar_string_from_literal.exit
  %15 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %15, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %17 = add i64 %rc.i3.i, 1
  store i64 %17, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %18 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %19 = icmp eq ptr %18, null
  br i1 %19, label %do_free.i, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %18, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %20 = add i64 %rc.i7.i, 1
  store i64 %20, ptr %hdr.i6.i, align 4
  br label %do_free.i

do_free.i:                                        ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  store i64 0, ptr %hdr.i.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %21 = icmp eq ptr %dtor.i, null
  br i1 %21, label %bucle_arc_release.exit, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %payload.i.i), !inline_history !13
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_free.i, %call_dtor.i
  tail call void @free(ptr nonnull %hdr.i.i)
  %22 = load ptr, ptr @n, align 16
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %24) #21
  %putchar.i = tail call i32 @putchar(i32 10)
  %26 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %28 = load ptr, ptr %27, align 8
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %28) #21
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %30 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %32) #21
  %putchar.i3 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, i8 0, i64 16, i1 false)
  %34 = alloca [2 x ptr], align 8
  call void @sizes(ptr nonnull %34)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, ptr noundef nonnull align 8 dereferenceable(16) %34, i64 16, i1 false)
  %35 = load ptr, ptr @m, align 8
  %36 = tail call ptr @buchar_list_clone(ptr %35)
  store ptr %36, ptr @m, align 8
  %37 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %38 = tail call ptr @buchar_list_clone(ptr %37)
  store ptr %38, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %39 = load ptr, ptr @m, align 8
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %41) #21
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %43 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %45 = load i64, ptr %44, align 8
  %46 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %45) #21
  %putchar.i5 = tail call i32 @putchar(i32 10)
  %47 = load ptr, ptr @m, align 8
  store i64 99, ptr %0, align 8
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %49 = load i64, ptr %48, align 8
  %50 = add i64 %49, 1
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %52 = load i64, ptr %51, align 8
  %53 = icmp slt i64 %52, %50
  br i1 %53, label %56, label %54

54:                                               ; preds = %bucle_arc_release.exit
  %55 = load ptr, ptr %47, align 8
  br label %68

56:                                               ; preds = %bucle_arc_release.exit
  %57 = tail call i64 @llvm.smax.i64(i64 %52, i64 4)
  br label %58

58:                                               ; preds = %58, %56
  %59 = phi i64 [ %57, %56 ], [ %61, %58 ]
  %60 = icmp slt i64 %59, %50
  %61 = shl i64 %59, 1
  br i1 %60, label %58, label %62, !llvm.loop !14

62:                                               ; preds = %58
  %63 = getelementptr inbounds nuw i8, ptr %47, i64 24
  %64 = load i64, ptr %63, align 8
  %65 = mul i64 %64, %59
  %66 = load ptr, ptr %47, align 8
  %67 = tail call ptr @realloc(ptr noundef %66, i64 noundef %65) #22
  store ptr %67, ptr %47, align 8
  store i64 %59, ptr %51, align 8
  br label %68

68:                                               ; preds = %62, %54
  %69 = phi ptr [ %55, %54 ], [ %67, %62 ]
  %70 = getelementptr inbounds nuw i8, ptr %47, i64 24
  %71 = load i64, ptr %70, align 8
  %72 = mul i64 %71, %49
  %73 = getelementptr inbounds i8, ptr %69, i64 %72
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 8 %0, i64 %71, i1 false)
  %74 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %75 = load ptr, ptr %74, align 8
  %.not.i.i = icmp eq ptr %75, null
  br i1 %.not.i.i, label %buchar_list_append.exit, label %do.i.i

do.i.i:                                           ; preds = %68
  tail call void %75(i64 0, ptr %73) #21, !inline_history !16
  br label %buchar_list_append.exit

buchar_list_append.exit:                          ; preds = %68, %do.i.i
  store i64 %50, ptr %48, align 8
  %76 = load ptr, ptr @m, align 8
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 8
  %78 = load i64, ptr %77, align 8
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %78) #21
  %putchar.i6 = tail call i32 @putchar(i32 10)
  %80 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %82 = load i64, ptr %81, align 8
  %83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %82) #21
  %putchar.i7 = tail call i32 @putchar(i32 10)
  tail call void @__arc_elem_witness_array_string__3_(i64 2, ptr nonnull @n)
  %84 = load ptr, ptr @m, align 8
  %85 = icmp eq ptr %84, null
  br i1 %85, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %buchar_list_append.exit
  %hdr.i5.i = getelementptr i8, ptr %84, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i.i, ptr %hdr.i5.i, align 4
  %86 = icmp eq i64 %rc1.i.i, 0
  br i1 %86, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %84, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %idx.i.i8 = sext i32 %tid.i.i to i64
  %slot.i.i9 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i8
  %desc.i.i10 = load ptr, ptr %slot.i.i9, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i10, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %87 = icmp eq ptr %dtor.i.i, null
  br i1 %87, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %84), !inline_history !17
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %buchar_list_append.exit
  %88 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %__arc_elem_witness_array_list_int___2_.exit, label %do_release.i7.i

do_release.i7.i:                                  ; preds = %bucle_arc_release.exit.i
  %hdr.i8.i = getelementptr i8, ptr %88, i64 -16
  %rc.i9.i = load i64, ptr %hdr.i8.i, align 4
  %rc1.i10.i = add i64 %rc.i9.i, -1
  store i64 %rc1.i10.i, ptr %hdr.i8.i, align 4
  %90 = icmp eq i64 %rc1.i10.i, 0
  br i1 %90, label %do_free.i11.i, label %__arc_elem_witness_array_list_int___2_.exit

do_free.i11.i:                                    ; preds = %do_release.i7.i
  %tidp.i12.i = getelementptr i8, ptr %88, i64 -8
  %tid.i13.i = load i32, ptr %tidp.i12.i, align 4
  %idx.i14.i = sext i32 %tid.i13.i to i64
  %slot.i15.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14.i
  %desc.i16.i = load ptr, ptr %slot.i15.i, align 8
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i16.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %91 = icmp eq ptr %dtor.i18.i, null
  br i1 %91, label %skip_dtor.i20.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %do_free.i11.i
  tail call void %dtor.i18.i(ptr nonnull %88), !inline_history !17
  br label %skip_dtor.i20.i

skip_dtor.i20.i:                                  ; preds = %call_dtor.i19.i, %do_free.i11.i
  tail call void @free(ptr %hdr.i8.i)
  br label %__arc_elem_witness_array_list_int___2_.exit

__arc_elem_witness_array_list_int___2_.exit:      ; preds = %bucle_arc_release.exit.i, %do_release.i7.i, %skip_dtor.i20.i
  ret i64 0
}

define void @names(ptr captures(none) initializes((0, 24)) %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = alloca [3 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  %3 = load i32, ptr @kBucharStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %3 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %buchar_string_from_literal.exit

5:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %6 = add i32 %count.i.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit

buchar_string_from_literal.exit:                  ; preds = %._crit_edge.i, %5
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kBucharStringDesc, %5 ]
  %7 = phi i32 [ %3, %._crit_edge.i ], [ %count.i.i, %5 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %8 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %7, ptr %8, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %9, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %10 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 6, ptr %10, align 8
  %11 = tail call dereferenceable_or_null(7) ptr @malloc(i64 noundef 7) #20
  %12 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %11, ptr %12, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %11, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.53, i64 6, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 6
  store i8 0, ptr %13, align 1
  store i64 6, ptr %payload.i.i, align 8
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %15 = load ptr, ptr %14, align 8
  %16 = load i64, ptr %1, align 8
  %17 = tail call ptr @bucle_string_view_concat(ptr %15, i64 %16, ptr nonnull %11, i64 6)
  %18 = icmp eq ptr %17, null
  br i1 %18, label %bucle_arc_release.exit.thread, label %do_release.i5

bucle_arc_release.exit.thread:                    ; preds = %buchar_string_from_literal.exit
  store ptr %17, ptr %2, align 8
  br label %do_release.i20

do_release.i5:                                    ; preds = %buchar_string_from_literal.exit
  %hdr.i = getelementptr i8, ptr %17, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %19 = add i64 %rc.i, 1
  store i64 %19, ptr %hdr.i, align 4
  store ptr %17, ptr %2, align 8
  %hdr.i6 = getelementptr i8, ptr %17, i64 -16
  store i64 %rc.i, ptr %hdr.i6, align 4
  %20 = icmp eq i64 %rc.i, 0
  br i1 %20, label %do_free.i9, label %do_release.i20

do_free.i9:                                       ; preds = %do_release.i5
  %tidp.i10 = getelementptr i8, ptr %17, i64 -8
  %tid.i11 = load i32, ptr %tidp.i10, align 4
  %idx.i12 = sext i32 %tid.i11 to i64
  %slot.i13 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %dtorp.i15 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i16 = load ptr, ptr %dtorp.i15, align 8
  %21 = icmp eq ptr %dtor.i16, null
  br i1 %21, label %skip_dtor.i18, label %call_dtor.i17

call_dtor.i17:                                    ; preds = %do_free.i9
  tail call void %dtor.i16(ptr nonnull %17), !inline_history !13
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i17, %do_free.i9
  tail call void @free(ptr %hdr.i6)
  br label %do_release.i20

do_release.i20:                                   ; preds = %bucle_arc_release.exit.thread, %skip_dtor.i18, %do_release.i5
  %rc.i22 = load i64, ptr %hdr.i.i, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i.i, align 4
  %22 = icmp eq i64 %rc1.i23, 0
  br i1 %22, label %do_free.i24, label %bucle_arc_release.exit34

do_free.i24:                                      ; preds = %do_release.i20
  %tid.i26 = load i32, ptr %8, align 4
  %idx.i27 = sext i32 %tid.i26 to i64
  %slot.i28 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i27
  %desc.i29 = load ptr, ptr %slot.i28, align 8
  %dtorp.i30 = getelementptr inbounds nuw i8, ptr %desc.i29, i64 16
  %dtor.i31 = load ptr, ptr %dtorp.i30, align 8
  %23 = icmp eq ptr %dtor.i31, null
  br i1 %23, label %skip_dtor.i33, label %call_dtor.i32

call_dtor.i32:                                    ; preds = %do_free.i24
  tail call void %dtor.i31(ptr nonnull %payload.i.i), !inline_history !13
  br label %skip_dtor.i33

skip_dtor.i33:                                    ; preds = %call_dtor.i32, %do_free.i24
  tail call void @free(ptr nonnull %hdr.i.i)
  br label %bucle_arc_release.exit34

bucle_arc_release.exit34:                         ; preds = %do_release.i20, %skip_dtor.i33
  %24 = load i32, ptr @kBucharStringTypeId, align 4
  %25 = icmp eq i32 %24, 0
  br i1 %25, label %26, label %._crit_edge.i35

._crit_edge.i35:                                  ; preds = %bucle_arc_release.exit34
  %idx.i1.phi.trans.insert.i36 = sext i32 %24 to i64
  %slot.i2.phi.trans.insert.i37 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i36
  %desc.i.pre.i38 = load ptr, ptr %slot.i2.phi.trans.insert.i37, align 8
  br label %buchar_string_from_literal.exit48

26:                                               ; preds = %bucle_arc_release.exit34
  %count.i.i45 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i46 = sext i32 %count.i.i45 to i64
  %slot.i.i47 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i46
  store ptr @kBucharStringDesc, ptr %slot.i.i47, align 8
  %27 = add i32 %count.i.i45, 1
  store i32 %27, ptr @bucle_arc_count, align 4
  store i32 %count.i.i45, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit48

buchar_string_from_literal.exit48:                ; preds = %._crit_edge.i35, %26
  %desc.i.i39 = phi ptr [ %desc.i.pre.i38, %._crit_edge.i35 ], [ @kBucharStringDesc, %26 ]
  %tid.i89 = phi i32 [ %24, %._crit_edge.i35 ], [ %count.i.i45, %26 ]
  %szp.i.i40 = getelementptr inbounds nuw i8, ptr %desc.i.i39, i64 8
  %psize.i.i41 = load i64, ptr %szp.i.i40, align 4
  %total.i.i42 = add i64 %psize.i.i41, 16
  %hdr.i.i43 = tail call ptr @malloc(i64 %total.i.i42)
  store i64 1, ptr %hdr.i.i43, align 4
  %28 = getelementptr i8, ptr %hdr.i.i43, i64 8
  store i32 %tid.i89, ptr %28, align 4
  %29 = getelementptr inbounds nuw i8, ptr %hdr.i.i43, i64 12
  store i32 0, ptr %29, align 4
  %payload.i.i44 = getelementptr i8, ptr %hdr.i.i43, i64 16
  %30 = getelementptr i8, ptr %hdr.i.i43, i64 24
  store i64 5, ptr %30, align 8
  %31 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #20
  %32 = getelementptr i8, ptr %hdr.i.i43, i64 32
  store ptr %31, ptr %32, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %31, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.67, i64 5, i1 false)
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 5
  store i8 0, ptr %33, align 1
  store i64 5, ptr %payload.i.i44, align 8
  %34 = load ptr, ptr %14, align 8
  %35 = load i64, ptr %1, align 8
  %36 = tail call ptr @bucle_string_view_concat(ptr %34, i64 %35, ptr nonnull %31, i64 5)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %38 = icmp eq ptr %36, null
  br i1 %38, label %bucle_arc_release.exit67.thread, label %do_release.i68

bucle_arc_release.exit67.thread:                  ; preds = %buchar_string_from_literal.exit48
  store ptr %36, ptr %37, align 8
  br label %do_free.i87

do_release.i68:                                   ; preds = %buchar_string_from_literal.exit48
  %hdr.i50 = getelementptr i8, ptr %36, i64 -16
  %rc.i51 = load i64, ptr %hdr.i50, align 4
  %39 = add i64 %rc.i51, 1
  store i64 %39, ptr %hdr.i50, align 4
  store ptr %36, ptr %37, align 8
  %hdr.i69 = getelementptr i8, ptr %36, i64 -16
  store i64 %rc.i51, ptr %hdr.i69, align 4
  %40 = icmp eq i64 %rc.i51, 0
  br i1 %40, label %do_free.i72, label %do_free.i87

do_free.i72:                                      ; preds = %do_release.i68
  %tidp.i73 = getelementptr i8, ptr %36, i64 -8
  %tid.i74 = load i32, ptr %tidp.i73, align 4
  %idx.i75 = sext i32 %tid.i74 to i64
  %slot.i76 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i75
  %desc.i77 = load ptr, ptr %slot.i76, align 8
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i77, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %41 = icmp eq ptr %dtor.i79, null
  br i1 %41, label %skip_dtor.i81, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %do_free.i72
  tail call void %dtor.i79(ptr nonnull %36), !inline_history !13
  br label %skip_dtor.i81

skip_dtor.i81:                                    ; preds = %call_dtor.i80, %do_free.i72
  tail call void @free(ptr %hdr.i69)
  br label %do_free.i87

do_free.i87:                                      ; preds = %do_release.i68, %skip_dtor.i81, %bucle_arc_release.exit67.thread
  store i64 0, ptr %hdr.i.i43, align 4
  %idx.i90 = sext i32 %tid.i89 to i64
  %slot.i91 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i90
  %desc.i92 = load ptr, ptr %slot.i91, align 8
  %dtorp.i93 = getelementptr inbounds nuw i8, ptr %desc.i92, i64 16
  %dtor.i94 = load ptr, ptr %dtorp.i93, align 8
  %42 = icmp eq ptr %dtor.i94, null
  br i1 %42, label %bucle_arc_release.exit97, label %call_dtor.i95

call_dtor.i95:                                    ; preds = %do_free.i87
  tail call void %dtor.i94(ptr nonnull %payload.i.i44), !inline_history !13
  br label %bucle_arc_release.exit97

bucle_arc_release.exit97:                         ; preds = %do_free.i87, %call_dtor.i95
  tail call void @free(ptr nonnull %hdr.i.i43)
  %43 = load i32, ptr @kBucharStringTypeId, align 4
  %44 = icmp eq i32 %43, 0
  br i1 %44, label %45, label %._crit_edge.i98

._crit_edge.i98:                                  ; preds = %bucle_arc_release.exit97
  %idx.i1.phi.trans.insert.i99 = sext i32 %43 to i64
  %slot.i2.phi.trans.insert.i100 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i99
  %desc.i.pre.i101 = load ptr, ptr %slot.i2.phi.trans.insert.i100, align 8
  br label %buchar_string_from_literal.exit111

45:                                               ; preds = %bucle_arc_release.exit97
  %count.i.i108 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i109 = sext i32 %count.i.i108 to i64
  %slot.i.i110 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i109
  store ptr @kBucharStringDesc, ptr %slot.i.i110, align 8
  %46 = add i32 %count.i.i108, 1
  store i32 %46, ptr @bucle_arc_count, align 4
  store i32 %count.i.i108, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit111

buchar_string_from_literal.exit111:               ; preds = %._crit_edge.i98, %45
  %desc.i.i102 = phi ptr [ %desc.i.pre.i101, %._crit_edge.i98 ], [ @kBucharStringDesc, %45 ]
  %tid.i152 = phi i32 [ %43, %._crit_edge.i98 ], [ %count.i.i108, %45 ]
  %szp.i.i103 = getelementptr inbounds nuw i8, ptr %desc.i.i102, i64 8
  %psize.i.i104 = load i64, ptr %szp.i.i103, align 4
  %total.i.i105 = add i64 %psize.i.i104, 16
  %hdr.i.i106 = tail call ptr @malloc(i64 %total.i.i105)
  store i64 1, ptr %hdr.i.i106, align 4
  %47 = getelementptr i8, ptr %hdr.i.i106, i64 8
  store i32 %tid.i152, ptr %47, align 4
  %48 = getelementptr inbounds nuw i8, ptr %hdr.i.i106, i64 12
  store i32 0, ptr %48, align 4
  %payload.i.i107 = getelementptr i8, ptr %hdr.i.i106, i64 16
  %49 = getelementptr i8, ptr %hdr.i.i106, i64 24
  store i64 6, ptr %49, align 8
  %50 = tail call dereferenceable_or_null(7) ptr @malloc(i64 noundef 7) #20
  %51 = getelementptr i8, ptr %hdr.i.i106, i64 32
  store ptr %50, ptr %51, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %50, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.81, i64 6, i1 false)
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 6
  store i8 0, ptr %52, align 1
  store i64 6, ptr %payload.i.i107, align 8
  %53 = load ptr, ptr %14, align 8
  %54 = load i64, ptr %1, align 8
  %55 = tail call ptr @bucle_string_view_concat(ptr %53, i64 %54, ptr nonnull %50, i64 6)
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %57 = icmp eq ptr %55, null
  br i1 %57, label %bucle_arc_release.exit130.thread, label %do_release.i131

bucle_arc_release.exit130.thread:                 ; preds = %buchar_string_from_literal.exit111
  store ptr %55, ptr %56, align 8
  br label %do_free.i150

do_release.i131:                                  ; preds = %buchar_string_from_literal.exit111
  %hdr.i113 = getelementptr i8, ptr %55, i64 -16
  %rc.i114 = load i64, ptr %hdr.i113, align 4
  %58 = add i64 %rc.i114, 1
  store i64 %58, ptr %hdr.i113, align 4
  store ptr %55, ptr %56, align 8
  %hdr.i132 = getelementptr i8, ptr %55, i64 -16
  store i64 %rc.i114, ptr %hdr.i132, align 4
  %59 = icmp eq i64 %rc.i114, 0
  br i1 %59, label %do_free.i135, label %do_free.i150

do_free.i135:                                     ; preds = %do_release.i131
  %tidp.i136 = getelementptr i8, ptr %55, i64 -8
  %tid.i137 = load i32, ptr %tidp.i136, align 4
  %idx.i138 = sext i32 %tid.i137 to i64
  %slot.i139 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %dtorp.i141 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i142 = load ptr, ptr %dtorp.i141, align 8
  %60 = icmp eq ptr %dtor.i142, null
  br i1 %60, label %skip_dtor.i144, label %call_dtor.i143

call_dtor.i143:                                   ; preds = %do_free.i135
  tail call void %dtor.i142(ptr nonnull %55), !inline_history !13
  br label %skip_dtor.i144

skip_dtor.i144:                                   ; preds = %call_dtor.i143, %do_free.i135
  tail call void @free(ptr %hdr.i132)
  br label %do_free.i150

do_free.i150:                                     ; preds = %do_release.i131, %skip_dtor.i144, %bucle_arc_release.exit130.thread
  store i64 0, ptr %hdr.i.i106, align 4
  %idx.i153 = sext i32 %tid.i152 to i64
  %slot.i154 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i153
  %desc.i155 = load ptr, ptr %slot.i154, align 8
  %dtorp.i156 = getelementptr inbounds nuw i8, ptr %desc.i155, i64 16
  %dtor.i157 = load ptr, ptr %dtorp.i156, align 8
  %61 = icmp eq ptr %dtor.i157, null
  br i1 %61, label %bucle_arc_release.exit160, label %call_dtor.i158

call_dtor.i158:                                   ; preds = %do_free.i150
  tail call void %dtor.i157(ptr nonnull %payload.i.i107), !inline_history !13
  br label %bucle_arc_release.exit160

bucle_arc_release.exit160:                        ; preds = %do_free.i150, %call_dtor.i158
  tail call void @free(ptr nonnull %hdr.i.i106)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false)
  %62 = load ptr, ptr %0, align 8
  %63 = icmp eq ptr %62, null
  br i1 %63, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %bucle_arc_release.exit160
  %hdr.i.i161 = getelementptr i8, ptr %62, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i161, align 4
  %64 = add i64 %rc.i.i, 1
  store i64 %64, ptr %hdr.i.i161, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %bucle_arc_release.exit160
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %66 = load ptr, ptr %65, align 8
  %67 = icmp eq ptr %66, null
  br i1 %67, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %66, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %68 = add i64 %rc.i3.i, 1
  store i64 %68, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %70 = load ptr, ptr %69, align 8
  %71 = icmp eq ptr %70, null
  br i1 %71, label %__arc_elem_witness_array_string__3_.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %70, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %72 = add i64 %rc.i7.i, 1
  store i64 %72, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_array_string__3_.exit

__arc_elem_witness_array_string__3_.exit:         ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  call void @__arc_elem_witness_array_string__3_(i64 2, ptr nonnull %2)
  ret void
}

define void @__arc_elem_witness_array_string__3_(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i51, %do_release.i38, %bucle_arc_release.exit37, %do_retain.i17, %bucle_arc_retain.exit16, %do_retain.i5, %bucle_arc_retain.exit4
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
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %23 = icmp eq ptr %dtor.i, null
  br i1 %23, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %2), !inline_history !13
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %bucle_arc_release.exit37, label %do_release.i23

do_release.i23:                                   ; preds = %bucle_arc_release.exit
  %hdr.i24 = getelementptr i8, ptr %25, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %27 = icmp eq i64 %rc1.i26, 0
  br i1 %27, label %do_free.i27, label %bucle_arc_release.exit37

do_free.i27:                                      ; preds = %do_release.i23
  %tidp.i28 = getelementptr i8, ptr %25, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %idx.i30 = sext i32 %tid.i29 to i64
  %slot.i31 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %28 = icmp eq ptr %dtor.i34, null
  br i1 %28, label %skip_dtor.i36, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %do_free.i27
  tail call void %dtor.i34(ptr nonnull %25), !inline_history !13
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i35, %do_free.i27
  tail call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %bucle_arc_release.exit, %do_release.i23, %skip_dtor.i36
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %common.ret, label %do_release.i38

do_release.i38:                                   ; preds = %bucle_arc_release.exit37
  %hdr.i39 = getelementptr i8, ptr %30, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 4
  %rc1.i41 = add i64 %rc.i40, -1
  store i64 %rc1.i41, ptr %hdr.i39, align 4
  %32 = icmp eq i64 %rc1.i41, 0
  br i1 %32, label %do_free.i42, label %common.ret

do_free.i42:                                      ; preds = %do_release.i38
  %tidp.i43 = getelementptr i8, ptr %30, i64 -8
  %tid.i44 = load i32, ptr %tidp.i43, align 4
  %idx.i45 = sext i32 %tid.i44 to i64
  %slot.i46 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i45
  %desc.i47 = load ptr, ptr %slot.i46, align 8
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i47, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %33 = icmp eq ptr %dtor.i49, null
  br i1 %33, label %skip_dtor.i51, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %do_free.i42
  tail call void %dtor.i49(ptr nonnull %30), !inline_history !13
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i50, %do_free.i42
  tail call void @free(ptr %hdr.i39)
  br label %common.ret
}

define void @sizes(ptr captures(none) initializes((0, 16)) %0) local_unnamed_addr {
entry:
  %1 = alloca i64, align 8
  %2 = load i32, ptr @kBucharListTypeId, align 4
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %2 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %buchar_list_new.exit

4:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharListDesc, ptr %slot.i.i, align 8
  %5 = add i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharListTypeId, align 4
  br label %buchar_list_new.exit

buchar_list_new.exit:                             ; preds = %._crit_edge.i, %4
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kBucharListDesc, %4 ]
  %6 = phi i32 [ %2, %._crit_edge.i ], [ %count.i.i, %4 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %7 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %6, ptr %7, align 4
  %8 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %9 = getelementptr i8, ptr %hdr.i.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %8, i8 0, i64 28, i1 false)
  store i64 8, ptr %9, align 8
  %10 = getelementptr i8, ptr %hdr.i.i, i64 48
  store ptr null, ptr %10, align 8
  %11 = load i32, ptr @kBucharListTypeId, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %._crit_edge.i1

._crit_edge.i1:                                   ; preds = %buchar_list_new.exit
  %idx.i1.phi.trans.insert.i2 = sext i32 %11 to i64
  %slot.i2.phi.trans.insert.i3 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i2
  %desc.i.pre.i4 = load ptr, ptr %slot.i2.phi.trans.insert.i3, align 8
  br label %buchar_list_new.exit14

13:                                               ; preds = %buchar_list_new.exit
  %count.i.i11 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i12 = sext i32 %count.i.i11 to i64
  %slot.i.i13 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i12
  store ptr @kBucharListDesc, ptr %slot.i.i13, align 8
  %14 = add i32 %count.i.i11, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i.i11, ptr @kBucharListTypeId, align 4
  br label %buchar_list_new.exit14

buchar_list_new.exit14:                           ; preds = %._crit_edge.i1, %13
  %desc.i.i5 = phi ptr [ %desc.i.pre.i4, %._crit_edge.i1 ], [ @kBucharListDesc, %13 ]
  %15 = phi i32 [ %11, %._crit_edge.i1 ], [ %count.i.i11, %13 ]
  %szp.i.i6 = getelementptr inbounds nuw i8, ptr %desc.i.i5, i64 8
  %psize.i.i7 = load i64, ptr %szp.i.i6, align 4
  %total.i.i8 = add i64 %psize.i.i7, 16
  %hdr.i.i9 = tail call ptr @malloc(i64 %total.i.i8)
  store i64 1, ptr %hdr.i.i9, align 4
  %16 = getelementptr i8, ptr %hdr.i.i9, i64 8
  store i32 %15, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i9, i64 12
  %payload.i.i10 = getelementptr i8, ptr %hdr.i.i9, i64 16
  %18 = getelementptr i8, ptr %hdr.i.i9, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %17, i8 0, i64 28, i1 false)
  store i64 8, ptr %18, align 8
  %19 = getelementptr i8, ptr %hdr.i.i9, i64 48
  store ptr null, ptr %19, align 8
  %20 = load i32, ptr @kBucharListTypeId, align 4
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %._crit_edge.i15

._crit_edge.i15:                                  ; preds = %buchar_list_new.exit14
  %idx.i1.phi.trans.insert.i16 = sext i32 %20 to i64
  %slot.i2.phi.trans.insert.i17 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i16
  %desc.i.pre.i18 = load ptr, ptr %slot.i2.phi.trans.insert.i17, align 8
  br label %24

22:                                               ; preds = %buchar_list_new.exit14
  %count.i.i25 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i26 = sext i32 %count.i.i25 to i64
  %slot.i.i27 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i26
  store ptr @kBucharListDesc, ptr %slot.i.i27, align 8
  %23 = add i32 %count.i.i25, 1
  store i32 %23, ptr @bucle_arc_count, align 4
  store i32 %count.i.i25, ptr @kBucharListTypeId, align 4
  br label %24

24:                                               ; preds = %22, %._crit_edge.i15
  %desc.i.i19 = phi ptr [ %desc.i.pre.i18, %._crit_edge.i15 ], [ @kBucharListDesc, %22 ]
  %25 = phi i32 [ %20, %._crit_edge.i15 ], [ %count.i.i25, %22 ]
  %szp.i.i20 = getelementptr inbounds nuw i8, ptr %desc.i.i19, i64 8
  %psize.i.i21 = load i64, ptr %szp.i.i20, align 4
  %total.i.i22 = add i64 %psize.i.i21, 16
  %hdr.i.i23 = tail call ptr @malloc(i64 %total.i.i22)
  store i64 1, ptr %hdr.i.i23, align 4
  %26 = getelementptr i8, ptr %hdr.i.i23, i64 8
  store i32 %25, ptr %26, align 4
  %27 = getelementptr inbounds nuw i8, ptr %hdr.i.i23, i64 12
  %payload.i.i24 = getelementptr i8, ptr %hdr.i.i23, i64 16
  %28 = getelementptr i8, ptr %hdr.i.i23, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %27, i8 0, i64 20, i1 false)
  store i64 8, ptr %28, align 8
  %29 = getelementptr i8, ptr %hdr.i.i23, i64 48
  store ptr null, ptr %29, align 8
  %30 = getelementptr i8, ptr %hdr.i.i23, i64 24
  %31 = getelementptr i8, ptr %hdr.i.i23, i64 32
  %malloc = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  store ptr %malloc, ptr %payload.i.i24, align 8
  store i64 4, ptr %31, align 8
  store i64 1, ptr %malloc, align 1
  %32 = getelementptr inbounds nuw i8, ptr %malloc, i64 8
  store i64 2, ptr %32, align 1
  %33 = load ptr, ptr %29, align 8
  %.not.i.i29 = icmp eq ptr %33, null
  br i1 %.not.i.i29, label %buchar_list_append.exit31, label %do.i.i30

do.i.i30:                                         ; preds = %24
  tail call void %33(i64 0, ptr nonnull %32) #21, !inline_history !16
  br label %buchar_list_append.exit31

buchar_list_append.exit31:                        ; preds = %24, %do.i.i30
  store i64 3, ptr %1, align 8
  %34 = load i64, ptr %31, align 8
  %35 = icmp slt i64 %34, 3
  br i1 %35, label %.preheader76.preheader, label %40

.preheader76.preheader:                           ; preds = %buchar_list_append.exit31
  %36 = load i64, ptr %28, align 8
  %37 = shl i64 %36, 2
  %38 = load ptr, ptr %payload.i.i24, align 8
  %39 = tail call ptr @realloc(ptr noundef %38, i64 noundef %37) #22
  store ptr %39, ptr %payload.i.i24, align 8
  store i64 4, ptr %31, align 8
  br label %42

40:                                               ; preds = %buchar_list_append.exit31
  %41 = load ptr, ptr %payload.i.i24, align 8
  %.pre = load i64, ptr %28, align 8
  br label %42

42:                                               ; preds = %.preheader76.preheader, %40
  %43 = phi i64 [ %.pre, %40 ], [ %36, %.preheader76.preheader ]
  %44 = phi ptr [ %41, %40 ], [ %39, %.preheader76.preheader ]
  %45 = shl i64 %43, 1
  %46 = getelementptr inbounds i8, ptr %44, i64 %45
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %46, ptr nonnull readonly align 8 %1, i64 %43, i1 false)
  %47 = load ptr, ptr %29, align 8
  %.not.i.i32 = icmp eq ptr %47, null
  br i1 %.not.i.i32, label %buchar_list_append.exit34, label %do.i.i33

do.i.i33:                                         ; preds = %42
  tail call void %47(i64 0, ptr %46) #21, !inline_history !16
  br label %buchar_list_append.exit34

buchar_list_append.exit34:                        ; preds = %42, %do.i.i33
  store i64 3, ptr %30, align 8
  %48 = icmp eq ptr %payload.i.i, null
  br i1 %48, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_list_append.exit34
  %rc.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i.i, align 4
  %49 = icmp eq i64 %rc1.i, 0
  br i1 %49, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tid.i = load i32, ptr %7, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %50 = icmp eq ptr %dtor.i, null
  br i1 %50, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %payload.i.i), !inline_history !13
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr nonnull %hdr.i.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_list_append.exit34, %do_release.i, %skip_dtor.i
  %51 = load i32, ptr @kBucharListTypeId, align 4
  %52 = icmp eq i32 %51, 0
  br i1 %52, label %53, label %._crit_edge.i35

._crit_edge.i35:                                  ; preds = %bucle_arc_release.exit
  %idx.i1.phi.trans.insert.i36 = sext i32 %51 to i64
  %slot.i2.phi.trans.insert.i37 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i36
  %desc.i.pre.i38 = load ptr, ptr %slot.i2.phi.trans.insert.i37, align 8
  br label %55

53:                                               ; preds = %bucle_arc_release.exit
  %count.i.i45 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i46 = sext i32 %count.i.i45 to i64
  %slot.i.i47 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i46
  store ptr @kBucharListDesc, ptr %slot.i.i47, align 8
  %54 = add i32 %count.i.i45, 1
  store i32 %54, ptr @bucle_arc_count, align 4
  store i32 %count.i.i45, ptr @kBucharListTypeId, align 4
  br label %55

55:                                               ; preds = %53, %._crit_edge.i35
  %desc.i.i39 = phi ptr [ %desc.i.pre.i38, %._crit_edge.i35 ], [ @kBucharListDesc, %53 ]
  %56 = phi i32 [ %51, %._crit_edge.i35 ], [ %count.i.i45, %53 ]
  %szp.i.i40 = getelementptr inbounds nuw i8, ptr %desc.i.i39, i64 8
  %psize.i.i41 = load i64, ptr %szp.i.i40, align 4
  %total.i.i42 = add i64 %psize.i.i41, 16
  %hdr.i.i43 = tail call ptr @malloc(i64 %total.i.i42)
  store i64 1, ptr %hdr.i.i43, align 4
  %57 = getelementptr i8, ptr %hdr.i.i43, i64 8
  store i32 %56, ptr %57, align 4
  %58 = getelementptr inbounds nuw i8, ptr %hdr.i.i43, i64 12
  %payload.i.i44 = getelementptr i8, ptr %hdr.i.i43, i64 16
  %59 = getelementptr i8, ptr %hdr.i.i43, i64 40
  store i32 0, ptr %58, align 4
  store i64 8, ptr %59, align 8
  %60 = getelementptr i8, ptr %hdr.i.i43, i64 48
  store ptr null, ptr %60, align 8
  %61 = getelementptr i8, ptr %hdr.i.i43, i64 24
  %62 = getelementptr i8, ptr %hdr.i.i43, i64 32
  %malloc93 = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  store ptr %malloc93, ptr %payload.i.i44, align 8
  store i64 4, ptr %62, align 8
  store i64 4, ptr %malloc93, align 1
  %63 = getelementptr inbounds nuw i8, ptr %malloc93, i64 8
  store i64 5, ptr %63, align 1
  %64 = load ptr, ptr %60, align 8
  %.not.i.i52 = icmp eq ptr %64, null
  br i1 %.not.i.i52, label %buchar_list_append.exit54, label %do.i.i53

do.i.i53:                                         ; preds = %55
  tail call void %64(i64 0, ptr nonnull %63) #21, !inline_history !16
  br label %buchar_list_append.exit54

buchar_list_append.exit54:                        ; preds = %55, %do.i.i53
  store i64 2, ptr %61, align 8
  %65 = icmp eq ptr %payload.i.i10, null
  br i1 %65, label %do_release.i.i, label %do_release.i55

do_release.i55:                                   ; preds = %buchar_list_append.exit54
  %rc.i57 = load i64, ptr %hdr.i.i9, align 4
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i.i9, align 4
  %66 = icmp eq i64 %rc1.i58, 0
  br i1 %66, label %do_free.i59, label %do_release.i.i

do_free.i59:                                      ; preds = %do_release.i55
  %tid.i61 = load i32, ptr %16, align 4
  %idx.i62 = sext i32 %tid.i61 to i64
  %slot.i63 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i62
  %desc.i64 = load ptr, ptr %slot.i63, align 8
  %dtorp.i65 = getelementptr inbounds nuw i8, ptr %desc.i64, i64 16
  %dtor.i66 = load ptr, ptr %dtorp.i65, align 8
  %67 = icmp eq ptr %dtor.i66, null
  br i1 %67, label %skip_dtor.i68, label %call_dtor.i67

call_dtor.i67:                                    ; preds = %do_free.i59
  tail call void %dtor.i66(ptr nonnull %payload.i.i10), !inline_history !13
  br label %skip_dtor.i68

skip_dtor.i68:                                    ; preds = %call_dtor.i67, %do_free.i59
  tail call void @free(ptr nonnull %hdr.i.i9)
  br label %do_release.i.i

do_release.i.i:                                   ; preds = %skip_dtor.i68, %do_release.i55, %buchar_list_append.exit54
  store ptr %payload.i.i24, ptr %0, align 1
  %.sroa.6.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %payload.i.i44, ptr %.sroa.6.0..sroa_idx, align 1
  %68 = tail call ptr @buchar_list_clone(ptr nonnull %payload.i.i24)
  store ptr %68, ptr %0, align 8
  %69 = load ptr, ptr %.sroa.6.0..sroa_idx, align 8
  %70 = tail call ptr @buchar_list_clone(ptr %69)
  store ptr %70, ptr %.sroa.6.0..sroa_idx, align 8
  %rc.i6.i = load i64, ptr %hdr.i.i23, align 4
  %rc1.i.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i23, align 4
  %71 = icmp eq i64 %rc1.i.i, 0
  br i1 %71, label %do_free.i.i, label %do_release.i7.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tid.i.i = load i32, ptr %26, align 4
  %idx.i.i70 = sext i32 %tid.i.i to i64
  %slot.i.i71 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i70
  %desc.i.i72 = load ptr, ptr %slot.i.i71, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i72, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %72 = icmp eq ptr %dtor.i.i, null
  br i1 %72, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %payload.i.i24), !inline_history !17
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr nonnull %hdr.i.i23)
  br label %do_release.i7.i

do_release.i7.i:                                  ; preds = %do_release.i.i, %skip_dtor.i.i
  %rc.i9.i = load i64, ptr %hdr.i.i43, align 4
  %rc1.i10.i = add i64 %rc.i9.i, -1
  store i64 %rc1.i10.i, ptr %hdr.i.i43, align 4
  %73 = icmp eq i64 %rc1.i10.i, 0
  br i1 %73, label %do_free.i11.i, label %__arc_elem_witness_array_list_int___2_.exit

do_free.i11.i:                                    ; preds = %do_release.i7.i
  %tid.i13.i = load i32, ptr %57, align 4
  %idx.i14.i = sext i32 %tid.i13.i to i64
  %slot.i15.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14.i
  %desc.i16.i = load ptr, ptr %slot.i15.i, align 8
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i16.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %74 = icmp eq ptr %dtor.i18.i, null
  br i1 %74, label %skip_dtor.i20.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %do_free.i11.i
  tail call void %dtor.i18.i(ptr nonnull %payload.i.i44), !inline_history !17
  br label %skip_dtor.i20.i

skip_dtor.i20.i:                                  ; preds = %call_dtor.i19.i, %do_free.i11.i
  tail call void @free(ptr nonnull %hdr.i.i43)
  br label %__arc_elem_witness_array_list_int___2_.exit

__arc_elem_witness_array_list_int___2_.exit:      ; preds = %do_release.i7.i, %skip_dtor.i20.i
  ret void
}

define void @__arc_elem_witness_array_list_int___2_(i64 %0, ptr captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i20, %do_release.i7, %bucle_arc_release.exit, %do_retain.i1, %bucle_arc_retain.exit, %copyin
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
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %2), !inline_history !13
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %common.ret, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %17, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %19 = icmp eq i64 %rc1.i10, 0
  br i1 %19, label %do_free.i11, label %common.ret

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %17, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %idx.i14 = sext i32 %tid.i13 to i64
  %slot.i15 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %20 = icmp eq ptr %dtor.i18, null
  br i1 %20, label %skip_dtor.i20, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %do_free.i11
  tail call void %dtor.i18(ptr nonnull %17), !inline_history !13
  br label %skip_dtor.i20

skip_dtor.i20:                                    ; preds = %call_dtor.i19, %do_free.i11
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
  %idx = sext i32 %tid to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %dtorp = getelementptr inbounds nuw i8, ptr %desc, i64 16
  %dtor = load ptr, ptr %dtorp, align 8
  %3 = icmp eq ptr %dtor, null
  br i1 %3, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %do_free
  tail call void %dtor(ptr nonnull %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %do_free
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %0) #21
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #9 {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @malloc(i64 %total)
  store i64 1, ptr %hdr, align 4
  %1 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %2, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %3 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %7

5:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharStringDesc, %5 ]
  %8 = phi i32 [ %3, %._crit_edge ], [ %count.i, %5 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %8, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %1, ptr %11, align 8
  %12 = add i64 %1, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #20
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #12 {
  %3 = load i64, ptr %0, align 8
  %4 = load i64, ptr %1, align 8
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %8 = load ptr, ptr %7, align 8
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load ptr, ptr %9, align 8
  %11 = tail call i32 @memcmp(ptr noundef %10, ptr noundef %8, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #21
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %3 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %7

5:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharStringDesc, %5 ]
  %8 = phi i32 [ %3, %._crit_edge ], [ %count.i, %5 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %8, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %1, ptr %11, align 8
  %12 = add i64 %1, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #20
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr readonly align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load ptr, ptr %7, align 8
  %.not.i = icmp ne ptr %8, null
  %9 = icmp sgt i64 %5, 0
  %or.cond.i = and i1 %9, %.not.i
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %3
  %slot.i = getelementptr i8, ptr %6, i64 %10
  tail call void %8(i64 2, ptr %slot.i) #21, !inline_history !18
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %6, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) uwtable
define dso_local noalias noundef ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #18 {
  %2 = load i32, ptr @kBucharListTypeId, align 4
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %._crit_edge

._crit_edge:                                      ; preds = %1
  %idx.i1.phi.trans.insert = sext i32 %2 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %6

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %5 = add i32 %count.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharListTypeId, align 4
  br label %6

6:                                                ; preds = %._crit_edge, %4
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharListDesc, %4 ]
  %7 = phi i32 [ %2, %._crit_edge ], [ %count.i, %4 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %8 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %7, ptr %8, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %10 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %9, i8 0, i64 28, i1 false)
  store i64 %0, ptr %10, align 8
  %11 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %11, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #17 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8
  br label %23

11:                                               ; preds = %2
  %12 = tail call i64 @llvm.smax.i64(i64 %7, i64 4)
  br label %13

13:                                               ; preds = %13, %11
  %14 = phi i64 [ %12, %11 ], [ %16, %13 ]
  %15 = icmp slt i64 %14, %5
  %16 = shl i64 %14, 1
  br i1 %15, label %13, label %17, !llvm.loop !14

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %19 = load i64, ptr %18, align 8
  %20 = mul i64 %19, %14
  %21 = load ptr, ptr %0, align 8
  %22 = tail call ptr @realloc(ptr noundef %21, i64 noundef %20) #22
  store ptr %22, ptr %0, align 8
  store i64 %14, ptr %6, align 8
  br label %23

23:                                               ; preds = %9, %17
  %24 = phi ptr [ %10, %9 ], [ %22, %17 ]
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %26 = load i64, ptr %25, align 8
  %27 = mul i64 %26, %4
  %28 = getelementptr inbounds i8, ptr %24, i64 %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %1, i64 %26, i1 false)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %30 = load ptr, ptr %29, align 8
  %.not.i = icmp eq ptr %30, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %23
  tail call void %30(i64 0, ptr %28) #21, !inline_history !19
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %23, %do.i
  store i64 %5, ptr %3, align 8
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noalias noundef ptr @buchar_list_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = load i32, ptr @kBucharListTypeId, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %._crit_edge

._crit_edge:                                      ; preds = %1
  %idx.i2.phi.trans.insert = sext i32 %6 to i64
  %slot.i3.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i2.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i3.phi.trans.insert, align 8
  br label %10

8:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %9 = add i32 %count.i, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharListTypeId, align 4
  br label %10

10:                                               ; preds = %._crit_edge, %8
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharListDesc, %8 ]
  %11 = phi i32 [ %6, %._crit_edge ], [ %count.i, %8 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %12 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %12, align 4
  %13 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %14 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %13, i8 0, i64 28, i1 false)
  store i64 %3, ptr %14, align 8
  %15 = getelementptr i8, ptr %hdr.i, i64 48
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8
  store ptr %17, ptr %15, align 8
  %18 = icmp sgt i64 %5, 0
  br i1 %18, label %19, label %buchar_arc_elems_copyin_n.exit

19:                                               ; preds = %10
  %20 = mul i64 %5, %3
  %21 = tail call ptr @malloc(i64 noundef %20) #20
  %22 = load ptr, ptr %0, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %20, i1 false)
  store ptr %21, ptr %payload.i, align 8
  %23 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %5, ptr %23, align 8
  %24 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %5, ptr %24, align 8
  %.not.i.not = icmp eq ptr %17, null
  br i1 %.not.i.not, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %19, %body.i
  %j1.i = phi i64 [ %26, %body.i ], [ 0, %19 ]
  %25 = mul i64 %j1.i, %3
  %slot.i4 = getelementptr i8, ptr %21, i64 %25
  tail call void %17(i64 0, ptr %slot.i4) #21, !inline_history !20
  %26 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %26, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %19, %10
  ret ptr %payload.i
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #19 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = tail call ptr @malloc(i64 noundef %6) #20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr align 1 %0, i64 %1, i1 false)
  %8 = getelementptr inbounds i8, ptr %7, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr align 1 %2, i64 %3, i1 false)
  %9 = getelementptr inbounds i8, ptr %7, i64 %5
  store i8 0, ptr %9, align 1
  %10 = load i32, ptr @kBucharStringTypeId, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %4
  %idx.i1.phi.trans.insert.i = sext i32 %10 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %bucle_string_arc_from_bytes.exit

12:                                               ; preds = %4
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %13 = add i32 %count.i.i, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4
  br label %bucle_string_arc_from_bytes.exit

bucle_string_arc_from_bytes.exit:                 ; preds = %._crit_edge.i, %12
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kBucharStringDesc, %12 ]
  %14 = phi i32 [ %10, %._crit_edge.i ], [ %count.i.i, %12 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %14, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %17 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %5, ptr %17, align 8
  %18 = tail call ptr @malloc(i64 noundef %6) #20
  %19 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %18, ptr %19, align 8
  store i8 0, ptr %18, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %18, ptr nonnull readonly align 1 %7, i64 %5, i1 false)
  %20 = getelementptr inbounds i8, ptr %18, i64 %5
  store i8 0, ptr %20, align 1
  store i64 %5, ptr %payload.i.i, align 8
  tail call void @free(ptr noundef nonnull %7)
  ret ptr %payload.i.i
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { allocsize(0) }
attributes #21 = { nounwind }
attributes #22 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.module.flags = !{!9, !10, !11, !12}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime\\buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/languages/buchar/runtime\\buchar_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/languages/buchar/runtime\\buchar_collections_rt.c", directory: "<build>")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: "<build>")
!8 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 8, !"PIC Level", i32 2}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{i32 1, !"MaxTLSAlign", i32 65536}
!13 = !{ptr @bucle_arc_release}
!14 = distinct !{!14, !15}
!15 = !{!"llvm.loop.mustprogress"}
!16 = distinct !{ptr @buchar_list_append, null}
!17 = !{ptr @__arc_elem_witness_array_list_int___2_, ptr @bucle_arc_release}
!18 = distinct !{null}
!19 = distinct !{null}
!20 = distinct !{null}
