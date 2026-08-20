; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.12 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.15 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.48 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.51 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = internal unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %pascal_strings_init.exit, label %entry.._crit_edge.i_crit_edge

entry.._crit_edge.i_crit_edge:                    ; preds = %entry
  %idx.i1.phi.trans.insert.i.phi.trans.insert = sext i32 %0 to i64
  %slot.i2.phi.trans.insert.i.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i.phi.trans.insert
  %desc.i.pre.i.pre = load ptr, ptr %slot.i2.phi.trans.insert.i.phi.trans.insert, align 8
  br label %bucle_arc_retain.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %count.i.i, 0
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %pascal_strings_init.exit
  %idx.i.i12 = zext nneg i32 %2 to i64
  %slot.i.i13 = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i12
  store ptr @kPascalStringDesc, ptr %slot.i.i13, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %entry.._crit_edge.i_crit_edge, %4
  %desc.i.i = phi ptr [ @kPascalStringDesc, %4 ], [ @kPascalStringDesc, %pascal_strings_init.exit ], [ %desc.i.pre.i.pre, %entry.._crit_edge.i_crit_edge ]
  %5 = phi i32 [ 1, %4 ], [ %count.i.i, %pascal_strings_init.exit ], [ %0, %entry.._crit_edge.i_crit_edge ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %6 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %5, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %7, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %8 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 5, ptr %8, align 8
  %9 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #16
  %10 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %9, ptr %10, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %9, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %11, align 1
  store i64 5, ptr %payload.i.i, align 8
  store i64 2, ptr %hdr.i.i, align 8
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %putchar.i = tail call i32 @putchar(i32 10)
  %13 = load i32, ptr @kPascalStringTypeId, align 4
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %pascal_string_from_literal.exit27

15:                                               ; preds = %bucle_arc_retain.exit
  %count.i.i24 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i25 = sext i32 %count.i.i24 to i64
  %slot.i.i26 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i25
  store ptr @kPascalStringDesc, ptr %slot.i.i26, align 8
  %16 = add i32 %count.i.i24, 1
  store i32 %16, ptr @bucle_arc_count, align 4
  store i32 %count.i.i24, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit27

pascal_string_from_literal.exit27:                ; preds = %bucle_arc_retain.exit, %15
  %17 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %17, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %18 = load i32, ptr @kPascalStringTypeId, align 4
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %20, label %pascal_string_from_literal.exit41

20:                                               ; preds = %pascal_string_from_literal.exit27
  %count.i.i38 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i39 = sext i32 %count.i.i38 to i64
  %slot.i.i40 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i39
  store ptr @kPascalStringDesc, ptr %slot.i.i40, align 8
  %21 = add i32 %count.i.i38, 1
  store i32 %21, ptr @bucle_arc_count, align 4
  store i32 %count.i.i38, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit41

pascal_string_from_literal.exit41:                ; preds = %pascal_string_from_literal.exit27, %20
  %22 = tail call dereferenceable_or_null(8) ptr @malloc(i64 noundef 8) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %22, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.15, i64 7, i1 false)
  %23 = load i32, ptr @kPascalStringTypeId, align 4
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %do_release.i

25:                                               ; preds = %pascal_string_from_literal.exit41
  %count.i.i52 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i53 = sext i32 %count.i.i52 to i64
  %slot.i.i54 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i53
  store ptr @kPascalStringDesc, ptr %slot.i.i54, align 8
  %26 = add i32 %count.i.i52, 1
  store i32 %26, ptr @bucle_arc_count, align 4
  store i32 %count.i.i52, ptr @kPascalStringTypeId, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %pascal_string_from_literal.exit41, %25
  %27 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %27, ptr noundef nonnull align 1 dereferenceable(5) %17, i64 5, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 5
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %28, ptr noundef nonnull align 1 dereferenceable(7) %22, i64 7, i1 false)
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 12
  store i8 0, ptr %29, align 1
  %rc.i60 = load i64, ptr %hdr.i.i, align 4
  %rc1.i = add i64 %rc.i60, -1
  store i64 %rc1.i, ptr %hdr.i.i, align 4
  %30 = icmp eq i64 %rc1.i, 0
  br i1 %30, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tid.i = load i32, ptr %6, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %31 = icmp eq ptr %dtor.i, null
  br i1 %31, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %payload.i.i), !inline_history !7
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr nonnull %hdr.i.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %27) #17
  %putchar.i61 = tail call i32 @putchar(i32 10)
  %33 = load i32, ptr @kPascalStringTypeId, align 4
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %35, label %pascal_string_from_literal.exit75

35:                                               ; preds = %bucle_arc_release.exit
  %count.i.i72 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i73 = sext i32 %count.i.i72 to i64
  %slot.i.i74 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i73
  store ptr @kPascalStringDesc, ptr %slot.i.i74, align 8
  %36 = add i32 %count.i.i72, 1
  store i32 %36, ptr @bucle_arc_count, align 4
  store i32 %count.i.i72, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit75

pascal_string_from_literal.exit75:                ; preds = %bucle_arc_release.exit, %35
  %37 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %37, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %38 = load i32, ptr @kPascalStringTypeId, align 4
  %39 = icmp eq i32 %38, 0
  br i1 %39, label %40, label %bucle_arc_release.exit107

40:                                               ; preds = %pascal_string_from_literal.exit75
  %count.i.i86 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i87 = sext i32 %count.i.i86 to i64
  %slot.i.i88 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i87
  store ptr @kPascalStringDesc, ptr %slot.i.i88, align 8
  %41 = add i32 %count.i.i86, 1
  store i32 %41, ptr @bucle_arc_count, align 4
  store i32 %count.i.i86, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit107

bucle_arc_release.exit107:                        ; preds = %40, %pascal_string_from_literal.exit75
  %42 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %42, ptr noundef nonnull align 1 dereferenceable(5) %37, i64 5, i1 false)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 5
  store i8 0, ptr %43, align 1
  %44 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %42) #17
  %putchar.i108 = tail call i32 @putchar(i32 10)
  %45 = load i32, ptr @kPascalStringTypeId, align 4
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %pascal_string_from_literal.exit122

47:                                               ; preds = %bucle_arc_release.exit107
  %count.i.i119 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i120 = sext i32 %count.i.i119 to i64
  %slot.i.i121 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i120
  store ptr @kPascalStringDesc, ptr %slot.i.i121, align 8
  %48 = add i32 %count.i.i119, 1
  store i32 %48, ptr @bucle_arc_count, align 4
  store i32 %count.i.i119, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit122

pascal_string_from_literal.exit122:               ; preds = %bucle_arc_release.exit107, %47
  %49 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %49, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %50 = load i32, ptr @kPascalStringTypeId, align 4
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %bucle_arc_release.exit155

52:                                               ; preds = %pascal_string_from_literal.exit122
  %count.i.i133 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i134 = sext i32 %count.i.i133 to i64
  %slot.i.i135 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i134
  store ptr @kPascalStringDesc, ptr %slot.i.i135, align 8
  %53 = add i32 %count.i.i133, 1
  store i32 %53, ptr @bucle_arc_count, align 4
  store i32 %count.i.i133, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit155

bucle_arc_release.exit155:                        ; preds = %52, %pascal_string_from_literal.exit122
  %54 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #16
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %54, ptr noundef nonnull align 1 dereferenceable(5) %55, i64 5, i1 false)
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 5
  store i8 0, ptr %56, align 1
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %54) #17
  %putchar.i156 = tail call i32 @putchar(i32 10)
  %58 = load i32, ptr @kPascalStringTypeId, align 4
  %59 = icmp eq i32 %58, 0
  br i1 %59, label %60, label %pascal_string_from_literal.exit170

60:                                               ; preds = %bucle_arc_release.exit155
  %count.i.i167 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i168 = sext i32 %count.i.i167 to i64
  %slot.i.i169 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i168
  store ptr @kPascalStringDesc, ptr %slot.i.i169, align 8
  %61 = add i32 %count.i.i167, 1
  store i32 %61, ptr @bucle_arc_count, align 4
  store i32 %count.i.i167, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit170

pascal_string_from_literal.exit170:               ; preds = %bucle_arc_release.exit155, %60
  %62 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %62, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.40, i64 5, i1 false)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 5
  store i8 0, ptr %63, align 1
  %64 = load i32, ptr @kPascalStringTypeId, align 4
  %65 = icmp eq i32 %64, 0
  br i1 %65, label %66, label %pascal_string_from_literal.exit184

66:                                               ; preds = %pascal_string_from_literal.exit170
  %count.i.i181 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i182 = sext i32 %count.i.i181 to i64
  %slot.i.i183 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i182
  store ptr @kPascalStringDesc, ptr %slot.i.i183, align 8
  %67 = add i32 %count.i.i181, 1
  store i32 %67, ptr @bucle_arc_count, align 4
  store i32 %count.i.i181, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit184

pascal_string_from_literal.exit184:               ; preds = %pascal_string_from_literal.exit170, %66
  %68 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %68, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 12
  store i8 0, ptr %69, align 1
  %70 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %68, ptr noundef nonnull dereferenceable(1) %62) #17
  %71 = icmp eq ptr %70, null
  %72 = ptrtoint ptr %70 to i64
  %73 = ptrtoint ptr %68 to i64
  %reass.sub = sub i64 %72, %73
  %74 = add i64 %reass.sub, 1
  %75 = select i1 %71, i64 0, i64 %74
  %76 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %75)
  %putchar.i185 = tail call i32 @putchar(i32 10)
  %77 = load i32, ptr @kPascalStringTypeId, align 4
  %78 = icmp eq i32 %77, 0
  br i1 %78, label %79, label %pascal_string_from_literal.exit199

79:                                               ; preds = %pascal_string_from_literal.exit184
  %count.i.i196 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i197 = sext i32 %count.i.i196 to i64
  %slot.i.i198 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i197
  store ptr @kPascalStringDesc, ptr %slot.i.i198, align 8
  %80 = add i32 %count.i.i196, 1
  store i32 %80, ptr @bucle_arc_count, align 4
  store i32 %count.i.i196, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit199

pascal_string_from_literal.exit199:               ; preds = %pascal_string_from_literal.exit184, %79
  %81 = tail call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %81, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.48, i64 3, i1 false)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 3
  store i8 0, ptr %82, align 1
  %83 = load i32, ptr @kPascalStringTypeId, align 4
  %84 = icmp eq i32 %83, 0
  br i1 %84, label %85, label %bucle_arc_release.exit230

85:                                               ; preds = %pascal_string_from_literal.exit199
  %count.i.i210 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i211 = sext i32 %count.i.i210 to i64
  %slot.i.i212 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i211
  store ptr @kPascalStringDesc, ptr %slot.i.i212, align 8
  %86 = add i32 %count.i.i210, 1
  store i32 %86, ptr @bucle_arc_count, align 4
  store i32 %count.i.i210, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit230

bucle_arc_release.exit230:                        ; preds = %85, %pascal_string_from_literal.exit199
  %87 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %87, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 12
  store i8 0, ptr %88, align 1
  %89 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %87, ptr noundef nonnull dereferenceable(1) %81) #17
  %90 = icmp eq ptr %89, null
  %91 = ptrtoint ptr %89 to i64
  %92 = ptrtoint ptr %87 to i64
  %reass.sub232 = sub i64 %91, %92
  %93 = add i64 %reass.sub232, 1
  %94 = select i1 %90, i64 0, i64 %93
  %95 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %94)
  %putchar.i215 = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %4 = add i32 %count.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %5

5:                                                ; preds = %0, %3
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4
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
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %5 ]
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
  %13 = tail call ptr @malloc(i64 noundef %12) #16
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable
define dso_local range(i64 -9223372036854775807, -9223372036854775808) i64 @pascal_string_pos(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #11 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load ptr, ptr %5, align 8
  %7 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %6, ptr noundef nonnull dereferenceable(1) %4) #17
  %8 = icmp eq ptr %7, null
  %9 = ptrtoint ptr %7 to i64
  %10 = ptrtoint ptr %6 to i64
  %reass.sub = sub i64 %9, %10
  %11 = add i64 %reass.sub, 1
  %12 = select i1 %8, i64 0, i64 %11
  ret i64 %12
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_concat(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #8 {
  %3 = load i64, ptr %0, align 8
  %4 = load i64, ptr %1, align 8
  %5 = load i32, ptr @kPascalStringTypeId, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %5 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %9

7:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %8 = add i32 %count.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %9

9:                                                ; preds = %._crit_edge, %7
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %7 ]
  %10 = phi i32 [ %5, %._crit_edge ], [ %count.i, %7 ]
  %11 = add nsw i64 %4, %3
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %12 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %10, ptr %12, align 4
  %13 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %13, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %14 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %11, ptr %14, align 8
  %15 = add i64 %11, 1
  %16 = tail call ptr @malloc(i64 noundef %15) #16
  %17 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %16, ptr %17, align 8
  store i8 0, ptr %16, align 1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %16, ptr align 1 %19, i64 %3, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8
  %22 = getelementptr inbounds i8, ptr %16, i64 %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %21, i64 %4, i1 false)
  %23 = getelementptr inbounds i8, ptr %16, i64 %11
  store i8 0, ptr %23, align 1
  store i64 %11, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #8 {
  %4 = load i64, ptr %0, align 8
  %5 = load i32, ptr @kPascalStringTypeId, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %._crit_edge

._crit_edge:                                      ; preds = %3
  %idx.i1.phi.trans.insert = sext i32 %5 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %9

7:                                                ; preds = %3
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %8 = add i32 %count.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %9

9:                                                ; preds = %._crit_edge, %7
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %7 ]
  %10 = phi i32 [ %5, %._crit_edge ], [ %count.i, %7 ]
  %11 = add nsw i64 %1, -1
  %12 = sub nsw i64 %4, %11
  %13 = tail call i64 @llvm.smin.i64(i64 %2, i64 %12)
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %10, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %14, ptr %17, align 8
  %18 = add nuw i64 %14, 1
  %19 = tail call ptr @malloc(i64 noundef %18) #16
  %20 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %19, ptr %20, align 8
  store i8 0, ptr %19, align 1
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %22 = load ptr, ptr %21, align 8
  %23 = getelementptr inbounds i8, ptr %22, i64 %11
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr align 1 %23, i64 %14, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 %14
  store i8 0, ptr %24, align 1
  store i64 %14, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #13

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #13

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #14 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #17
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { allocsize(0) }
attributes #17 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/pascalli/runtime\\pascalli_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{ptr @bucle_arc_release}
