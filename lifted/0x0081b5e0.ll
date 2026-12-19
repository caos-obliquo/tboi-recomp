; ModuleID = 'lifted_code'
source_filename = "lifted_code"
target datalayout = "e-m:x-p:32:32-i64:64-f80:32-n8:16:32-a:0:32-S32"
target triple = "i386-unknown-windows-msvc-coff"

%struct.State = type { %struct.X86State }
%struct.X86State = type { %struct.ArchState, [32 x %union.VectorReg], %struct.ArithFlags, %union.anon, %struct.Segments, %struct.AddressSpace, %struct.GPR, %struct.X87Stack, %struct.MMX, %struct.FPUStatusFlags, [8 x i8], %union.FPU, %struct.SegmentCaches, %struct.K_REG }
%struct.ArchState = type { i32, i32, %union.anon }
%union.VectorReg = type { %union.vec512_t }
%union.vec512_t = type { %struct.uint128v4_t }
%struct.uint128v4_t = type { [4 x i128] }
%struct.ArithFlags = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8 }
%union.anon = type { i64 }
%struct.Segments = type { i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector }
%union.SegmentSelector = type { i16 }
%struct.AddressSpace = type { i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg }
%struct.Reg = type { %union.anon.1, i32 }
%union.anon.1 = type { i32 }
%struct.GPR = type { i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg }
%struct.X87Stack = type { [8 x %struct.anon.3] }
%struct.anon.3 = type { [6 x i8], %struct.float80_t }
%struct.float80_t = type { [10 x i8] }
%struct.MMX = type { [8 x %struct.anon.4] }
%struct.anon.4 = type { i64, %union.vec64_t }
%union.vec64_t = type { %struct.uint64v1_t }
%struct.uint64v1_t = type { [1 x i64] }
%struct.FPUStatusFlags = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, [2 x i8] }
%union.FPU = type { %struct.anon.11 }
%struct.anon.11 = type { %struct.FpuFXSAVE, [96 x i8] }
%struct.FpuFXSAVE = type { %union.SegmentSelector, %union.SegmentSelector, %union.FPUAbridgedTagWord, i8, i16, i32, %union.SegmentSelector, i16, i32, %union.SegmentSelector, i16, %union.anon.1, %union.anon.1, [8 x %struct.FPUStackElem], [16 x %union.vec128_t] }
%union.FPUAbridgedTagWord = type { i8 }
%struct.FPUStackElem = type { %union.anon.9, [6 x i8] }
%union.anon.9 = type { %struct.float80_t }
%union.vec128_t = type { %struct.uint128v1_t }
%struct.uint128v1_t = type { [1 x i128] }
%struct.SegmentCaches = type { %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow }
%struct.SegmentShadow = type { %union.anon, i32, i32 }
%struct.K_REG = type { [8 x %struct.anon.16] }
%struct.anon.16 = type { i64, i64 }

define ptr @sub_81b5e0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %XMM6 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 6, i32 0, i32 0, i32 0, i32 0
  %XMM4 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 4, i32 0, i32 0, i32 0, i32 0
  %XMM7 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 7, i32 0, i32 0, i32 0, i32 0
  %XMM2 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 2, i32 0, i32 0, i32 0, i32 0
  %XMM5 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 5, i32 0, i32 0, i32 0, i32 0
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %XMM3 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 3, i32 0, i32 0, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %ESP = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 13, i32 0, i32 0
  %EBP = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 15, i32 0, i32 0
  %BRANCH_TAKEN = alloca i8, align 1
  %RETURN_PC = alloca i32, align 4
  %MONITOR = alloca i32, align 4
  store i32 0, ptr %MONITOR, align 4
  %STATE = alloca ptr, align 4
  store ptr %state, ptr %STATE, align 4
  %MEMORY = alloca ptr, align 4
  store ptr %memory, ptr %MEMORY, align 4
  %NEXT_PC = alloca i32, align 4
  store i32 %program_counter, ptr %NEXT_PC, align 4
  %PC = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 33, i32 0, i32 0
  store i32 %program_counter, ptr %NEXT_PC, align 4
  br label %1

1:                                                ; preds = %0
  %2 = load i32, ptr %NEXT_PC, align 4
  store i32 %2, ptr %PC, align 4
  %3 = add i32 %2, 1
  store i32 %3, ptr %NEXT_PC, align 4
  %4 = load i32, ptr %EBP, align 4
  %5 = load ptr, ptr %MEMORY, align 4
  %6 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %7 = load i32, ptr %6, align 8
  %8 = add i32 %7, -4
  %9 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %10 = load i32, ptr %9, align 8
  %11 = add i32 %8, %10
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #3
  store i32 %8, ptr %6, align 8
  store ptr %12, ptr %MEMORY, align 4
  br label %13

13:                                               ; preds = %1
  %14 = load i32, ptr %NEXT_PC, align 4
  store i32 %14, ptr %PC, align 4
  %15 = add i32 %14, 2
  store i32 %15, ptr %NEXT_PC, align 4
  %16 = load i32, ptr %ESP, align 4
  %17 = load ptr, ptr %MEMORY, align 4
  store i32 %16, ptr %EBP, align 4
  store ptr %17, ptr %MEMORY, align 4
  br label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %NEXT_PC, align 4
  store i32 %19, ptr %PC, align 4
  %20 = add i32 %19, 3
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ESP, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = and i32 -8, %21
  store i32 %23, ptr %ESP, align 4
  %24 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %24, align 1
  %25 = trunc i32 %23 to i8
  %26 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %25)
  %27 = and i8 %26, 1
  %28 = xor i8 %27, 1
  %29 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %28, ptr %29, align 1
  %30 = icmp eq i32 %23, 0
  %31 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %30, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %32 = zext i1 %31 to i8
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %32, ptr %33, align 1
  %34 = icmp slt i32 %23, 0
  %35 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %34, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %36 = zext i1 %35 to i8
  %37 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %36, ptr %37, align 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %38, align 1
  %39 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %39, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %40

40:                                               ; preds = %18
  %41 = load i32, ptr %NEXT_PC, align 4
  store i32 %41, ptr %PC, align 4
  %42 = add i32 %41, 3
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %ESP, align 4
  %44 = load ptr, ptr %MEMORY, align 4
  %45 = sub i32 %43, 52
  store i32 %45, ptr %ESP, align 4
  %46 = icmp ult i32 %43, 52
  %47 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %46, i32 noundef %43, i32 noundef 52, i32 noundef %45) #3
  %48 = zext i1 %47 to i8
  %49 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %48, ptr %49, align 1
  %50 = trunc i32 %45 to i8
  %51 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %50)
  %52 = and i8 %51, 1
  %53 = xor i8 %52, 1
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %53, ptr %54, align 1
  %55 = xor i32 %45, %43
  %56 = xor i32 %55, 52
  %57 = trunc i32 %56 to i8
  %58 = lshr i8 %57, 4
  %59 = and i8 %58, 1
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %59, ptr %60, align 1
  %61 = icmp eq i32 %43, 52
  %62 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %61, i32 noundef %43, i32 noundef 52, i32 noundef %45) #3
  %63 = zext i1 %62 to i8
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %63, ptr %64, align 1
  %65 = icmp slt i32 %45, 0
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %65, i32 noundef %43, i32 noundef 52, i32 noundef %45) #3
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %67, ptr %68, align 1
  %69 = xor i32 52, %43
  %70 = lshr i32 %69, 31
  %71 = lshr i32 %55, 31
  %72 = add nuw nsw i32 %71, %70
  %73 = icmp eq i32 %72, 2
  %74 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %73, i32 noundef %43, i32 noundef 52, i32 noundef %45) #3
  %75 = zext i1 %74 to i8
  %76 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %75, ptr %76, align 1
  store ptr %44, ptr %MEMORY, align 4
  br label %77

77:                                               ; preds = %40
  %78 = load i32, ptr %NEXT_PC, align 4
  store i32 %78, ptr %PC, align 4
  %79 = add i32 %78, 1
  store i32 %79, ptr %NEXT_PC, align 4
  %80 = load i32, ptr %ESI, align 4
  %81 = load ptr, ptr %MEMORY, align 4
  %82 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %83 = load i32, ptr %82, align 8
  %84 = add i32 %83, -4
  %85 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %86 = load i32, ptr %85, align 8
  %87 = add i32 %84, %86
  %88 = call noundef ptr @__remill_write_memory_32(ptr noundef %81, i32 noundef %87, i32 noundef %80) #3
  store i32 %84, ptr %82, align 8
  store ptr %88, ptr %MEMORY, align 4
  br label %89

89:                                               ; preds = %77
  %90 = load i32, ptr %NEXT_PC, align 4
  store i32 %90, ptr %PC, align 4
  %91 = add i32 %90, 2
  store i32 %91, ptr %NEXT_PC, align 4
  %92 = load i32, ptr %ECX, align 4
  %93 = load ptr, ptr %MEMORY, align 4
  store i32 %92, ptr %ESI, align 4
  store ptr %93, ptr %MEMORY, align 4
  br label %94

94:                                               ; preds = %89
  %95 = load i32, ptr %NEXT_PC, align 4
  store i32 %95, ptr %PC, align 4
  %96 = add i32 %95, 3
  store i32 %96, ptr %NEXT_PC, align 4
  %97 = load ptr, ptr %MEMORY, align 4
  %98 = load float, ptr %XMM3, align 1
  %99 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %100 = load float, ptr %99, align 1
  %101 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %102 = load float, ptr %101, align 1
  %103 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %104 = load float, ptr %103, align 1
  store float %98, ptr %XMM0, align 1
  %105 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %100, ptr %105, align 1
  %106 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %102, ptr %106, align 1
  %107 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %104, ptr %107, align 1
  store ptr %97, ptr %MEMORY, align 4
  br label %108

108:                                              ; preds = %94
  %109 = load i32, ptr %NEXT_PC, align 4
  store i32 %109, ptr %PC, align 4
  %110 = add i32 %109, 6
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %ESP, align 4
  %112 = load i32, ptr %SSBASE, align 4
  %113 = add i32 %111, 8
  %114 = add i32 %113, %112
  %115 = load ptr, ptr %MEMORY, align 4
  %116 = load float, ptr %XMM0, align 1
  %117 = call noundef ptr @__remill_write_memory_f32(ptr noundef %115, i32 noundef %114, float noundef %116) #3
  store ptr %117, ptr %MEMORY, align 4
  br label %118

118:                                              ; preds = %108
  %119 = load i32, ptr %NEXT_PC, align 4
  store i32 %119, ptr %PC, align 4
  %120 = add i32 %119, 3
  store i32 %120, ptr %NEXT_PC, align 4
  %121 = load i32, ptr %ESI, align 4
  %122 = load i32, ptr %DSBASE, align 4
  %123 = add i32 %121, 4
  %124 = add i32 %123, %122
  %125 = load ptr, ptr %MEMORY, align 4
  %126 = call noundef i32 @__remill_read_memory_32(ptr noundef %125, i32 noundef %124) #3
  store i32 %126, ptr %EAX, align 4
  store ptr %125, ptr %MEMORY, align 4
  br label %127

127:                                              ; preds = %118
  %128 = load i32, ptr %NEXT_PC, align 4
  store i32 %128, ptr %PC, align 4
  %129 = add i32 %128, 2
  store i32 %129, ptr %NEXT_PC, align 4
  %130 = load i32, ptr %EAX, align 4
  %131 = load i32, ptr %EAX, align 4
  %132 = load ptr, ptr %MEMORY, align 4
  %133 = and i32 %131, %130
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %134, align 1
  %135 = trunc i32 %133 to i8
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %135)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = icmp eq i32 %133, 0
  %141 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %140, i32 noundef %130, i32 noundef %131, i32 noundef %133) #3
  %142 = zext i1 %141 to i8
  %143 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %142, ptr %143, align 1
  %144 = icmp slt i32 %133, 0
  %145 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %144, i32 noundef %130, i32 noundef %131, i32 noundef %133) #3
  %146 = zext i1 %145 to i8
  %147 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %146, ptr %147, align 1
  %148 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %148, align 1
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %149, align 1
  %150 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %150, ptr %149, align 1
  store ptr %132, ptr %MEMORY, align 4
  br label %151

151:                                              ; preds = %127
  %152 = load i32, ptr %NEXT_PC, align 4
  store i32 %152, ptr %PC, align 4
  %153 = add i32 %152, 6
  store i32 %153, ptr %NEXT_PC, align 4
  %154 = load i32, ptr %NEXT_PC, align 4
  %155 = add i32 %154, 586
  %156 = load i32, ptr %NEXT_PC, align 4
  %157 = load ptr, ptr %MEMORY, align 4
  %158 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %159 = load i8, ptr %158, align 1
  %160 = icmp ne i8 %159, 0
  %161 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %160) #4
  %162 = zext i1 %161 to i8
  store i8 %162, ptr %BRANCH_TAKEN, align 1
  %163 = select i1 %161, i32 %155, i32 %156
  store i32 %163, ptr %NEXT_PC, align 4
  store ptr %157, ptr %MEMORY, align 4
  %164 = load i8, ptr %BRANCH_TAKEN, align 1
  %165 = icmp eq i8 %164, 1
  br i1 %165, label %166, label %175

166:                                              ; preds = %208, %151
  %167 = load i32, ptr %NEXT_PC, align 4
  store i32 %167, ptr %PC, align 4
  %168 = add i32 %167, 3
  store i32 %168, ptr %NEXT_PC, align 4
  %169 = load i32, ptr %EBP, align 4
  %170 = load i32, ptr %SSBASE, align 4
  %171 = add i32 %169, 12
  %172 = add i32 %171, %170
  %173 = load ptr, ptr %MEMORY, align 4
  %174 = call noundef i32 @__remill_read_memory_32(ptr noundef %173, i32 noundef %172) #3
  store i32 %174, ptr %EAX, align 4
  store ptr %173, ptr %MEMORY, align 4
  br label %2855

175:                                              ; preds = %151
  %176 = load i32, ptr %NEXT_PC, align 4
  store i32 %176, ptr %PC, align 4
  %177 = add i32 %176, 3
  store i32 %177, ptr %NEXT_PC, align 4
  %178 = load i32, ptr %EAX, align 4
  %179 = load i32, ptr %DSBASE, align 4
  %180 = add i32 %178, 16
  %181 = add i32 %180, %179
  %182 = load ptr, ptr %MEMORY, align 4
  %183 = call noundef i32 @__remill_read_memory_32(ptr noundef %182, i32 noundef %181) #3
  store i32 %183, ptr %EAX, align 4
  store ptr %182, ptr %MEMORY, align 4
  br label %184

184:                                              ; preds = %175
  %185 = load i32, ptr %NEXT_PC, align 4
  store i32 %185, ptr %PC, align 4
  %186 = add i32 %185, 2
  store i32 %186, ptr %NEXT_PC, align 4
  %187 = load i32, ptr %EAX, align 4
  %188 = load i32, ptr %EAX, align 4
  %189 = load ptr, ptr %MEMORY, align 4
  %190 = and i32 %188, %187
  %191 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %191, align 1
  %192 = trunc i32 %190 to i8
  %193 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %192)
  %194 = and i8 %193, 1
  %195 = xor i8 %194, 1
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %195, ptr %196, align 1
  %197 = icmp eq i32 %190, 0
  %198 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %197, i32 noundef %187, i32 noundef %188, i32 noundef %190) #3
  %199 = zext i1 %198 to i8
  %200 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %199, ptr %200, align 1
  %201 = icmp slt i32 %190, 0
  %202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %201, i32 noundef %187, i32 noundef %188, i32 noundef %190) #3
  %203 = zext i1 %202 to i8
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %203, ptr %204, align 1
  %205 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %205, align 1
  %206 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %206, align 1
  %207 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %207, ptr %206, align 1
  store ptr %189, ptr %MEMORY, align 4
  br label %208

208:                                              ; preds = %184
  %209 = load i32, ptr %NEXT_PC, align 4
  store i32 %209, ptr %PC, align 4
  %210 = add i32 %209, 6
  store i32 %210, ptr %NEXT_PC, align 4
  %211 = load i32, ptr %NEXT_PC, align 4
  %212 = add i32 %211, 575
  %213 = load i32, ptr %NEXT_PC, align 4
  %214 = load ptr, ptr %MEMORY, align 4
  %215 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %216 = load i8, ptr %215, align 1
  %217 = icmp ne i8 %216, 0
  %218 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %217) #4
  %219 = zext i1 %218 to i8
  store i8 %219, ptr %BRANCH_TAKEN, align 1
  %220 = select i1 %218, i32 %212, i32 %213
  store i32 %220, ptr %NEXT_PC, align 4
  store ptr %214, ptr %MEMORY, align 4
  %221 = load i8, ptr %BRANCH_TAKEN, align 1
  %222 = icmp eq i8 %221, 1
  br i1 %222, label %166, label %223

223:                                              ; preds = %208
  %224 = load i32, ptr %NEXT_PC, align 4
  store i32 %224, ptr %PC, align 4
  %225 = add i32 %224, 3
  store i32 %225, ptr %NEXT_PC, align 4
  %226 = load i32, ptr %EAX, align 4
  %227 = load i32, ptr %DSBASE, align 4
  %228 = add i32 %226, 72
  %229 = add i32 %228, %227
  %230 = load ptr, ptr %MEMORY, align 4
  %231 = call noundef i32 @__remill_read_memory_32(ptr noundef %230, i32 noundef %229) #3
  store i32 %231, ptr %EAX, align 4
  store ptr %230, ptr %MEMORY, align 4
  br label %232

232:                                              ; preds = %223
  %233 = load i32, ptr %NEXT_PC, align 4
  store i32 %233, ptr %PC, align 4
  %234 = add i32 %233, 3
  store i32 %234, ptr %NEXT_PC, align 4
  %235 = load i32, ptr %EAX, align 4
  %236 = load ptr, ptr %MEMORY, align 4
  %237 = add i32 -9, %235
  store i32 %237, ptr %EAX, align 4
  %238 = icmp ult i32 %237, %235
  %239 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %238, i32 noundef %235, i32 noundef -9, i32 noundef %237) #3
  %240 = zext i1 %239 to i8
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %240, ptr %241, align 1
  %242 = trunc i32 %237 to i8
  %243 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %242)
  %244 = and i8 %243, 1
  %245 = xor i8 %244, 1
  %246 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %245, ptr %246, align 1
  %247 = xor i32 %237, %235
  %248 = xor i32 %247, -9
  %249 = trunc i32 %248 to i8
  %250 = lshr i8 %249, 4
  %251 = and i8 %250, 1
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %251, ptr %252, align 1
  %253 = icmp eq i32 %237, 0
  %254 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %253, i32 noundef %235, i32 noundef -9, i32 noundef %237) #3
  %255 = zext i1 %254 to i8
  %256 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %255, ptr %256, align 1
  %257 = icmp slt i32 %237, 0
  %258 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %257, i32 noundef %235, i32 noundef -9, i32 noundef %237) #3
  %259 = zext i1 %258 to i8
  %260 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %259, ptr %260, align 1
  %261 = lshr i32 %247, 31
  %262 = xor i32 %237, -9
  %263 = lshr i32 %262, 31
  %264 = add nuw nsw i32 %261, %263
  %265 = icmp eq i32 %264, 2
  %266 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %265, i32 noundef %235, i32 noundef -9, i32 noundef %237) #3
  %267 = zext i1 %266 to i8
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %267, ptr %268, align 1
  store ptr %236, ptr %MEMORY, align 4
  br label %269

269:                                              ; preds = %232
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 3
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %EAX, align 4
  %273 = load ptr, ptr %MEMORY, align 4
  %274 = sub i32 %272, 3
  %275 = icmp ult i32 %272, 3
  %276 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %275, i32 noundef %272, i32 noundef 3, i32 noundef %274) #3
  %277 = zext i1 %276 to i8
  %278 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %277, ptr %278, align 1
  %279 = trunc i32 %274 to i8
  %280 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %279)
  %281 = and i8 %280, 1
  %282 = xor i8 %281, 1
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %282, ptr %283, align 1
  %284 = xor i32 %274, %272
  %285 = xor i32 %284, 3
  %286 = trunc i32 %285 to i8
  %287 = lshr i8 %286, 4
  %288 = and i8 %287, 1
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %288, ptr %289, align 1
  %290 = icmp eq i32 %272, 3
  %291 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %290, i32 noundef %272, i32 noundef 3, i32 noundef %274) #3
  %292 = zext i1 %291 to i8
  %293 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %292, ptr %293, align 1
  %294 = icmp slt i32 %274, 0
  %295 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %294, i32 noundef %272, i32 noundef 3, i32 noundef %274) #3
  %296 = zext i1 %295 to i8
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %296, ptr %297, align 1
  %298 = xor i32 3, %272
  %299 = lshr i32 %298, 31
  %300 = lshr i32 %284, 31
  %301 = add nuw nsw i32 %300, %299
  %302 = icmp eq i32 %301, 2
  %303 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %302, i32 noundef %272, i32 noundef 3, i32 noundef %274) #3
  %304 = zext i1 %303 to i8
  %305 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %304, ptr %305, align 1
  store ptr %273, ptr %MEMORY, align 4
  br label %306

306:                                              ; preds = %269
  %307 = load i32, ptr %NEXT_PC, align 4
  store i32 %307, ptr %PC, align 4
  %308 = add i32 %307, 6
  store i32 %308, ptr %NEXT_PC, align 4
  %309 = load i32, ptr %NEXT_PC, align 4
  %310 = add i32 %309, 478
  %311 = load i32, ptr %NEXT_PC, align 4
  %312 = load ptr, ptr %MEMORY, align 4
  %313 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %314 = load i8, ptr %313, align 1
  %315 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %316 = load i8, ptr %315, align 1
  %317 = or i8 %316, %314
  %318 = icmp eq i8 %317, 0
  %319 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %318) #4
  %320 = zext i1 %319 to i8
  store i8 %320, ptr %BRANCH_TAKEN, align 1
  %321 = select i1 %319, i32 %310, i32 %311
  store i32 %321, ptr %NEXT_PC, align 4
  store ptr %312, ptr %MEMORY, align 4
  %322 = load i8, ptr %BRANCH_TAKEN, align 1
  %323 = icmp eq i8 %322, 1
  br i1 %323, label %324, label %344

324:                                              ; preds = %306
  %325 = load i32, ptr %NEXT_PC, align 4
  store i32 %325, ptr %PC, align 4
  %326 = add i32 %325, 5
  store i32 %326, ptr %NEXT_PC, align 4
  %327 = load i32, ptr %ESI, align 4
  %328 = load i32, ptr %DSBASE, align 4
  %329 = add i32 %327, 20
  %330 = add i32 %329, %328
  %331 = load ptr, ptr %MEMORY, align 4
  %332 = load float, ptr %XMM0, align 1
  %333 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %334 = load float, ptr %333, align 1
  %335 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %336 = load float, ptr %335, align 1
  %337 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %338 = load float, ptr %337, align 1
  %339 = call float @__remill_read_memory_f32(ptr noundef %331, i32 noundef %330) #3
  %340 = fadd float %332, %339
  store float %340, ptr %XMM0, align 1
  %341 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %334, ptr %341, align 1
  %342 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %336, ptr %342, align 1
  %343 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %338, ptr %343, align 1
  store ptr %331, ptr %MEMORY, align 4
  br label %2559

344:                                              ; preds = %306
  %345 = load i32, ptr %NEXT_PC, align 4
  store i32 %345, ptr %PC, align 4
  %346 = add i32 %345, 3
  store i32 %346, ptr %NEXT_PC, align 4
  %347 = load i32, ptr %EBP, align 4
  %348 = load i32, ptr %SSBASE, align 4
  %349 = add i32 %347, 12
  %350 = add i32 %349, %348
  %351 = load ptr, ptr %MEMORY, align 4
  %352 = call noundef i32 @__remill_read_memory_32(ptr noundef %351, i32 noundef %350) #3
  store i32 %352, ptr %EAX, align 4
  store ptr %351, ptr %MEMORY, align 4
  br label %353

353:                                              ; preds = %344
  %354 = load i32, ptr %NEXT_PC, align 4
  store i32 %354, ptr %PC, align 4
  %355 = add i32 %354, 4
  store i32 %355, ptr %NEXT_PC, align 4
  %356 = load i32, ptr %EAX, align 4
  %357 = load i32, ptr %DSBASE, align 4
  %358 = add i32 %356, %357
  %359 = load ptr, ptr %MEMORY, align 4
  %360 = call float @__remill_read_memory_f32(ptr noundef %359, i32 noundef %358) #3
  store float %360, ptr %XMM0, align 1
  %361 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %361, align 1
  %362 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %362, align 1
  %363 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %363, align 1
  store ptr %359, ptr %MEMORY, align 4
  br label %364

364:                                              ; preds = %353
  %365 = load i32, ptr %NEXT_PC, align 4
  store i32 %365, ptr %PC, align 4
  %366 = add i32 %365, 6
  store i32 %366, ptr %NEXT_PC, align 4
  %367 = load i32, ptr %ESP, align 4
  %368 = load i32, ptr %SSBASE, align 4
  %369 = add i32 %367, 12
  %370 = add i32 %369, %368
  %371 = load ptr, ptr %MEMORY, align 4
  %372 = load float, ptr %XMM0, align 1
  %373 = call noundef ptr @__remill_write_memory_f32(ptr noundef %371, i32 noundef %370, float noundef %372) #3
  store ptr %373, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %364
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 5
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load i32, ptr %EAX, align 4
  %378 = load i32, ptr %DSBASE, align 4
  %379 = add i32 %377, 4
  %380 = add i32 %379, %378
  %381 = load ptr, ptr %MEMORY, align 4
  %382 = call float @__remill_read_memory_f32(ptr noundef %381, i32 noundef %380) #3
  store float %382, ptr %XMM0, align 1
  %383 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %383, align 1
  %384 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %384, align 1
  %385 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %385, align 1
  store ptr %381, ptr %MEMORY, align 4
  br label %386

386:                                              ; preds = %374
  %387 = load i32, ptr %NEXT_PC, align 4
  store i32 %387, ptr %PC, align 4
  %388 = add i32 %387, 4
  store i32 %388, ptr %NEXT_PC, align 4
  %389 = load i32, ptr %ESP, align 4
  %390 = add i32 %389, 24
  %391 = load ptr, ptr %MEMORY, align 4
  store i32 %390, ptr %EAX, align 4
  store ptr %391, ptr %MEMORY, align 4
  br label %392

392:                                              ; preds = %386
  %393 = load i32, ptr %NEXT_PC, align 4
  store i32 %393, ptr %PC, align 4
  %394 = add i32 %393, 1
  store i32 %394, ptr %NEXT_PC, align 4
  %395 = load i32, ptr %EAX, align 4
  %396 = load ptr, ptr %MEMORY, align 4
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %398 = load i32, ptr %397, align 8
  %399 = add i32 %398, -4
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %401 = load i32, ptr %400, align 8
  %402 = add i32 %399, %401
  %403 = call noundef ptr @__remill_write_memory_32(ptr noundef %396, i32 noundef %402, i32 noundef %395) #3
  store i32 %399, ptr %397, align 8
  store ptr %403, ptr %MEMORY, align 4
  br label %404

404:                                              ; preds = %392
  %405 = load i32, ptr %NEXT_PC, align 4
  store i32 %405, ptr %PC, align 4
  %406 = add i32 %405, 6
  store i32 %406, ptr %NEXT_PC, align 4
  %407 = load i32, ptr %ESP, align 4
  %408 = load i32, ptr %SSBASE, align 4
  %409 = add i32 %407, 20
  %410 = add i32 %409, %408
  %411 = load ptr, ptr %MEMORY, align 4
  %412 = load float, ptr %XMM0, align 1
  %413 = call noundef ptr @__remill_write_memory_f32(ptr noundef %411, i32 noundef %410, float noundef %412) #3
  store ptr %413, ptr %MEMORY, align 4
  br label %414

414:                                              ; preds = %404
  %415 = load i32, ptr %NEXT_PC, align 4
  store i32 %415, ptr %PC, align 4
  %416 = add i32 %415, 5
  store i32 %416, ptr %NEXT_PC, align 4
  %417 = load i32, ptr %NEXT_PC, align 4
  %418 = add i32 %417, 52276
  %419 = load i32, ptr %NEXT_PC, align 4
  %420 = load ptr, ptr %MEMORY, align 4
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %422 = load i32, ptr %421, align 8
  %423 = add i32 %422, -4
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %425 = load i32, ptr %424, align 8
  %426 = add i32 %423, %425
  %427 = call noundef ptr @__remill_write_memory_32(ptr noundef %420, i32 noundef %426, i32 noundef %419) #3
  store i32 %423, ptr %421, align 8
  %428 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %418, ptr %428, align 8
  store i32 %418, ptr %NEXT_PC, align 4
  store i32 %419, ptr %RETURN_PC, align 4
  store ptr %427, ptr %MEMORY, align 4
  %429 = load ptr, ptr %MEMORY, align 4
  %430 = load i32, ptr %PC, align 4
  %431 = call ptr @sub_828270(ptr %state, i32 %430, ptr %429)
  %432 = load i32, ptr %RETURN_PC, align 4
  store i32 %432, ptr %NEXT_PC, align 4
  br label %433

433:                                              ; preds = %414
  %434 = load i32, ptr %NEXT_PC, align 4
  store i32 %434, ptr %PC, align 4
  %435 = add i32 %434, 8
  store i32 %435, ptr %NEXT_PC, align 4
  %436 = load i32, ptr %DSBASE, align 4
  %437 = add i32 12394032, %436
  %438 = load ptr, ptr %MEMORY, align 4
  %439 = call float @__remill_read_memory_f32(ptr noundef %438, i32 noundef %437) #3
  store float %439, ptr %XMM1, align 1
  %440 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %440, align 1
  %441 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %441, align 1
  %442 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %442, align 1
  store ptr %438, ptr %MEMORY, align 4
  br label %443

443:                                              ; preds = %433
  %444 = load i32, ptr %NEXT_PC, align 4
  store i32 %444, ptr %PC, align 4
  %445 = add i32 %444, 5
  store i32 %445, ptr %NEXT_PC, align 4
  %446 = load i32, ptr %EBP, align 4
  %447 = load i32, ptr %SSBASE, align 4
  %448 = add i32 %446, 24
  %449 = add i32 %448, %447
  %450 = load ptr, ptr %MEMORY, align 4
  %451 = call float @__remill_read_memory_f32(ptr noundef %450, i32 noundef %449) #3
  store float %451, ptr %XMM3, align 1
  %452 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float 0.000000e+00, ptr %452, align 1
  %453 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float 0.000000e+00, ptr %453, align 1
  %454 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float 0.000000e+00, ptr %454, align 1
  store ptr %450, ptr %MEMORY, align 4
  br label %455

455:                                              ; preds = %443
  %456 = load i32, ptr %NEXT_PC, align 4
  store i32 %456, ptr %PC, align 4
  %457 = add i32 %456, 5
  store i32 %457, ptr %NEXT_PC, align 4
  %458 = load i32, ptr %EBP, align 4
  %459 = load i32, ptr %SSBASE, align 4
  %460 = add i32 %458, 20
  %461 = add i32 %460, %459
  %462 = load ptr, ptr %MEMORY, align 4
  %463 = call float @__remill_read_memory_f32(ptr noundef %462, i32 noundef %461) #3
  store float %463, ptr %XMM5, align 1
  %464 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float 0.000000e+00, ptr %464, align 1
  %465 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float 0.000000e+00, ptr %465, align 1
  %466 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float 0.000000e+00, ptr %466, align 1
  store ptr %462, ptr %MEMORY, align 4
  br label %467

467:                                              ; preds = %455
  %468 = load i32, ptr %NEXT_PC, align 4
  store i32 %468, ptr %PC, align 4
  %469 = add i32 %468, 3
  store i32 %469, ptr %NEXT_PC, align 4
  %470 = load ptr, ptr %MEMORY, align 4
  %471 = load i32, ptr %XMM3, align 1
  %472 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %473 = load i32, ptr %472, align 1
  %474 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %475 = load i32, ptr %474, align 1
  %476 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %477 = load i32, ptr %476, align 1
  %478 = load i32, ptr %XMM1, align 1
  %479 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %480 = load i32, ptr %479, align 1
  %481 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %482 = load i32, ptr %481, align 1
  %483 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %484 = load i32, ptr %483, align 1
  %485 = xor i32 %478, %471
  %486 = xor i32 %480, %473
  %487 = xor i32 %482, %475
  %488 = xor i32 %484, %477
  store i32 %485, ptr %XMM3, align 1
  %489 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store i32 %486, ptr %489, align 1
  %490 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store i32 %487, ptr %490, align 1
  %491 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store i32 %488, ptr %491, align 1
  store ptr %470, ptr %MEMORY, align 4
  br label %492

492:                                              ; preds = %467
  %493 = load i32, ptr %NEXT_PC, align 4
  store i32 %493, ptr %PC, align 4
  %494 = add i32 %493, 6
  store i32 %494, ptr %NEXT_PC, align 4
  %495 = load i32, ptr %ESP, align 4
  %496 = load i32, ptr %SSBASE, align 4
  %497 = add i32 %495, 36
  %498 = add i32 %497, %496
  %499 = load ptr, ptr %MEMORY, align 4
  %500 = load float, ptr %XMM3, align 1
  %501 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %502 = load float, ptr %501, align 1
  %503 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %504 = load float, ptr %503, align 1
  %505 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %506 = load float, ptr %505, align 1
  %507 = call float @__remill_read_memory_f32(ptr noundef %499, i32 noundef %498) #3
  %508 = fadd float %500, %507
  store float %508, ptr %XMM3, align 1
  %509 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %502, ptr %509, align 1
  %510 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %504, ptr %510, align 1
  %511 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %506, ptr %511, align 1
  store ptr %499, ptr %MEMORY, align 4
  br label %512

512:                                              ; preds = %492
  %513 = load i32, ptr %NEXT_PC, align 4
  store i32 %513, ptr %PC, align 4
  %514 = add i32 %513, 6
  store i32 %514, ptr %NEXT_PC, align 4
  %515 = load i32, ptr %ESP, align 4
  %516 = load i32, ptr %SSBASE, align 4
  %517 = add i32 %515, 8
  %518 = add i32 %517, %516
  %519 = load ptr, ptr %MEMORY, align 4
  %520 = call float @__remill_read_memory_f32(ptr noundef %519, i32 noundef %518) #3
  store float %520, ptr %XMM2, align 1
  %521 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %521, align 1
  %522 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %522, align 1
  %523 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %523, align 1
  store ptr %519, ptr %MEMORY, align 4
  br label %524

524:                                              ; preds = %512
  %525 = load i32, ptr %NEXT_PC, align 4
  store i32 %525, ptr %PC, align 4
  %526 = add i32 %525, 3
  store i32 %526, ptr %NEXT_PC, align 4
  %527 = load ptr, ptr %MEMORY, align 4
  %528 = load i32, ptr %XMM5, align 1
  %529 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %530 = load i32, ptr %529, align 1
  %531 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %532 = load i32, ptr %531, align 1
  %533 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %534 = load i32, ptr %533, align 1
  %535 = load i32, ptr %XMM1, align 1
  %536 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %537 = load i32, ptr %536, align 1
  %538 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %539 = load i32, ptr %538, align 1
  %540 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %541 = load i32, ptr %540, align 1
  %542 = xor i32 %535, %528
  %543 = xor i32 %537, %530
  %544 = xor i32 %539, %532
  %545 = xor i32 %541, %534
  store i32 %542, ptr %XMM5, align 1
  %546 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store i32 %543, ptr %546, align 1
  %547 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store i32 %544, ptr %547, align 1
  %548 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store i32 %545, ptr %548, align 1
  store ptr %527, ptr %MEMORY, align 4
  br label %549

549:                                              ; preds = %524
  %550 = load i32, ptr %NEXT_PC, align 4
  store i32 %550, ptr %PC, align 4
  %551 = add i32 %550, 6
  store i32 %551, ptr %NEXT_PC, align 4
  %552 = load i32, ptr %ESP, align 4
  %553 = load i32, ptr %SSBASE, align 4
  %554 = add i32 %552, 24
  %555 = add i32 %554, %553
  %556 = load ptr, ptr %MEMORY, align 4
  %557 = call float @__remill_read_memory_f32(ptr noundef %556, i32 noundef %555) #3
  store float %557, ptr %XMM7, align 1
  %558 = getelementptr inbounds nuw i8, ptr %XMM7, i32 4
  store float 0.000000e+00, ptr %558, align 1
  %559 = getelementptr inbounds nuw i8, ptr %XMM7, i32 8
  store float 0.000000e+00, ptr %559, align 1
  %560 = getelementptr inbounds nuw i8, ptr %XMM7, i32 12
  store float 0.000000e+00, ptr %560, align 1
  store ptr %556, ptr %MEMORY, align 4
  br label %561

561:                                              ; preds = %549
  %562 = load i32, ptr %NEXT_PC, align 4
  store i32 %562, ptr %PC, align 4
  %563 = add i32 %562, 3
  store i32 %563, ptr %NEXT_PC, align 4
  %564 = load ptr, ptr %MEMORY, align 4
  %565 = load float, ptr %XMM2, align 1
  %566 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %567 = load float, ptr %566, align 1
  %568 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %569 = load float, ptr %568, align 1
  %570 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %571 = load float, ptr %570, align 1
  store float %565, ptr %XMM0, align 1
  %572 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %567, ptr %572, align 1
  %573 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %569, ptr %573, align 1
  %574 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %571, ptr %574, align 1
  store ptr %564, ptr %MEMORY, align 4
  br label %575

575:                                              ; preds = %561
  %576 = load i32, ptr %NEXT_PC, align 4
  store i32 %576, ptr %PC, align 4
  %577 = add i32 %576, 6
  store i32 %577, ptr %NEXT_PC, align 4
  %578 = load i32, ptr %ESP, align 4
  %579 = load i32, ptr %SSBASE, align 4
  %580 = add i32 %578, 44
  %581 = add i32 %580, %579
  %582 = load ptr, ptr %MEMORY, align 4
  %583 = call float @__remill_read_memory_f32(ptr noundef %582, i32 noundef %581) #3
  store float %583, ptr %XMM4, align 1
  %584 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  store float 0.000000e+00, ptr %584, align 1
  %585 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  store float 0.000000e+00, ptr %585, align 1
  %586 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  store float 0.000000e+00, ptr %586, align 1
  store ptr %582, ptr %MEMORY, align 4
  br label %587

587:                                              ; preds = %575
  %588 = load i32, ptr %NEXT_PC, align 4
  store i32 %588, ptr %PC, align 4
  %589 = add i32 %588, 3
  store i32 %589, ptr %NEXT_PC, align 4
  %590 = load ptr, ptr %MEMORY, align 4
  %591 = load i32, ptr %XMM0, align 1
  %592 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %593 = load i32, ptr %592, align 1
  %594 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %595 = load i32, ptr %594, align 1
  %596 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %597 = load i32, ptr %596, align 1
  %598 = load i32, ptr %XMM1, align 1
  %599 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %600 = load i32, ptr %599, align 1
  %601 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %602 = load i32, ptr %601, align 1
  %603 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %604 = load i32, ptr %603, align 1
  %605 = xor i32 %598, %591
  %606 = xor i32 %600, %593
  %607 = xor i32 %602, %595
  %608 = xor i32 %604, %597
  store i32 %605, ptr %XMM0, align 1
  %609 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 %606, ptr %609, align 1
  %610 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 %607, ptr %610, align 1
  %611 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 %608, ptr %611, align 1
  store ptr %590, ptr %MEMORY, align 4
  br label %612

612:                                              ; preds = %587
  %613 = load i32, ptr %NEXT_PC, align 4
  store i32 %613, ptr %PC, align 4
  %614 = add i32 %613, 4
  store i32 %614, ptr %NEXT_PC, align 4
  %615 = load ptr, ptr %MEMORY, align 4
  %616 = load float, ptr %XMM7, align 1
  %617 = getelementptr inbounds nuw i8, ptr %XMM7, i32 4
  %618 = load float, ptr %617, align 1
  %619 = getelementptr inbounds nuw i8, ptr %XMM7, i32 8
  %620 = load float, ptr %619, align 1
  %621 = getelementptr inbounds nuw i8, ptr %XMM7, i32 12
  %622 = load float, ptr %621, align 1
  %623 = load float, ptr %XMM0, align 1
  %624 = fsub float %616, %623
  store float %624, ptr %XMM7, align 1
  %625 = getelementptr inbounds nuw i8, ptr %XMM7, i32 4
  store float %618, ptr %625, align 1
  %626 = getelementptr inbounds nuw i8, ptr %XMM7, i32 8
  store float %620, ptr %626, align 1
  %627 = getelementptr inbounds nuw i8, ptr %XMM7, i32 12
  store float %622, ptr %627, align 1
  store ptr %615, ptr %MEMORY, align 4
  br label %628

628:                                              ; preds = %612
  %629 = load i32, ptr %NEXT_PC, align 4
  store i32 %629, ptr %PC, align 4
  %630 = add i32 %629, 3
  store i32 %630, ptr %NEXT_PC, align 4
  %631 = load ptr, ptr %MEMORY, align 4
  %632 = load float, ptr %XMM5, align 1
  %633 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %634 = load float, ptr %633, align 1
  %635 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %636 = load float, ptr %635, align 1
  %637 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %638 = load float, ptr %637, align 1
  store float %632, ptr %XMM6, align 1
  %639 = getelementptr inbounds nuw i8, ptr %XMM6, i32 4
  store float %634, ptr %639, align 1
  %640 = getelementptr inbounds nuw i8, ptr %XMM6, i32 8
  store float %636, ptr %640, align 1
  %641 = getelementptr inbounds nuw i8, ptr %XMM6, i32 12
  store float %638, ptr %641, align 1
  store ptr %631, ptr %MEMORY, align 4
  br label %642

642:                                              ; preds = %628
  %643 = load i32, ptr %NEXT_PC, align 4
  store i32 %643, ptr %PC, align 4
  %644 = add i32 %643, 6
  store i32 %644, ptr %NEXT_PC, align 4
  %645 = load i32, ptr %ESP, align 4
  %646 = load i32, ptr %SSBASE, align 4
  %647 = add i32 %645, 32
  %648 = add i32 %647, %646
  %649 = load ptr, ptr %MEMORY, align 4
  %650 = load float, ptr %XMM6, align 1
  %651 = getelementptr inbounds nuw i8, ptr %XMM6, i32 4
  %652 = load float, ptr %651, align 1
  %653 = getelementptr inbounds nuw i8, ptr %XMM6, i32 8
  %654 = load float, ptr %653, align 1
  %655 = getelementptr inbounds nuw i8, ptr %XMM6, i32 12
  %656 = load float, ptr %655, align 1
  %657 = call float @__remill_read_memory_f32(ptr noundef %649, i32 noundef %648) #3
  %658 = fadd float %650, %657
  store float %658, ptr %XMM6, align 1
  %659 = getelementptr inbounds nuw i8, ptr %XMM6, i32 4
  store float %652, ptr %659, align 1
  %660 = getelementptr inbounds nuw i8, ptr %XMM6, i32 8
  store float %654, ptr %660, align 1
  %661 = getelementptr inbounds nuw i8, ptr %XMM6, i32 12
  store float %656, ptr %661, align 1
  store ptr %649, ptr %MEMORY, align 4
  br label %662

662:                                              ; preds = %642
  %663 = load i32, ptr %NEXT_PC, align 4
  store i32 %663, ptr %PC, align 4
  %664 = add i32 %663, 6
  store i32 %664, ptr %NEXT_PC, align 4
  %665 = load i32, ptr %ESP, align 4
  %666 = load i32, ptr %SSBASE, align 4
  %667 = add i32 %665, 48
  %668 = add i32 %667, %666
  %669 = load ptr, ptr %MEMORY, align 4
  %670 = load float, ptr %XMM5, align 1
  %671 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %672 = load float, ptr %671, align 1
  %673 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %674 = load float, ptr %673, align 1
  %675 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %676 = load float, ptr %675, align 1
  %677 = call float @__remill_read_memory_f32(ptr noundef %669, i32 noundef %668) #3
  %678 = fadd float %670, %677
  store float %678, ptr %XMM5, align 1
  %679 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float %672, ptr %679, align 1
  %680 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float %674, ptr %680, align 1
  %681 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float %676, ptr %681, align 1
  store ptr %669, ptr %MEMORY, align 4
  br label %682

682:                                              ; preds = %662
  %683 = load i32, ptr %NEXT_PC, align 4
  store i32 %683, ptr %PC, align 4
  %684 = add i32 %683, 6
  store i32 %684, ptr %NEXT_PC, align 4
  %685 = load i32, ptr %ESP, align 4
  %686 = load i32, ptr %SSBASE, align 4
  %687 = add i32 %685, 8
  %688 = add i32 %687, %686
  %689 = load ptr, ptr %MEMORY, align 4
  %690 = load float, ptr %XMM3, align 1
  %691 = call noundef ptr @__remill_write_memory_f32(ptr noundef %689, i32 noundef %688, float noundef %690) #3
  store ptr %691, ptr %MEMORY, align 4
  br label %692

692:                                              ; preds = %682
  %693 = load i32, ptr %NEXT_PC, align 4
  store i32 %693, ptr %PC, align 4
  %694 = add i32 %693, 6
  store i32 %694, ptr %NEXT_PC, align 4
  %695 = load i32, ptr %ESP, align 4
  %696 = load i32, ptr %SSBASE, align 4
  %697 = add i32 %695, 40
  %698 = add i32 %697, %696
  %699 = load ptr, ptr %MEMORY, align 4
  %700 = call float @__remill_read_memory_f32(ptr noundef %699, i32 noundef %698) #3
  store float %700, ptr %XMM3, align 1
  %701 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float 0.000000e+00, ptr %701, align 1
  %702 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float 0.000000e+00, ptr %702, align 1
  %703 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float 0.000000e+00, ptr %703, align 1
  store ptr %699, ptr %MEMORY, align 4
  br label %704

704:                                              ; preds = %692
  %705 = load i32, ptr %NEXT_PC, align 4
  store i32 %705, ptr %PC, align 4
  %706 = add i32 %705, 4
  store i32 %706, ptr %NEXT_PC, align 4
  %707 = load ptr, ptr %MEMORY, align 4
  %708 = load float, ptr %XMM3, align 1
  %709 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %710 = load float, ptr %709, align 1
  %711 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %712 = load float, ptr %711, align 1
  %713 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %714 = load float, ptr %713, align 1
  %715 = load float, ptr %XMM0, align 1
  %716 = fsub float %708, %715
  store float %716, ptr %XMM3, align 1
  %717 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %710, ptr %717, align 1
  %718 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %712, ptr %718, align 1
  %719 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %714, ptr %719, align 1
  store ptr %707, ptr %MEMORY, align 4
  br label %720

720:                                              ; preds = %704
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 5
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load i32, ptr %EBP, align 4
  %724 = load i32, ptr %SSBASE, align 4
  %725 = add i32 %723, 16
  %726 = add i32 %725, %724
  %727 = load ptr, ptr %MEMORY, align 4
  %728 = call float @__remill_read_memory_f32(ptr noundef %727, i32 noundef %726) #3
  store float %728, ptr %XMM0, align 1
  %729 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %729, align 1
  %730 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %730, align 1
  %731 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %731, align 1
  store ptr %727, ptr %MEMORY, align 4
  br label %732

732:                                              ; preds = %720
  %733 = load i32, ptr %NEXT_PC, align 4
  store i32 %733, ptr %PC, align 4
  %734 = add i32 %733, 3
  store i32 %734, ptr %NEXT_PC, align 4
  %735 = load ptr, ptr %MEMORY, align 4
  %736 = load i32, ptr %XMM0, align 1
  %737 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %738 = load i32, ptr %737, align 1
  %739 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %740 = load i32, ptr %739, align 1
  %741 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %742 = load i32, ptr %741, align 1
  %743 = load i32, ptr %XMM1, align 1
  %744 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %745 = load i32, ptr %744, align 1
  %746 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %747 = load i32, ptr %746, align 1
  %748 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %749 = load i32, ptr %748, align 1
  %750 = xor i32 %743, %736
  %751 = xor i32 %745, %738
  %752 = xor i32 %747, %740
  %753 = xor i32 %749, %742
  store i32 %750, ptr %XMM0, align 1
  %754 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 %751, ptr %754, align 1
  %755 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 %752, ptr %755, align 1
  %756 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 %753, ptr %756, align 1
  store ptr %735, ptr %MEMORY, align 4
  br label %757

757:                                              ; preds = %732
  %758 = load i32, ptr %NEXT_PC, align 4
  store i32 %758, ptr %PC, align 4
  %759 = add i32 %758, 3
  store i32 %759, ptr %NEXT_PC, align 4
  %760 = load ptr, ptr %MEMORY, align 4
  %761 = load float, ptr %XMM6, align 1
  %762 = getelementptr inbounds nuw i8, ptr %XMM6, i32 4
  %763 = load float, ptr %762, align 1
  %764 = getelementptr inbounds nuw i8, ptr %XMM6, i32 8
  %765 = load float, ptr %764, align 1
  %766 = getelementptr inbounds nuw i8, ptr %XMM6, i32 12
  %767 = load float, ptr %766, align 1
  store float %761, ptr %XMM1, align 1
  %768 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %763, ptr %768, align 1
  %769 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %765, ptr %769, align 1
  %770 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %767, ptr %770, align 1
  store ptr %760, ptr %MEMORY, align 4
  br label %771

771:                                              ; preds = %757
  %772 = load i32, ptr %NEXT_PC, align 4
  store i32 %772, ptr %PC, align 4
  %773 = add i32 %772, 4
  store i32 %773, ptr %NEXT_PC, align 4
  %774 = load ptr, ptr %MEMORY, align 4
  %775 = load float, ptr %XMM4, align 1
  %776 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  %777 = load float, ptr %776, align 1
  %778 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  %779 = load float, ptr %778, align 1
  %780 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  %781 = load float, ptr %780, align 1
  %782 = load float, ptr %XMM0, align 1
  %783 = fsub float %775, %782
  store float %783, ptr %XMM4, align 1
  %784 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  store float %777, ptr %784, align 1
  %785 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  store float %779, ptr %785, align 1
  %786 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  store float %781, ptr %786, align 1
  store ptr %774, ptr %MEMORY, align 4
  br label %787

787:                                              ; preds = %771
  %788 = load i32, ptr %NEXT_PC, align 4
  store i32 %788, ptr %PC, align 4
  %789 = add i32 %788, 3
  store i32 %789, ptr %NEXT_PC, align 4
  %790 = load ptr, ptr %MEMORY, align 4
  %791 = load float, ptr %XMM5, align 1
  %792 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %793 = load float, ptr %792, align 1
  %794 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %795 = load float, ptr %794, align 1
  %796 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %797 = load float, ptr %796, align 1
  store float %791, ptr %XMM0, align 1
  %798 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %793, ptr %798, align 1
  %799 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %795, ptr %799, align 1
  %800 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %797, ptr %800, align 1
  store ptr %790, ptr %MEMORY, align 4
  br label %801

801:                                              ; preds = %787
  %802 = load i32, ptr %NEXT_PC, align 4
  store i32 %802, ptr %PC, align 4
  %803 = add i32 %802, 4
  store i32 %803, ptr %NEXT_PC, align 4
  %804 = load ptr, ptr %MEMORY, align 4
  %805 = load float, ptr %XMM1, align 1
  %806 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %807 = load float, ptr %806, align 1
  %808 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %809 = load float, ptr %808, align 1
  %810 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %811 = load float, ptr %810, align 1
  %812 = load float, ptr %XMM7, align 1
  %813 = fsub float %805, %812
  store float %813, ptr %XMM1, align 1
  %814 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %807, ptr %814, align 1
  %815 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %809, ptr %815, align 1
  %816 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %811, ptr %816, align 1
  store ptr %804, ptr %MEMORY, align 4
  br label %817

817:                                              ; preds = %801
  %818 = load i32, ptr %NEXT_PC, align 4
  store i32 %818, ptr %PC, align 4
  %819 = add i32 %818, 4
  store i32 %819, ptr %NEXT_PC, align 4
  %820 = load ptr, ptr %MEMORY, align 4
  %821 = load float, ptr %XMM0, align 1
  %822 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %823 = load float, ptr %822, align 1
  %824 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %825 = load float, ptr %824, align 1
  %826 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %827 = load float, ptr %826, align 1
  %828 = load float, ptr %XMM3, align 1
  %829 = fsub float %821, %828
  store float %829, ptr %XMM0, align 1
  %830 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %823, ptr %830, align 1
  %831 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %825, ptr %831, align 1
  %832 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %827, ptr %832, align 1
  store ptr %820, ptr %MEMORY, align 4
  br label %833

833:                                              ; preds = %817
  %834 = load i32, ptr %NEXT_PC, align 4
  store i32 %834, ptr %PC, align 4
  %835 = add i32 %834, 6
  store i32 %835, ptr %NEXT_PC, align 4
  %836 = load i32, ptr %ESP, align 4
  %837 = load i32, ptr %SSBASE, align 4
  %838 = add i32 %836, 20
  %839 = add i32 %838, %837
  %840 = load ptr, ptr %MEMORY, align 4
  %841 = load float, ptr %XMM3, align 1
  %842 = call noundef ptr @__remill_write_memory_f32(ptr noundef %840, i32 noundef %839, float noundef %841) #3
  store ptr %842, ptr %MEMORY, align 4
  br label %843

843:                                              ; preds = %833
  %844 = load i32, ptr %NEXT_PC, align 4
  store i32 %844, ptr %PC, align 4
  %845 = add i32 %844, 3
  store i32 %845, ptr %NEXT_PC, align 4
  %846 = load ptr, ptr %MEMORY, align 4
  %847 = load float, ptr %XMM0, align 1
  %848 = load float, ptr %XMM1, align 1
  %849 = fcmp uno float %847, %848
  br i1 %849, label %850, label %862

850:                                              ; preds = %843
  %851 = fadd float %847, %848
  %852 = bitcast float %851 to i32
  %853 = and i32 %852, 2143289344
  %854 = icmp eq i32 %853, 2139095040
  %855 = and i32 %852, 4194303
  %856 = icmp ne i32 %855, 0
  %857 = and i1 %854, %856
  br i1 %857, label %858, label %868

858:                                              ; preds = %850
  %859 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %860 = load i32, ptr %859, align 8
  %861 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %860, ptr noundef %846) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit12

862:                                              ; preds = %843
  %863 = fcmp ogt float %847, %848
  br i1 %863, label %868, label %864

864:                                              ; preds = %862
  %865 = fcmp olt float %847, %848
  br i1 %865, label %868, label %866

866:                                              ; preds = %864
  %867 = fcmp oeq float %847, %848
  br i1 %867, label %868, label %875

868:                                              ; preds = %866, %864, %862, %850
  %869 = phi i8 [ 1, %850 ], [ 0, %862 ], [ 0, %864 ], [ 1, %866 ]
  %870 = phi i8 [ 1, %850 ], [ 0, %862 ], [ 0, %864 ], [ 0, %866 ]
  %871 = phi i8 [ 1, %850 ], [ 0, %862 ], [ 1, %864 ], [ 0, %866 ]
  %872 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %869, ptr %872, align 1
  %873 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %870, ptr %873, align 1
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %871, ptr %874, align 1
  br label %875

875:                                              ; preds = %868, %866
  %876 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %876, align 1
  %877 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %877, align 1
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %878, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit12

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit12: ; preds = %875, %858
  %879 = phi ptr [ %861, %858 ], [ %846, %875 ]
  store ptr %879, ptr %MEMORY, align 4
  br label %880

880:                                              ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit12
  %881 = load i32, ptr %NEXT_PC, align 4
  store i32 %881, ptr %PC, align 4
  %882 = add i32 %881, 2
  store i32 %882, ptr %NEXT_PC, align 4
  %883 = load i32, ptr %NEXT_PC, align 4
  %884 = add i32 %883, 6
  %885 = load i32, ptr %NEXT_PC, align 4
  %886 = load ptr, ptr %MEMORY, align 4
  %887 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %888 = load i8, ptr %887, align 1
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %890 = load i8, ptr %889, align 1
  %891 = or i8 %890, %888
  %892 = icmp eq i8 %891, 0
  %893 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %892) #4
  %894 = zext i1 %893 to i8
  store i8 %894, ptr %BRANCH_TAKEN, align 1
  %895 = select i1 %893, i32 %884, i32 %885
  store i32 %895, ptr %NEXT_PC, align 4
  store ptr %886, ptr %MEMORY, align 4
  %896 = load i8, ptr %BRANCH_TAKEN, align 1
  %897 = icmp eq i8 %896, 1
  br i1 %897, label %898, label %918

898:                                              ; preds = %918, %880
  %899 = load i32, ptr %NEXT_PC, align 4
  store i32 %899, ptr %PC, align 4
  %900 = add i32 %899, 5
  store i32 %900, ptr %NEXT_PC, align 4
  %901 = load i32, ptr %ESI, align 4
  %902 = load i32, ptr %DSBASE, align 4
  %903 = add i32 %901, 20
  %904 = add i32 %903, %902
  %905 = load ptr, ptr %MEMORY, align 4
  %906 = load float, ptr %XMM2, align 1
  %907 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %908 = load float, ptr %907, align 1
  %909 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %910 = load float, ptr %909, align 1
  %911 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %912 = load float, ptr %911, align 1
  %913 = call float @__remill_read_memory_f32(ptr noundef %905, i32 noundef %904) #3
  %914 = fadd float %906, %913
  store float %914, ptr %XMM2, align 1
  %915 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %908, ptr %915, align 1
  %916 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %910, ptr %916, align 1
  %917 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %912, ptr %917, align 1
  store ptr %905, ptr %MEMORY, align 4
  br label %930

918:                                              ; preds = %880
  %919 = load i32, ptr %NEXT_PC, align 4
  store i32 %919, ptr %PC, align 4
  %920 = add i32 %919, 6
  store i32 %920, ptr %NEXT_PC, align 4
  %921 = load i32, ptr %ESP, align 4
  %922 = load i32, ptr %SSBASE, align 4
  %923 = add i32 %921, 8
  %924 = add i32 %923, %922
  %925 = load ptr, ptr %MEMORY, align 4
  %926 = call float @__remill_read_memory_f32(ptr noundef %925, i32 noundef %924) #3
  store float %926, ptr %XMM4, align 1
  %927 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  store float 0.000000e+00, ptr %927, align 1
  %928 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  store float 0.000000e+00, ptr %928, align 1
  %929 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  store float 0.000000e+00, ptr %929, align 1
  store ptr %925, ptr %MEMORY, align 4
  br label %898

930:                                              ; preds = %898
  %931 = load i32, ptr %NEXT_PC, align 4
  store i32 %931, ptr %PC, align 4
  %932 = add i32 %931, 5
  store i32 %932, ptr %NEXT_PC, align 4
  %933 = load i32, ptr %ESI, align 4
  %934 = load i32, ptr %DSBASE, align 4
  %935 = add i32 %933, 28
  %936 = add i32 %935, %934
  %937 = load ptr, ptr %MEMORY, align 4
  %938 = call float @__remill_read_memory_f32(ptr noundef %937, i32 noundef %936) #3
  store float %938, ptr %XMM0, align 1
  %939 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %939, align 1
  %940 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %940, align 1
  %941 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %941, align 1
  store ptr %937, ptr %MEMORY, align 4
  br label %942

942:                                              ; preds = %930
  %943 = load i32, ptr %NEXT_PC, align 4
  store i32 %943, ptr %PC, align 4
  %944 = add i32 %943, 5
  store i32 %944, ptr %NEXT_PC, align 4
  %945 = load i32, ptr %EBP, align 4
  %946 = load i32, ptr %SSBASE, align 4
  %947 = add i32 %945, 20
  %948 = add i32 %947, %946
  %949 = load ptr, ptr %MEMORY, align 4
  %950 = load float, ptr %XMM0, align 1
  %951 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %952 = load float, ptr %951, align 1
  %953 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %954 = load float, ptr %953, align 1
  %955 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %956 = load float, ptr %955, align 1
  %957 = call float @__remill_read_memory_f32(ptr noundef %949, i32 noundef %948) #3
  %958 = fsub float %950, %957
  store float %958, ptr %XMM0, align 1
  %959 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %952, ptr %959, align 1
  %960 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %954, ptr %960, align 1
  %961 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %956, ptr %961, align 1
  store ptr %949, ptr %MEMORY, align 4
  br label %962

962:                                              ; preds = %942
  %963 = load i32, ptr %NEXT_PC, align 4
  store i32 %963, ptr %PC, align 4
  %964 = add i32 %963, 6
  store i32 %964, ptr %NEXT_PC, align 4
  %965 = load i32, ptr %ESP, align 4
  %966 = load i32, ptr %SSBASE, align 4
  %967 = add i32 %965, 12
  %968 = add i32 %967, %966
  %969 = load ptr, ptr %MEMORY, align 4
  %970 = call float @__remill_read_memory_f32(ptr noundef %969, i32 noundef %968) #3
  store float %970, ptr %XMM3, align 1
  %971 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float 0.000000e+00, ptr %971, align 1
  %972 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float 0.000000e+00, ptr %972, align 1
  %973 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float 0.000000e+00, ptr %973, align 1
  store ptr %969, ptr %MEMORY, align 4
  br label %974

974:                                              ; preds = %962
  %975 = load i32, ptr %NEXT_PC, align 4
  store i32 %975, ptr %PC, align 4
  %976 = add i32 %975, 3
  store i32 %976, ptr %NEXT_PC, align 4
  %977 = load i32, ptr %ESI, align 4
  %978 = load i32, ptr %DSBASE, align 4
  %979 = add i32 %977, 4
  %980 = add i32 %979, %978
  %981 = load ptr, ptr %MEMORY, align 4
  %982 = call noundef i32 @__remill_read_memory_32(ptr noundef %981, i32 noundef %980) #3
  store i32 %982, ptr %EAX, align 4
  store ptr %981, ptr %MEMORY, align 4
  br label %983

983:                                              ; preds = %974
  %984 = load i32, ptr %NEXT_PC, align 4
  store i32 %984, ptr %PC, align 4
  %985 = add i32 %984, 4
  store i32 %985, ptr %NEXT_PC, align 4
  %986 = load ptr, ptr %MEMORY, align 4
  %987 = load float, ptr %XMM3, align 1
  %988 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %989 = load float, ptr %988, align 1
  %990 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %991 = load float, ptr %990, align 1
  %992 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %993 = load float, ptr %992, align 1
  %994 = load float, ptr %XMM2, align 1
  %995 = fcmp uno float %987, %994
  br i1 %995, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4, label %996

996:                                              ; preds = %983
  %997 = fcmp oeq float %987, 0.000000e+00
  %998 = fcmp oeq float %994, 0.000000e+00
  %999 = and i1 %997, %998
  br i1 %999, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4, label %1000

1000:                                             ; preds = %996
  %1001 = fcmp olt float %987, %994
  br i1 %1001, label %1002, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4

1002:                                             ; preds = %1000
  br label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4

_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4: ; preds = %1002, %1000, %996, %983
  %1003 = phi float [ %987, %1000 ], [ %994, %983 ], [ %994, %1002 ], [ %994, %996 ]
  store float %1003, ptr %XMM3, align 1
  %1004 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %989, ptr %1004, align 1
  %1005 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %991, ptr %1005, align 1
  %1006 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %993, ptr %1006, align 1
  store ptr %986, ptr %MEMORY, align 4
  br label %1007

1007:                                             ; preds = %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit4
  %1008 = load i32, ptr %NEXT_PC, align 4
  store i32 %1008, ptr %PC, align 4
  %1009 = add i32 %1008, 6
  store i32 %1009, ptr %NEXT_PC, align 4
  %1010 = load i32, ptr %ESP, align 4
  %1011 = load i32, ptr %SSBASE, align 4
  %1012 = add i32 %1010, 16
  %1013 = add i32 %1012, %1011
  %1014 = load ptr, ptr %MEMORY, align 4
  %1015 = call float @__remill_read_memory_f32(ptr noundef %1014, i32 noundef %1013) #3
  store float %1015, ptr %XMM2, align 1
  %1016 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %1016, align 1
  %1017 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %1017, align 1
  %1018 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %1018, align 1
  store ptr %1014, ptr %MEMORY, align 4
  br label %1019

1019:                                             ; preds = %1007
  %1020 = load i32, ptr %NEXT_PC, align 4
  store i32 %1020, ptr %PC, align 4
  %1021 = add i32 %1020, 3
  store i32 %1021, ptr %NEXT_PC, align 4
  %1022 = load i32, ptr %EAX, align 4
  %1023 = load i32, ptr %DSBASE, align 4
  %1024 = add i32 %1022, 16
  %1025 = add i32 %1024, %1023
  %1026 = load ptr, ptr %MEMORY, align 4
  %1027 = call noundef i32 @__remill_read_memory_32(ptr noundef %1026, i32 noundef %1025) #3
  store i32 %1027, ptr %EAX, align 4
  store ptr %1026, ptr %MEMORY, align 4
  br label %1028

1028:                                             ; preds = %1019
  %1029 = load i32, ptr %NEXT_PC, align 4
  store i32 %1029, ptr %PC, align 4
  %1030 = add i32 %1029, 4
  store i32 %1030, ptr %NEXT_PC, align 4
  %1031 = load ptr, ptr %MEMORY, align 4
  %1032 = load float, ptr %XMM3, align 1
  %1033 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %1034 = load float, ptr %1033, align 1
  %1035 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %1036 = load float, ptr %1035, align 1
  %1037 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %1038 = load float, ptr %1037, align 1
  %1039 = load float, ptr %XMM0, align 1
  %1040 = fcmp uno float %1032, %1039
  br i1 %1040, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3, label %1041

1041:                                             ; preds = %1028
  %1042 = fcmp oeq float %1032, 0.000000e+00
  %1043 = fcmp oeq float %1039, 0.000000e+00
  %1044 = and i1 %1042, %1043
  br i1 %1044, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3, label %1045

1045:                                             ; preds = %1041
  %1046 = fcmp ult float %1032, %1039
  br i1 %1046, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3, label %1047

1047:                                             ; preds = %1045
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3: ; preds = %1047, %1045, %1041, %1028
  %1048 = phi float [ %1032, %1045 ], [ %1039, %1028 ], [ %1039, %1047 ], [ %1039, %1041 ]
  store float %1048, ptr %XMM3, align 1
  %1049 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %1034, ptr %1049, align 1
  %1050 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %1036, ptr %1050, align 1
  %1051 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %1038, ptr %1051, align 1
  store ptr %1031, ptr %MEMORY, align 4
  br label %1052

1052:                                             ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit3
  %1053 = load i32, ptr %NEXT_PC, align 4
  store i32 %1053, ptr %PC, align 4
  %1054 = add i32 %1053, 5
  store i32 %1054, ptr %NEXT_PC, align 4
  %1055 = load i32, ptr %EBP, align 4
  %1056 = load i32, ptr %SSBASE, align 4
  %1057 = add i32 %1055, 16
  %1058 = add i32 %1057, %1056
  %1059 = load ptr, ptr %MEMORY, align 4
  %1060 = call float @__remill_read_memory_f32(ptr noundef %1059, i32 noundef %1058) #3
  store float %1060, ptr %XMM0, align 1
  %1061 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %1061, align 1
  %1062 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %1062, align 1
  %1063 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %1063, align 1
  store ptr %1059, ptr %MEMORY, align 4
  br label %1064

1064:                                             ; preds = %1052
  %1065 = load i32, ptr %NEXT_PC, align 4
  store i32 %1065, ptr %PC, align 4
  %1066 = add i32 %1065, 5
  store i32 %1066, ptr %NEXT_PC, align 4
  %1067 = load i32, ptr %ESI, align 4
  %1068 = load i32, ptr %DSBASE, align 4
  %1069 = add i32 %1067, 24
  %1070 = add i32 %1069, %1068
  %1071 = load ptr, ptr %MEMORY, align 4
  %1072 = load float, ptr %XMM0, align 1
  %1073 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1074 = load float, ptr %1073, align 1
  %1075 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1076 = load float, ptr %1075, align 1
  %1077 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1078 = load float, ptr %1077, align 1
  %1079 = call float @__remill_read_memory_f32(ptr noundef %1071, i32 noundef %1070) #3
  %1080 = fadd float %1072, %1079
  store float %1080, ptr %XMM0, align 1
  %1081 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1074, ptr %1081, align 1
  %1082 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1076, ptr %1082, align 1
  %1083 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1078, ptr %1083, align 1
  store ptr %1071, ptr %MEMORY, align 4
  br label %1084

1084:                                             ; preds = %1064
  %1085 = load i32, ptr %NEXT_PC, align 4
  store i32 %1085, ptr %PC, align 4
  %1086 = add i32 %1085, 3
  store i32 %1086, ptr %NEXT_PC, align 4
  %1087 = load i32, ptr %EAX, align 4
  %1088 = load i32, ptr %DSBASE, align 4
  %1089 = add i32 %1087, 72
  %1090 = add i32 %1089, %1088
  %1091 = load ptr, ptr %MEMORY, align 4
  %1092 = call noundef i32 @__remill_read_memory_32(ptr noundef %1091, i32 noundef %1090) #3
  store i32 %1092, ptr %EAX, align 4
  store ptr %1091, ptr %MEMORY, align 4
  br label %1093

1093:                                             ; preds = %1084
  %1094 = load i32, ptr %NEXT_PC, align 4
  store i32 %1094, ptr %PC, align 4
  %1095 = add i32 %1094, 4
  store i32 %1095, ptr %NEXT_PC, align 4
  %1096 = load ptr, ptr %MEMORY, align 4
  %1097 = load float, ptr %XMM2, align 1
  %1098 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %1099 = load float, ptr %1098, align 1
  %1100 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %1101 = load float, ptr %1100, align 1
  %1102 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %1103 = load float, ptr %1102, align 1
  %1104 = load float, ptr %XMM0, align 1
  %1105 = fcmp uno float %1097, %1104
  br i1 %1105, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit, label %1106

1106:                                             ; preds = %1093
  %1107 = fcmp oeq float %1097, 0.000000e+00
  %1108 = fcmp oeq float %1104, 0.000000e+00
  %1109 = and i1 %1107, %1108
  br i1 %1109, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit, label %1110

1110:                                             ; preds = %1106
  %1111 = fcmp olt float %1097, %1104
  br i1 %1111, label %1112, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit

1112:                                             ; preds = %1110
  br label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit: ; preds = %1112, %1110, %1106, %1093
  %1113 = phi float [ %1097, %1110 ], [ %1104, %1093 ], [ %1104, %1112 ], [ %1104, %1106 ]
  store float %1113, ptr %XMM2, align 1
  %1114 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %1099, ptr %1114, align 1
  %1115 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %1101, ptr %1115, align 1
  %1116 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %1103, ptr %1116, align 1
  store ptr %1096, ptr %MEMORY, align 4
  br label %1117

1117:                                             ; preds = %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit
  %1118 = load i32, ptr %NEXT_PC, align 4
  store i32 %1118, ptr %PC, align 4
  %1119 = add i32 %1118, 5
  store i32 %1119, ptr %NEXT_PC, align 4
  %1120 = load i32, ptr %ESI, align 4
  %1121 = load i32, ptr %DSBASE, align 4
  %1122 = add i32 %1120, 32
  %1123 = add i32 %1122, %1121
  %1124 = load ptr, ptr %MEMORY, align 4
  %1125 = call float @__remill_read_memory_f32(ptr noundef %1124, i32 noundef %1123) #3
  store float %1125, ptr %XMM0, align 1
  %1126 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %1126, align 1
  %1127 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %1127, align 1
  %1128 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %1128, align 1
  store ptr %1124, ptr %MEMORY, align 4
  br label %1129

1129:                                             ; preds = %1117
  %1130 = load i32, ptr %NEXT_PC, align 4
  store i32 %1130, ptr %PC, align 4
  %1131 = add i32 %1130, 5
  store i32 %1131, ptr %NEXT_PC, align 4
  %1132 = load i32, ptr %EBP, align 4
  %1133 = load i32, ptr %SSBASE, align 4
  %1134 = add i32 %1132, 24
  %1135 = add i32 %1134, %1133
  %1136 = load ptr, ptr %MEMORY, align 4
  %1137 = load float, ptr %XMM0, align 1
  %1138 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1139 = load float, ptr %1138, align 1
  %1140 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1141 = load float, ptr %1140, align 1
  %1142 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1143 = load float, ptr %1142, align 1
  %1144 = call float @__remill_read_memory_f32(ptr noundef %1136, i32 noundef %1135) #3
  %1145 = fsub float %1137, %1144
  store float %1145, ptr %XMM0, align 1
  %1146 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1139, ptr %1146, align 1
  %1147 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1141, ptr %1147, align 1
  %1148 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1143, ptr %1148, align 1
  store ptr %1136, ptr %MEMORY, align 4
  br label %1149

1149:                                             ; preds = %1129
  %1150 = load i32, ptr %NEXT_PC, align 4
  store i32 %1150, ptr %PC, align 4
  %1151 = add i32 %1150, 4
  store i32 %1151, ptr %NEXT_PC, align 4
  %1152 = load ptr, ptr %MEMORY, align 4
  %1153 = load float, ptr %XMM2, align 1
  %1154 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %1155 = load float, ptr %1154, align 1
  %1156 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %1157 = load float, ptr %1156, align 1
  %1158 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %1159 = load float, ptr %1158, align 1
  %1160 = load float, ptr %XMM0, align 1
  %1161 = fcmp uno float %1153, %1160
  br i1 %1161, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6, label %1162

1162:                                             ; preds = %1149
  %1163 = fcmp oeq float %1153, 0.000000e+00
  %1164 = fcmp oeq float %1160, 0.000000e+00
  %1165 = and i1 %1163, %1164
  br i1 %1165, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6, label %1166

1166:                                             ; preds = %1162
  %1167 = fcmp ult float %1153, %1160
  br i1 %1167, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6, label %1168

1168:                                             ; preds = %1166
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6: ; preds = %1168, %1166, %1162, %1149
  %1169 = phi float [ %1153, %1166 ], [ %1160, %1149 ], [ %1160, %1168 ], [ %1160, %1162 ]
  store float %1169, ptr %XMM2, align 1
  %1170 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %1155, ptr %1170, align 1
  %1171 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %1157, ptr %1171, align 1
  %1172 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %1159, ptr %1172, align 1
  store ptr %1152, ptr %MEMORY, align 4
  br label %1173

1173:                                             ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit6
  %1174 = load i32, ptr %NEXT_PC, align 4
  store i32 %1174, ptr %PC, align 4
  %1175 = add i32 %1174, 3
  store i32 %1175, ptr %NEXT_PC, align 4
  %1176 = load i32, ptr %EAX, align 4
  %1177 = load ptr, ptr %MEMORY, align 4
  %1178 = sub i32 %1176, 9
  %1179 = icmp ult i32 %1176, 9
  %1180 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1179, i32 noundef %1176, i32 noundef 9, i32 noundef %1178) #3
  %1181 = zext i1 %1180 to i8
  %1182 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1181, ptr %1182, align 1
  %1183 = trunc i32 %1178 to i8
  %1184 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1183)
  %1185 = and i8 %1184, 1
  %1186 = xor i8 %1185, 1
  %1187 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1186, ptr %1187, align 1
  %1188 = xor i32 %1178, %1176
  %1189 = xor i32 %1188, 9
  %1190 = trunc i32 %1189 to i8
  %1191 = lshr i8 %1190, 4
  %1192 = and i8 %1191, 1
  %1193 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1192, ptr %1193, align 1
  %1194 = icmp eq i32 %1176, 9
  %1195 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1194, i32 noundef %1176, i32 noundef 9, i32 noundef %1178) #3
  %1196 = zext i1 %1195 to i8
  %1197 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1196, ptr %1197, align 1
  %1198 = icmp slt i32 %1178, 0
  %1199 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1198, i32 noundef %1176, i32 noundef 9, i32 noundef %1178) #3
  %1200 = zext i1 %1199 to i8
  %1201 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1200, ptr %1201, align 1
  %1202 = xor i32 9, %1176
  %1203 = lshr i32 %1202, 31
  %1204 = lshr i32 %1188, 31
  %1205 = add nuw nsw i32 %1204, %1203
  %1206 = icmp eq i32 %1205, 2
  %1207 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1206, i32 noundef %1176, i32 noundef 9, i32 noundef %1178) #3
  %1208 = zext i1 %1207 to i8
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1208, ptr %1209, align 1
  store ptr %1177, ptr %MEMORY, align 4
  br label %1210

1210:                                             ; preds = %1173
  %1211 = load i32, ptr %NEXT_PC, align 4
  store i32 %1211, ptr %PC, align 4
  %1212 = add i32 %1211, 2
  store i32 %1212, ptr %NEXT_PC, align 4
  %1213 = load i32, ptr %NEXT_PC, align 4
  %1214 = add i32 %1213, 63
  %1215 = load i32, ptr %NEXT_PC, align 4
  %1216 = load ptr, ptr %MEMORY, align 4
  %1217 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1218 = load i8, ptr %1217, align 1
  %1219 = icmp eq i8 %1218, 0
  %1220 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1219) #4
  %1221 = zext i1 %1220 to i8
  store i8 %1221, ptr %BRANCH_TAKEN, align 1
  %1222 = select i1 %1220, i32 %1214, i32 %1215
  store i32 %1222, ptr %NEXT_PC, align 4
  store ptr %1216, ptr %MEMORY, align 4
  %1223 = load i8, ptr %BRANCH_TAKEN, align 1
  %1224 = icmp eq i8 %1223, 1
  br i1 %1224, label %1225, label %1262

1225:                                             ; preds = %1210
  %1226 = load i32, ptr %NEXT_PC, align 4
  store i32 %1226, ptr %PC, align 4
  %1227 = add i32 %1226, 3
  store i32 %1227, ptr %NEXT_PC, align 4
  %1228 = load i32, ptr %EAX, align 4
  %1229 = load ptr, ptr %MEMORY, align 4
  %1230 = sub i32 %1228, 10
  %1231 = icmp ult i32 %1228, 10
  %1232 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1231, i32 noundef %1228, i32 noundef 10, i32 noundef %1230) #3
  %1233 = zext i1 %1232 to i8
  %1234 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1233, ptr %1234, align 1
  %1235 = trunc i32 %1230 to i8
  %1236 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1235)
  %1237 = and i8 %1236, 1
  %1238 = xor i8 %1237, 1
  %1239 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1238, ptr %1239, align 1
  %1240 = xor i32 %1230, %1228
  %1241 = xor i32 %1240, 10
  %1242 = trunc i32 %1241 to i8
  %1243 = lshr i8 %1242, 4
  %1244 = and i8 %1243, 1
  %1245 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1244, ptr %1245, align 1
  %1246 = icmp eq i32 %1228, 10
  %1247 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1246, i32 noundef %1228, i32 noundef 10, i32 noundef %1230) #3
  %1248 = zext i1 %1247 to i8
  %1249 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1248, ptr %1249, align 1
  %1250 = icmp slt i32 %1230, 0
  %1251 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1250, i32 noundef %1228, i32 noundef 10, i32 noundef %1230) #3
  %1252 = zext i1 %1251 to i8
  %1253 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1252, ptr %1253, align 1
  %1254 = xor i32 10, %1228
  %1255 = lshr i32 %1254, 31
  %1256 = lshr i32 %1240, 31
  %1257 = add nuw nsw i32 %1256, %1255
  %1258 = icmp eq i32 %1257, 2
  %1259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1258, i32 noundef %1228, i32 noundef 10, i32 noundef %1230) #3
  %1260 = zext i1 %1259 to i8
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1260, ptr %1261, align 1
  store ptr %1229, ptr %MEMORY, align 4
  br label %1596

1262:                                             ; preds = %1210
  %1263 = load i32, ptr %NEXT_PC, align 4
  store i32 %1263, ptr %PC, align 4
  %1264 = add i32 %1263, 3
  store i32 %1264, ptr %NEXT_PC, align 4
  %1265 = load ptr, ptr %MEMORY, align 4
  %1266 = load float, ptr %XMM7, align 1
  %1267 = load float, ptr %XMM3, align 1
  %1268 = fcmp uno float %1266, %1267
  br i1 %1268, label %1269, label %1281

1269:                                             ; preds = %1262
  %1270 = fadd float %1266, %1267
  %1271 = bitcast float %1270 to i32
  %1272 = and i32 %1271, 2143289344
  %1273 = icmp eq i32 %1272, 2139095040
  %1274 = and i32 %1271, 4194303
  %1275 = icmp ne i32 %1274, 0
  %1276 = and i1 %1273, %1275
  br i1 %1276, label %1277, label %1287

1277:                                             ; preds = %1269
  %1278 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1279 = load i32, ptr %1278, align 8
  %1280 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1279, ptr noundef %1265) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit15

1281:                                             ; preds = %1262
  %1282 = fcmp ogt float %1266, %1267
  br i1 %1282, label %1287, label %1283

1283:                                             ; preds = %1281
  %1284 = fcmp olt float %1266, %1267
  br i1 %1284, label %1287, label %1285

1285:                                             ; preds = %1283
  %1286 = fcmp oeq float %1266, %1267
  br i1 %1286, label %1287, label %1294

1287:                                             ; preds = %1285, %1283, %1281, %1269
  %1288 = phi i8 [ 1, %1269 ], [ 0, %1281 ], [ 0, %1283 ], [ 1, %1285 ]
  %1289 = phi i8 [ 1, %1269 ], [ 0, %1281 ], [ 0, %1283 ], [ 0, %1285 ]
  %1290 = phi i8 [ 1, %1269 ], [ 0, %1281 ], [ 1, %1283 ], [ 0, %1285 ]
  %1291 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1288, ptr %1291, align 1
  %1292 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1289, ptr %1292, align 1
  %1293 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1290, ptr %1293, align 1
  br label %1294

1294:                                             ; preds = %1287, %1285
  %1295 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1295, align 1
  %1296 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1296, align 1
  %1297 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1297, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit15

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit15: ; preds = %1294, %1277
  %1298 = phi ptr [ %1280, %1277 ], [ %1265, %1294 ]
  store ptr %1298, ptr %MEMORY, align 4
  br label %1299

1299:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit15
  %1300 = load i32, ptr %NEXT_PC, align 4
  store i32 %1300, ptr %PC, align 4
  %1301 = add i32 %1300, 6
  store i32 %1301, ptr %NEXT_PC, align 4
  %1302 = load i32, ptr %NEXT_PC, align 4
  %1303 = add i32 %1302, 207
  %1304 = load i32, ptr %NEXT_PC, align 4
  %1305 = load ptr, ptr %MEMORY, align 4
  %1306 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1307 = load i8, ptr %1306, align 1
  %1308 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1309 = load i8, ptr %1308, align 1
  %1310 = or i8 %1309, %1307
  %1311 = icmp ne i8 %1310, 0
  %1312 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1311) #4
  %1313 = zext i1 %1312 to i8
  store i8 %1313, ptr %BRANCH_TAKEN, align 1
  %1314 = select i1 %1312, i32 %1303, i32 %1304
  store i32 %1314, ptr %NEXT_PC, align 4
  store ptr %1305, ptr %MEMORY, align 4
  %1315 = load i8, ptr %BRANCH_TAKEN, align 1
  %1316 = icmp eq i8 %1315, 1
  br i1 %1316, label %1317, label %1326

1317:                                             ; preds = %2291, %2236, %2184, %2115, %2060, %1740, %1685, %1496, %1363, %1299
  %1318 = load i32, ptr %NEXT_PC, align 4
  store i32 %1318, ptr %PC, align 4
  %1319 = add i32 %1318, 3
  store i32 %1319, ptr %NEXT_PC, align 4
  %1320 = load i32, ptr %EBP, align 4
  %1321 = load i32, ptr %SSBASE, align 4
  %1322 = add i32 %1320, 8
  %1323 = add i32 %1322, %1321
  %1324 = load ptr, ptr %MEMORY, align 4
  %1325 = call noundef i32 @__remill_read_memory_32(ptr noundef %1324, i32 noundef %1323) #3
  store i32 %1325, ptr %EAX, align 4
  store ptr %1324, ptr %MEMORY, align 4
  br label %2496

1326:                                             ; preds = %1299
  %1327 = load i32, ptr %NEXT_PC, align 4
  store i32 %1327, ptr %PC, align 4
  %1328 = add i32 %1327, 3
  store i32 %1328, ptr %NEXT_PC, align 4
  %1329 = load ptr, ptr %MEMORY, align 4
  %1330 = load float, ptr %XMM4, align 1
  %1331 = load float, ptr %XMM2, align 1
  %1332 = fcmp uno float %1330, %1331
  br i1 %1332, label %1333, label %1345

1333:                                             ; preds = %1326
  %1334 = fadd float %1330, %1331
  %1335 = bitcast float %1334 to i32
  %1336 = and i32 %1335, 2143289344
  %1337 = icmp eq i32 %1336, 2139095040
  %1338 = and i32 %1335, 4194303
  %1339 = icmp ne i32 %1338, 0
  %1340 = and i1 %1337, %1339
  br i1 %1340, label %1341, label %1351

1341:                                             ; preds = %1333
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1343 = load i32, ptr %1342, align 8
  %1344 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1343, ptr noundef %1329) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

1345:                                             ; preds = %1326
  %1346 = fcmp ogt float %1330, %1331
  br i1 %1346, label %1351, label %1347

1347:                                             ; preds = %1345
  %1348 = fcmp olt float %1330, %1331
  br i1 %1348, label %1351, label %1349

1349:                                             ; preds = %1347
  %1350 = fcmp oeq float %1330, %1331
  br i1 %1350, label %1351, label %1358

1351:                                             ; preds = %1349, %1347, %1345, %1333
  %1352 = phi i8 [ 1, %1333 ], [ 0, %1345 ], [ 0, %1347 ], [ 1, %1349 ]
  %1353 = phi i8 [ 1, %1333 ], [ 0, %1345 ], [ 0, %1347 ], [ 0, %1349 ]
  %1354 = phi i8 [ 1, %1333 ], [ 0, %1345 ], [ 1, %1347 ], [ 0, %1349 ]
  %1355 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1352, ptr %1355, align 1
  %1356 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1353, ptr %1356, align 1
  %1357 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1354, ptr %1357, align 1
  br label %1358

1358:                                             ; preds = %1351, %1349
  %1359 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1359, align 1
  %1360 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1360, align 1
  %1361 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1361, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit: ; preds = %1358, %1341
  %1362 = phi ptr [ %1344, %1341 ], [ %1329, %1358 ]
  store ptr %1362, ptr %MEMORY, align 4
  br label %1363

1363:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit
  %1364 = load i32, ptr %NEXT_PC, align 4
  store i32 %1364, ptr %PC, align 4
  %1365 = add i32 %1364, 6
  store i32 %1365, ptr %NEXT_PC, align 4
  %1366 = load i32, ptr %NEXT_PC, align 4
  %1367 = add i32 %1366, 198
  %1368 = load i32, ptr %NEXT_PC, align 4
  %1369 = load ptr, ptr %MEMORY, align 4
  %1370 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1371 = load i8, ptr %1370, align 1
  %1372 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1373 = load i8, ptr %1372, align 1
  %1374 = or i8 %1373, %1371
  %1375 = icmp ne i8 %1374, 0
  %1376 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1375) #4
  %1377 = zext i1 %1376 to i8
  store i8 %1377, ptr %BRANCH_TAKEN, align 1
  %1378 = select i1 %1376, i32 %1367, i32 %1368
  store i32 %1378, ptr %NEXT_PC, align 4
  store ptr %1369, ptr %MEMORY, align 4
  %1379 = load i8, ptr %BRANCH_TAKEN, align 1
  %1380 = icmp eq i8 %1379, 1
  br i1 %1380, label %1317, label %1381

1381:                                             ; preds = %1363
  %1382 = load i32, ptr %NEXT_PC, align 4
  store i32 %1382, ptr %PC, align 4
  %1383 = add i32 %1382, 3
  store i32 %1383, ptr %NEXT_PC, align 4
  %1384 = load ptr, ptr %MEMORY, align 4
  %1385 = load float, ptr %XMM7, align 1
  %1386 = getelementptr inbounds nuw i8, ptr %XMM7, i32 4
  %1387 = load float, ptr %1386, align 1
  %1388 = getelementptr inbounds nuw i8, ptr %XMM7, i32 8
  %1389 = load float, ptr %1388, align 1
  %1390 = getelementptr inbounds nuw i8, ptr %XMM7, i32 12
  %1391 = load float, ptr %1390, align 1
  store float %1385, ptr %XMM1, align 1
  %1392 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1387, ptr %1392, align 1
  %1393 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1389, ptr %1393, align 1
  %1394 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1391, ptr %1394, align 1
  store ptr %1384, ptr %MEMORY, align 4
  br label %1395

1395:                                             ; preds = %1381
  %1396 = load i32, ptr %NEXT_PC, align 4
  store i32 %1396, ptr %PC, align 4
  %1397 = add i32 %1396, 3
  store i32 %1397, ptr %NEXT_PC, align 4
  %1398 = load ptr, ptr %MEMORY, align 4
  %1399 = load float, ptr %XMM4, align 1
  %1400 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  %1401 = load float, ptr %1400, align 1
  %1402 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  %1403 = load float, ptr %1402, align 1
  %1404 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  %1405 = load float, ptr %1404, align 1
  store float %1399, ptr %XMM0, align 1
  %1406 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1401, ptr %1406, align 1
  %1407 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1403, ptr %1407, align 1
  %1408 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1405, ptr %1408, align 1
  store ptr %1398, ptr %MEMORY, align 4
  br label %1409

1409:                                             ; preds = %1395
  %1410 = load i32, ptr %NEXT_PC, align 4
  store i32 %1410, ptr %PC, align 4
  %1411 = add i32 %1410, 4
  store i32 %1411, ptr %NEXT_PC, align 4
  %1412 = load ptr, ptr %MEMORY, align 4
  %1413 = load float, ptr %XMM1, align 1
  %1414 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1415 = load float, ptr %1414, align 1
  %1416 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1417 = load float, ptr %1416, align 1
  %1418 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1419 = load float, ptr %1418, align 1
  %1420 = load float, ptr %XMM3, align 1
  %1421 = fsub float %1413, %1420
  store float %1421, ptr %XMM1, align 1
  %1422 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1415, ptr %1422, align 1
  %1423 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1417, ptr %1423, align 1
  %1424 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1419, ptr %1424, align 1
  store ptr %1412, ptr %MEMORY, align 4
  br label %1425

1425:                                             ; preds = %1409
  %1426 = load i32, ptr %NEXT_PC, align 4
  store i32 %1426, ptr %PC, align 4
  %1427 = add i32 %1426, 4
  store i32 %1427, ptr %NEXT_PC, align 4
  %1428 = load ptr, ptr %MEMORY, align 4
  %1429 = load float, ptr %XMM0, align 1
  %1430 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1431 = load float, ptr %1430, align 1
  %1432 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1433 = load float, ptr %1432, align 1
  %1434 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1435 = load float, ptr %1434, align 1
  %1436 = load float, ptr %XMM2, align 1
  %1437 = fsub float %1429, %1436
  store float %1437, ptr %XMM0, align 1
  %1438 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1431, ptr %1438, align 1
  %1439 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1433, ptr %1439, align 1
  %1440 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1435, ptr %1440, align 1
  store ptr %1428, ptr %MEMORY, align 4
  br label %1441

1441:                                             ; preds = %1425
  %1442 = load i32, ptr %NEXT_PC, align 4
  store i32 %1442, ptr %PC, align 4
  %1443 = add i32 %1442, 3
  store i32 %1443, ptr %NEXT_PC, align 4
  %1444 = load ptr, ptr %MEMORY, align 4
  %1445 = load float, ptr %XMM0, align 1
  %1446 = load float, ptr %XMM1, align 1
  %1447 = fcmp uno float %1445, %1446
  br i1 %1447, label %1448, label %1460

1448:                                             ; preds = %1441
  %1449 = fadd float %1445, %1446
  %1450 = bitcast float %1449 to i32
  %1451 = and i32 %1450, 2143289344
  %1452 = icmp eq i32 %1451, 2139095040
  %1453 = and i32 %1450, 4194303
  %1454 = icmp ne i32 %1453, 0
  %1455 = and i1 %1452, %1454
  br i1 %1455, label %1456, label %1466

1456:                                             ; preds = %1448
  %1457 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1458 = load i32, ptr %1457, align 8
  %1459 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1458, ptr noundef %1444) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit17

1460:                                             ; preds = %1441
  %1461 = fcmp ogt float %1445, %1446
  br i1 %1461, label %1466, label %1462

1462:                                             ; preds = %1460
  %1463 = fcmp olt float %1445, %1446
  br i1 %1463, label %1466, label %1464

1464:                                             ; preds = %1462
  %1465 = fcmp oeq float %1445, %1446
  br i1 %1465, label %1466, label %1473

1466:                                             ; preds = %1464, %1462, %1460, %1448
  %1467 = phi i8 [ 1, %1448 ], [ 0, %1460 ], [ 0, %1462 ], [ 1, %1464 ]
  %1468 = phi i8 [ 1, %1448 ], [ 0, %1460 ], [ 0, %1462 ], [ 0, %1464 ]
  %1469 = phi i8 [ 1, %1448 ], [ 0, %1460 ], [ 1, %1462 ], [ 0, %1464 ]
  %1470 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1467, ptr %1470, align 1
  %1471 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1468, ptr %1471, align 1
  %1472 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1469, ptr %1472, align 1
  br label %1473

1473:                                             ; preds = %1466, %1464
  %1474 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1474, align 1
  %1475 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1475, align 1
  %1476 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1476, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit17

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit17: ; preds = %1473, %1456
  %1477 = phi ptr [ %1459, %1456 ], [ %1444, %1473 ]
  store ptr %1477, ptr %MEMORY, align 4
  br label %1478

1478:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit17
  %1479 = load i32, ptr %NEXT_PC, align 4
  store i32 %1479, ptr %PC, align 4
  %1480 = add i32 %1479, 6
  store i32 %1480, ptr %NEXT_PC, align 4
  %1481 = load i32, ptr %NEXT_PC, align 4
  %1482 = add i32 %1481, 172
  %1483 = load i32, ptr %NEXT_PC, align 4
  %1484 = load ptr, ptr %MEMORY, align 4
  %1485 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1486 = load i8, ptr %1485, align 1
  %1487 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1488 = load i8, ptr %1487, align 1
  %1489 = or i8 %1488, %1486
  %1490 = icmp ne i8 %1489, 0
  %1491 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1490) #4
  %1492 = zext i1 %1491 to i8
  store i8 %1492, ptr %BRANCH_TAKEN, align 1
  %1493 = select i1 %1491, i32 %1482, i32 %1483
  store i32 %1493, ptr %NEXT_PC, align 4
  store ptr %1484, ptr %MEMORY, align 4
  %1494 = load i8, ptr %BRANCH_TAKEN, align 1
  %1495 = icmp eq i8 %1494, 1
  br i1 %1495, label %1496, label %1510

1496:                                             ; preds = %2392, %1855, %1478
  %1497 = load i32, ptr %NEXT_PC, align 4
  store i32 %1497, ptr %PC, align 4
  %1498 = add i32 %1497, 3
  store i32 %1498, ptr %NEXT_PC, align 4
  %1499 = load ptr, ptr %MEMORY, align 4
  %1500 = load float, ptr %XMM4, align 1
  %1501 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  %1502 = load float, ptr %1501, align 1
  %1503 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  %1504 = load float, ptr %1503, align 1
  %1505 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  %1506 = load float, ptr %1505, align 1
  store float %1500, ptr %XMM2, align 1
  %1507 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %1502, ptr %1507, align 1
  %1508 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %1504, ptr %1508, align 1
  %1509 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %1506, ptr %1509, align 1
  store ptr %1499, ptr %MEMORY, align 4
  br label %1317

1510:                                             ; preds = %1478
  %1511 = load i32, ptr %NEXT_PC, align 4
  store i32 %1511, ptr %PC, align 4
  %1512 = add i32 %1511, 3
  store i32 %1512, ptr %NEXT_PC, align 4
  %1513 = load i32, ptr %EBP, align 4
  %1514 = load i32, ptr %SSBASE, align 4
  %1515 = add i32 %1513, 8
  %1516 = add i32 %1515, %1514
  %1517 = load ptr, ptr %MEMORY, align 4
  %1518 = call noundef i32 @__remill_read_memory_32(ptr noundef %1517, i32 noundef %1516) #3
  store i32 %1518, ptr %EAX, align 4
  store ptr %1517, ptr %MEMORY, align 4
  br label %1519

1519:                                             ; preds = %1510
  %1520 = load i32, ptr %NEXT_PC, align 4
  store i32 %1520, ptr %PC, align 4
  %1521 = add i32 %1520, 3
  store i32 %1521, ptr %NEXT_PC, align 4
  %1522 = load ptr, ptr %MEMORY, align 4
  %1523 = load float, ptr %XMM7, align 1
  %1524 = getelementptr inbounds nuw i8, ptr %XMM7, i32 4
  %1525 = load float, ptr %1524, align 1
  %1526 = getelementptr inbounds nuw i8, ptr %XMM7, i32 8
  %1527 = load float, ptr %1526, align 1
  %1528 = getelementptr inbounds nuw i8, ptr %XMM7, i32 12
  %1529 = load float, ptr %1528, align 1
  store float %1523, ptr %XMM3, align 1
  %1530 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %1525, ptr %1530, align 1
  %1531 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %1527, ptr %1531, align 1
  %1532 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %1529, ptr %1532, align 1
  store ptr %1522, ptr %MEMORY, align 4
  br label %1533

1533:                                             ; preds = %1519
  %1534 = load i32, ptr %NEXT_PC, align 4
  store i32 %1534, ptr %PC, align 4
  %1535 = add i32 %1534, 4
  store i32 %1535, ptr %NEXT_PC, align 4
  %1536 = load i32, ptr %EAX, align 4
  %1537 = load i32, ptr %DSBASE, align 4
  %1538 = add i32 %1536, %1537
  %1539 = load ptr, ptr %MEMORY, align 4
  %1540 = load float, ptr %XMM3, align 1
  %1541 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1539, i32 noundef %1538, float noundef %1540) #3
  store ptr %1541, ptr %MEMORY, align 4
  br label %1542

1542:                                             ; preds = %1533
  %1543 = load i32, ptr %NEXT_PC, align 4
  store i32 %1543, ptr %PC, align 4
  %1544 = add i32 %1543, 5
  store i32 %1544, ptr %NEXT_PC, align 4
  %1545 = load i32, ptr %EAX, align 4
  %1546 = load i32, ptr %DSBASE, align 4
  %1547 = add i32 %1545, 4
  %1548 = add i32 %1547, %1546
  %1549 = load ptr, ptr %MEMORY, align 4
  %1550 = load float, ptr %XMM2, align 1
  %1551 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1549, i32 noundef %1548, float noundef %1550) #3
  store ptr %1551, ptr %MEMORY, align 4
  br label %1552

1552:                                             ; preds = %1542
  %1553 = load i32, ptr %NEXT_PC, align 4
  store i32 %1553, ptr %PC, align 4
  %1554 = add i32 %1553, 1
  store i32 %1554, ptr %NEXT_PC, align 4
  %1555 = load ptr, ptr %MEMORY, align 4
  %1556 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1557 = load i32, ptr %1556, align 8
  %1558 = add i32 %1557, 4
  store i32 %1558, ptr %1556, align 8
  %1559 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1560 = load i32, ptr %1559, align 8
  %1561 = add i32 %1560, %1557
  %1562 = call noundef i32 @__remill_read_memory_32(ptr noundef %1555, i32 noundef %1561) #3
  store i32 %1562, ptr %ESI, align 4
  store ptr %1555, ptr %MEMORY, align 4
  br label %1563

1563:                                             ; preds = %1552
  %1564 = load i32, ptr %NEXT_PC, align 4
  store i32 %1564, ptr %PC, align 4
  %1565 = add i32 %1564, 2
  store i32 %1565, ptr %NEXT_PC, align 4
  %1566 = load i32, ptr %EBP, align 4
  %1567 = load ptr, ptr %MEMORY, align 4
  store i32 %1566, ptr %ESP, align 4
  store ptr %1567, ptr %MEMORY, align 4
  br label %1568

1568:                                             ; preds = %1563
  %1569 = load i32, ptr %NEXT_PC, align 4
  store i32 %1569, ptr %PC, align 4
  %1570 = add i32 %1569, 1
  store i32 %1570, ptr %NEXT_PC, align 4
  %1571 = load ptr, ptr %MEMORY, align 4
  %1572 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1573 = load i32, ptr %1572, align 8
  %1574 = add i32 %1573, 4
  store i32 %1574, ptr %1572, align 8
  %1575 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1576 = load i32, ptr %1575, align 8
  %1577 = add i32 %1576, %1573
  %1578 = call noundef i32 @__remill_read_memory_32(ptr noundef %1571, i32 noundef %1577) #3
  store i32 %1578, ptr %EBP, align 4
  store ptr %1571, ptr %MEMORY, align 4
  br label %1579

1579:                                             ; preds = %1568
  %1580 = load i32, ptr %NEXT_PC, align 4
  store i32 %1580, ptr %PC, align 4
  %1581 = add i32 %1580, 3
  store i32 %1581, ptr %NEXT_PC, align 4
  %1582 = load ptr, ptr %MEMORY, align 4
  %1583 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1584 = load i32, ptr %1583, align 8
  %1585 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1586 = load i32, ptr %1585, align 8
  %1587 = add i32 %1586, %1584
  %1588 = call noundef i32 @__remill_read_memory_32(ptr noundef %1582, i32 noundef %1587) #3
  %1589 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1588, ptr %1589, align 8
  store i32 %1588, ptr %NEXT_PC, align 4
  %1590 = load i32, ptr %1583, align 8
  %1591 = add i32 24, %1590
  store i32 %1591, ptr %1583, align 8
  store ptr %1582, ptr %MEMORY, align 4
  %1592 = load i32, ptr %NEXT_PC, align 4
  store i32 %1592, ptr %PC, align 4
  %1593 = load ptr, ptr %MEMORY, align 4
  %1594 = load i32, ptr %PC, align 4
  %1595 = tail call ptr @__remill_function_return(ptr %state, i32 %1594, ptr %1593)
  ret ptr %1595

1596:                                             ; preds = %1225
  %1597 = load i32, ptr %NEXT_PC, align 4
  store i32 %1597, ptr %PC, align 4
  %1598 = add i32 %1597, 2
  store i32 %1598, ptr %NEXT_PC, align 4
  %1599 = load i32, ptr %NEXT_PC, align 4
  %1600 = add i32 %1599, 59
  %1601 = load i32, ptr %NEXT_PC, align 4
  %1602 = load ptr, ptr %MEMORY, align 4
  %1603 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1604 = load i8, ptr %1603, align 1
  %1605 = icmp eq i8 %1604, 0
  %1606 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1605) #4
  %1607 = zext i1 %1606 to i8
  store i8 %1607, ptr %BRANCH_TAKEN, align 1
  %1608 = select i1 %1606, i32 %1600, i32 %1601
  store i32 %1608, ptr %NEXT_PC, align 4
  store ptr %1602, ptr %MEMORY, align 4
  %1609 = load i8, ptr %BRANCH_TAKEN, align 1
  %1610 = icmp eq i8 %1609, 1
  br i1 %1610, label %1611, label %1648

1611:                                             ; preds = %1596
  %1612 = load i32, ptr %NEXT_PC, align 4
  store i32 %1612, ptr %PC, align 4
  %1613 = add i32 %1612, 3
  store i32 %1613, ptr %NEXT_PC, align 4
  %1614 = load i32, ptr %EAX, align 4
  %1615 = load ptr, ptr %MEMORY, align 4
  %1616 = sub i32 %1614, 11
  %1617 = icmp ult i32 %1614, 11
  %1618 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1617, i32 noundef %1614, i32 noundef 11, i32 noundef %1616) #3
  %1619 = zext i1 %1618 to i8
  %1620 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1619, ptr %1620, align 1
  %1621 = trunc i32 %1616 to i8
  %1622 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1621)
  %1623 = and i8 %1622, 1
  %1624 = xor i8 %1623, 1
  %1625 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1624, ptr %1625, align 1
  %1626 = xor i32 %1616, %1614
  %1627 = xor i32 %1626, 11
  %1628 = trunc i32 %1627 to i8
  %1629 = lshr i8 %1628, 4
  %1630 = and i8 %1629, 1
  %1631 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1630, ptr %1631, align 1
  %1632 = icmp eq i32 %1614, 11
  %1633 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1632, i32 noundef %1614, i32 noundef 11, i32 noundef %1616) #3
  %1634 = zext i1 %1633 to i8
  %1635 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1634, ptr %1635, align 1
  %1636 = icmp slt i32 %1616, 0
  %1637 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1636, i32 noundef %1614, i32 noundef 11, i32 noundef %1616) #3
  %1638 = zext i1 %1637 to i8
  %1639 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1638, ptr %1639, align 1
  %1640 = xor i32 11, %1614
  %1641 = lshr i32 %1640, 31
  %1642 = lshr i32 %1626, 31
  %1643 = add nuw nsw i32 %1642, %1641
  %1644 = icmp eq i32 %1643, 2
  %1645 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1644, i32 noundef %1614, i32 noundef 11, i32 noundef %1616) #3
  %1646 = zext i1 %1645 to i8
  %1647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1646, ptr %1647, align 1
  store ptr %1615, ptr %MEMORY, align 4
  br label %1959

1648:                                             ; preds = %1596
  %1649 = load i32, ptr %NEXT_PC, align 4
  store i32 %1649, ptr %PC, align 4
  %1650 = add i32 %1649, 3
  store i32 %1650, ptr %NEXT_PC, align 4
  %1651 = load ptr, ptr %MEMORY, align 4
  %1652 = load float, ptr %XMM3, align 1
  %1653 = load float, ptr %XMM6, align 1
  %1654 = fcmp uno float %1652, %1653
  br i1 %1654, label %1655, label %1667

1655:                                             ; preds = %1648
  %1656 = fadd float %1652, %1653
  %1657 = bitcast float %1656 to i32
  %1658 = and i32 %1657, 2143289344
  %1659 = icmp eq i32 %1658, 2139095040
  %1660 = and i32 %1657, 4194303
  %1661 = icmp ne i32 %1660, 0
  %1662 = and i1 %1659, %1661
  br i1 %1662, label %1663, label %1673

1663:                                             ; preds = %1655
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1665 = load i32, ptr %1664, align 8
  %1666 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1665, ptr noundef %1651) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit11

1667:                                             ; preds = %1648
  %1668 = fcmp ogt float %1652, %1653
  br i1 %1668, label %1673, label %1669

1669:                                             ; preds = %1667
  %1670 = fcmp olt float %1652, %1653
  br i1 %1670, label %1673, label %1671

1671:                                             ; preds = %1669
  %1672 = fcmp oeq float %1652, %1653
  br i1 %1672, label %1673, label %1680

1673:                                             ; preds = %1671, %1669, %1667, %1655
  %1674 = phi i8 [ 1, %1655 ], [ 0, %1667 ], [ 0, %1669 ], [ 1, %1671 ]
  %1675 = phi i8 [ 1, %1655 ], [ 0, %1667 ], [ 0, %1669 ], [ 0, %1671 ]
  %1676 = phi i8 [ 1, %1655 ], [ 0, %1667 ], [ 1, %1669 ], [ 0, %1671 ]
  %1677 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1674, ptr %1677, align 1
  %1678 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1675, ptr %1678, align 1
  %1679 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1676, ptr %1679, align 1
  br label %1680

1680:                                             ; preds = %1673, %1671
  %1681 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1681, align 1
  %1682 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1682, align 1
  %1683 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1683, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit11

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit11: ; preds = %1680, %1663
  %1684 = phi ptr [ %1666, %1663 ], [ %1651, %1680 ]
  store ptr %1684, ptr %MEMORY, align 4
  br label %1685

1685:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit11
  %1686 = load i32, ptr %NEXT_PC, align 4
  store i32 %1686, ptr %PC, align 4
  %1687 = add i32 %1686, 6
  store i32 %1687, ptr %NEXT_PC, align 4
  %1688 = load i32, ptr %NEXT_PC, align 4
  %1689 = add i32 %1688, 139
  %1690 = load i32, ptr %NEXT_PC, align 4
  %1691 = load ptr, ptr %MEMORY, align 4
  %1692 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1693 = load i8, ptr %1692, align 1
  %1694 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1695 = load i8, ptr %1694, align 1
  %1696 = or i8 %1695, %1693
  %1697 = icmp ne i8 %1696, 0
  %1698 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1697) #4
  %1699 = zext i1 %1698 to i8
  store i8 %1699, ptr %BRANCH_TAKEN, align 1
  %1700 = select i1 %1698, i32 %1689, i32 %1690
  store i32 %1700, ptr %NEXT_PC, align 4
  store ptr %1691, ptr %MEMORY, align 4
  %1701 = load i8, ptr %BRANCH_TAKEN, align 1
  %1702 = icmp eq i8 %1701, 1
  br i1 %1702, label %1317, label %1703

1703:                                             ; preds = %1685
  %1704 = load i32, ptr %NEXT_PC, align 4
  store i32 %1704, ptr %PC, align 4
  %1705 = add i32 %1704, 3
  store i32 %1705, ptr %NEXT_PC, align 4
  %1706 = load ptr, ptr %MEMORY, align 4
  %1707 = load float, ptr %XMM4, align 1
  %1708 = load float, ptr %XMM2, align 1
  %1709 = fcmp uno float %1707, %1708
  br i1 %1709, label %1710, label %1722

1710:                                             ; preds = %1703
  %1711 = fadd float %1707, %1708
  %1712 = bitcast float %1711 to i32
  %1713 = and i32 %1712, 2143289344
  %1714 = icmp eq i32 %1713, 2139095040
  %1715 = and i32 %1712, 4194303
  %1716 = icmp ne i32 %1715, 0
  %1717 = and i1 %1714, %1716
  br i1 %1717, label %1718, label %1728

1718:                                             ; preds = %1710
  %1719 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1720 = load i32, ptr %1719, align 8
  %1721 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1720, ptr noundef %1706) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit8

1722:                                             ; preds = %1703
  %1723 = fcmp ogt float %1707, %1708
  br i1 %1723, label %1728, label %1724

1724:                                             ; preds = %1722
  %1725 = fcmp olt float %1707, %1708
  br i1 %1725, label %1728, label %1726

1726:                                             ; preds = %1724
  %1727 = fcmp oeq float %1707, %1708
  br i1 %1727, label %1728, label %1735

1728:                                             ; preds = %1726, %1724, %1722, %1710
  %1729 = phi i8 [ 1, %1710 ], [ 0, %1722 ], [ 0, %1724 ], [ 1, %1726 ]
  %1730 = phi i8 [ 1, %1710 ], [ 0, %1722 ], [ 0, %1724 ], [ 0, %1726 ]
  %1731 = phi i8 [ 1, %1710 ], [ 0, %1722 ], [ 1, %1724 ], [ 0, %1726 ]
  %1732 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1729, ptr %1732, align 1
  %1733 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1730, ptr %1733, align 1
  %1734 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1731, ptr %1734, align 1
  br label %1735

1735:                                             ; preds = %1728, %1726
  %1736 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1736, align 1
  %1737 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1737, align 1
  %1738 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1738, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit8

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit8: ; preds = %1735, %1718
  %1739 = phi ptr [ %1721, %1718 ], [ %1706, %1735 ]
  store ptr %1739, ptr %MEMORY, align 4
  br label %1740

1740:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit8
  %1741 = load i32, ptr %NEXT_PC, align 4
  store i32 %1741, ptr %PC, align 4
  %1742 = add i32 %1741, 6
  store i32 %1742, ptr %NEXT_PC, align 4
  %1743 = load i32, ptr %NEXT_PC, align 4
  %1744 = add i32 %1743, 130
  %1745 = load i32, ptr %NEXT_PC, align 4
  %1746 = load ptr, ptr %MEMORY, align 4
  %1747 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1748 = load i8, ptr %1747, align 1
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1750 = load i8, ptr %1749, align 1
  %1751 = or i8 %1750, %1748
  %1752 = icmp ne i8 %1751, 0
  %1753 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1752) #4
  %1754 = zext i1 %1753 to i8
  store i8 %1754, ptr %BRANCH_TAKEN, align 1
  %1755 = select i1 %1753, i32 %1744, i32 %1745
  store i32 %1755, ptr %NEXT_PC, align 4
  store ptr %1746, ptr %MEMORY, align 4
  %1756 = load i8, ptr %BRANCH_TAKEN, align 1
  %1757 = icmp eq i8 %1756, 1
  br i1 %1757, label %1317, label %1758

1758:                                             ; preds = %1740
  %1759 = load i32, ptr %NEXT_PC, align 4
  store i32 %1759, ptr %PC, align 4
  %1760 = add i32 %1759, 3
  store i32 %1760, ptr %NEXT_PC, align 4
  %1761 = load ptr, ptr %MEMORY, align 4
  %1762 = load float, ptr %XMM3, align 1
  %1763 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %1764 = load float, ptr %1763, align 1
  %1765 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %1766 = load float, ptr %1765, align 1
  %1767 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %1768 = load float, ptr %1767, align 1
  store float %1762, ptr %XMM1, align 1
  %1769 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1764, ptr %1769, align 1
  %1770 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1766, ptr %1770, align 1
  %1771 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1768, ptr %1771, align 1
  store ptr %1761, ptr %MEMORY, align 4
  br label %1772

1772:                                             ; preds = %1758
  %1773 = load i32, ptr %NEXT_PC, align 4
  store i32 %1773, ptr %PC, align 4
  %1774 = add i32 %1773, 3
  store i32 %1774, ptr %NEXT_PC, align 4
  %1775 = load ptr, ptr %MEMORY, align 4
  %1776 = load float, ptr %XMM4, align 1
  %1777 = getelementptr inbounds nuw i8, ptr %XMM4, i32 4
  %1778 = load float, ptr %1777, align 1
  %1779 = getelementptr inbounds nuw i8, ptr %XMM4, i32 8
  %1780 = load float, ptr %1779, align 1
  %1781 = getelementptr inbounds nuw i8, ptr %XMM4, i32 12
  %1782 = load float, ptr %1781, align 1
  store float %1776, ptr %XMM0, align 1
  %1783 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1778, ptr %1783, align 1
  %1784 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1780, ptr %1784, align 1
  %1785 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1782, ptr %1785, align 1
  store ptr %1775, ptr %MEMORY, align 4
  br label %1786

1786:                                             ; preds = %1772
  %1787 = load i32, ptr %NEXT_PC, align 4
  store i32 %1787, ptr %PC, align 4
  %1788 = add i32 %1787, 4
  store i32 %1788, ptr %NEXT_PC, align 4
  %1789 = load ptr, ptr %MEMORY, align 4
  %1790 = load float, ptr %XMM1, align 1
  %1791 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1792 = load float, ptr %1791, align 1
  %1793 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1794 = load float, ptr %1793, align 1
  %1795 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1796 = load float, ptr %1795, align 1
  %1797 = load float, ptr %XMM6, align 1
  %1798 = fsub float %1790, %1797
  store float %1798, ptr %XMM1, align 1
  %1799 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1792, ptr %1799, align 1
  %1800 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1794, ptr %1800, align 1
  %1801 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1796, ptr %1801, align 1
  store ptr %1789, ptr %MEMORY, align 4
  br label %1802

1802:                                             ; preds = %1786
  %1803 = load i32, ptr %NEXT_PC, align 4
  store i32 %1803, ptr %PC, align 4
  %1804 = add i32 %1803, 4
  store i32 %1804, ptr %NEXT_PC, align 4
  %1805 = load ptr, ptr %MEMORY, align 4
  %1806 = load float, ptr %XMM0, align 1
  %1807 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1808 = load float, ptr %1807, align 1
  %1809 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1810 = load float, ptr %1809, align 1
  %1811 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1812 = load float, ptr %1811, align 1
  %1813 = load float, ptr %XMM2, align 1
  %1814 = fsub float %1806, %1813
  store float %1814, ptr %XMM0, align 1
  %1815 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1808, ptr %1815, align 1
  %1816 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1810, ptr %1816, align 1
  %1817 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1812, ptr %1817, align 1
  store ptr %1805, ptr %MEMORY, align 4
  br label %1818

1818:                                             ; preds = %1802
  %1819 = load i32, ptr %NEXT_PC, align 4
  store i32 %1819, ptr %PC, align 4
  %1820 = add i32 %1819, 3
  store i32 %1820, ptr %NEXT_PC, align 4
  %1821 = load ptr, ptr %MEMORY, align 4
  %1822 = load float, ptr %XMM0, align 1
  %1823 = load float, ptr %XMM1, align 1
  %1824 = fcmp uno float %1822, %1823
  br i1 %1824, label %1825, label %1837

1825:                                             ; preds = %1818
  %1826 = fadd float %1822, %1823
  %1827 = bitcast float %1826 to i32
  %1828 = and i32 %1827, 2143289344
  %1829 = icmp eq i32 %1828, 2139095040
  %1830 = and i32 %1827, 4194303
  %1831 = icmp ne i32 %1830, 0
  %1832 = and i1 %1829, %1831
  br i1 %1832, label %1833, label %1843

1833:                                             ; preds = %1825
  %1834 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %1835 = load i32, ptr %1834, align 8
  %1836 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1835, ptr noundef %1821) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit10

1837:                                             ; preds = %1818
  %1838 = fcmp ogt float %1822, %1823
  br i1 %1838, label %1843, label %1839

1839:                                             ; preds = %1837
  %1840 = fcmp olt float %1822, %1823
  br i1 %1840, label %1843, label %1841

1841:                                             ; preds = %1839
  %1842 = fcmp oeq float %1822, %1823
  br i1 %1842, label %1843, label %1850

1843:                                             ; preds = %1841, %1839, %1837, %1825
  %1844 = phi i8 [ 1, %1825 ], [ 0, %1837 ], [ 0, %1839 ], [ 1, %1841 ]
  %1845 = phi i8 [ 1, %1825 ], [ 0, %1837 ], [ 0, %1839 ], [ 0, %1841 ]
  %1846 = phi i8 [ 1, %1825 ], [ 0, %1837 ], [ 1, %1839 ], [ 0, %1841 ]
  %1847 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1844, ptr %1847, align 1
  %1848 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1845, ptr %1848, align 1
  %1849 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1846, ptr %1849, align 1
  br label %1850

1850:                                             ; preds = %1843, %1841
  %1851 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1851, align 1
  %1852 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1852, align 1
  %1853 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1853, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit10

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit10: ; preds = %1850, %1833
  %1854 = phi ptr [ %1836, %1833 ], [ %1821, %1850 ]
  store ptr %1854, ptr %MEMORY, align 4
  br label %1855

1855:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit10
  %1856 = load i32, ptr %NEXT_PC, align 4
  store i32 %1856, ptr %PC, align 4
  %1857 = add i32 %1856, 2
  store i32 %1857, ptr %NEXT_PC, align 4
  %1858 = load i32, ptr %NEXT_PC, align 4
  %1859 = add i32 %1858, 108
  %1860 = load i32, ptr %NEXT_PC, align 4
  %1861 = load ptr, ptr %MEMORY, align 4
  %1862 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1863 = load i8, ptr %1862, align 1
  %1864 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1865 = load i8, ptr %1864, align 1
  %1866 = or i8 %1865, %1863
  %1867 = icmp ne i8 %1866, 0
  %1868 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %1867) #4
  %1869 = zext i1 %1868 to i8
  store i8 %1869, ptr %BRANCH_TAKEN, align 1
  %1870 = select i1 %1868, i32 %1859, i32 %1860
  store i32 %1870, ptr %NEXT_PC, align 4
  store ptr %1861, ptr %MEMORY, align 4
  %1871 = load i8, ptr %BRANCH_TAKEN, align 1
  %1872 = icmp eq i8 %1871, 1
  br i1 %1872, label %1496, label %1873

1873:                                             ; preds = %1855
  %1874 = load i32, ptr %NEXT_PC, align 4
  store i32 %1874, ptr %PC, align 4
  %1875 = add i32 %1874, 3
  store i32 %1875, ptr %NEXT_PC, align 4
  %1876 = load i32, ptr %EBP, align 4
  %1877 = load i32, ptr %SSBASE, align 4
  %1878 = add i32 %1876, 8
  %1879 = add i32 %1878, %1877
  %1880 = load ptr, ptr %MEMORY, align 4
  %1881 = call noundef i32 @__remill_read_memory_32(ptr noundef %1880, i32 noundef %1879) #3
  store i32 %1881, ptr %EAX, align 4
  store ptr %1880, ptr %MEMORY, align 4
  br label %1882

1882:                                             ; preds = %1873
  %1883 = load i32, ptr %NEXT_PC, align 4
  store i32 %1883, ptr %PC, align 4
  %1884 = add i32 %1883, 3
  store i32 %1884, ptr %NEXT_PC, align 4
  %1885 = load ptr, ptr %MEMORY, align 4
  %1886 = load float, ptr %XMM6, align 1
  %1887 = getelementptr inbounds nuw i8, ptr %XMM6, i32 4
  %1888 = load float, ptr %1887, align 1
  %1889 = getelementptr inbounds nuw i8, ptr %XMM6, i32 8
  %1890 = load float, ptr %1889, align 1
  %1891 = getelementptr inbounds nuw i8, ptr %XMM6, i32 12
  %1892 = load float, ptr %1891, align 1
  store float %1886, ptr %XMM3, align 1
  %1893 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %1888, ptr %1893, align 1
  %1894 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %1890, ptr %1894, align 1
  %1895 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %1892, ptr %1895, align 1
  store ptr %1885, ptr %MEMORY, align 4
  br label %1896

1896:                                             ; preds = %1882
  %1897 = load i32, ptr %NEXT_PC, align 4
  store i32 %1897, ptr %PC, align 4
  %1898 = add i32 %1897, 4
  store i32 %1898, ptr %NEXT_PC, align 4
  %1899 = load i32, ptr %EAX, align 4
  %1900 = load i32, ptr %DSBASE, align 4
  %1901 = add i32 %1899, %1900
  %1902 = load ptr, ptr %MEMORY, align 4
  %1903 = load float, ptr %XMM3, align 1
  %1904 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1902, i32 noundef %1901, float noundef %1903) #3
  store ptr %1904, ptr %MEMORY, align 4
  br label %1905

1905:                                             ; preds = %1896
  %1906 = load i32, ptr %NEXT_PC, align 4
  store i32 %1906, ptr %PC, align 4
  %1907 = add i32 %1906, 5
  store i32 %1907, ptr %NEXT_PC, align 4
  %1908 = load i32, ptr %EAX, align 4
  %1909 = load i32, ptr %DSBASE, align 4
  %1910 = add i32 %1908, 4
  %1911 = add i32 %1910, %1909
  %1912 = load ptr, ptr %MEMORY, align 4
  %1913 = load float, ptr %XMM2, align 1
  %1914 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1912, i32 noundef %1911, float noundef %1913) #3
  store ptr %1914, ptr %MEMORY, align 4
  br label %1915

1915:                                             ; preds = %1905
  %1916 = load i32, ptr %NEXT_PC, align 4
  store i32 %1916, ptr %PC, align 4
  %1917 = add i32 %1916, 1
  store i32 %1917, ptr %NEXT_PC, align 4
  %1918 = load ptr, ptr %MEMORY, align 4
  %1919 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1920 = load i32, ptr %1919, align 8
  %1921 = add i32 %1920, 4
  store i32 %1921, ptr %1919, align 8
  %1922 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1923 = load i32, ptr %1922, align 8
  %1924 = add i32 %1923, %1920
  %1925 = call noundef i32 @__remill_read_memory_32(ptr noundef %1918, i32 noundef %1924) #3
  store i32 %1925, ptr %ESI, align 4
  store ptr %1918, ptr %MEMORY, align 4
  br label %1926

1926:                                             ; preds = %1915
  %1927 = load i32, ptr %NEXT_PC, align 4
  store i32 %1927, ptr %PC, align 4
  %1928 = add i32 %1927, 2
  store i32 %1928, ptr %NEXT_PC, align 4
  %1929 = load i32, ptr %EBP, align 4
  %1930 = load ptr, ptr %MEMORY, align 4
  store i32 %1929, ptr %ESP, align 4
  store ptr %1930, ptr %MEMORY, align 4
  br label %1931

1931:                                             ; preds = %1926
  %1932 = load i32, ptr %NEXT_PC, align 4
  store i32 %1932, ptr %PC, align 4
  %1933 = add i32 %1932, 1
  store i32 %1933, ptr %NEXT_PC, align 4
  %1934 = load ptr, ptr %MEMORY, align 4
  %1935 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1936 = load i32, ptr %1935, align 8
  %1937 = add i32 %1936, 4
  store i32 %1937, ptr %1935, align 8
  %1938 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1939 = load i32, ptr %1938, align 8
  %1940 = add i32 %1939, %1936
  %1941 = call noundef i32 @__remill_read_memory_32(ptr noundef %1934, i32 noundef %1940) #3
  store i32 %1941, ptr %EBP, align 4
  store ptr %1934, ptr %MEMORY, align 4
  br label %1942

1942:                                             ; preds = %1931
  %1943 = load i32, ptr %NEXT_PC, align 4
  store i32 %1943, ptr %PC, align 4
  %1944 = add i32 %1943, 3
  store i32 %1944, ptr %NEXT_PC, align 4
  %1945 = load ptr, ptr %MEMORY, align 4
  %1946 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1947 = load i32, ptr %1946, align 8
  %1948 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1949 = load i32, ptr %1948, align 8
  %1950 = add i32 %1949, %1947
  %1951 = call noundef i32 @__remill_read_memory_32(ptr noundef %1945, i32 noundef %1950) #3
  %1952 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1951, ptr %1952, align 8
  store i32 %1951, ptr %NEXT_PC, align 4
  %1953 = load i32, ptr %1946, align 8
  %1954 = add i32 24, %1953
  store i32 %1954, ptr %1946, align 8
  store ptr %1945, ptr %MEMORY, align 4
  %1955 = load i32, ptr %NEXT_PC, align 4
  store i32 %1955, ptr %PC, align 4
  %1956 = load ptr, ptr %MEMORY, align 4
  %1957 = load i32, ptr %PC, align 4
  %1958 = tail call ptr @__remill_function_return(ptr %state, i32 %1957, ptr %1956)
  ret ptr %1958

1959:                                             ; preds = %1611
  %1960 = load i32, ptr %NEXT_PC, align 4
  store i32 %1960, ptr %PC, align 4
  %1961 = add i32 %1960, 2
  store i32 %1961, ptr %NEXT_PC, align 4
  %1962 = load i32, ptr %NEXT_PC, align 4
  %1963 = add i32 %1962, 25
  %1964 = load i32, ptr %NEXT_PC, align 4
  %1965 = load ptr, ptr %MEMORY, align 4
  %1966 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1967 = load i8, ptr %1966, align 1
  %1968 = icmp eq i8 %1967, 0
  %1969 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1968) #4
  %1970 = zext i1 %1969 to i8
  store i8 %1970, ptr %BRANCH_TAKEN, align 1
  %1971 = select i1 %1969, i32 %1963, i32 %1964
  store i32 %1971, ptr %NEXT_PC, align 4
  store ptr %1965, ptr %MEMORY, align 4
  %1972 = load i8, ptr %BRANCH_TAKEN, align 1
  %1973 = icmp eq i8 %1972, 1
  br i1 %1973, label %1974, label %2011

1974:                                             ; preds = %1959
  %1975 = load i32, ptr %NEXT_PC, align 4
  store i32 %1975, ptr %PC, align 4
  %1976 = add i32 %1975, 3
  store i32 %1976, ptr %NEXT_PC, align 4
  %1977 = load i32, ptr %EAX, align 4
  %1978 = load ptr, ptr %MEMORY, align 4
  %1979 = sub i32 %1977, 12
  %1980 = icmp ult i32 %1977, 12
  %1981 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1980, i32 noundef %1977, i32 noundef 12, i32 noundef %1979) #3
  %1982 = zext i1 %1981 to i8
  %1983 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1982, ptr %1983, align 1
  %1984 = trunc i32 %1979 to i8
  %1985 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1984)
  %1986 = and i8 %1985, 1
  %1987 = xor i8 %1986, 1
  %1988 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1987, ptr %1988, align 1
  %1989 = xor i32 %1979, %1977
  %1990 = xor i32 %1989, 12
  %1991 = trunc i32 %1990 to i8
  %1992 = lshr i8 %1991, 4
  %1993 = and i8 %1992, 1
  %1994 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1993, ptr %1994, align 1
  %1995 = icmp eq i32 %1977, 12
  %1996 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1995, i32 noundef %1977, i32 noundef 12, i32 noundef %1979) #3
  %1997 = zext i1 %1996 to i8
  %1998 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1997, ptr %1998, align 1
  %1999 = icmp slt i32 %1979, 0
  %2000 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1999, i32 noundef %1977, i32 noundef 12, i32 noundef %1979) #3
  %2001 = zext i1 %2000 to i8
  %2002 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2001, ptr %2002, align 1
  %2003 = xor i32 12, %1977
  %2004 = lshr i32 %2003, 31
  %2005 = lshr i32 %1989, 31
  %2006 = add nuw nsw i32 %2005, %2004
  %2007 = icmp eq i32 %2006, 2
  %2008 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2007, i32 noundef %1977, i32 noundef 12, i32 noundef %1979) #3
  %2009 = zext i1 %2008 to i8
  %2010 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2009, ptr %2010, align 1
  store ptr %1978, ptr %MEMORY, align 4
  br label %2184

2011:                                             ; preds = %1959
  %2012 = load i32, ptr %NEXT_PC, align 4
  store i32 %2012, ptr %PC, align 4
  %2013 = add i32 %2012, 6
  store i32 %2013, ptr %NEXT_PC, align 4
  %2014 = load i32, ptr %ESP, align 4
  %2015 = load i32, ptr %SSBASE, align 4
  %2016 = add i32 %2014, 20
  %2017 = add i32 %2016, %2015
  %2018 = load ptr, ptr %MEMORY, align 4
  %2019 = call float @__remill_read_memory_f32(ptr noundef %2018, i32 noundef %2017) #3
  store float %2019, ptr %XMM5, align 1
  %2020 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float 0.000000e+00, ptr %2020, align 1
  %2021 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float 0.000000e+00, ptr %2021, align 1
  %2022 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float 0.000000e+00, ptr %2022, align 1
  store ptr %2018, ptr %MEMORY, align 4
  br label %2023

2023:                                             ; preds = %2011
  %2024 = load i32, ptr %NEXT_PC, align 4
  store i32 %2024, ptr %PC, align 4
  %2025 = add i32 %2024, 3
  store i32 %2025, ptr %NEXT_PC, align 4
  %2026 = load ptr, ptr %MEMORY, align 4
  %2027 = load float, ptr %XMM5, align 1
  %2028 = load float, ptr %XMM3, align 1
  %2029 = fcmp uno float %2027, %2028
  br i1 %2029, label %2030, label %2042

2030:                                             ; preds = %2023
  %2031 = fadd float %2027, %2028
  %2032 = bitcast float %2031 to i32
  %2033 = and i32 %2032, 2143289344
  %2034 = icmp eq i32 %2033, 2139095040
  %2035 = and i32 %2032, 4194303
  %2036 = icmp ne i32 %2035, 0
  %2037 = and i1 %2034, %2036
  br i1 %2037, label %2038, label %2048

2038:                                             ; preds = %2030
  %2039 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2040 = load i32, ptr %2039, align 8
  %2041 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2040, ptr noundef %2026) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit7

2042:                                             ; preds = %2023
  %2043 = fcmp ogt float %2027, %2028
  br i1 %2043, label %2048, label %2044

2044:                                             ; preds = %2042
  %2045 = fcmp olt float %2027, %2028
  br i1 %2045, label %2048, label %2046

2046:                                             ; preds = %2044
  %2047 = fcmp oeq float %2027, %2028
  br i1 %2047, label %2048, label %2055

2048:                                             ; preds = %2046, %2044, %2042, %2030
  %2049 = phi i8 [ 1, %2030 ], [ 0, %2042 ], [ 0, %2044 ], [ 1, %2046 ]
  %2050 = phi i8 [ 1, %2030 ], [ 0, %2042 ], [ 0, %2044 ], [ 0, %2046 ]
  %2051 = phi i8 [ 1, %2030 ], [ 0, %2042 ], [ 1, %2044 ], [ 0, %2046 ]
  %2052 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2049, ptr %2052, align 1
  %2053 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2050, ptr %2053, align 1
  %2054 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2051, ptr %2054, align 1
  br label %2055

2055:                                             ; preds = %2048, %2046
  %2056 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2056, align 1
  %2057 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2057, align 1
  %2058 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2058, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit7

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit7: ; preds = %2055, %2038
  %2059 = phi ptr [ %2041, %2038 ], [ %2026, %2055 ]
  store ptr %2059, ptr %MEMORY, align 4
  br label %2060

2060:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit7
  %2061 = load i32, ptr %NEXT_PC, align 4
  store i32 %2061, ptr %PC, align 4
  %2062 = add i32 %2061, 2
  store i32 %2062, ptr %NEXT_PC, align 4
  %2063 = load i32, ptr %NEXT_PC, align 4
  %2064 = add i32 %2063, 73
  %2065 = load i32, ptr %NEXT_PC, align 4
  %2066 = load ptr, ptr %MEMORY, align 4
  %2067 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2068 = load i8, ptr %2067, align 1
  %2069 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2070 = load i8, ptr %2069, align 1
  %2071 = or i8 %2070, %2068
  %2072 = icmp ne i8 %2071, 0
  %2073 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2072) #4
  %2074 = zext i1 %2073 to i8
  store i8 %2074, ptr %BRANCH_TAKEN, align 1
  %2075 = select i1 %2073, i32 %2064, i32 %2065
  store i32 %2075, ptr %NEXT_PC, align 4
  store ptr %2066, ptr %MEMORY, align 4
  %2076 = load i8, ptr %BRANCH_TAKEN, align 1
  %2077 = icmp eq i8 %2076, 1
  br i1 %2077, label %1317, label %2078

2078:                                             ; preds = %2060
  %2079 = load i32, ptr %NEXT_PC, align 4
  store i32 %2079, ptr %PC, align 4
  %2080 = add i32 %2079, 3
  store i32 %2080, ptr %NEXT_PC, align 4
  %2081 = load ptr, ptr %MEMORY, align 4
  %2082 = load float, ptr %XMM2, align 1
  %2083 = load float, ptr %XMM4, align 1
  %2084 = fcmp uno float %2082, %2083
  br i1 %2084, label %2085, label %2097

2085:                                             ; preds = %2078
  %2086 = fadd float %2082, %2083
  %2087 = bitcast float %2086 to i32
  %2088 = and i32 %2087, 2143289344
  %2089 = icmp eq i32 %2088, 2139095040
  %2090 = and i32 %2087, 4194303
  %2091 = icmp ne i32 %2090, 0
  %2092 = and i1 %2089, %2091
  br i1 %2092, label %2093, label %2103

2093:                                             ; preds = %2085
  %2094 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2095 = load i32, ptr %2094, align 8
  %2096 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2095, ptr noundef %2081) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit16

2097:                                             ; preds = %2078
  %2098 = fcmp ogt float %2082, %2083
  br i1 %2098, label %2103, label %2099

2099:                                             ; preds = %2097
  %2100 = fcmp olt float %2082, %2083
  br i1 %2100, label %2103, label %2101

2101:                                             ; preds = %2099
  %2102 = fcmp oeq float %2082, %2083
  br i1 %2102, label %2103, label %2110

2103:                                             ; preds = %2101, %2099, %2097, %2085
  %2104 = phi i8 [ 1, %2085 ], [ 0, %2097 ], [ 0, %2099 ], [ 1, %2101 ]
  %2105 = phi i8 [ 1, %2085 ], [ 0, %2097 ], [ 0, %2099 ], [ 0, %2101 ]
  %2106 = phi i8 [ 1, %2085 ], [ 0, %2097 ], [ 1, %2099 ], [ 0, %2101 ]
  %2107 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2104, ptr %2107, align 1
  %2108 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2105, ptr %2108, align 1
  %2109 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2106, ptr %2109, align 1
  br label %2110

2110:                                             ; preds = %2103, %2101
  %2111 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2111, align 1
  %2112 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2112, align 1
  %2113 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2113, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit16

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit16: ; preds = %2110, %2093
  %2114 = phi ptr [ %2096, %2093 ], [ %2081, %2110 ]
  store ptr %2114, ptr %MEMORY, align 4
  br label %2115

2115:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit16
  %2116 = load i32, ptr %NEXT_PC, align 4
  store i32 %2116, ptr %PC, align 4
  %2117 = add i32 %2116, 2
  store i32 %2117, ptr %NEXT_PC, align 4
  %2118 = load i32, ptr %NEXT_PC, align 4
  %2119 = add i32 %2118, 68
  %2120 = load i32, ptr %NEXT_PC, align 4
  %2121 = load ptr, ptr %MEMORY, align 4
  %2122 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2123 = load i8, ptr %2122, align 1
  %2124 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2125 = load i8, ptr %2124, align 1
  %2126 = or i8 %2125, %2123
  %2127 = icmp ne i8 %2126, 0
  %2128 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2127) #4
  %2129 = zext i1 %2128 to i8
  store i8 %2129, ptr %BRANCH_TAKEN, align 1
  %2130 = select i1 %2128, i32 %2119, i32 %2120
  store i32 %2130, ptr %NEXT_PC, align 4
  store ptr %2121, ptr %MEMORY, align 4
  %2131 = load i8, ptr %BRANCH_TAKEN, align 1
  %2132 = icmp eq i8 %2131, 1
  br i1 %2132, label %1317, label %2133

2133:                                             ; preds = %2115
  %2134 = load i32, ptr %NEXT_PC, align 4
  store i32 %2134, ptr %PC, align 4
  %2135 = add i32 %2134, 3
  store i32 %2135, ptr %NEXT_PC, align 4
  %2136 = load ptr, ptr %MEMORY, align 4
  %2137 = load float, ptr %XMM5, align 1
  %2138 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %2139 = load float, ptr %2138, align 1
  %2140 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %2141 = load float, ptr %2140, align 1
  %2142 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %2143 = load float, ptr %2142, align 1
  store float %2137, ptr %XMM1, align 1
  %2144 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2139, ptr %2144, align 1
  %2145 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2141, ptr %2145, align 1
  %2146 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2143, ptr %2146, align 1
  store ptr %2136, ptr %MEMORY, align 4
  br label %2147

2147:                                             ; preds = %2133
  %2148 = load i32, ptr %NEXT_PC, align 4
  store i32 %2148, ptr %PC, align 4
  %2149 = add i32 %2148, 4
  store i32 %2149, ptr %NEXT_PC, align 4
  %2150 = load ptr, ptr %MEMORY, align 4
  %2151 = load float, ptr %XMM1, align 1
  %2152 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2153 = load float, ptr %2152, align 1
  %2154 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2155 = load float, ptr %2154, align 1
  %2156 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2157 = load float, ptr %2156, align 1
  %2158 = load float, ptr %XMM3, align 1
  %2159 = fsub float %2151, %2158
  store float %2159, ptr %XMM1, align 1
  %2160 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2153, ptr %2160, align 1
  %2161 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2155, ptr %2161, align 1
  %2162 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2157, ptr %2162, align 1
  store ptr %2150, ptr %MEMORY, align 4
  br label %2163

2163:                                             ; preds = %2147
  %2164 = load i32, ptr %NEXT_PC, align 4
  store i32 %2164, ptr %PC, align 4
  %2165 = add i32 %2164, 2
  store i32 %2165, ptr %NEXT_PC, align 4
  %2166 = load i32, ptr %NEXT_PC, align 4
  %2167 = add i32 %2166, 22
  %2168 = load ptr, ptr %MEMORY, align 4
  %2169 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2167, ptr %2169, align 8
  store i32 %2167, ptr %NEXT_PC, align 4
  store ptr %2168, ptr %MEMORY, align 4
  br label %2170

2170:                                             ; preds = %2323, %2163
  %2171 = load i32, ptr %NEXT_PC, align 4
  store i32 %2171, ptr %PC, align 4
  %2172 = add i32 %2171, 3
  store i32 %2172, ptr %NEXT_PC, align 4
  %2173 = load ptr, ptr %MEMORY, align 4
  %2174 = load float, ptr %XMM2, align 1
  %2175 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %2176 = load float, ptr %2175, align 1
  %2177 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %2178 = load float, ptr %2177, align 1
  %2179 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %2180 = load float, ptr %2179, align 1
  store float %2174, ptr %XMM0, align 1
  %2181 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2176, ptr %2181, align 1
  %2182 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2178, ptr %2182, align 1
  %2183 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2180, ptr %2183, align 1
  store ptr %2173, ptr %MEMORY, align 4
  br label %2339

2184:                                             ; preds = %1974
  %2185 = load i32, ptr %NEXT_PC, align 4
  store i32 %2185, ptr %PC, align 4
  %2186 = add i32 %2185, 2
  store i32 %2186, ptr %NEXT_PC, align 4
  %2187 = load i32, ptr %NEXT_PC, align 4
  %2188 = add i32 %2187, 54
  %2189 = load i32, ptr %NEXT_PC, align 4
  %2190 = load ptr, ptr %MEMORY, align 4
  %2191 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2192 = load i8, ptr %2191, align 1
  %2193 = icmp eq i8 %2192, 0
  %2194 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2193) #4
  %2195 = zext i1 %2194 to i8
  store i8 %2195, ptr %BRANCH_TAKEN, align 1
  %2196 = select i1 %2194, i32 %2188, i32 %2189
  store i32 %2196, ptr %NEXT_PC, align 4
  store ptr %2190, ptr %MEMORY, align 4
  %2197 = load i8, ptr %BRANCH_TAKEN, align 1
  %2198 = icmp eq i8 %2197, 1
  br i1 %2198, label %1317, label %2199

2199:                                             ; preds = %2184
  %2200 = load i32, ptr %NEXT_PC, align 4
  store i32 %2200, ptr %PC, align 4
  %2201 = add i32 %2200, 3
  store i32 %2201, ptr %NEXT_PC, align 4
  %2202 = load ptr, ptr %MEMORY, align 4
  %2203 = load float, ptr %XMM3, align 1
  %2204 = load float, ptr %XMM5, align 1
  %2205 = fcmp uno float %2203, %2204
  br i1 %2205, label %2206, label %2218

2206:                                             ; preds = %2199
  %2207 = fadd float %2203, %2204
  %2208 = bitcast float %2207 to i32
  %2209 = and i32 %2208, 2143289344
  %2210 = icmp eq i32 %2209, 2139095040
  %2211 = and i32 %2208, 4194303
  %2212 = icmp ne i32 %2211, 0
  %2213 = and i1 %2210, %2212
  br i1 %2213, label %2214, label %2224

2214:                                             ; preds = %2206
  %2215 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2216 = load i32, ptr %2215, align 8
  %2217 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2216, ptr noundef %2202) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit14

2218:                                             ; preds = %2199
  %2219 = fcmp ogt float %2203, %2204
  br i1 %2219, label %2224, label %2220

2220:                                             ; preds = %2218
  %2221 = fcmp olt float %2203, %2204
  br i1 %2221, label %2224, label %2222

2222:                                             ; preds = %2220
  %2223 = fcmp oeq float %2203, %2204
  br i1 %2223, label %2224, label %2231

2224:                                             ; preds = %2222, %2220, %2218, %2206
  %2225 = phi i8 [ 1, %2206 ], [ 0, %2218 ], [ 0, %2220 ], [ 1, %2222 ]
  %2226 = phi i8 [ 1, %2206 ], [ 0, %2218 ], [ 0, %2220 ], [ 0, %2222 ]
  %2227 = phi i8 [ 1, %2206 ], [ 0, %2218 ], [ 1, %2220 ], [ 0, %2222 ]
  %2228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2225, ptr %2228, align 1
  %2229 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2226, ptr %2229, align 1
  %2230 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2227, ptr %2230, align 1
  br label %2231

2231:                                             ; preds = %2224, %2222
  %2232 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2232, align 1
  %2233 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2233, align 1
  %2234 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2234, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit14

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit14: ; preds = %2231, %2214
  %2235 = phi ptr [ %2217, %2214 ], [ %2202, %2231 ]
  store ptr %2235, ptr %MEMORY, align 4
  br label %2236

2236:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit14
  %2237 = load i32, ptr %NEXT_PC, align 4
  store i32 %2237, ptr %PC, align 4
  %2238 = add i32 %2237, 2
  store i32 %2238, ptr %NEXT_PC, align 4
  %2239 = load i32, ptr %NEXT_PC, align 4
  %2240 = add i32 %2239, 49
  %2241 = load i32, ptr %NEXT_PC, align 4
  %2242 = load ptr, ptr %MEMORY, align 4
  %2243 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2244 = load i8, ptr %2243, align 1
  %2245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2246 = load i8, ptr %2245, align 1
  %2247 = or i8 %2246, %2244
  %2248 = icmp ne i8 %2247, 0
  %2249 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2248) #4
  %2250 = zext i1 %2249 to i8
  store i8 %2250, ptr %BRANCH_TAKEN, align 1
  %2251 = select i1 %2249, i32 %2240, i32 %2241
  store i32 %2251, ptr %NEXT_PC, align 4
  store ptr %2242, ptr %MEMORY, align 4
  %2252 = load i8, ptr %BRANCH_TAKEN, align 1
  %2253 = icmp eq i8 %2252, 1
  br i1 %2253, label %1317, label %2254

2254:                                             ; preds = %2236
  %2255 = load i32, ptr %NEXT_PC, align 4
  store i32 %2255, ptr %PC, align 4
  %2256 = add i32 %2255, 3
  store i32 %2256, ptr %NEXT_PC, align 4
  %2257 = load ptr, ptr %MEMORY, align 4
  %2258 = load float, ptr %XMM2, align 1
  %2259 = load float, ptr %XMM4, align 1
  %2260 = fcmp uno float %2258, %2259
  br i1 %2260, label %2261, label %2273

2261:                                             ; preds = %2254
  %2262 = fadd float %2258, %2259
  %2263 = bitcast float %2262 to i32
  %2264 = and i32 %2263, 2143289344
  %2265 = icmp eq i32 %2264, 2139095040
  %2266 = and i32 %2263, 4194303
  %2267 = icmp ne i32 %2266, 0
  %2268 = and i1 %2265, %2267
  br i1 %2268, label %2269, label %2279

2269:                                             ; preds = %2261
  %2270 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2271 = load i32, ptr %2270, align 8
  %2272 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2271, ptr noundef %2257) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit9

2273:                                             ; preds = %2254
  %2274 = fcmp ogt float %2258, %2259
  br i1 %2274, label %2279, label %2275

2275:                                             ; preds = %2273
  %2276 = fcmp olt float %2258, %2259
  br i1 %2276, label %2279, label %2277

2277:                                             ; preds = %2275
  %2278 = fcmp oeq float %2258, %2259
  br i1 %2278, label %2279, label %2286

2279:                                             ; preds = %2277, %2275, %2273, %2261
  %2280 = phi i8 [ 1, %2261 ], [ 0, %2273 ], [ 0, %2275 ], [ 1, %2277 ]
  %2281 = phi i8 [ 1, %2261 ], [ 0, %2273 ], [ 0, %2275 ], [ 0, %2277 ]
  %2282 = phi i8 [ 1, %2261 ], [ 0, %2273 ], [ 1, %2275 ], [ 0, %2277 ]
  %2283 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2280, ptr %2283, align 1
  %2284 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2281, ptr %2284, align 1
  %2285 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2282, ptr %2285, align 1
  br label %2286

2286:                                             ; preds = %2279, %2277
  %2287 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2287, align 1
  %2288 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2288, align 1
  %2289 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2289, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit9

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit9: ; preds = %2286, %2269
  %2290 = phi ptr [ %2272, %2269 ], [ %2257, %2286 ]
  store ptr %2290, ptr %MEMORY, align 4
  br label %2291

2291:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit9
  %2292 = load i32, ptr %NEXT_PC, align 4
  store i32 %2292, ptr %PC, align 4
  %2293 = add i32 %2292, 2
  store i32 %2293, ptr %NEXT_PC, align 4
  %2294 = load i32, ptr %NEXT_PC, align 4
  %2295 = add i32 %2294, 44
  %2296 = load i32, ptr %NEXT_PC, align 4
  %2297 = load ptr, ptr %MEMORY, align 4
  %2298 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2299 = load i8, ptr %2298, align 1
  %2300 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2301 = load i8, ptr %2300, align 1
  %2302 = or i8 %2301, %2299
  %2303 = icmp ne i8 %2302, 0
  %2304 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2303) #4
  %2305 = zext i1 %2304 to i8
  store i8 %2305, ptr %BRANCH_TAKEN, align 1
  %2306 = select i1 %2304, i32 %2295, i32 %2296
  store i32 %2306, ptr %NEXT_PC, align 4
  store ptr %2297, ptr %MEMORY, align 4
  %2307 = load i8, ptr %BRANCH_TAKEN, align 1
  %2308 = icmp eq i8 %2307, 1
  br i1 %2308, label %1317, label %2309

2309:                                             ; preds = %2291
  %2310 = load i32, ptr %NEXT_PC, align 4
  store i32 %2310, ptr %PC, align 4
  %2311 = add i32 %2310, 3
  store i32 %2311, ptr %NEXT_PC, align 4
  %2312 = load ptr, ptr %MEMORY, align 4
  %2313 = load float, ptr %XMM3, align 1
  %2314 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %2315 = load float, ptr %2314, align 1
  %2316 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %2317 = load float, ptr %2316, align 1
  %2318 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %2319 = load float, ptr %2318, align 1
  store float %2313, ptr %XMM1, align 1
  %2320 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2315, ptr %2320, align 1
  %2321 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2317, ptr %2321, align 1
  %2322 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2319, ptr %2322, align 1
  store ptr %2312, ptr %MEMORY, align 4
  br label %2323

2323:                                             ; preds = %2309
  %2324 = load i32, ptr %NEXT_PC, align 4
  store i32 %2324, ptr %PC, align 4
  %2325 = add i32 %2324, 4
  store i32 %2325, ptr %NEXT_PC, align 4
  %2326 = load ptr, ptr %MEMORY, align 4
  %2327 = load float, ptr %XMM1, align 1
  %2328 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2329 = load float, ptr %2328, align 1
  %2330 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2331 = load float, ptr %2330, align 1
  %2332 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2333 = load float, ptr %2332, align 1
  %2334 = load float, ptr %XMM5, align 1
  %2335 = fsub float %2327, %2334
  store float %2335, ptr %XMM1, align 1
  %2336 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2329, ptr %2336, align 1
  %2337 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2331, ptr %2337, align 1
  %2338 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2333, ptr %2338, align 1
  store ptr %2326, ptr %MEMORY, align 4
  br label %2170

2339:                                             ; preds = %2170
  %2340 = load i32, ptr %NEXT_PC, align 4
  store i32 %2340, ptr %PC, align 4
  %2341 = add i32 %2340, 4
  store i32 %2341, ptr %NEXT_PC, align 4
  %2342 = load ptr, ptr %MEMORY, align 4
  %2343 = load float, ptr %XMM0, align 1
  %2344 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2345 = load float, ptr %2344, align 1
  %2346 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2347 = load float, ptr %2346, align 1
  %2348 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2349 = load float, ptr %2348, align 1
  %2350 = load float, ptr %XMM4, align 1
  %2351 = fsub float %2343, %2350
  store float %2351, ptr %XMM0, align 1
  %2352 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2345, ptr %2352, align 1
  %2353 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2347, ptr %2353, align 1
  %2354 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2349, ptr %2354, align 1
  store ptr %2342, ptr %MEMORY, align 4
  br label %2355

2355:                                             ; preds = %2339
  %2356 = load i32, ptr %NEXT_PC, align 4
  store i32 %2356, ptr %PC, align 4
  %2357 = add i32 %2356, 3
  store i32 %2357, ptr %NEXT_PC, align 4
  %2358 = load ptr, ptr %MEMORY, align 4
  %2359 = load float, ptr %XMM0, align 1
  %2360 = load float, ptr %XMM1, align 1
  %2361 = fcmp uno float %2359, %2360
  br i1 %2361, label %2362, label %2374

2362:                                             ; preds = %2355
  %2363 = fadd float %2359, %2360
  %2364 = bitcast float %2363 to i32
  %2365 = and i32 %2364, 2143289344
  %2366 = icmp eq i32 %2365, 2139095040
  %2367 = and i32 %2364, 4194303
  %2368 = icmp ne i32 %2367, 0
  %2369 = and i1 %2366, %2368
  br i1 %2369, label %2370, label %2380

2370:                                             ; preds = %2362
  %2371 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2372 = load i32, ptr %2371, align 8
  %2373 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2372, ptr noundef %2358) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit13

2374:                                             ; preds = %2355
  %2375 = fcmp ogt float %2359, %2360
  br i1 %2375, label %2380, label %2376

2376:                                             ; preds = %2374
  %2377 = fcmp olt float %2359, %2360
  br i1 %2377, label %2380, label %2378

2378:                                             ; preds = %2376
  %2379 = fcmp oeq float %2359, %2360
  br i1 %2379, label %2380, label %2387

2380:                                             ; preds = %2378, %2376, %2374, %2362
  %2381 = phi i8 [ 1, %2362 ], [ 0, %2374 ], [ 0, %2376 ], [ 1, %2378 ]
  %2382 = phi i8 [ 1, %2362 ], [ 0, %2374 ], [ 0, %2376 ], [ 0, %2378 ]
  %2383 = phi i8 [ 1, %2362 ], [ 0, %2374 ], [ 1, %2376 ], [ 0, %2378 ]
  %2384 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2381, ptr %2384, align 1
  %2385 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2382, ptr %2385, align 1
  %2386 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2383, ptr %2386, align 1
  br label %2387

2387:                                             ; preds = %2380, %2378
  %2388 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2388, align 1
  %2389 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2389, align 1
  %2390 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2390, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit13

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit13: ; preds = %2387, %2370
  %2391 = phi ptr [ %2373, %2370 ], [ %2358, %2387 ]
  store ptr %2391, ptr %MEMORY, align 4
  br label %2392

2392:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit13
  %2393 = load i32, ptr %NEXT_PC, align 4
  store i32 %2393, ptr %PC, align 4
  %2394 = add i32 %2393, 2
  store i32 %2394, ptr %NEXT_PC, align 4
  %2395 = load i32, ptr %NEXT_PC, align 4
  %2396 = add i32 %2395, 22
  %2397 = load i32, ptr %NEXT_PC, align 4
  %2398 = load ptr, ptr %MEMORY, align 4
  %2399 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2400 = load i8, ptr %2399, align 1
  %2401 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2402 = load i8, ptr %2401, align 1
  %2403 = or i8 %2402, %2400
  %2404 = icmp ne i8 %2403, 0
  %2405 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2404) #4
  %2406 = zext i1 %2405 to i8
  store i8 %2406, ptr %BRANCH_TAKEN, align 1
  %2407 = select i1 %2405, i32 %2396, i32 %2397
  store i32 %2407, ptr %NEXT_PC, align 4
  store ptr %2398, ptr %MEMORY, align 4
  %2408 = load i8, ptr %BRANCH_TAKEN, align 1
  %2409 = icmp eq i8 %2408, 1
  br i1 %2409, label %1496, label %2410

2410:                                             ; preds = %2392
  %2411 = load i32, ptr %NEXT_PC, align 4
  store i32 %2411, ptr %PC, align 4
  %2412 = add i32 %2411, 3
  store i32 %2412, ptr %NEXT_PC, align 4
  %2413 = load i32, ptr %EBP, align 4
  %2414 = load i32, ptr %SSBASE, align 4
  %2415 = add i32 %2413, 8
  %2416 = add i32 %2415, %2414
  %2417 = load ptr, ptr %MEMORY, align 4
  %2418 = call noundef i32 @__remill_read_memory_32(ptr noundef %2417, i32 noundef %2416) #3
  store i32 %2418, ptr %EAX, align 4
  store ptr %2417, ptr %MEMORY, align 4
  br label %2419

2419:                                             ; preds = %2410
  %2420 = load i32, ptr %NEXT_PC, align 4
  store i32 %2420, ptr %PC, align 4
  %2421 = add i32 %2420, 3
  store i32 %2421, ptr %NEXT_PC, align 4
  %2422 = load ptr, ptr %MEMORY, align 4
  %2423 = load float, ptr %XMM5, align 1
  %2424 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %2425 = load float, ptr %2424, align 1
  %2426 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %2427 = load float, ptr %2426, align 1
  %2428 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %2429 = load float, ptr %2428, align 1
  store float %2423, ptr %XMM3, align 1
  %2430 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float %2425, ptr %2430, align 1
  %2431 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float %2427, ptr %2431, align 1
  %2432 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float %2429, ptr %2432, align 1
  store ptr %2422, ptr %MEMORY, align 4
  br label %2433

2433:                                             ; preds = %2419
  %2434 = load i32, ptr %NEXT_PC, align 4
  store i32 %2434, ptr %PC, align 4
  %2435 = add i32 %2434, 4
  store i32 %2435, ptr %NEXT_PC, align 4
  %2436 = load i32, ptr %EAX, align 4
  %2437 = load i32, ptr %DSBASE, align 4
  %2438 = add i32 %2436, %2437
  %2439 = load ptr, ptr %MEMORY, align 4
  %2440 = load float, ptr %XMM3, align 1
  %2441 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2439, i32 noundef %2438, float noundef %2440) #3
  store ptr %2441, ptr %MEMORY, align 4
  br label %2442

2442:                                             ; preds = %2433
  %2443 = load i32, ptr %NEXT_PC, align 4
  store i32 %2443, ptr %PC, align 4
  %2444 = add i32 %2443, 5
  store i32 %2444, ptr %NEXT_PC, align 4
  %2445 = load i32, ptr %EAX, align 4
  %2446 = load i32, ptr %DSBASE, align 4
  %2447 = add i32 %2445, 4
  %2448 = add i32 %2447, %2446
  %2449 = load ptr, ptr %MEMORY, align 4
  %2450 = load float, ptr %XMM2, align 1
  %2451 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2449, i32 noundef %2448, float noundef %2450) #3
  store ptr %2451, ptr %MEMORY, align 4
  br label %2452

2452:                                             ; preds = %2442
  %2453 = load i32, ptr %NEXT_PC, align 4
  store i32 %2453, ptr %PC, align 4
  %2454 = add i32 %2453, 1
  store i32 %2454, ptr %NEXT_PC, align 4
  %2455 = load ptr, ptr %MEMORY, align 4
  %2456 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2457 = load i32, ptr %2456, align 8
  %2458 = add i32 %2457, 4
  store i32 %2458, ptr %2456, align 8
  %2459 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2460 = load i32, ptr %2459, align 8
  %2461 = add i32 %2460, %2457
  %2462 = call noundef i32 @__remill_read_memory_32(ptr noundef %2455, i32 noundef %2461) #3
  store i32 %2462, ptr %ESI, align 4
  store ptr %2455, ptr %MEMORY, align 4
  br label %2463

2463:                                             ; preds = %2452
  %2464 = load i32, ptr %NEXT_PC, align 4
  store i32 %2464, ptr %PC, align 4
  %2465 = add i32 %2464, 2
  store i32 %2465, ptr %NEXT_PC, align 4
  %2466 = load i32, ptr %EBP, align 4
  %2467 = load ptr, ptr %MEMORY, align 4
  store i32 %2466, ptr %ESP, align 4
  store ptr %2467, ptr %MEMORY, align 4
  br label %2468

2468:                                             ; preds = %2463
  %2469 = load i32, ptr %NEXT_PC, align 4
  store i32 %2469, ptr %PC, align 4
  %2470 = add i32 %2469, 1
  store i32 %2470, ptr %NEXT_PC, align 4
  %2471 = load ptr, ptr %MEMORY, align 4
  %2472 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2473 = load i32, ptr %2472, align 8
  %2474 = add i32 %2473, 4
  store i32 %2474, ptr %2472, align 8
  %2475 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2476 = load i32, ptr %2475, align 8
  %2477 = add i32 %2476, %2473
  %2478 = call noundef i32 @__remill_read_memory_32(ptr noundef %2471, i32 noundef %2477) #3
  store i32 %2478, ptr %EBP, align 4
  store ptr %2471, ptr %MEMORY, align 4
  br label %2479

2479:                                             ; preds = %2468
  %2480 = load i32, ptr %NEXT_PC, align 4
  store i32 %2480, ptr %PC, align 4
  %2481 = add i32 %2480, 3
  store i32 %2481, ptr %NEXT_PC, align 4
  %2482 = load ptr, ptr %MEMORY, align 4
  %2483 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2484 = load i32, ptr %2483, align 8
  %2485 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2486 = load i32, ptr %2485, align 8
  %2487 = add i32 %2486, %2484
  %2488 = call noundef i32 @__remill_read_memory_32(ptr noundef %2482, i32 noundef %2487) #3
  %2489 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2488, ptr %2489, align 8
  store i32 %2488, ptr %NEXT_PC, align 4
  %2490 = load i32, ptr %2483, align 8
  %2491 = add i32 24, %2490
  store i32 %2491, ptr %2483, align 8
  store ptr %2482, ptr %MEMORY, align 4
  %2492 = load i32, ptr %NEXT_PC, align 4
  store i32 %2492, ptr %PC, align 4
  %2493 = load ptr, ptr %MEMORY, align 4
  %2494 = load i32, ptr %PC, align 4
  %2495 = tail call ptr @__remill_function_return(ptr %state, i32 %2494, ptr %2493)
  ret ptr %2495

2496:                                             ; preds = %1317
  %2497 = load i32, ptr %NEXT_PC, align 4
  store i32 %2497, ptr %PC, align 4
  %2498 = add i32 %2497, 4
  store i32 %2498, ptr %NEXT_PC, align 4
  %2499 = load i32, ptr %EAX, align 4
  %2500 = load i32, ptr %DSBASE, align 4
  %2501 = add i32 %2499, %2500
  %2502 = load ptr, ptr %MEMORY, align 4
  %2503 = load float, ptr %XMM3, align 1
  %2504 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2502, i32 noundef %2501, float noundef %2503) #3
  store ptr %2504, ptr %MEMORY, align 4
  br label %2505

2505:                                             ; preds = %2496
  %2506 = load i32, ptr %NEXT_PC, align 4
  store i32 %2506, ptr %PC, align 4
  %2507 = add i32 %2506, 5
  store i32 %2507, ptr %NEXT_PC, align 4
  %2508 = load i32, ptr %EAX, align 4
  %2509 = load i32, ptr %DSBASE, align 4
  %2510 = add i32 %2508, 4
  %2511 = add i32 %2510, %2509
  %2512 = load ptr, ptr %MEMORY, align 4
  %2513 = load float, ptr %XMM2, align 1
  %2514 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2512, i32 noundef %2511, float noundef %2513) #3
  store ptr %2514, ptr %MEMORY, align 4
  br label %2515

2515:                                             ; preds = %2505
  %2516 = load i32, ptr %NEXT_PC, align 4
  store i32 %2516, ptr %PC, align 4
  %2517 = add i32 %2516, 1
  store i32 %2517, ptr %NEXT_PC, align 4
  %2518 = load ptr, ptr %MEMORY, align 4
  %2519 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2520 = load i32, ptr %2519, align 8
  %2521 = add i32 %2520, 4
  store i32 %2521, ptr %2519, align 8
  %2522 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2523 = load i32, ptr %2522, align 8
  %2524 = add i32 %2523, %2520
  %2525 = call noundef i32 @__remill_read_memory_32(ptr noundef %2518, i32 noundef %2524) #3
  store i32 %2525, ptr %ESI, align 4
  store ptr %2518, ptr %MEMORY, align 4
  br label %2526

2526:                                             ; preds = %2515
  %2527 = load i32, ptr %NEXT_PC, align 4
  store i32 %2527, ptr %PC, align 4
  %2528 = add i32 %2527, 2
  store i32 %2528, ptr %NEXT_PC, align 4
  %2529 = load i32, ptr %EBP, align 4
  %2530 = load ptr, ptr %MEMORY, align 4
  store i32 %2529, ptr %ESP, align 4
  store ptr %2530, ptr %MEMORY, align 4
  br label %2531

2531:                                             ; preds = %2526
  %2532 = load i32, ptr %NEXT_PC, align 4
  store i32 %2532, ptr %PC, align 4
  %2533 = add i32 %2532, 1
  store i32 %2533, ptr %NEXT_PC, align 4
  %2534 = load ptr, ptr %MEMORY, align 4
  %2535 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2536 = load i32, ptr %2535, align 8
  %2537 = add i32 %2536, 4
  store i32 %2537, ptr %2535, align 8
  %2538 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2539 = load i32, ptr %2538, align 8
  %2540 = add i32 %2539, %2536
  %2541 = call noundef i32 @__remill_read_memory_32(ptr noundef %2534, i32 noundef %2540) #3
  store i32 %2541, ptr %EBP, align 4
  store ptr %2534, ptr %MEMORY, align 4
  br label %2542

2542:                                             ; preds = %2531
  %2543 = load i32, ptr %NEXT_PC, align 4
  store i32 %2543, ptr %PC, align 4
  %2544 = add i32 %2543, 3
  store i32 %2544, ptr %NEXT_PC, align 4
  %2545 = load ptr, ptr %MEMORY, align 4
  %2546 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2547 = load i32, ptr %2546, align 8
  %2548 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2549 = load i32, ptr %2548, align 8
  %2550 = add i32 %2549, %2547
  %2551 = call noundef i32 @__remill_read_memory_32(ptr noundef %2545, i32 noundef %2550) #3
  %2552 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2551, ptr %2552, align 8
  store i32 %2551, ptr %NEXT_PC, align 4
  %2553 = load i32, ptr %2546, align 8
  %2554 = add i32 24, %2553
  store i32 %2554, ptr %2546, align 8
  store ptr %2545, ptr %MEMORY, align 4
  %2555 = load i32, ptr %NEXT_PC, align 4
  store i32 %2555, ptr %PC, align 4
  %2556 = load ptr, ptr %MEMORY, align 4
  %2557 = load i32, ptr %PC, align 4
  %2558 = tail call ptr @__remill_function_return(ptr %state, i32 %2557, ptr %2556)
  ret ptr %2558

2559:                                             ; preds = %324
  %2560 = load i32, ptr %NEXT_PC, align 4
  store i32 %2560, ptr %PC, align 4
  %2561 = add i32 %2560, 3
  store i32 %2561, ptr %NEXT_PC, align 4
  %2562 = load i32, ptr %EBP, align 4
  %2563 = load i32, ptr %SSBASE, align 4
  %2564 = add i32 %2562, 12
  %2565 = add i32 %2564, %2563
  %2566 = load ptr, ptr %MEMORY, align 4
  %2567 = call noundef i32 @__remill_read_memory_32(ptr noundef %2566, i32 noundef %2565) #3
  store i32 %2567, ptr %ECX, align 4
  store ptr %2566, ptr %MEMORY, align 4
  br label %2568

2568:                                             ; preds = %2559
  %2569 = load i32, ptr %NEXT_PC, align 4
  store i32 %2569, ptr %PC, align 4
  %2570 = add i32 %2569, 3
  store i32 %2570, ptr %NEXT_PC, align 4
  %2571 = load i32, ptr %EBP, align 4
  %2572 = load i32, ptr %SSBASE, align 4
  %2573 = add i32 %2571, 8
  %2574 = add i32 %2573, %2572
  %2575 = load ptr, ptr %MEMORY, align 4
  %2576 = call noundef i32 @__remill_read_memory_32(ptr noundef %2575, i32 noundef %2574) #3
  store i32 %2576, ptr %EAX, align 4
  store ptr %2575, ptr %MEMORY, align 4
  br label %2577

2577:                                             ; preds = %2568
  %2578 = load i32, ptr %NEXT_PC, align 4
  store i32 %2578, ptr %PC, align 4
  %2579 = add i32 %2578, 4
  store i32 %2579, ptr %NEXT_PC, align 4
  %2580 = load i32, ptr %ECX, align 4
  %2581 = load i32, ptr %DSBASE, align 4
  %2582 = add i32 %2580, %2581
  %2583 = load ptr, ptr %MEMORY, align 4
  %2584 = call float @__remill_read_memory_f32(ptr noundef %2583, i32 noundef %2582) #3
  store float %2584, ptr %XMM1, align 1
  %2585 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %2585, align 1
  %2586 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %2586, align 1
  %2587 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %2587, align 1
  store ptr %2583, ptr %MEMORY, align 4
  br label %2588

2588:                                             ; preds = %2577
  %2589 = load i32, ptr %NEXT_PC, align 4
  store i32 %2589, ptr %PC, align 4
  %2590 = add i32 %2589, 4
  store i32 %2590, ptr %NEXT_PC, align 4
  %2591 = load ptr, ptr %MEMORY, align 4
  %2592 = load float, ptr %XMM1, align 1
  %2593 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2594 = load float, ptr %2593, align 1
  %2595 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2596 = load float, ptr %2595, align 1
  %2597 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2598 = load float, ptr %2597, align 1
  %2599 = load float, ptr %XMM0, align 1
  %2600 = fcmp uno float %2592, %2599
  br i1 %2600, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5, label %2601

2601:                                             ; preds = %2588
  %2602 = fcmp oeq float %2592, 0.000000e+00
  %2603 = fcmp oeq float %2599, 0.000000e+00
  %2604 = and i1 %2602, %2603
  br i1 %2604, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5, label %2605

2605:                                             ; preds = %2601
  %2606 = fcmp olt float %2592, %2599
  br i1 %2606, label %2607, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5

2607:                                             ; preds = %2605
  br label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5

_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5: ; preds = %2607, %2605, %2601, %2588
  %2608 = phi float [ %2592, %2605 ], [ %2599, %2588 ], [ %2599, %2607 ], [ %2599, %2601 ]
  store float %2608, ptr %XMM1, align 1
  %2609 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2594, ptr %2609, align 1
  %2610 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2596, ptr %2610, align 1
  %2611 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2598, ptr %2611, align 1
  store ptr %2591, ptr %MEMORY, align 4
  br label %2612

2612:                                             ; preds = %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit5
  %2613 = load i32, ptr %NEXT_PC, align 4
  store i32 %2613, ptr %PC, align 4
  %2614 = add i32 %2613, 5
  store i32 %2614, ptr %NEXT_PC, align 4
  %2615 = load i32, ptr %ESI, align 4
  %2616 = load i32, ptr %DSBASE, align 4
  %2617 = add i32 %2615, 28
  %2618 = add i32 %2617, %2616
  %2619 = load ptr, ptr %MEMORY, align 4
  %2620 = call float @__remill_read_memory_f32(ptr noundef %2619, i32 noundef %2618) #3
  store float %2620, ptr %XMM0, align 1
  %2621 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2621, align 1
  %2622 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2622, align 1
  %2623 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2623, align 1
  store ptr %2619, ptr %MEMORY, align 4
  br label %2624

2624:                                             ; preds = %2612
  %2625 = load i32, ptr %NEXT_PC, align 4
  store i32 %2625, ptr %PC, align 4
  %2626 = add i32 %2625, 5
  store i32 %2626, ptr %NEXT_PC, align 4
  %2627 = load i32, ptr %EBP, align 4
  %2628 = load i32, ptr %SSBASE, align 4
  %2629 = add i32 %2627, 20
  %2630 = add i32 %2629, %2628
  %2631 = load ptr, ptr %MEMORY, align 4
  %2632 = load float, ptr %XMM0, align 1
  %2633 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2634 = load float, ptr %2633, align 1
  %2635 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2636 = load float, ptr %2635, align 1
  %2637 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2638 = load float, ptr %2637, align 1
  %2639 = call float @__remill_read_memory_f32(ptr noundef %2631, i32 noundef %2630) #3
  %2640 = fsub float %2632, %2639
  store float %2640, ptr %XMM0, align 1
  %2641 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2634, ptr %2641, align 1
  %2642 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2636, ptr %2642, align 1
  %2643 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2638, ptr %2643, align 1
  store ptr %2631, ptr %MEMORY, align 4
  br label %2644

2644:                                             ; preds = %2624
  %2645 = load i32, ptr %NEXT_PC, align 4
  store i32 %2645, ptr %PC, align 4
  %2646 = add i32 %2645, 4
  store i32 %2646, ptr %NEXT_PC, align 4
  %2647 = load ptr, ptr %MEMORY, align 4
  %2648 = load float, ptr %XMM1, align 1
  %2649 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2650 = load float, ptr %2649, align 1
  %2651 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2652 = load float, ptr %2651, align 1
  %2653 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2654 = load float, ptr %2653, align 1
  %2655 = load float, ptr %XMM0, align 1
  %2656 = fcmp uno float %2648, %2655
  br i1 %2656, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit, label %2657

2657:                                             ; preds = %2644
  %2658 = fcmp oeq float %2648, 0.000000e+00
  %2659 = fcmp oeq float %2655, 0.000000e+00
  %2660 = and i1 %2658, %2659
  br i1 %2660, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit, label %2661

2661:                                             ; preds = %2657
  %2662 = fcmp ult float %2648, %2655
  br i1 %2662, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit, label %2663

2663:                                             ; preds = %2661
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit: ; preds = %2663, %2661, %2657, %2644
  %2664 = phi float [ %2648, %2661 ], [ %2655, %2644 ], [ %2655, %2663 ], [ %2655, %2657 ]
  store float %2664, ptr %XMM1, align 1
  %2665 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2650, ptr %2665, align 1
  %2666 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2652, ptr %2666, align 1
  %2667 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2654, ptr %2667, align 1
  store ptr %2647, ptr %MEMORY, align 4
  br label %2668

2668:                                             ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit
  %2669 = load i32, ptr %NEXT_PC, align 4
  store i32 %2669, ptr %PC, align 4
  %2670 = add i32 %2669, 5
  store i32 %2670, ptr %NEXT_PC, align 4
  %2671 = load i32, ptr %EBP, align 4
  %2672 = load i32, ptr %SSBASE, align 4
  %2673 = add i32 %2671, 16
  %2674 = add i32 %2673, %2672
  %2675 = load ptr, ptr %MEMORY, align 4
  %2676 = call float @__remill_read_memory_f32(ptr noundef %2675, i32 noundef %2674) #3
  store float %2676, ptr %XMM0, align 1
  %2677 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2677, align 1
  %2678 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2678, align 1
  %2679 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2679, align 1
  store ptr %2675, ptr %MEMORY, align 4
  br label %2680

2680:                                             ; preds = %2668
  %2681 = load i32, ptr %NEXT_PC, align 4
  store i32 %2681, ptr %PC, align 4
  %2682 = add i32 %2681, 5
  store i32 %2682, ptr %NEXT_PC, align 4
  %2683 = load i32, ptr %ESI, align 4
  %2684 = load i32, ptr %DSBASE, align 4
  %2685 = add i32 %2683, 24
  %2686 = add i32 %2685, %2684
  %2687 = load ptr, ptr %MEMORY, align 4
  %2688 = load float, ptr %XMM0, align 1
  %2689 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2690 = load float, ptr %2689, align 1
  %2691 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2692 = load float, ptr %2691, align 1
  %2693 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2694 = load float, ptr %2693, align 1
  %2695 = call float @__remill_read_memory_f32(ptr noundef %2687, i32 noundef %2686) #3
  %2696 = fadd float %2688, %2695
  store float %2696, ptr %XMM0, align 1
  %2697 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2690, ptr %2697, align 1
  %2698 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2692, ptr %2698, align 1
  %2699 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2694, ptr %2699, align 1
  store ptr %2687, ptr %MEMORY, align 4
  br label %2700

2700:                                             ; preds = %2680
  %2701 = load i32, ptr %NEXT_PC, align 4
  store i32 %2701, ptr %PC, align 4
  %2702 = add i32 %2701, 4
  store i32 %2702, ptr %NEXT_PC, align 4
  %2703 = load i32, ptr %EAX, align 4
  %2704 = load i32, ptr %DSBASE, align 4
  %2705 = add i32 %2703, %2704
  %2706 = load ptr, ptr %MEMORY, align 4
  %2707 = load float, ptr %XMM1, align 1
  %2708 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2706, i32 noundef %2705, float noundef %2707) #3
  store ptr %2708, ptr %MEMORY, align 4
  br label %2709

2709:                                             ; preds = %2700
  %2710 = load i32, ptr %NEXT_PC, align 4
  store i32 %2710, ptr %PC, align 4
  %2711 = add i32 %2710, 5
  store i32 %2711, ptr %NEXT_PC, align 4
  %2712 = load i32, ptr %ECX, align 4
  %2713 = load i32, ptr %DSBASE, align 4
  %2714 = add i32 %2712, 4
  %2715 = add i32 %2714, %2713
  %2716 = load ptr, ptr %MEMORY, align 4
  %2717 = call float @__remill_read_memory_f32(ptr noundef %2716, i32 noundef %2715) #3
  store float %2717, ptr %XMM1, align 1
  %2718 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %2718, align 1
  %2719 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %2719, align 1
  %2720 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %2720, align 1
  store ptr %2716, ptr %MEMORY, align 4
  br label %2721

2721:                                             ; preds = %2709
  %2722 = load i32, ptr %NEXT_PC, align 4
  store i32 %2722, ptr %PC, align 4
  %2723 = add i32 %2722, 4
  store i32 %2723, ptr %NEXT_PC, align 4
  %2724 = load ptr, ptr %MEMORY, align 4
  %2725 = load float, ptr %XMM1, align 1
  %2726 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2727 = load float, ptr %2726, align 1
  %2728 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2729 = load float, ptr %2728, align 1
  %2730 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2731 = load float, ptr %2730, align 1
  %2732 = load float, ptr %XMM0, align 1
  %2733 = fcmp uno float %2725, %2732
  br i1 %2733, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2, label %2734

2734:                                             ; preds = %2721
  %2735 = fcmp oeq float %2725, 0.000000e+00
  %2736 = fcmp oeq float %2732, 0.000000e+00
  %2737 = and i1 %2735, %2736
  br i1 %2737, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2, label %2738

2738:                                             ; preds = %2734
  %2739 = fcmp olt float %2725, %2732
  br i1 %2739, label %2740, label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2

2740:                                             ; preds = %2738
  br label %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2

_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2: ; preds = %2740, %2738, %2734, %2721
  %2741 = phi float [ %2725, %2738 ], [ %2732, %2721 ], [ %2732, %2740 ], [ %2732, %2734 ]
  store float %2741, ptr %XMM1, align 1
  %2742 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2727, ptr %2742, align 1
  %2743 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2729, ptr %2743, align 1
  %2744 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2731, ptr %2744, align 1
  store ptr %2724, ptr %MEMORY, align 4
  br label %2745

2745:                                             ; preds = %_ZN12_GLOBAL__N_15MAXSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit2
  %2746 = load i32, ptr %NEXT_PC, align 4
  store i32 %2746, ptr %PC, align 4
  %2747 = add i32 %2746, 5
  store i32 %2747, ptr %NEXT_PC, align 4
  %2748 = load i32, ptr %ESI, align 4
  %2749 = load i32, ptr %DSBASE, align 4
  %2750 = add i32 %2748, 32
  %2751 = add i32 %2750, %2749
  %2752 = load ptr, ptr %MEMORY, align 4
  %2753 = call float @__remill_read_memory_f32(ptr noundef %2752, i32 noundef %2751) #3
  store float %2753, ptr %XMM0, align 1
  %2754 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2754, align 1
  %2755 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2755, align 1
  %2756 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2756, align 1
  store ptr %2752, ptr %MEMORY, align 4
  br label %2757

2757:                                             ; preds = %2745
  %2758 = load i32, ptr %NEXT_PC, align 4
  store i32 %2758, ptr %PC, align 4
  %2759 = add i32 %2758, 5
  store i32 %2759, ptr %NEXT_PC, align 4
  %2760 = load i32, ptr %EBP, align 4
  %2761 = load i32, ptr %SSBASE, align 4
  %2762 = add i32 %2760, 24
  %2763 = add i32 %2762, %2761
  %2764 = load ptr, ptr %MEMORY, align 4
  %2765 = load float, ptr %XMM0, align 1
  %2766 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2767 = load float, ptr %2766, align 1
  %2768 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2769 = load float, ptr %2768, align 1
  %2770 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2771 = load float, ptr %2770, align 1
  %2772 = call float @__remill_read_memory_f32(ptr noundef %2764, i32 noundef %2763) #3
  %2773 = fsub float %2765, %2772
  store float %2773, ptr %XMM0, align 1
  %2774 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2767, ptr %2774, align 1
  %2775 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2769, ptr %2775, align 1
  %2776 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2771, ptr %2776, align 1
  store ptr %2764, ptr %MEMORY, align 4
  br label %2777

2777:                                             ; preds = %2757
  %2778 = load i32, ptr %NEXT_PC, align 4
  store i32 %2778, ptr %PC, align 4
  %2779 = add i32 %2778, 4
  store i32 %2779, ptr %NEXT_PC, align 4
  %2780 = load ptr, ptr %MEMORY, align 4
  %2781 = load float, ptr %XMM1, align 1
  %2782 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2783 = load float, ptr %2782, align 1
  %2784 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2785 = load float, ptr %2784, align 1
  %2786 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2787 = load float, ptr %2786, align 1
  %2788 = load float, ptr %XMM0, align 1
  %2789 = fcmp uno float %2781, %2788
  br i1 %2789, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1, label %2790

2790:                                             ; preds = %2777
  %2791 = fcmp oeq float %2781, 0.000000e+00
  %2792 = fcmp oeq float %2788, 0.000000e+00
  %2793 = and i1 %2791, %2792
  br i1 %2793, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1, label %2794

2794:                                             ; preds = %2790
  %2795 = fcmp ult float %2781, %2788
  br i1 %2795, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1, label %2796

2796:                                             ; preds = %2794
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1: ; preds = %2796, %2794, %2790, %2777
  %2797 = phi float [ %2781, %2794 ], [ %2788, %2777 ], [ %2788, %2796 ], [ %2788, %2790 ]
  store float %2797, ptr %XMM1, align 1
  %2798 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2783, ptr %2798, align 1
  %2799 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2785, ptr %2799, align 1
  %2800 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2787, ptr %2800, align 1
  store ptr %2780, ptr %MEMORY, align 4
  br label %2801

2801:                                             ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_ES5_EEP6MemoryS7_R5StateT_T0_T1_.exit1
  %2802 = load i32, ptr %NEXT_PC, align 4
  store i32 %2802, ptr %PC, align 4
  %2803 = add i32 %2802, 5
  store i32 %2803, ptr %NEXT_PC, align 4
  %2804 = load i32, ptr %EAX, align 4
  %2805 = load i32, ptr %DSBASE, align 4
  %2806 = add i32 %2804, 4
  %2807 = add i32 %2806, %2805
  %2808 = load ptr, ptr %MEMORY, align 4
  %2809 = load float, ptr %XMM1, align 1
  %2810 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2808, i32 noundef %2807, float noundef %2809) #3
  store ptr %2810, ptr %MEMORY, align 4
  br label %2811

2811:                                             ; preds = %2801
  %2812 = load i32, ptr %NEXT_PC, align 4
  store i32 %2812, ptr %PC, align 4
  %2813 = add i32 %2812, 1
  store i32 %2813, ptr %NEXT_PC, align 4
  %2814 = load ptr, ptr %MEMORY, align 4
  %2815 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2816 = load i32, ptr %2815, align 8
  %2817 = add i32 %2816, 4
  store i32 %2817, ptr %2815, align 8
  %2818 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2819 = load i32, ptr %2818, align 8
  %2820 = add i32 %2819, %2816
  %2821 = call noundef i32 @__remill_read_memory_32(ptr noundef %2814, i32 noundef %2820) #3
  store i32 %2821, ptr %ESI, align 4
  store ptr %2814, ptr %MEMORY, align 4
  br label %2822

2822:                                             ; preds = %2811
  %2823 = load i32, ptr %NEXT_PC, align 4
  store i32 %2823, ptr %PC, align 4
  %2824 = add i32 %2823, 2
  store i32 %2824, ptr %NEXT_PC, align 4
  %2825 = load i32, ptr %EBP, align 4
  %2826 = load ptr, ptr %MEMORY, align 4
  store i32 %2825, ptr %ESP, align 4
  store ptr %2826, ptr %MEMORY, align 4
  br label %2827

2827:                                             ; preds = %2822
  %2828 = load i32, ptr %NEXT_PC, align 4
  store i32 %2828, ptr %PC, align 4
  %2829 = add i32 %2828, 1
  store i32 %2829, ptr %NEXT_PC, align 4
  %2830 = load ptr, ptr %MEMORY, align 4
  %2831 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2832 = load i32, ptr %2831, align 8
  %2833 = add i32 %2832, 4
  store i32 %2833, ptr %2831, align 8
  %2834 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2835 = load i32, ptr %2834, align 8
  %2836 = add i32 %2835, %2832
  %2837 = call noundef i32 @__remill_read_memory_32(ptr noundef %2830, i32 noundef %2836) #3
  store i32 %2837, ptr %EBP, align 4
  store ptr %2830, ptr %MEMORY, align 4
  br label %2838

2838:                                             ; preds = %2827
  %2839 = load i32, ptr %NEXT_PC, align 4
  store i32 %2839, ptr %PC, align 4
  %2840 = add i32 %2839, 3
  store i32 %2840, ptr %NEXT_PC, align 4
  %2841 = load ptr, ptr %MEMORY, align 4
  %2842 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2843 = load i32, ptr %2842, align 8
  %2844 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2845 = load i32, ptr %2844, align 8
  %2846 = add i32 %2845, %2843
  %2847 = call noundef i32 @__remill_read_memory_32(ptr noundef %2841, i32 noundef %2846) #3
  %2848 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2847, ptr %2848, align 8
  store i32 %2847, ptr %NEXT_PC, align 4
  %2849 = load i32, ptr %2842, align 8
  %2850 = add i32 24, %2849
  store i32 %2850, ptr %2842, align 8
  store ptr %2841, ptr %MEMORY, align 4
  %2851 = load i32, ptr %NEXT_PC, align 4
  store i32 %2851, ptr %PC, align 4
  %2852 = load ptr, ptr %MEMORY, align 4
  %2853 = load i32, ptr %PC, align 4
  %2854 = tail call ptr @__remill_function_return(ptr %state, i32 %2853, ptr %2852)
  ret ptr %2854

2855:                                             ; preds = %166
  %2856 = load i32, ptr %NEXT_PC, align 4
  store i32 %2856, ptr %PC, align 4
  %2857 = add i32 %2856, 1
  store i32 %2857, ptr %NEXT_PC, align 4
  %2858 = load ptr, ptr %MEMORY, align 4
  %2859 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2860 = load i32, ptr %2859, align 8
  %2861 = add i32 %2860, 4
  store i32 %2861, ptr %2859, align 8
  %2862 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2863 = load i32, ptr %2862, align 8
  %2864 = add i32 %2863, %2860
  %2865 = call noundef i32 @__remill_read_memory_32(ptr noundef %2858, i32 noundef %2864) #3
  store i32 %2865, ptr %ESI, align 4
  store ptr %2858, ptr %MEMORY, align 4
  br label %2866

2866:                                             ; preds = %2855
  %2867 = load i32, ptr %NEXT_PC, align 4
  store i32 %2867, ptr %PC, align 4
  %2868 = add i32 %2867, 2
  store i32 %2868, ptr %NEXT_PC, align 4
  %2869 = load i32, ptr %EAX, align 4
  %2870 = load i32, ptr %DSBASE, align 4
  %2871 = add i32 %2869, %2870
  %2872 = load ptr, ptr %MEMORY, align 4
  %2873 = call noundef i32 @__remill_read_memory_32(ptr noundef %2872, i32 noundef %2871) #3
  store i32 %2873, ptr %ECX, align 4
  store ptr %2872, ptr %MEMORY, align 4
  br label %2874

2874:                                             ; preds = %2866
  %2875 = load i32, ptr %NEXT_PC, align 4
  store i32 %2875, ptr %PC, align 4
  %2876 = add i32 %2875, 3
  store i32 %2876, ptr %NEXT_PC, align 4
  %2877 = load i32, ptr %EAX, align 4
  %2878 = load i32, ptr %DSBASE, align 4
  %2879 = add i32 %2877, 4
  %2880 = add i32 %2879, %2878
  %2881 = load ptr, ptr %MEMORY, align 4
  %2882 = call noundef i32 @__remill_read_memory_32(ptr noundef %2881, i32 noundef %2880) #3
  store i32 %2882, ptr %EDX, align 4
  store ptr %2881, ptr %MEMORY, align 4
  br label %2883

2883:                                             ; preds = %2874
  %2884 = load i32, ptr %NEXT_PC, align 4
  store i32 %2884, ptr %PC, align 4
  %2885 = add i32 %2884, 3
  store i32 %2885, ptr %NEXT_PC, align 4
  %2886 = load i32, ptr %EBP, align 4
  %2887 = load i32, ptr %SSBASE, align 4
  %2888 = add i32 %2886, 8
  %2889 = add i32 %2888, %2887
  %2890 = load ptr, ptr %MEMORY, align 4
  %2891 = call noundef i32 @__remill_read_memory_32(ptr noundef %2890, i32 noundef %2889) #3
  store i32 %2891, ptr %EAX, align 4
  store ptr %2890, ptr %MEMORY, align 4
  br label %2892

2892:                                             ; preds = %2883
  %2893 = load i32, ptr %NEXT_PC, align 4
  store i32 %2893, ptr %PC, align 4
  %2894 = add i32 %2893, 2
  store i32 %2894, ptr %NEXT_PC, align 4
  %2895 = load i32, ptr %EAX, align 4
  %2896 = load i32, ptr %DSBASE, align 4
  %2897 = add i32 %2895, %2896
  %2898 = load i32, ptr %ECX, align 4
  %2899 = load ptr, ptr %MEMORY, align 4
  %2900 = call noundef ptr @__remill_write_memory_32(ptr noundef %2899, i32 noundef %2897, i32 noundef %2898) #3
  store ptr %2900, ptr %MEMORY, align 4
  br label %2901

2901:                                             ; preds = %2892
  %2902 = load i32, ptr %NEXT_PC, align 4
  store i32 %2902, ptr %PC, align 4
  %2903 = add i32 %2902, 3
  store i32 %2903, ptr %NEXT_PC, align 4
  %2904 = load i32, ptr %EAX, align 4
  %2905 = load i32, ptr %DSBASE, align 4
  %2906 = add i32 %2904, 4
  %2907 = add i32 %2906, %2905
  %2908 = load i32, ptr %EDX, align 4
  %2909 = load ptr, ptr %MEMORY, align 4
  %2910 = call noundef ptr @__remill_write_memory_32(ptr noundef %2909, i32 noundef %2907, i32 noundef %2908) #3
  store ptr %2910, ptr %MEMORY, align 4
  br label %2911

2911:                                             ; preds = %2901
  %2912 = load i32, ptr %NEXT_PC, align 4
  store i32 %2912, ptr %PC, align 4
  %2913 = add i32 %2912, 2
  store i32 %2913, ptr %NEXT_PC, align 4
  %2914 = load i32, ptr %EBP, align 4
  %2915 = load ptr, ptr %MEMORY, align 4
  store i32 %2914, ptr %ESP, align 4
  store ptr %2915, ptr %MEMORY, align 4
  br label %2916

2916:                                             ; preds = %2911
  %2917 = load i32, ptr %NEXT_PC, align 4
  store i32 %2917, ptr %PC, align 4
  %2918 = add i32 %2917, 1
  store i32 %2918, ptr %NEXT_PC, align 4
  %2919 = load ptr, ptr %MEMORY, align 4
  %2920 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2921 = load i32, ptr %2920, align 8
  %2922 = add i32 %2921, 4
  store i32 %2922, ptr %2920, align 8
  %2923 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2924 = load i32, ptr %2923, align 8
  %2925 = add i32 %2924, %2921
  %2926 = call noundef i32 @__remill_read_memory_32(ptr noundef %2919, i32 noundef %2925) #3
  store i32 %2926, ptr %EBP, align 4
  store ptr %2919, ptr %MEMORY, align 4
  br label %2927

2927:                                             ; preds = %2916
  %2928 = load i32, ptr %NEXT_PC, align 4
  store i32 %2928, ptr %PC, align 4
  %2929 = add i32 %2928, 3
  store i32 %2929, ptr %NEXT_PC, align 4
  %2930 = load ptr, ptr %MEMORY, align 4
  %2931 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2932 = load i32, ptr %2931, align 8
  %2933 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2934 = load i32, ptr %2933, align 8
  %2935 = add i32 %2934, %2932
  %2936 = call noundef i32 @__remill_read_memory_32(ptr noundef %2930, i32 noundef %2935) #3
  %2937 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2936, ptr %2937, align 8
  store i32 %2936, ptr %NEXT_PC, align 4
  %2938 = load i32, ptr %2931, align 8
  %2939 = add i32 24, %2938
  store i32 %2939, ptr %2931, align 8
  store ptr %2930, ptr %MEMORY, align 4
  %2940 = load i32, ptr %NEXT_PC, align 4
  store i32 %2940, ptr %PC, align 4
  %2941 = load ptr, ptr %MEMORY, align 4
  %2942 = load i32, ptr %PC, align 4
  %2943 = tail call ptr @__remill_function_return(ptr %state, i32 %2942, ptr %2941)
  ret ptr %2943
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

declare ptr @sub_828270(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
