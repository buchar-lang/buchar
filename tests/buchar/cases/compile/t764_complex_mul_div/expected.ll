; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$kBucharStringTypeId = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@z = local_unnamed_addr global { double, double } zeroinitializer
@w = local_unnamed_addr global { double, double } zeroinitializer
@.fmt.buchar.complex.noeol = private unnamed_addr constant [7 x i8] c"%g%+gi\00", align 1
@kBucharStringTypeId = linkonce_odr local_unnamed_addr global i32 0, comdat
@.str.buchar_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_typename, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 1.000000e+00, ptr @z, align 8
  store double 2.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  store double 3.000000e+00, ptr @w, align 8
  store double -4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double 1.100000e+01, double 2.000000e+00)
  %putchar.i = tail call i32 @putchar(i32 10)
  %.unpack = load double, ptr @w, align 8
  %.unpack138 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %.unpack139 = load double, ptr @z, align 8
  %.unpack140 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %1 = fmul double %.unpack138, %.unpack139
  %2 = fmul double %.unpack, %.unpack140
  %3 = fadd double %1, %2
  %4 = fmul double %.unpack138, %.unpack140
  %5 = fmul double %.unpack, %.unpack139
  %6 = fsub double %5, %4
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %6, double %3)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.unpack141 = load double, ptr @z, align 8
  %.unpack142 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %.unpack143 = load double, ptr @w, align 8
  %.unpack144 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %absbr.i = tail call double @llvm.fabs.f64(double %.unpack143)
  %absbi.i = tail call double @llvm.fabs.f64(double %.unpack144)
  %8 = fcmp ult double %absbr.i, %absbi.i
  br i1 %8, label %im.bigger.i, label %re.bigger.i

re.bigger.i:                                      ; preds = %entry
  %r.i = fdiv double %.unpack144, %.unpack143
  %9 = fmul double %.unpack144, %r.i
  %d.i = fadd double %.unpack143, %9
  %10 = fmul double %.unpack142, %r.i
  %11 = fadd double %.unpack141, %10
  %re.i = fdiv double %11, %d.i
  %12 = fmul double %.unpack141, %r.i
  %13 = fsub double %.unpack142, %12
  %im.i = fdiv double %13, %d.i
  br label %buchar_complex_div.exit

im.bigger.i:                                      ; preds = %entry
  %r1.i = fdiv double %.unpack143, %.unpack144
  %14 = fmul double %.unpack143, %r1.i
  %d2.i = fadd double %.unpack144, %14
  %15 = fmul double %.unpack141, %r1.i
  %16 = fadd double %.unpack142, %15
  %re3.i = fdiv double %16, %d2.i
  %17 = fmul double %.unpack142, %r1.i
  %18 = fsub double %17, %.unpack141
  %im4.i = fdiv double %18, %d2.i
  br label %buchar_complex_div.exit

buchar_complex_div.exit:                          ; preds = %re.bigger.i, %im.bigger.i
  %re5.i = phi double [ %re.i, %re.bigger.i ], [ %re3.i, %im.bigger.i ]
  %im6.i = phi double [ %im.i, %re.bigger.i ], [ %im4.i, %im.bigger.i ]
  %19 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %re5.i, double %im6.i)
  %putchar.i150 = tail call i32 @putchar(i32 10)
  %.unpack145 = load double, ptr @w, align 8
  %.unpack146 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %absbr.i151 = tail call double @llvm.fabs.f64(double %.unpack145)
  %absbi.i152 = tail call double @llvm.fabs.f64(double %.unpack146)
  %20 = fcmp ult double %absbr.i151, %absbi.i152
  br i1 %20, label %im.bigger.i160, label %re.bigger.i153

re.bigger.i153:                                   ; preds = %buchar_complex_div.exit
  %r.i154 = fdiv double %.unpack146, %.unpack145
  %21 = fmul double %.unpack146, %r.i154
  %d.i155 = fadd double %.unpack145, %21
  %re.i156 = fdiv double %d.i155, %d.i155
  %22 = fmul double %.unpack145, %r.i154
  %23 = fsub double %.unpack146, %22
  %im.i157 = fdiv double %23, %d.i155
  br label %buchar_complex_div.exit165

im.bigger.i160:                                   ; preds = %buchar_complex_div.exit
  %r1.i161 = fdiv double %.unpack145, %.unpack146
  %24 = fmul double %.unpack145, %r1.i161
  %d2.i162 = fadd double %.unpack146, %24
  %re3.i163 = fdiv double %d2.i162, %d2.i162
  %25 = fmul double %.unpack146, %r1.i161
  %26 = fsub double %25, %.unpack145
  %im4.i164 = fdiv double %26, %d2.i162
  br label %buchar_complex_div.exit165

buchar_complex_div.exit165:                       ; preds = %re.bigger.i153, %im.bigger.i160
  %re5.i158 = phi double [ %re.i156, %re.bigger.i153 ], [ %re3.i163, %im.bigger.i160 ]
  %im6.i159 = phi double [ %im.i157, %re.bigger.i153 ], [ %im4.i164, %im.bigger.i160 ]
  %27 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %re5.i158, double %im6.i159)
  %putchar.i166 = tail call i32 @putchar(i32 10)
  %.unpack147 = load double, ptr @z, align 8
  %.unpack148 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %28 = fmul double %.unpack148, 0.000000e+00
  %29 = fadd double %.unpack147, %28
  %re.i168 = fmul double %29, 5.000000e-01
  %30 = fmul double %.unpack147, 0.000000e+00
  %31 = fsub double %.unpack148, %30
  %im.i169 = fmul double %31, 5.000000e-01
  %32 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %re.i168, double %im.i169)
  %putchar.i172 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind
define void @buchar_print_complex_noeol(double %0, double %1) local_unnamed_addr #0 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %0, double %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define void @buchar_complex_div(double %0, double %1, double %2, double %3, ptr writeonly captures(none) initializes((0, 16)) %4) local_unnamed_addr #1 {
entry:
  %absbr = tail call double @llvm.fabs.f64(double %2)
  %absbi = tail call double @llvm.fabs.f64(double %3)
  %5 = fcmp ult double %absbr, %absbi
  br i1 %5, label %im.bigger, label %re.bigger

re.bigger:                                        ; preds = %entry
  %r = fdiv double %3, %2
  %6 = fmul double %3, %r
  %d = fadd double %2, %6
  %7 = fmul double %1, %r
  %8 = fadd double %0, %7
  %re = fdiv double %8, %d
  %9 = fmul double %0, %r
  %10 = fsub double %1, %9
  %im = fdiv double %10, %d
  br label %done

im.bigger:                                        ; preds = %entry
  %r1 = fdiv double %2, %3
  %11 = fmul double %2, %r1
  %d2 = fadd double %3, %11
  %12 = fmul double %0, %r1
  %13 = fadd double %1, %12
  %re3 = fdiv double %13, %d2
  %14 = fmul double %1, %r1
  %15 = fsub double %14, %0
  %im4 = fdiv double %15, %d2
  br label %done

done:                                             ; preds = %im.bigger, %re.bigger
  %re5 = phi double [ %re, %re.bigger ], [ %re3, %im.bigger ]
  %im6 = phi double [ %im, %re.bigger ], [ %im4, %im.bigger ]
  store double %re5, ptr %4, align 8
  %16 = getelementptr i8, ptr %4, i64 8
  store double %im6, ptr %16, align 8
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @buchar_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #2 {
entry:
  %tid.i.i = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.buchar_strings_init.exit_crit_edge.i

entry.buchar_strings_init.exit_crit_edge.i:       ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %buchar_string_alloc.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_alloc.exit

buchar_string_alloc.exit:                         ; preds = %entry.buchar_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ @kBucharStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %3 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %4, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %5 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %5, align 4
  %dsz.i = add i64 %1, 1
  %data.i = tail call ptr @malloc(i64 %dsz.i)
  store i8 0, ptr %data.i, align 1
  %6 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %data.i, ptr %6, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i, ptr align 1 %0, i64 %1, i1 false)
  %term = getelementptr i8, ptr %data.i, i64 %1
  store i8 0, ptr %term, align 1
  store i64 %1, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @buchar_strings_init() local_unnamed_addr #5 {
entry:
  %tid = load i32, ptr @kBucharStringTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #5 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define void @buchar_string_arc_destructor(ptr readonly captures(none) %0) #6 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #8

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
