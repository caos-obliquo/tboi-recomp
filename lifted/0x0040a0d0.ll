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

define ptr @sub_40a0d0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM2 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 2, i32 0, i32 0, i32 0, i32 0
  %ST0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 7, i32 0, i32 0, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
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
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #4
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
  %23 = sub i32 %21, 8
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 8
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %26 = zext i1 %25 to i8
  %27 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %26, ptr %27, align 1
  %28 = trunc i32 %23 to i8
  %29 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %28)
  %30 = and i8 %29, 1
  %31 = xor i8 %30, 1
  %32 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %31, ptr %32, align 1
  %33 = xor i32 %23, %21
  %34 = xor i32 %33, 8
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 8
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 8, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %53 = zext i1 %52 to i8
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %53, ptr %54, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %55

55:                                               ; preds = %18
  %56 = load i32, ptr %NEXT_PC, align 4
  store i32 %56, ptr %PC, align 4
  %57 = add i32 %56, 1
  store i32 %57, ptr %NEXT_PC, align 4
  %58 = load i32, ptr %ESI, align 4
  %59 = load ptr, ptr %MEMORY, align 4
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %61 = load i32, ptr %60, align 8
  %62 = add i32 %61, -4
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %64 = load i32, ptr %63, align 8
  %65 = add i32 %62, %64
  %66 = call noundef ptr @__remill_write_memory_32(ptr noundef %59, i32 noundef %65, i32 noundef %58) #4
  store i32 %62, ptr %60, align 8
  store ptr %66, ptr %MEMORY, align 4
  br label %67

67:                                               ; preds = %55
  %68 = load i32, ptr %NEXT_PC, align 4
  store i32 %68, ptr %PC, align 4
  %69 = add i32 %68, 1
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %EDI, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %73 = load i32, ptr %72, align 8
  %74 = add i32 %73, -4
  %75 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %76 = load i32, ptr %75, align 8
  %77 = add i32 %74, %76
  %78 = call noundef ptr @__remill_write_memory_32(ptr noundef %71, i32 noundef %77, i32 noundef %70) #4
  store i32 %74, ptr %72, align 8
  store ptr %78, ptr %MEMORY, align 4
  br label %79

79:                                               ; preds = %67
  %80 = load i32, ptr %NEXT_PC, align 4
  store i32 %80, ptr %PC, align 4
  %81 = add i32 %80, 2
  store i32 %81, ptr %NEXT_PC, align 4
  %82 = load i32, ptr %ECX, align 4
  %83 = load ptr, ptr %MEMORY, align 4
  store i32 %82, ptr %EDI, align 4
  store ptr %83, ptr %MEMORY, align 4
  br label %84

84:                                               ; preds = %79
  %85 = load i32, ptr %NEXT_PC, align 4
  store i32 %85, ptr %PC, align 4
  %86 = add i32 %85, 5
  store i32 %86, ptr %NEXT_PC, align 4
  %87 = load i32, ptr %EBP, align 4
  %88 = load i32, ptr %SSBASE, align 4
  %89 = sub i32 %87, 4
  %90 = add i32 %89, %88
  %91 = load ptr, ptr %MEMORY, align 4
  %92 = load float, ptr %XMM1, align 1
  %93 = call noundef ptr @__remill_write_memory_f32(ptr noundef %91, i32 noundef %90, float noundef %92) #4
  store ptr %93, ptr %MEMORY, align 4
  br label %94

94:                                               ; preds = %84
  %95 = load i32, ptr %NEXT_PC, align 4
  store i32 %95, ptr %PC, align 4
  %96 = add i32 %95, 3
  store i32 %96, ptr %NEXT_PC, align 4
  %97 = load i32, ptr %ESP, align 4
  %98 = load ptr, ptr %MEMORY, align 4
  %99 = sub i32 %97, 8
  store i32 %99, ptr %ESP, align 4
  %100 = icmp ult i32 %97, 8
  %101 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %100, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %102 = zext i1 %101 to i8
  %103 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %102, ptr %103, align 1
  %104 = trunc i32 %99 to i8
  %105 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %104)
  %106 = and i8 %105, 1
  %107 = xor i8 %106, 1
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %107, ptr %108, align 1
  %109 = xor i32 %99, %97
  %110 = xor i32 %109, 8
  %111 = trunc i32 %110 to i8
  %112 = lshr i8 %111, 4
  %113 = and i8 %112, 1
  %114 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %113, ptr %114, align 1
  %115 = icmp eq i32 %97, 8
  %116 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %115, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %117 = zext i1 %116 to i8
  %118 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %117, ptr %118, align 1
  %119 = icmp slt i32 %99, 0
  %120 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %119, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %121 = zext i1 %120 to i8
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %121, ptr %122, align 1
  %123 = xor i32 8, %97
  %124 = lshr i32 %123, 31
  %125 = lshr i32 %109, 31
  %126 = add nuw nsw i32 %125, %124
  %127 = icmp eq i32 %126, 2
  %128 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %127, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %129 = zext i1 %128 to i8
  %130 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %129, ptr %130, align 1
  store ptr %98, ptr %MEMORY, align 4
  br label %131

131:                                              ; preds = %94
  %132 = load i32, ptr %NEXT_PC, align 4
  store i32 %132, ptr %PC, align 4
  %133 = add i32 %132, 3
  store i32 %133, ptr %NEXT_PC, align 4
  %134 = load i32, ptr %EDI, align 4
  %135 = load i32, ptr %DSBASE, align 4
  %136 = add i32 %134, 4
  %137 = add i32 %136, %135
  %138 = load ptr, ptr %MEMORY, align 4
  %139 = call noundef i32 @__remill_read_memory_32(ptr noundef %138, i32 noundef %137) #4
  store i32 %139, ptr %EAX, align 4
  store ptr %138, ptr %MEMORY, align 4
  br label %140

140:                                              ; preds = %131
  %141 = load i32, ptr %NEXT_PC, align 4
  store i32 %141, ptr %PC, align 4
  %142 = add i32 %141, 8
  store i32 %142, ptr %NEXT_PC, align 4
  %143 = load i32, ptr %ESP, align 4
  %144 = load i32, ptr %SSBASE, align 4
  %145 = add i32 %143, 4
  %146 = add i32 %145, %144
  %147 = load ptr, ptr %MEMORY, align 4
  %148 = call noundef ptr @__remill_write_memory_32(ptr noundef %147, i32 noundef %146, i32 noundef 0) #4
  store ptr %148, ptr %MEMORY, align 4
  br label %149

149:                                              ; preds = %140
  %150 = load i32, ptr %NEXT_PC, align 4
  store i32 %150, ptr %PC, align 4
  %151 = add i32 %150, 5
  store i32 %151, ptr %NEXT_PC, align 4
  %152 = load i32, ptr %EAX, align 4
  %153 = load i32, ptr %DSBASE, align 4
  %154 = add i32 %152, 48
  %155 = add i32 %154, %153
  %156 = load ptr, ptr %MEMORY, align 4
  %157 = call i32 @__remill_read_memory_32(ptr noundef %156, i32 noundef %155) #4
  store i32 %157, ptr %XMM0, align 1
  %158 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %158, align 1
  %159 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %159, align 1
  %160 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %160, align 1
  store ptr %156, ptr %MEMORY, align 4
  br label %161

161:                                              ; preds = %149
  %162 = load i32, ptr %NEXT_PC, align 4
  store i32 %162, ptr %PC, align 4
  %163 = add i32 %162, 3
  store i32 %163, ptr %NEXT_PC, align 4
  %164 = load ptr, ptr %MEMORY, align 4
  %165 = load i32, ptr %XMM0, align 1
  %166 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %167 = load i32, ptr %166, align 1
  %168 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %169 = load i32, ptr %168, align 1
  %170 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %171 = load i32, ptr %170, align 1
  %172 = sitofp i32 %165 to float
  %173 = sitofp i32 %167 to float
  %174 = sitofp i32 %169 to float
  %175 = sitofp i32 %171 to float
  store float %172, ptr %XMM0, align 1
  %176 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %173, ptr %176, align 1
  %177 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %174, ptr %177, align 1
  %178 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %175, ptr %178, align 1
  store ptr %164, ptr %MEMORY, align 4
  br label %179

179:                                              ; preds = %161
  %180 = load i32, ptr %NEXT_PC, align 4
  store i32 %180, ptr %PC, align 4
  %181 = add i32 %180, 5
  store i32 %181, ptr %NEXT_PC, align 4
  %182 = load i32, ptr %ESP, align 4
  %183 = load i32, ptr %SSBASE, align 4
  %184 = add i32 %182, %183
  %185 = load ptr, ptr %MEMORY, align 4
  %186 = load float, ptr %XMM0, align 1
  %187 = call noundef ptr @__remill_write_memory_f32(ptr noundef %185, i32 noundef %184, float noundef %186) #4
  store ptr %187, ptr %MEMORY, align 4
  br label %188

188:                                              ; preds = %179
  %189 = load i32, ptr %NEXT_PC, align 4
  store i32 %189, ptr %PC, align 4
  %190 = add i32 %189, 6
  store i32 %190, ptr %NEXT_PC, align 4
  %191 = load i32, ptr %DSBASE, align 4
  %192 = add i32 11778232, %191
  %193 = load i32, ptr %NEXT_PC, align 4
  %194 = load ptr, ptr %MEMORY, align 4
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %196 = load i32, ptr %195, align 8
  %197 = add i32 %196, -4
  %198 = call noundef i32 @__remill_read_memory_32(ptr noundef %194, i32 noundef %192) #4
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %200 = load i32, ptr %199, align 8
  %201 = add i32 %200, %197
  %202 = call noundef ptr @__remill_write_memory_32(ptr noundef %194, i32 noundef %201, i32 noundef %193) #4
  store i32 %197, ptr %195, align 8
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %198, ptr %203, align 8
  store i32 %198, ptr %NEXT_PC, align 4
  store i32 %193, ptr %RETURN_PC, align 4
  store ptr %202, ptr %MEMORY, align 4
  %204 = load ptr, ptr %MEMORY, align 4
  %205 = load i32, ptr %PC, align 4
  %206 = call ptr @__remill_function_call(ptr %state, i32 %205, ptr %204)
  br label %207

207:                                              ; preds = %188
  %208 = load i32, ptr %RETURN_PC, align 4
  store i32 %208, ptr %NEXT_PC, align 4
  br label %209

209:                                              ; preds = %207
  %210 = load i32, ptr %NEXT_PC, align 4
  store i32 %210, ptr %PC, align 4
  %211 = add i32 %210, 3
  store i32 %211, ptr %NEXT_PC, align 4
  %212 = load i32, ptr %EBP, align 4
  %213 = load i32, ptr %SSBASE, align 4
  %214 = sub i32 %212, 8
  %215 = add i32 %214, %213
  %216 = load i32, ptr %PC, align 4
  %217 = load ptr, ptr %MEMORY, align 4
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %215, ptr %218, align 16
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %220 = load i16, ptr %219, align 2
  %221 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %220, ptr %221, align 4
  %222 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %222, align 2
  %223 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %216, ptr %223, align 8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %225 = load i16, ptr %224, align 2
  %226 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %225, ptr %226, align 4
  %227 = load x86_fp80, ptr %ST0, align 1
  %228 = fcmp ueq x86_fp80 %227, 0xK00000000000000000000
  br i1 %228, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %229

229:                                              ; preds = %209
  %230 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %227) #5
  %231 = fcmp oeq x86_fp80 %230, 0xK7FFF8000000000000000
  br i1 %231, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %232

232:                                              ; preds = %229
  %233 = fcmp olt x86_fp80 %230, 0xK00018000000000000000
  %234 = zext i1 %233 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit: ; preds = %232, %229, %209
  %235 = phi i8 [ 0, %209 ], [ %234, %232 ], [ 0, %229 ]
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %235, ptr %236, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #6
  %237 = fptrunc x86_fp80 %227 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #6
  %238 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %240 = load i8, ptr %239, align 1
  %241 = trunc i32 %238 to i8
  %242 = and i8 %241, 1
  %243 = or i8 %242, %240
  store i8 %243, ptr %239, align 1
  %244 = load i8, ptr %236, align 1
  %245 = lshr i8 %241, 1
  %246 = and i8 %245, 1
  %247 = or i8 %246, %244
  store i8 %247, ptr %236, align 1
  %248 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %249 = load i8, ptr %248, align 1
  %250 = lshr i8 %241, 2
  %251 = and i8 %250, 1
  %252 = or i8 %249, %251
  store i8 %252, ptr %248, align 1
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %254 = load i8, ptr %253, align 1
  %255 = lshr i8 %241, 3
  %256 = and i8 %255, 1
  %257 = or i8 %254, %256
  store i8 %257, ptr %253, align 1
  %258 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %259 = load i8, ptr %258, align 1
  %260 = lshr i8 %241, 4
  %261 = and i8 %260, 1
  %262 = or i8 %259, %261
  store i8 %262, ptr %258, align 1
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %264 = load i8, ptr %263, align 1
  %265 = lshr i8 %241, 5
  %266 = and i8 %265, 1
  %267 = or i8 %264, %266
  store i8 %267, ptr %263, align 1
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %269 = load i8, ptr %268, align 1
  %270 = lshr i8 %241, 6
  %271 = and i8 %270, 1
  %272 = or i8 %269, %271
  store i8 %272, ptr %268, align 1
  %273 = call noundef ptr @__remill_write_memory_f32(ptr noundef %217, i32 noundef %215, float noundef %237) #4
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %275 = load x86_fp80, ptr %274, align 2
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %274, ptr noundef nonnull align 2 dereferenceable(10) %276, i32 10, i1 false)
  %277 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %276, ptr noundef nonnull align 2 dereferenceable(10) %277, i32 10, i1 false)
  %278 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %277, ptr noundef nonnull align 2 dereferenceable(10) %278, i32 10, i1 false)
  %279 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %278, ptr noundef nonnull align 2 dereferenceable(10) %279, i32 10, i1 false)
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %279, ptr noundef nonnull align 2 dereferenceable(10) %280, i32 10, i1 false)
  %281 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %280, ptr noundef nonnull align 2 dereferenceable(10) %281, i32 10, i1 false)
  %282 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %281, ptr noundef nonnull align 2 dereferenceable(10) %282, i32 10, i1 false)
  store x86_fp80 %275, ptr %282, align 2
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %284 = load i16, ptr %283, align 2
  %285 = add i16 %284, 2048
  %286 = and i16 %285, 14336
  %287 = and i16 %284, -14337
  %288 = or disjoint i16 %286, %287
  store i16 %288, ptr %283, align 2
  store ptr %273, ptr %MEMORY, align 4
  br label %289

289:                                              ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit
  %290 = load i32, ptr %NEXT_PC, align 4
  store i32 %290, ptr %PC, align 4
  %291 = add i32 %290, 5
  store i32 %291, ptr %NEXT_PC, align 4
  %292 = load i32, ptr %EBP, align 4
  %293 = load i32, ptr %SSBASE, align 4
  %294 = sub i32 %292, 8
  %295 = add i32 %294, %293
  %296 = load ptr, ptr %MEMORY, align 4
  %297 = call float @__remill_read_memory_f32(ptr noundef %296, i32 noundef %295) #4
  store float %297, ptr %XMM0, align 1
  %298 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %298, align 1
  %299 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %299, align 1
  %300 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %300, align 1
  store ptr %296, ptr %MEMORY, align 4
  br label %301

301:                                              ; preds = %289
  %302 = load i32, ptr %NEXT_PC, align 4
  store i32 %302, ptr %PC, align 4
  %303 = add i32 %302, 3
  store i32 %303, ptr %NEXT_PC, align 4
  %304 = load i32, ptr %ESP, align 4
  %305 = load ptr, ptr %MEMORY, align 4
  %306 = add i32 8, %304
  store i32 %306, ptr %ESP, align 4
  %307 = icmp ult i32 %306, %304
  %308 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %307, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %309 = zext i1 %308 to i8
  %310 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %309, ptr %310, align 1
  %311 = trunc i32 %306 to i8
  %312 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %311)
  %313 = and i8 %312, 1
  %314 = xor i8 %313, 1
  %315 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %314, ptr %315, align 1
  %316 = xor i32 %306, %304
  %317 = xor i32 %316, 8
  %318 = trunc i32 %317 to i8
  %319 = lshr i8 %318, 4
  %320 = and i8 %319, 1
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %320, ptr %321, align 1
  %322 = icmp eq i32 %306, 0
  %323 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %322, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %324 = zext i1 %323 to i8
  %325 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %324, ptr %325, align 1
  %326 = icmp slt i32 %306, 0
  %327 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %326, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %328 = zext i1 %327 to i8
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %328, ptr %329, align 1
  %330 = lshr i32 %316, 31
  %331 = xor i32 %306, 8
  %332 = lshr i32 %331, 31
  %333 = add nuw nsw i32 %330, %332
  %334 = icmp eq i32 %333, 2
  %335 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %334, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %336 = zext i1 %335 to i8
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %336, ptr %337, align 1
  store ptr %305, ptr %MEMORY, align 4
  br label %338

338:                                              ; preds = %301
  %339 = load i32, ptr %NEXT_PC, align 4
  store i32 %339, ptr %PC, align 4
  %340 = add i32 %339, 5
  store i32 %340, ptr %NEXT_PC, align 4
  %341 = load i32, ptr %EBP, align 4
  %342 = load i32, ptr %SSBASE, align 4
  %343 = sub i32 %341, 4
  %344 = add i32 %343, %342
  %345 = load ptr, ptr %MEMORY, align 4
  %346 = load float, ptr %XMM0, align 1
  %347 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %348 = load float, ptr %347, align 1
  %349 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %350 = load float, ptr %349, align 1
  %351 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %352 = load float, ptr %351, align 1
  %353 = call float @__remill_read_memory_f32(ptr noundef %345, i32 noundef %344) #4
  %354 = fcmp uno float %346, %353
  br i1 %354, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %355

355:                                              ; preds = %338
  %356 = fcmp oeq float %346, 0.000000e+00
  %357 = fcmp oeq float %353, 0.000000e+00
  %358 = and i1 %356, %357
  br i1 %358, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %359

359:                                              ; preds = %355
  %360 = fcmp ult float %346, %353
  br i1 %360, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %361

361:                                              ; preds = %359
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit: ; preds = %361, %359, %355, %338
  %362 = phi float [ %346, %359 ], [ %353, %338 ], [ %353, %361 ], [ %353, %355 ]
  store float %362, ptr %XMM0, align 1
  %363 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %348, ptr %363, align 1
  %364 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %350, ptr %364, align 1
  %365 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %352, ptr %365, align 1
  store ptr %345, ptr %MEMORY, align 4
  br label %366

366:                                              ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit
  %367 = load i32, ptr %NEXT_PC, align 4
  store i32 %367, ptr %PC, align 4
  %368 = add i32 %367, 2
  store i32 %368, ptr %NEXT_PC, align 4
  %369 = load i32, ptr %EDI, align 4
  %370 = load ptr, ptr %MEMORY, align 4
  store i32 %369, ptr %ECX, align 4
  store ptr %370, ptr %MEMORY, align 4
  br label %371

371:                                              ; preds = %366
  %372 = load i32, ptr %NEXT_PC, align 4
  store i32 %372, ptr %PC, align 4
  %373 = add i32 %372, 7
  store i32 %373, ptr %NEXT_PC, align 4
  %374 = load i32, ptr %EDI, align 4
  %375 = load i32, ptr %DSBASE, align 4
  %376 = add i32 %374, 24
  %377 = add i32 %376, %375
  %378 = load ptr, ptr %MEMORY, align 4
  %379 = call noundef ptr @__remill_write_memory_32(ptr noundef %378, i32 noundef %377, i32 noundef 0) #4
  store ptr %379, ptr %MEMORY, align 4
  br label %380

380:                                              ; preds = %371
  %381 = load i32, ptr %NEXT_PC, align 4
  store i32 %381, ptr %PC, align 4
  %382 = add i32 %381, 5
  store i32 %382, ptr %NEXT_PC, align 4
  %383 = load i32, ptr %EDI, align 4
  %384 = load i32, ptr %DSBASE, align 4
  %385 = add i32 %383, 16
  %386 = add i32 %385, %384
  %387 = load ptr, ptr %MEMORY, align 4
  %388 = load float, ptr %XMM0, align 1
  %389 = call noundef ptr @__remill_write_memory_f32(ptr noundef %387, i32 noundef %386, float noundef %388) #4
  store ptr %389, ptr %MEMORY, align 4
  br label %390

390:                                              ; preds = %380
  %391 = load i32, ptr %NEXT_PC, align 4
  store i32 %391, ptr %PC, align 4
  %392 = add i32 %391, 5
  store i32 %392, ptr %NEXT_PC, align 4
  %393 = load i32, ptr %NEXT_PC, align 4
  %394 = sub i32 %393, 451
  %395 = load i32, ptr %NEXT_PC, align 4
  %396 = load ptr, ptr %MEMORY, align 4
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %398 = load i32, ptr %397, align 8
  %399 = add i32 %398, -4
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %401 = load i32, ptr %400, align 8
  %402 = add i32 %399, %401
  %403 = call noundef ptr @__remill_write_memory_32(ptr noundef %396, i32 noundef %402, i32 noundef %395) #4
  store i32 %399, ptr %397, align 8
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %394, ptr %404, align 8
  store i32 %394, ptr %NEXT_PC, align 4
  store i32 %395, ptr %RETURN_PC, align 4
  store ptr %403, ptr %MEMORY, align 4
  %405 = load ptr, ptr %MEMORY, align 4
  %406 = load i32, ptr %PC, align 4
  %407 = call ptr @sub_409f60(ptr %state, i32 %406, ptr %405)
  %408 = load i32, ptr %RETURN_PC, align 4
  store i32 %408, ptr %NEXT_PC, align 4
  br label %409

409:                                              ; preds = %390
  %410 = load i32, ptr %NEXT_PC, align 4
  store i32 %410, ptr %PC, align 4
  %411 = add i32 %410, 3
  store i32 %411, ptr %NEXT_PC, align 4
  %412 = load i32, ptr %EDI, align 4
  %413 = load i32, ptr %DSBASE, align 4
  %414 = add i32 %412, 4
  %415 = add i32 %414, %413
  %416 = load ptr, ptr %MEMORY, align 4
  %417 = call noundef i32 @__remill_read_memory_32(ptr noundef %416, i32 noundef %415) #4
  store i32 %417, ptr %EAX, align 4
  store ptr %416, ptr %MEMORY, align 4
  br label %418

418:                                              ; preds = %409
  %419 = load i32, ptr %NEXT_PC, align 4
  store i32 %419, ptr %PC, align 4
  %420 = add i32 %419, 2
  store i32 %420, ptr %NEXT_PC, align 4
  %421 = load i32, ptr %ESI, align 4
  %422 = load i32, ptr %ESI, align 4
  %423 = load ptr, ptr %MEMORY, align 4
  %424 = xor i32 %422, %421
  store i32 %424, ptr %ESI, align 4
  %425 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %425, align 1
  %426 = trunc i32 %424 to i8
  %427 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %426)
  %428 = and i8 %427, 1
  %429 = xor i8 %428, 1
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %429, ptr %430, align 1
  %431 = icmp eq i32 %421, %422
  %432 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %431, i32 noundef %421, i32 noundef %422, i32 noundef %424) #4
  %433 = zext i1 %432 to i8
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %433, ptr %434, align 1
  %435 = icmp slt i32 %424, 0
  %436 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %435, i32 noundef %421, i32 noundef %422, i32 noundef %424) #4
  %437 = zext i1 %436 to i8
  %438 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %437, ptr %438, align 1
  %439 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %439, align 1
  %440 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %440, align 1
  %441 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %441, ptr %440, align 1
  store ptr %423, ptr %MEMORY, align 4
  br label %442

442:                                              ; preds = %418
  %443 = load i32, ptr %NEXT_PC, align 4
  store i32 %443, ptr %PC, align 4
  %444 = add i32 %443, 3
  store i32 %444, ptr %NEXT_PC, align 4
  %445 = load i32, ptr %EAX, align 4
  %446 = load i32, ptr %DSBASE, align 4
  %447 = add i32 %445, 28
  %448 = add i32 %447, %446
  %449 = load i32, ptr %ESI, align 4
  %450 = load ptr, ptr %MEMORY, align 4
  %451 = call noundef i32 @__remill_read_memory_32(ptr noundef %450, i32 noundef %448) #4
  %452 = sub i32 %451, %449
  %453 = icmp ult i32 %451, %449
  %454 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %453, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %455 = zext i1 %454 to i8
  %456 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %455, ptr %456, align 1
  %457 = trunc i32 %452 to i8
  %458 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %457)
  %459 = and i8 %458, 1
  %460 = xor i8 %459, 1
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %460, ptr %461, align 1
  %462 = xor i32 %452, %451
  %463 = xor i32 %462, %449
  %464 = trunc i32 %463 to i8
  %465 = lshr i8 %464, 4
  %466 = and i8 %465, 1
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %466, ptr %467, align 1
  %468 = icmp eq i32 %451, %449
  %469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %468, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %470 = zext i1 %469 to i8
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %470, ptr %471, align 1
  %472 = icmp slt i32 %452, 0
  %473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %472, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %474 = zext i1 %473 to i8
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %474, ptr %475, align 1
  %476 = xor i32 %451, %449
  %477 = lshr i32 %476, 31
  %478 = lshr i32 %462, 31
  %479 = add nuw nsw i32 %478, %477
  %480 = icmp eq i32 %479, 2
  %481 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %480, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %482 = zext i1 %481 to i8
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %482, ptr %483, align 1
  store ptr %450, ptr %MEMORY, align 4
  br label %484

484:                                              ; preds = %442
  %485 = load i32, ptr %NEXT_PC, align 4
  store i32 %485, ptr %PC, align 4
  %486 = add i32 %485, 2
  store i32 %486, ptr %NEXT_PC, align 4
  %487 = load i32, ptr %NEXT_PC, align 4
  %488 = add i32 %487, 63
  %489 = load i32, ptr %NEXT_PC, align 4
  %490 = load ptr, ptr %MEMORY, align 4
  %491 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %492 = load i8, ptr %491, align 1
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %494 = load i8, ptr %493, align 1
  %495 = or i8 %494, %492
  %496 = icmp ne i8 %495, 0
  %497 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %496) #7
  %498 = zext i1 %497 to i8
  store i8 %498, ptr %BRANCH_TAKEN, align 1
  %499 = select i1 %497, i32 %488, i32 %489
  store i32 %499, ptr %NEXT_PC, align 4
  store ptr %490, ptr %MEMORY, align 4
  %500 = load i8, ptr %BRANCH_TAKEN, align 1
  %501 = icmp eq i8 %500, 1
  br i1 %501, label %502, label %526

502:                                              ; preds = %898, %484
  %503 = load i32, ptr %NEXT_PC, align 4
  store i32 %503, ptr %PC, align 4
  %504 = add i32 %503, 2
  store i32 %504, ptr %NEXT_PC, align 4
  %505 = load i32, ptr %ESI, align 4
  %506 = load i32, ptr %ESI, align 4
  %507 = load ptr, ptr %MEMORY, align 4
  %508 = xor i32 %506, %505
  store i32 %508, ptr %ESI, align 4
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %509, align 1
  %510 = trunc i32 %508 to i8
  %511 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %510)
  %512 = and i8 %511, 1
  %513 = xor i8 %512, 1
  %514 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %513, ptr %514, align 1
  %515 = icmp eq i32 %505, %506
  %516 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %515, i32 noundef %505, i32 noundef %506, i32 noundef %508) #4
  %517 = zext i1 %516 to i8
  %518 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %517, ptr %518, align 1
  %519 = icmp slt i32 %508, 0
  %520 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %519, i32 noundef %505, i32 noundef %506, i32 noundef %508) #4
  %521 = zext i1 %520 to i8
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %521, ptr %522, align 1
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %523, align 1
  %524 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %524, align 1
  %525 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %525, ptr %524, align 1
  store ptr %507, ptr %MEMORY, align 4
  br label %913

526:                                              ; preds = %484
  %527 = load i32, ptr %NEXT_PC, align 4
  store i32 %527, ptr %PC, align 4
  %528 = add i32 %527, 3
  store i32 %528, ptr %NEXT_PC, align 4
  %529 = load i32, ptr %EAX, align 4
  %530 = load i32, ptr %DSBASE, align 4
  %531 = add i32 %529, %530
  %532 = load ptr, ptr %MEMORY, align 4
  store ptr %532, ptr %MEMORY, align 4
  br label %533

533:                                              ; preds = %898, %526
  %534 = load i32, ptr %NEXT_PC, align 4
  store i32 %534, ptr %PC, align 4
  %535 = add i32 %534, 2
  store i32 %535, ptr %NEXT_PC, align 4
  %536 = load i32, ptr %EAX, align 4
  %537 = load i32, ptr %EAX, align 4
  %538 = load ptr, ptr %MEMORY, align 4
  %539 = and i32 %537, %536
  %540 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %540, align 1
  %541 = trunc i32 %539 to i8
  %542 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %541)
  %543 = and i8 %542, 1
  %544 = xor i8 %543, 1
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %544, ptr %545, align 1
  %546 = icmp eq i32 %539, 0
  %547 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %546, i32 noundef %536, i32 noundef %537, i32 noundef %539) #4
  %548 = zext i1 %547 to i8
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %548, ptr %549, align 1
  %550 = icmp slt i32 %539, 0
  %551 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %550, i32 noundef %536, i32 noundef %537, i32 noundef %539) #4
  %552 = zext i1 %551 to i8
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %552, ptr %553, align 1
  %554 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %554, align 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %555, align 1
  %556 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %556, ptr %555, align 1
  store ptr %538, ptr %MEMORY, align 4
  br label %557

557:                                              ; preds = %533
  %558 = load i32, ptr %NEXT_PC, align 4
  store i32 %558, ptr %PC, align 4
  %559 = add i32 %558, 2
  store i32 %559, ptr %NEXT_PC, align 4
  %560 = load i32, ptr %NEXT_PC, align 4
  %561 = add i32 %560, 9
  %562 = load i32, ptr %NEXT_PC, align 4
  %563 = load ptr, ptr %MEMORY, align 4
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %565 = load i8, ptr %564, align 1
  %566 = icmp ne i8 %565, 0
  %567 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %566) #7
  %568 = zext i1 %567 to i8
  store i8 %568, ptr %BRANCH_TAKEN, align 1
  %569 = select i1 %567, i32 %561, i32 %562
  store i32 %569, ptr %NEXT_PC, align 4
  store ptr %563, ptr %MEMORY, align 4
  %570 = load i8, ptr %BRANCH_TAKEN, align 1
  %571 = icmp eq i8 %570, 1
  br i1 %571, label %572, label %583

572:                                              ; preds = %662, %607, %557
  %573 = load i32, ptr %NEXT_PC, align 4
  store i32 %573, ptr %PC, align 4
  %574 = add i32 %573, 5
  store i32 %574, ptr %NEXT_PC, align 4
  %575 = load ptr, ptr %MEMORY, align 4
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %577 = load i32, ptr %576, align 8
  %578 = add i32 %577, -4
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %580 = load i32, ptr %579, align 8
  %581 = add i32 %578, %580
  %582 = call noundef ptr @__remill_write_memory_32(ptr noundef %575, i32 noundef %581, i32 noundef 11785564) #4
  store i32 %578, ptr %576, align 8
  store ptr %582, ptr %MEMORY, align 4
  br label %690

583:                                              ; preds = %557
  %584 = load i32, ptr %NEXT_PC, align 4
  store i32 %584, ptr %PC, align 4
  %585 = add i32 %584, 2
  store i32 %585, ptr %NEXT_PC, align 4
  %586 = load i32, ptr %ESI, align 4
  %587 = load i32, ptr %ESI, align 4
  %588 = load ptr, ptr %MEMORY, align 4
  %589 = and i32 %587, %586
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %590, align 1
  %591 = trunc i32 %589 to i8
  %592 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %591)
  %593 = and i8 %592, 1
  %594 = xor i8 %593, 1
  %595 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %594, ptr %595, align 1
  %596 = icmp eq i32 %589, 0
  %597 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %596, i32 noundef %586, i32 noundef %587, i32 noundef %589) #4
  %598 = zext i1 %597 to i8
  %599 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %598, ptr %599, align 1
  %600 = icmp slt i32 %589, 0
  %601 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %600, i32 noundef %586, i32 noundef %587, i32 noundef %589) #4
  %602 = zext i1 %601 to i8
  %603 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %602, ptr %603, align 1
  %604 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %604, align 1
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %605, align 1
  %606 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %606, ptr %605, align 1
  store ptr %588, ptr %MEMORY, align 4
  br label %607

607:                                              ; preds = %583
  %608 = load i32, ptr %NEXT_PC, align 4
  store i32 %608, ptr %PC, align 4
  %609 = add i32 %608, 2
  store i32 %609, ptr %NEXT_PC, align 4
  %610 = load i32, ptr %NEXT_PC, align 4
  %611 = add i32 %610, 5
  %612 = load i32, ptr %NEXT_PC, align 4
  %613 = load ptr, ptr %MEMORY, align 4
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %615 = load i8, ptr %614, align 1
  store i8 %615, ptr %BRANCH_TAKEN, align 1
  %616 = icmp eq i8 %615, 0
  %617 = select i1 %616, i32 %612, i32 %611
  store i32 %617, ptr %NEXT_PC, align 4
  store ptr %613, ptr %MEMORY, align 4
  %618 = load i8, ptr %BRANCH_TAKEN, align 1
  %619 = icmp eq i8 %618, 1
  br i1 %619, label %572, label %620

620:                                              ; preds = %607
  %621 = load i32, ptr %NEXT_PC, align 4
  store i32 %621, ptr %PC, align 4
  %622 = add i32 %621, 3
  store i32 %622, ptr %NEXT_PC, align 4
  %623 = load i32, ptr %ESI, align 4
  %624 = load i32, ptr %EAX, align 4
  %625 = load i32, ptr %DSBASE, align 4
  %626 = add i32 %624, 28
  %627 = add i32 %626, %625
  %628 = load ptr, ptr %MEMORY, align 4
  %629 = call noundef i32 @__remill_read_memory_32(ptr noundef %628, i32 noundef %627) #4
  %630 = sub i32 %623, %629
  %631 = icmp ult i32 %623, %629
  %632 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %631, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %633 = zext i1 %632 to i8
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %633, ptr %634, align 1
  %635 = trunc i32 %630 to i8
  %636 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %635)
  %637 = and i8 %636, 1
  %638 = xor i8 %637, 1
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %638, ptr %639, align 1
  %640 = xor i32 %630, %623
  %641 = xor i32 %640, %629
  %642 = trunc i32 %641 to i8
  %643 = lshr i8 %642, 4
  %644 = and i8 %643, 1
  %645 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %644, ptr %645, align 1
  %646 = icmp eq i32 %623, %629
  %647 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %646, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %648 = zext i1 %647 to i8
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %648, ptr %649, align 1
  %650 = icmp slt i32 %630, 0
  %651 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %650, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %652 = zext i1 %651 to i8
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %652, ptr %653, align 1
  %654 = xor i32 %629, %623
  %655 = lshr i32 %654, 31
  %656 = lshr i32 %640, 31
  %657 = add nuw nsw i32 %656, %655
  %658 = icmp eq i32 %657, 2
  %659 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %658, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %660 = zext i1 %659 to i8
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %660, ptr %661, align 1
  store ptr %628, ptr %MEMORY, align 4
  br label %662

662:                                              ; preds = %620
  %663 = load i32, ptr %NEXT_PC, align 4
  store i32 %663, ptr %PC, align 4
  %664 = add i32 %663, 2
  store i32 %664, ptr %NEXT_PC, align 4
  %665 = load i32, ptr %NEXT_PC, align 4
  %666 = add i32 %665, 15
  %667 = load i32, ptr %NEXT_PC, align 4
  %668 = load ptr, ptr %MEMORY, align 4
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %670 = load i8, ptr %669, align 1
  %671 = icmp ne i8 %670, 0
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %673 = load i8, ptr %672, align 1
  %674 = icmp ne i8 %673, 0
  %675 = xor i1 %671, %674
  %676 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %675) #7
  %677 = zext i1 %676 to i8
  store i8 %677, ptr %BRANCH_TAKEN, align 1
  %678 = select i1 %676, i32 %666, i32 %667
  store i32 %678, ptr %NEXT_PC, align 4
  store ptr %668, ptr %MEMORY, align 4
  %679 = load i8, ptr %BRANCH_TAKEN, align 1
  %680 = icmp eq i8 %679, 1
  br i1 %680, label %681, label %572

681:                                              ; preds = %720, %662
  %682 = load i32, ptr %NEXT_PC, align 4
  store i32 %682, ptr %PC, align 4
  %683 = add i32 %682, 3
  store i32 %683, ptr %NEXT_PC, align 4
  %684 = load i32, ptr %EDI, align 4
  %685 = load i32, ptr %DSBASE, align 4
  %686 = add i32 %684, 8
  %687 = add i32 %686, %685
  %688 = load ptr, ptr %MEMORY, align 4
  %689 = call noundef i32 @__remill_read_memory_32(ptr noundef %688, i32 noundef %687) #4
  store i32 %689, ptr %EAX, align 4
  store ptr %688, ptr %MEMORY, align 4
  br label %757

690:                                              ; preds = %572
  %691 = load i32, ptr %NEXT_PC, align 4
  store i32 %691, ptr %PC, align 4
  %692 = add i32 %691, 2
  store i32 %692, ptr %NEXT_PC, align 4
  %693 = load ptr, ptr %MEMORY, align 4
  %694 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %695 = load i32, ptr %694, align 8
  %696 = add i32 %695, -4
  %697 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %698 = load i32, ptr %697, align 8
  %699 = add i32 %696, %698
  %700 = call noundef ptr @__remill_write_memory_32(ptr noundef %693, i32 noundef %699, i32 noundef 16) #4
  store i32 %696, ptr %694, align 8
  store ptr %700, ptr %MEMORY, align 4
  br label %701

701:                                              ; preds = %690
  %702 = load i32, ptr %NEXT_PC, align 4
  store i32 %702, ptr %PC, align 4
  %703 = add i32 %702, 5
  store i32 %703, ptr %NEXT_PC, align 4
  %704 = load i32, ptr %NEXT_PC, align 4
  %705 = add i32 %704, 6425303
  %706 = load i32, ptr %NEXT_PC, align 4
  %707 = load ptr, ptr %MEMORY, align 4
  %708 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %709 = load i32, ptr %708, align 8
  %710 = add i32 %709, -4
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %712 = load i32, ptr %711, align 8
  %713 = add i32 %710, %712
  %714 = call noundef ptr @__remill_write_memory_32(ptr noundef %707, i32 noundef %713, i32 noundef %706) #4
  store i32 %710, ptr %708, align 8
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %705, ptr %715, align 8
  store i32 %705, ptr %NEXT_PC, align 4
  store i32 %706, ptr %RETURN_PC, align 4
  store ptr %714, ptr %MEMORY, align 4
  %716 = load ptr, ptr %MEMORY, align 4
  %717 = load i32, ptr %PC, align 4
  %718 = call ptr @sub_a2ac20(ptr %state, i32 %717, ptr %716)
  %719 = load i32, ptr %RETURN_PC, align 4
  store i32 %719, ptr %NEXT_PC, align 4
  br label %720

720:                                              ; preds = %701
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 3
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load i32, ptr %ESP, align 4
  %724 = load ptr, ptr %MEMORY, align 4
  %725 = add i32 8, %723
  store i32 %725, ptr %ESP, align 4
  %726 = icmp ult i32 %725, %723
  %727 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %726, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %728 = zext i1 %727 to i8
  %729 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %728, ptr %729, align 1
  %730 = trunc i32 %725 to i8
  %731 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %730)
  %732 = and i8 %731, 1
  %733 = xor i8 %732, 1
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %733, ptr %734, align 1
  %735 = xor i32 %725, %723
  %736 = xor i32 %735, 8
  %737 = trunc i32 %736 to i8
  %738 = lshr i8 %737, 4
  %739 = and i8 %738, 1
  %740 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %739, ptr %740, align 1
  %741 = icmp eq i32 %725, 0
  %742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %741, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %743 = zext i1 %742 to i8
  %744 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %743, ptr %744, align 1
  %745 = icmp slt i32 %725, 0
  %746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %745, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %747 = zext i1 %746 to i8
  %748 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %747, ptr %748, align 1
  %749 = lshr i32 %735, 31
  %750 = xor i32 %725, 8
  %751 = lshr i32 %750, 31
  %752 = add nuw nsw i32 %749, %751
  %753 = icmp eq i32 %752, 2
  %754 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %753, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %755 = zext i1 %754 to i8
  %756 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %755, ptr %756, align 1
  store ptr %724, ptr %MEMORY, align 4
  br label %681

757:                                              ; preds = %681
  %758 = load i32, ptr %NEXT_PC, align 4
  store i32 %758, ptr %PC, align 4
  %759 = add i32 %758, 2
  store i32 %759, ptr %NEXT_PC, align 4
  %760 = load i32, ptr %EDI, align 4
  %761 = load ptr, ptr %MEMORY, align 4
  store i32 %760, ptr %ECX, align 4
  store ptr %761, ptr %MEMORY, align 4
  br label %762

762:                                              ; preds = %757
  %763 = load i32, ptr %NEXT_PC, align 4
  store i32 %763, ptr %PC, align 4
  %764 = add i32 %763, 5
  store i32 %764, ptr %NEXT_PC, align 4
  %765 = load i32, ptr %EBP, align 4
  %766 = load i32, ptr %SSBASE, align 4
  %767 = sub i32 %765, 4
  %768 = add i32 %767, %766
  %769 = load ptr, ptr %MEMORY, align 4
  %770 = call float @__remill_read_memory_f32(ptr noundef %769, i32 noundef %768) #4
  store float %770, ptr %XMM2, align 1
  %771 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %771, align 1
  %772 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %772, align 1
  %773 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %773, align 1
  store ptr %769, ptr %MEMORY, align 4
  br label %774

774:                                              ; preds = %762
  %775 = load i32, ptr %NEXT_PC, align 4
  store i32 %775, ptr %PC, align 4
  %776 = add i32 %775, 1
  store i32 %776, ptr %NEXT_PC, align 4
  %777 = load i32, ptr %ESI, align 4
  %778 = load ptr, ptr %MEMORY, align 4
  %779 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %780 = load i32, ptr %779, align 8
  %781 = add i32 %780, -4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %781, %783
  %785 = call noundef ptr @__remill_write_memory_32(ptr noundef %778, i32 noundef %784, i32 noundef %777) #4
  store i32 %781, ptr %779, align 8
  store ptr %785, ptr %MEMORY, align 4
  br label %786

786:                                              ; preds = %774
  %787 = load i32, ptr %NEXT_PC, align 4
  store i32 %787, ptr %PC, align 4
  %788 = add i32 %787, 7
  store i32 %788, ptr %NEXT_PC, align 4
  %789 = load i32, ptr %EAX, align 4
  %790 = load i32, ptr %ESI, align 4
  %791 = load i32, ptr %DSBASE, align 4
  %792 = mul i32 %790, 4
  %793 = add i32 %789, %792
  %794 = add i32 %793, %791
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = call noundef ptr @__remill_write_memory_32(ptr noundef %795, i32 noundef %794, i32 noundef 0) #4
  store ptr %796, ptr %MEMORY, align 4
  br label %797

797:                                              ; preds = %786
  %798 = load i32, ptr %NEXT_PC, align 4
  store i32 %798, ptr %PC, align 4
  %799 = add i32 %798, 5
  store i32 %799, ptr %NEXT_PC, align 4
  %800 = load i32, ptr %NEXT_PC, align 4
  %801 = sub i32 %800, 771
  %802 = load i32, ptr %NEXT_PC, align 4
  %803 = load ptr, ptr %MEMORY, align 4
  %804 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %805 = load i32, ptr %804, align 8
  %806 = add i32 %805, -4
  %807 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %808 = load i32, ptr %807, align 8
  %809 = add i32 %806, %808
  %810 = call noundef ptr @__remill_write_memory_32(ptr noundef %803, i32 noundef %809, i32 noundef %802) #4
  store i32 %806, ptr %804, align 8
  %811 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %801, ptr %811, align 8
  store i32 %801, ptr %NEXT_PC, align 4
  store i32 %802, ptr %RETURN_PC, align 4
  store ptr %810, ptr %MEMORY, align 4
  %812 = load ptr, ptr %MEMORY, align 4
  %813 = load i32, ptr %PC, align 4
  %814 = call ptr @sub_409e60(ptr %state, i32 %813, ptr %812)
  %815 = load i32, ptr %RETURN_PC, align 4
  store i32 %815, ptr %NEXT_PC, align 4
  br label %816

816:                                              ; preds = %797
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 3
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load i32, ptr %EDI, align 4
  %820 = load i32, ptr %DSBASE, align 4
  %821 = add i32 %819, 4
  %822 = add i32 %821, %820
  %823 = load ptr, ptr %MEMORY, align 4
  %824 = call noundef i32 @__remill_read_memory_32(ptr noundef %823, i32 noundef %822) #4
  store i32 %824, ptr %EAX, align 4
  store ptr %823, ptr %MEMORY, align 4
  br label %825

825:                                              ; preds = %816
  %826 = load i32, ptr %NEXT_PC, align 4
  store i32 %826, ptr %PC, align 4
  %827 = add i32 %826, 1
  store i32 %827, ptr %NEXT_PC, align 4
  %828 = load i32, ptr %ESI, align 4
  %829 = load ptr, ptr %MEMORY, align 4
  %830 = add i32 %828, 1
  store i32 %830, ptr %ESI, align 4
  %831 = trunc i32 %830 to i8
  %832 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %831)
  %833 = and i8 %832, 1
  %834 = xor i8 %833, 1
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %834, ptr %835, align 1
  %836 = xor i32 %830, %828
  %837 = trunc i32 %836 to i8
  %838 = lshr i8 %837, 4
  %839 = and i8 %838, 1
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %839, ptr %840, align 1
  %841 = icmp eq i32 %830, 0
  %842 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %841, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %843 = zext i1 %842 to i8
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %843, ptr %844, align 1
  %845 = icmp slt i32 %830, 0
  %846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %845, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %847 = zext i1 %846 to i8
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %847, ptr %848, align 1
  %849 = lshr i32 %836, 31
  %850 = lshr i32 %830, 31
  %851 = add nuw nsw i32 %849, %850
  %852 = icmp eq i32 %851, 2
  %853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %852, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %854 = zext i1 %853 to i8
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %854, ptr %855, align 1
  store ptr %829, ptr %MEMORY, align 4
  br label %856

856:                                              ; preds = %825
  %857 = load i32, ptr %NEXT_PC, align 4
  store i32 %857, ptr %PC, align 4
  %858 = add i32 %857, 3
  store i32 %858, ptr %NEXT_PC, align 4
  %859 = load i32, ptr %ESI, align 4
  %860 = load i32, ptr %EAX, align 4
  %861 = load i32, ptr %DSBASE, align 4
  %862 = add i32 %860, 28
  %863 = add i32 %862, %861
  %864 = load ptr, ptr %MEMORY, align 4
  %865 = call noundef i32 @__remill_read_memory_32(ptr noundef %864, i32 noundef %863) #4
  %866 = sub i32 %859, %865
  %867 = icmp ult i32 %859, %865
  %868 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %867, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %869 = zext i1 %868 to i8
  %870 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %869, ptr %870, align 1
  %871 = trunc i32 %866 to i8
  %872 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %871)
  %873 = and i8 %872, 1
  %874 = xor i8 %873, 1
  %875 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %874, ptr %875, align 1
  %876 = xor i32 %866, %859
  %877 = xor i32 %876, %865
  %878 = trunc i32 %877 to i8
  %879 = lshr i8 %878, 4
  %880 = and i8 %879, 1
  %881 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %880, ptr %881, align 1
  %882 = icmp eq i32 %859, %865
  %883 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %882, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %884 = zext i1 %883 to i8
  %885 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %884, ptr %885, align 1
  %886 = icmp slt i32 %866, 0
  %887 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %886, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %888 = zext i1 %887 to i8
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %888, ptr %889, align 1
  %890 = xor i32 %865, %859
  %891 = lshr i32 %890, 31
  %892 = lshr i32 %876, 31
  %893 = add nuw nsw i32 %892, %891
  %894 = icmp eq i32 %893, 2
  %895 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %894, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %896 = zext i1 %895 to i8
  %897 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %896, ptr %897, align 1
  store ptr %864, ptr %MEMORY, align 4
  br label %898

898:                                              ; preds = %856
  %899 = load i32, ptr %NEXT_PC, align 4
  store i32 %899, ptr %PC, align 4
  %900 = add i32 %899, 2
  store i32 %900, ptr %NEXT_PC, align 4
  %901 = load i32, ptr %NEXT_PC, align 4
  %902 = sub i32 %901, 60
  %903 = load i32, ptr %NEXT_PC, align 4
  %904 = load ptr, ptr %MEMORY, align 4
  %905 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %906 = load i8, ptr %905, align 1
  %907 = icmp ne i8 %906, 0
  %908 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %907) #7
  %909 = zext i1 %908 to i8
  store i8 %909, ptr %BRANCH_TAKEN, align 1
  %910 = select i1 %908, i32 %902, i32 %903
  store i32 %910, ptr %NEXT_PC, align 4
  store ptr %904, ptr %MEMORY, align 4
  %911 = load i8, ptr %BRANCH_TAKEN, align 1
  %912 = icmp eq i8 %911, 1
  br i1 %912, label %533, label %502

913:                                              ; preds = %502
  %914 = load i32, ptr %NEXT_PC, align 4
  store i32 %914, ptr %PC, align 4
  %915 = add i32 %914, 3
  store i32 %915, ptr %NEXT_PC, align 4
  %916 = load i32, ptr %EAX, align 4
  %917 = load i32, ptr %DSBASE, align 4
  %918 = add i32 %916, 36
  %919 = add i32 %918, %917
  %920 = load i32, ptr %ESI, align 4
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = call noundef i32 @__remill_read_memory_32(ptr noundef %921, i32 noundef %919) #4
  %923 = sub i32 %922, %920
  %924 = icmp ult i32 %922, %920
  %925 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %924, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %926 = zext i1 %925 to i8
  %927 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %926, ptr %927, align 1
  %928 = trunc i32 %923 to i8
  %929 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %928)
  %930 = and i8 %929, 1
  %931 = xor i8 %930, 1
  %932 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %931, ptr %932, align 1
  %933 = xor i32 %923, %922
  %934 = xor i32 %933, %920
  %935 = trunc i32 %934 to i8
  %936 = lshr i8 %935, 4
  %937 = and i8 %936, 1
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %937, ptr %938, align 1
  %939 = icmp eq i32 %922, %920
  %940 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %939, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %941 = zext i1 %940 to i8
  %942 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %941, ptr %942, align 1
  %943 = icmp slt i32 %923, 0
  %944 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %943, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %945 = zext i1 %944 to i8
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %945, ptr %946, align 1
  %947 = xor i32 %922, %920
  %948 = lshr i32 %947, 31
  %949 = lshr i32 %933, 31
  %950 = add nuw nsw i32 %949, %948
  %951 = icmp eq i32 %950, 2
  %952 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %951, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %953 = zext i1 %952 to i8
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %953, ptr %954, align 1
  store ptr %921, ptr %MEMORY, align 4
  br label %955

955:                                              ; preds = %913
  %956 = load i32, ptr %NEXT_PC, align 4
  store i32 %956, ptr %PC, align 4
  %957 = add i32 %956, 2
  store i32 %957, ptr %NEXT_PC, align 4
  %958 = load i32, ptr %NEXT_PC, align 4
  %959 = add i32 %958, 60
  %960 = load i32, ptr %NEXT_PC, align 4
  %961 = load ptr, ptr %MEMORY, align 4
  %962 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %963 = load i8, ptr %962, align 1
  %964 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %965 = load i8, ptr %964, align 1
  %966 = or i8 %965, %963
  %967 = icmp ne i8 %966, 0
  %968 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %967) #7
  %969 = zext i1 %968 to i8
  store i8 %969, ptr %BRANCH_TAKEN, align 1
  %970 = select i1 %968, i32 %959, i32 %960
  store i32 %970, ptr %NEXT_PC, align 4
  store ptr %961, ptr %MEMORY, align 4
  %971 = load i8, ptr %BRANCH_TAKEN, align 1
  %972 = icmp eq i8 %971, 1
  br i1 %972, label %973, label %978

973:                                              ; preds = %1343, %955
  %974 = load i32, ptr %NEXT_PC, align 4
  store i32 %974, ptr %PC, align 4
  %975 = load ptr, ptr %MEMORY, align 4
  %976 = load i32, ptr %PC, align 4
  %977 = tail call ptr @__remill_missing_block(ptr %state, i32 %976, ptr %975)
  ret ptr %977

978:                                              ; preds = %1343, %955
  %979 = load i32, ptr %NEXT_PC, align 4
  store i32 %979, ptr %PC, align 4
  %980 = add i32 %979, 2
  store i32 %980, ptr %NEXT_PC, align 4
  %981 = load i32, ptr %EAX, align 4
  %982 = load i32, ptr %EAX, align 4
  %983 = load ptr, ptr %MEMORY, align 4
  %984 = and i32 %982, %981
  %985 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %985, align 1
  %986 = trunc i32 %984 to i8
  %987 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %986)
  %988 = and i8 %987, 1
  %989 = xor i8 %988, 1
  %990 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %989, ptr %990, align 1
  %991 = icmp eq i32 %984, 0
  %992 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %991, i32 noundef %981, i32 noundef %982, i32 noundef %984) #4
  %993 = zext i1 %992 to i8
  %994 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %993, ptr %994, align 1
  %995 = icmp slt i32 %984, 0
  %996 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %995, i32 noundef %981, i32 noundef %982, i32 noundef %984) #4
  %997 = zext i1 %996 to i8
  %998 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %997, ptr %998, align 1
  %999 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %999, align 1
  %1000 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1000, align 1
  %1001 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %1001, ptr %1000, align 1
  store ptr %983, ptr %MEMORY, align 4
  br label %1002

1002:                                             ; preds = %978
  %1003 = load i32, ptr %NEXT_PC, align 4
  store i32 %1003, ptr %PC, align 4
  %1004 = add i32 %1003, 2
  store i32 %1004, ptr %NEXT_PC, align 4
  %1005 = load i32, ptr %NEXT_PC, align 4
  %1006 = add i32 %1005, 9
  %1007 = load i32, ptr %NEXT_PC, align 4
  %1008 = load ptr, ptr %MEMORY, align 4
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1010 = load i8, ptr %1009, align 1
  %1011 = icmp ne i8 %1010, 0
  %1012 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1011) #7
  %1013 = zext i1 %1012 to i8
  store i8 %1013, ptr %BRANCH_TAKEN, align 1
  %1014 = select i1 %1012, i32 %1006, i32 %1007
  store i32 %1014, ptr %NEXT_PC, align 4
  store ptr %1008, ptr %MEMORY, align 4
  %1015 = load i8, ptr %BRANCH_TAKEN, align 1
  %1016 = icmp eq i8 %1015, 1
  br i1 %1016, label %1017, label %1028

1017:                                             ; preds = %1107, %1052, %1002
  %1018 = load i32, ptr %NEXT_PC, align 4
  store i32 %1018, ptr %PC, align 4
  %1019 = add i32 %1018, 5
  store i32 %1019, ptr %NEXT_PC, align 4
  %1020 = load ptr, ptr %MEMORY, align 4
  %1021 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1022 = load i32, ptr %1021, align 8
  %1023 = add i32 %1022, -4
  %1024 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1025 = load i32, ptr %1024, align 8
  %1026 = add i32 %1023, %1025
  %1027 = call noundef ptr @__remill_write_memory_32(ptr noundef %1020, i32 noundef %1026, i32 noundef 11785564) #4
  store i32 %1023, ptr %1021, align 8
  store ptr %1027, ptr %MEMORY, align 4
  br label %1135

1028:                                             ; preds = %1002
  %1029 = load i32, ptr %NEXT_PC, align 4
  store i32 %1029, ptr %PC, align 4
  %1030 = add i32 %1029, 2
  store i32 %1030, ptr %NEXT_PC, align 4
  %1031 = load i32, ptr %ESI, align 4
  %1032 = load i32, ptr %ESI, align 4
  %1033 = load ptr, ptr %MEMORY, align 4
  %1034 = and i32 %1032, %1031
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1035, align 1
  %1036 = trunc i32 %1034 to i8
  %1037 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1036)
  %1038 = and i8 %1037, 1
  %1039 = xor i8 %1038, 1
  %1040 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1039, ptr %1040, align 1
  %1041 = icmp eq i32 %1034, 0
  %1042 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1041, i32 noundef %1031, i32 noundef %1032, i32 noundef %1034) #4
  %1043 = zext i1 %1042 to i8
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1043, ptr %1044, align 1
  %1045 = icmp slt i32 %1034, 0
  %1046 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1045, i32 noundef %1031, i32 noundef %1032, i32 noundef %1034) #4
  %1047 = zext i1 %1046 to i8
  %1048 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1047, ptr %1048, align 1
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1049, align 1
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1050, align 1
  %1051 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %1051, ptr %1050, align 1
  store ptr %1033, ptr %MEMORY, align 4
  br label %1052

1052:                                             ; preds = %1028
  %1053 = load i32, ptr %NEXT_PC, align 4
  store i32 %1053, ptr %PC, align 4
  %1054 = add i32 %1053, 2
  store i32 %1054, ptr %NEXT_PC, align 4
  %1055 = load i32, ptr %NEXT_PC, align 4
  %1056 = add i32 %1055, 5
  %1057 = load i32, ptr %NEXT_PC, align 4
  %1058 = load ptr, ptr %MEMORY, align 4
  %1059 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1060 = load i8, ptr %1059, align 1
  store i8 %1060, ptr %BRANCH_TAKEN, align 1
  %1061 = icmp eq i8 %1060, 0
  %1062 = select i1 %1061, i32 %1057, i32 %1056
  store i32 %1062, ptr %NEXT_PC, align 4
  store ptr %1058, ptr %MEMORY, align 4
  %1063 = load i8, ptr %BRANCH_TAKEN, align 1
  %1064 = icmp eq i8 %1063, 1
  br i1 %1064, label %1017, label %1065

1065:                                             ; preds = %1052
  %1066 = load i32, ptr %NEXT_PC, align 4
  store i32 %1066, ptr %PC, align 4
  %1067 = add i32 %1066, 3
  store i32 %1067, ptr %NEXT_PC, align 4
  %1068 = load i32, ptr %ESI, align 4
  %1069 = load i32, ptr %EAX, align 4
  %1070 = load i32, ptr %DSBASE, align 4
  %1071 = add i32 %1069, 36
  %1072 = add i32 %1071, %1070
  %1073 = load ptr, ptr %MEMORY, align 4
  %1074 = call noundef i32 @__remill_read_memory_32(ptr noundef %1073, i32 noundef %1072) #4
  %1075 = sub i32 %1068, %1074
  %1076 = icmp ult i32 %1068, %1074
  %1077 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1076, i32 noundef %1068, i32 noundef %1074, i32 noundef %1075) #4
  %1078 = zext i1 %1077 to i8
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1078, ptr %1079, align 1
  %1080 = trunc i32 %1075 to i8
  %1081 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1080)
  %1082 = and i8 %1081, 1
  %1083 = xor i8 %1082, 1
  %1084 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1083, ptr %1084, align 1
  %1085 = xor i32 %1075, %1068
  %1086 = xor i32 %1085, %1074
  %1087 = trunc i32 %1086 to i8
  %1088 = lshr i8 %1087, 4
  %1089 = and i8 %1088, 1
  %1090 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1089, ptr %1090, align 1
  %1091 = icmp eq i32 %1068, %1074
  %1092 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1091, i32 noundef %1068, i32 noundef %1074, i32 noundef %1075) #4
  %1093 = zext i1 %1092 to i8
  %1094 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1093, ptr %1094, align 1
  %1095 = icmp slt i32 %1075, 0
  %1096 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1095, i32 noundef %1068, i32 noundef %1074, i32 noundef %1075) #4
  %1097 = zext i1 %1096 to i8
  %1098 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1097, ptr %1098, align 1
  %1099 = xor i32 %1074, %1068
  %1100 = lshr i32 %1099, 31
  %1101 = lshr i32 %1085, 31
  %1102 = add nuw nsw i32 %1101, %1100
  %1103 = icmp eq i32 %1102, 2
  %1104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1103, i32 noundef %1068, i32 noundef %1074, i32 noundef %1075) #4
  %1105 = zext i1 %1104 to i8
  %1106 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1105, ptr %1106, align 1
  store ptr %1073, ptr %MEMORY, align 4
  br label %1107

1107:                                             ; preds = %1065
  %1108 = load i32, ptr %NEXT_PC, align 4
  store i32 %1108, ptr %PC, align 4
  %1109 = add i32 %1108, 2
  store i32 %1109, ptr %NEXT_PC, align 4
  %1110 = load i32, ptr %NEXT_PC, align 4
  %1111 = add i32 %1110, 15
  %1112 = load i32, ptr %NEXT_PC, align 4
  %1113 = load ptr, ptr %MEMORY, align 4
  %1114 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1115 = load i8, ptr %1114, align 1
  %1116 = icmp ne i8 %1115, 0
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1118 = load i8, ptr %1117, align 1
  %1119 = icmp ne i8 %1118, 0
  %1120 = xor i1 %1116, %1119
  %1121 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %1120) #7
  %1122 = zext i1 %1121 to i8
  store i8 %1122, ptr %BRANCH_TAKEN, align 1
  %1123 = select i1 %1121, i32 %1111, i32 %1112
  store i32 %1123, ptr %NEXT_PC, align 4
  store ptr %1113, ptr %MEMORY, align 4
  %1124 = load i8, ptr %BRANCH_TAKEN, align 1
  %1125 = icmp eq i8 %1124, 1
  br i1 %1125, label %1126, label %1017

1126:                                             ; preds = %1165, %1107
  %1127 = load i32, ptr %NEXT_PC, align 4
  store i32 %1127, ptr %PC, align 4
  %1128 = add i32 %1127, 3
  store i32 %1128, ptr %NEXT_PC, align 4
  %1129 = load i32, ptr %EDI, align 4
  %1130 = load i32, ptr %DSBASE, align 4
  %1131 = add i32 %1129, 12
  %1132 = add i32 %1131, %1130
  %1133 = load ptr, ptr %MEMORY, align 4
  %1134 = call noundef i32 @__remill_read_memory_32(ptr noundef %1133, i32 noundef %1132) #4
  store i32 %1134, ptr %EAX, align 4
  store ptr %1133, ptr %MEMORY, align 4
  br label %1202

1135:                                             ; preds = %1017
  %1136 = load i32, ptr %NEXT_PC, align 4
  store i32 %1136, ptr %PC, align 4
  %1137 = add i32 %1136, 2
  store i32 %1137, ptr %NEXT_PC, align 4
  %1138 = load ptr, ptr %MEMORY, align 4
  %1139 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1140 = load i32, ptr %1139, align 8
  %1141 = add i32 %1140, -4
  %1142 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1143 = load i32, ptr %1142, align 8
  %1144 = add i32 %1141, %1143
  %1145 = call noundef ptr @__remill_write_memory_32(ptr noundef %1138, i32 noundef %1144, i32 noundef 16) #4
  store i32 %1141, ptr %1139, align 8
  store ptr %1145, ptr %MEMORY, align 4
  br label %1146

1146:                                             ; preds = %1135
  %1147 = load i32, ptr %NEXT_PC, align 4
  store i32 %1147, ptr %PC, align 4
  %1148 = add i32 %1147, 5
  store i32 %1148, ptr %NEXT_PC, align 4
  %1149 = load i32, ptr %NEXT_PC, align 4
  %1150 = add i32 %1149, 6425236
  %1151 = load i32, ptr %NEXT_PC, align 4
  %1152 = load ptr, ptr %MEMORY, align 4
  %1153 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1154 = load i32, ptr %1153, align 8
  %1155 = add i32 %1154, -4
  %1156 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1157 = load i32, ptr %1156, align 8
  %1158 = add i32 %1155, %1157
  %1159 = call noundef ptr @__remill_write_memory_32(ptr noundef %1152, i32 noundef %1158, i32 noundef %1151) #4
  store i32 %1155, ptr %1153, align 8
  %1160 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1150, ptr %1160, align 8
  store i32 %1150, ptr %NEXT_PC, align 4
  store i32 %1151, ptr %RETURN_PC, align 4
  store ptr %1159, ptr %MEMORY, align 4
  %1161 = load ptr, ptr %MEMORY, align 4
  %1162 = load i32, ptr %PC, align 4
  %1163 = call ptr @sub_a2ac20(ptr %state, i32 %1162, ptr %1161)
  %1164 = load i32, ptr %RETURN_PC, align 4
  store i32 %1164, ptr %NEXT_PC, align 4
  br label %1165

1165:                                             ; preds = %1146
  %1166 = load i32, ptr %NEXT_PC, align 4
  store i32 %1166, ptr %PC, align 4
  %1167 = add i32 %1166, 3
  store i32 %1167, ptr %NEXT_PC, align 4
  %1168 = load i32, ptr %ESP, align 4
  %1169 = load ptr, ptr %MEMORY, align 4
  %1170 = add i32 8, %1168
  store i32 %1170, ptr %ESP, align 4
  %1171 = icmp ult i32 %1170, %1168
  %1172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1171, i32 noundef %1168, i32 noundef 8, i32 noundef %1170) #4
  %1173 = zext i1 %1172 to i8
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1173, ptr %1174, align 1
  %1175 = trunc i32 %1170 to i8
  %1176 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1175)
  %1177 = and i8 %1176, 1
  %1178 = xor i8 %1177, 1
  %1179 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1178, ptr %1179, align 1
  %1180 = xor i32 %1170, %1168
  %1181 = xor i32 %1180, 8
  %1182 = trunc i32 %1181 to i8
  %1183 = lshr i8 %1182, 4
  %1184 = and i8 %1183, 1
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1184, ptr %1185, align 1
  %1186 = icmp eq i32 %1170, 0
  %1187 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1186, i32 noundef %1168, i32 noundef 8, i32 noundef %1170) #4
  %1188 = zext i1 %1187 to i8
  %1189 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1188, ptr %1189, align 1
  %1190 = icmp slt i32 %1170, 0
  %1191 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1190, i32 noundef %1168, i32 noundef 8, i32 noundef %1170) #4
  %1192 = zext i1 %1191 to i8
  %1193 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1192, ptr %1193, align 1
  %1194 = lshr i32 %1180, 31
  %1195 = xor i32 %1170, 8
  %1196 = lshr i32 %1195, 31
  %1197 = add nuw nsw i32 %1194, %1196
  %1198 = icmp eq i32 %1197, 2
  %1199 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1198, i32 noundef %1168, i32 noundef 8, i32 noundef %1170) #4
  %1200 = zext i1 %1199 to i8
  %1201 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1200, ptr %1201, align 1
  store ptr %1169, ptr %MEMORY, align 4
  br label %1126

1202:                                             ; preds = %1126
  %1203 = load i32, ptr %NEXT_PC, align 4
  store i32 %1203, ptr %PC, align 4
  %1204 = add i32 %1203, 2
  store i32 %1204, ptr %NEXT_PC, align 4
  %1205 = load i32, ptr %EDI, align 4
  %1206 = load ptr, ptr %MEMORY, align 4
  store i32 %1205, ptr %ECX, align 4
  store ptr %1206, ptr %MEMORY, align 4
  br label %1207

1207:                                             ; preds = %1202
  %1208 = load i32, ptr %NEXT_PC, align 4
  store i32 %1208, ptr %PC, align 4
  %1209 = add i32 %1208, 5
  store i32 %1209, ptr %NEXT_PC, align 4
  %1210 = load i32, ptr %EBP, align 4
  %1211 = load i32, ptr %SSBASE, align 4
  %1212 = sub i32 %1210, 4
  %1213 = add i32 %1212, %1211
  %1214 = load ptr, ptr %MEMORY, align 4
  %1215 = call float @__remill_read_memory_f32(ptr noundef %1214, i32 noundef %1213) #4
  store float %1215, ptr %XMM2, align 1
  %1216 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %1216, align 1
  %1217 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %1217, align 1
  %1218 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %1218, align 1
  store ptr %1214, ptr %MEMORY, align 4
  br label %1219

1219:                                             ; preds = %1207
  %1220 = load i32, ptr %NEXT_PC, align 4
  store i32 %1220, ptr %PC, align 4
  %1221 = add i32 %1220, 1
  store i32 %1221, ptr %NEXT_PC, align 4
  %1222 = load i32, ptr %ESI, align 4
  %1223 = load ptr, ptr %MEMORY, align 4
  %1224 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1225 = load i32, ptr %1224, align 8
  %1226 = add i32 %1225, -4
  %1227 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1228 = load i32, ptr %1227, align 8
  %1229 = add i32 %1226, %1228
  %1230 = call noundef ptr @__remill_write_memory_32(ptr noundef %1223, i32 noundef %1229, i32 noundef %1222) #4
  store i32 %1226, ptr %1224, align 8
  store ptr %1230, ptr %MEMORY, align 4
  br label %1231

1231:                                             ; preds = %1219
  %1232 = load i32, ptr %NEXT_PC, align 4
  store i32 %1232, ptr %PC, align 4
  %1233 = add i32 %1232, 7
  store i32 %1233, ptr %NEXT_PC, align 4
  %1234 = load i32, ptr %EAX, align 4
  %1235 = load i32, ptr %ESI, align 4
  %1236 = load i32, ptr %DSBASE, align 4
  %1237 = mul i32 %1235, 4
  %1238 = add i32 %1234, %1237
  %1239 = add i32 %1238, %1236
  %1240 = load ptr, ptr %MEMORY, align 4
  %1241 = call noundef ptr @__remill_write_memory_32(ptr noundef %1240, i32 noundef %1239, i32 noundef 0) #4
  store ptr %1241, ptr %MEMORY, align 4
  br label %1242

1242:                                             ; preds = %1231
  %1243 = load i32, ptr %NEXT_PC, align 4
  store i32 %1243, ptr %PC, align 4
  %1244 = add i32 %1243, 5
  store i32 %1244, ptr %NEXT_PC, align 4
  %1245 = load i32, ptr %NEXT_PC, align 4
  %1246 = sub i32 %1245, 710
  %1247 = load i32, ptr %NEXT_PC, align 4
  %1248 = load ptr, ptr %MEMORY, align 4
  %1249 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1250 = load i32, ptr %1249, align 8
  %1251 = add i32 %1250, -4
  %1252 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1253 = load i32, ptr %1252, align 8
  %1254 = add i32 %1251, %1253
  %1255 = call noundef ptr @__remill_write_memory_32(ptr noundef %1248, i32 noundef %1254, i32 noundef %1247) #4
  store i32 %1251, ptr %1249, align 8
  %1256 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1246, ptr %1256, align 8
  store i32 %1246, ptr %NEXT_PC, align 4
  store i32 %1247, ptr %RETURN_PC, align 4
  store ptr %1255, ptr %MEMORY, align 4
  %1257 = load ptr, ptr %MEMORY, align 4
  %1258 = load i32, ptr %PC, align 4
  %1259 = call ptr @sub_409ee0(ptr %state, i32 %1258, ptr %1257)
  %1260 = load i32, ptr %RETURN_PC, align 4
  store i32 %1260, ptr %NEXT_PC, align 4
  br label %1261

1261:                                             ; preds = %1242
  %1262 = load i32, ptr %NEXT_PC, align 4
  store i32 %1262, ptr %PC, align 4
  %1263 = add i32 %1262, 3
  store i32 %1263, ptr %NEXT_PC, align 4
  %1264 = load i32, ptr %EDI, align 4
  %1265 = load i32, ptr %DSBASE, align 4
  %1266 = add i32 %1264, 4
  %1267 = add i32 %1266, %1265
  %1268 = load ptr, ptr %MEMORY, align 4
  %1269 = call noundef i32 @__remill_read_memory_32(ptr noundef %1268, i32 noundef %1267) #4
  store i32 %1269, ptr %EAX, align 4
  store ptr %1268, ptr %MEMORY, align 4
  br label %1270

1270:                                             ; preds = %1261
  %1271 = load i32, ptr %NEXT_PC, align 4
  store i32 %1271, ptr %PC, align 4
  %1272 = add i32 %1271, 1
  store i32 %1272, ptr %NEXT_PC, align 4
  %1273 = load i32, ptr %ESI, align 4
  %1274 = load ptr, ptr %MEMORY, align 4
  %1275 = add i32 %1273, 1
  store i32 %1275, ptr %ESI, align 4
  %1276 = trunc i32 %1275 to i8
  %1277 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1276)
  %1278 = and i8 %1277, 1
  %1279 = xor i8 %1278, 1
  %1280 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1279, ptr %1280, align 1
  %1281 = xor i32 %1275, %1273
  %1282 = trunc i32 %1281 to i8
  %1283 = lshr i8 %1282, 4
  %1284 = and i8 %1283, 1
  %1285 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1284, ptr %1285, align 1
  %1286 = icmp eq i32 %1275, 0
  %1287 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1286, i32 noundef %1273, i32 noundef 1, i32 noundef %1275) #4
  %1288 = zext i1 %1287 to i8
  %1289 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1288, ptr %1289, align 1
  %1290 = icmp slt i32 %1275, 0
  %1291 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1290, i32 noundef %1273, i32 noundef 1, i32 noundef %1275) #4
  %1292 = zext i1 %1291 to i8
  %1293 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1292, ptr %1293, align 1
  %1294 = lshr i32 %1281, 31
  %1295 = lshr i32 %1275, 31
  %1296 = add nuw nsw i32 %1294, %1295
  %1297 = icmp eq i32 %1296, 2
  %1298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1297, i32 noundef %1273, i32 noundef 1, i32 noundef %1275) #4
  %1299 = zext i1 %1298 to i8
  %1300 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1299, ptr %1300, align 1
  store ptr %1274, ptr %MEMORY, align 4
  br label %1301

1301:                                             ; preds = %1270
  %1302 = load i32, ptr %NEXT_PC, align 4
  store i32 %1302, ptr %PC, align 4
  %1303 = add i32 %1302, 3
  store i32 %1303, ptr %NEXT_PC, align 4
  %1304 = load i32, ptr %ESI, align 4
  %1305 = load i32, ptr %EAX, align 4
  %1306 = load i32, ptr %DSBASE, align 4
  %1307 = add i32 %1305, 36
  %1308 = add i32 %1307, %1306
  %1309 = load ptr, ptr %MEMORY, align 4
  %1310 = call noundef i32 @__remill_read_memory_32(ptr noundef %1309, i32 noundef %1308) #4
  %1311 = sub i32 %1304, %1310
  %1312 = icmp ult i32 %1304, %1310
  %1313 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1312, i32 noundef %1304, i32 noundef %1310, i32 noundef %1311) #4
  %1314 = zext i1 %1313 to i8
  %1315 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1314, ptr %1315, align 1
  %1316 = trunc i32 %1311 to i8
  %1317 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1316)
  %1318 = and i8 %1317, 1
  %1319 = xor i8 %1318, 1
  %1320 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1319, ptr %1320, align 1
  %1321 = xor i32 %1311, %1304
  %1322 = xor i32 %1321, %1310
  %1323 = trunc i32 %1322 to i8
  %1324 = lshr i8 %1323, 4
  %1325 = and i8 %1324, 1
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1325, ptr %1326, align 1
  %1327 = icmp eq i32 %1304, %1310
  %1328 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1327, i32 noundef %1304, i32 noundef %1310, i32 noundef %1311) #4
  %1329 = zext i1 %1328 to i8
  %1330 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1329, ptr %1330, align 1
  %1331 = icmp slt i32 %1311, 0
  %1332 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1331, i32 noundef %1304, i32 noundef %1310, i32 noundef %1311) #4
  %1333 = zext i1 %1332 to i8
  %1334 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1333, ptr %1334, align 1
  %1335 = xor i32 %1310, %1304
  %1336 = lshr i32 %1335, 31
  %1337 = lshr i32 %1321, 31
  %1338 = add nuw nsw i32 %1337, %1336
  %1339 = icmp eq i32 %1338, 2
  %1340 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1339, i32 noundef %1304, i32 noundef %1310, i32 noundef %1311) #4
  %1341 = zext i1 %1340 to i8
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1341, ptr %1342, align 1
  store ptr %1309, ptr %MEMORY, align 4
  br label %1343

1343:                                             ; preds = %1301
  %1344 = load i32, ptr %NEXT_PC, align 4
  store i32 %1344, ptr %PC, align 4
  %1345 = add i32 %1344, 2
  store i32 %1345, ptr %NEXT_PC, align 4
  %1346 = load i32, ptr %NEXT_PC, align 4
  %1347 = sub i32 %1346, 60
  %1348 = load i32, ptr %NEXT_PC, align 4
  %1349 = load ptr, ptr %MEMORY, align 4
  %1350 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1351 = load i8, ptr %1350, align 1
  %1352 = icmp ne i8 %1351, 0
  %1353 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1352) #7
  %1354 = zext i1 %1353 to i8
  store i8 %1354, ptr %BRANCH_TAKEN, align 1
  %1355 = select i1 %1353, i32 %1347, i32 %1348
  store i32 %1355, ptr %NEXT_PC, align 4
  store ptr %1349, ptr %MEMORY, align 4
  %1356 = load i8, ptr %BRANCH_TAKEN, align 1
  %1357 = icmp eq i8 %1356, 1
  br i1 %1357, label %978, label %973
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fabs.f80(x86_fp80) #1

declare dso_local void @__remill_fpu_exception_clear(i32 noundef) #2

declare dso_local i32 @__remill_fpu_exception_test(i32 noundef) #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i32(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i32, i1 immarg) #3

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

declare ptr @sub_409f60(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #2

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

declare ptr @sub_409e60(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_409ee0(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nobuiltin nounwind "no-builtins" }
attributes #5 = { memory(none) }
attributes #6 = { nounwind }
attributes #7 = { alwaysinline nobuiltin nounwind "no-builtins" }
