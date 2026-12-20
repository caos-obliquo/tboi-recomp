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

define ptr @sub_40d1f0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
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
  %21 = load i32, ptr %EBP, align 4
  %22 = load i32, ptr %SSBASE, align 4
  %23 = add i32 %21, 8
  %24 = add i32 %23, %22
  %25 = load ptr, ptr %MEMORY, align 4
  %26 = call noundef i32 @__remill_read_memory_32(ptr noundef %25, i32 noundef %24) #3
  store i32 %26, ptr %EAX, align 4
  store ptr %25, ptr %MEMORY, align 4
  br label %27

27:                                               ; preds = %18
  %28 = load i32, ptr %NEXT_PC, align 4
  store i32 %28, ptr %PC, align 4
  %29 = add i32 %28, 3
  store i32 %29, ptr %NEXT_PC, align 4
  %30 = load i32, ptr %ESP, align 4
  %31 = load ptr, ptr %MEMORY, align 4
  %32 = sub i32 %30, 12
  store i32 %32, ptr %ESP, align 4
  %33 = icmp ult i32 %30, 12
  %34 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %33, i32 noundef %30, i32 noundef 12, i32 noundef %32) #3
  %35 = zext i1 %34 to i8
  %36 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %35, ptr %36, align 1
  %37 = trunc i32 %32 to i8
  %38 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %37)
  %39 = and i8 %38, 1
  %40 = xor i8 %39, 1
  %41 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %40, ptr %41, align 1
  %42 = xor i32 %32, %30
  %43 = xor i32 %42, 12
  %44 = trunc i32 %43 to i8
  %45 = lshr i8 %44, 4
  %46 = and i8 %45, 1
  %47 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %46, ptr %47, align 1
  %48 = icmp eq i32 %30, 12
  %49 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %48, i32 noundef %30, i32 noundef 12, i32 noundef %32) #3
  %50 = zext i1 %49 to i8
  %51 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %50, ptr %51, align 1
  %52 = icmp slt i32 %32, 0
  %53 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %52, i32 noundef %30, i32 noundef 12, i32 noundef %32) #3
  %54 = zext i1 %53 to i8
  %55 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %54, ptr %55, align 1
  %56 = xor i32 12, %30
  %57 = lshr i32 %56, 31
  %58 = lshr i32 %42, 31
  %59 = add nuw nsw i32 %58, %57
  %60 = icmp eq i32 %59, 2
  %61 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %60, i32 noundef %30, i32 noundef 12, i32 noundef %32) #3
  %62 = zext i1 %61 to i8
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %62, ptr %63, align 1
  store ptr %31, ptr %MEMORY, align 4
  br label %64

64:                                               ; preds = %27
  %65 = load i32, ptr %NEXT_PC, align 4
  store i32 %65, ptr %PC, align 4
  %66 = add i32 %65, 1
  store i32 %66, ptr %NEXT_PC, align 4
  %67 = load i32, ptr %EBX, align 4
  %68 = load ptr, ptr %MEMORY, align 4
  %69 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %70 = load i32, ptr %69, align 8
  %71 = add i32 %70, -4
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %73 = load i32, ptr %72, align 8
  %74 = add i32 %71, %73
  %75 = call noundef ptr @__remill_write_memory_32(ptr noundef %68, i32 noundef %74, i32 noundef %67) #3
  store i32 %71, ptr %69, align 8
  store ptr %75, ptr %MEMORY, align 4
  br label %76

76:                                               ; preds = %64
  %77 = load i32, ptr %NEXT_PC, align 4
  store i32 %77, ptr %PC, align 4
  %78 = add i32 %77, 2
  store i32 %78, ptr %NEXT_PC, align 4
  %79 = load i32, ptr %ECX, align 4
  %80 = load ptr, ptr %MEMORY, align 4
  store i32 %79, ptr %EBX, align 4
  store ptr %80, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %76
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 1
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %ESI, align 4
  %85 = load ptr, ptr %MEMORY, align 4
  %86 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %87 = load i32, ptr %86, align 8
  %88 = add i32 %87, -4
  %89 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %90 = load i32, ptr %89, align 8
  %91 = add i32 %88, %90
  %92 = call noundef ptr @__remill_write_memory_32(ptr noundef %85, i32 noundef %91, i32 noundef %84) #3
  store i32 %88, ptr %86, align 8
  store ptr %92, ptr %MEMORY, align 4
  br label %93

93:                                               ; preds = %81
  %94 = load i32, ptr %NEXT_PC, align 4
  store i32 %94, ptr %PC, align 4
  %95 = add i32 %94, 1
  store i32 %95, ptr %NEXT_PC, align 4
  %96 = load i32, ptr %EDI, align 4
  %97 = load ptr, ptr %MEMORY, align 4
  %98 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %99 = load i32, ptr %98, align 8
  %100 = add i32 %99, -4
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %102 = load i32, ptr %101, align 8
  %103 = add i32 %100, %102
  %104 = call noundef ptr @__remill_write_memory_32(ptr noundef %97, i32 noundef %103, i32 noundef %96) #3
  store i32 %100, ptr %98, align 8
  store ptr %104, ptr %MEMORY, align 4
  br label %105

105:                                              ; preds = %93
  %106 = load i32, ptr %NEXT_PC, align 4
  store i32 %106, ptr %PC, align 4
  %107 = add i32 %106, 2
  store i32 %107, ptr %NEXT_PC, align 4
  %108 = load i32, ptr %EAX, align 4
  %109 = load i32, ptr %EAX, align 4
  %110 = load ptr, ptr %MEMORY, align 4
  %111 = and i32 %109, %108
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %112, align 1
  %113 = trunc i32 %111 to i8
  %114 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %113)
  %115 = and i8 %114, 1
  %116 = xor i8 %115, 1
  %117 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %116, ptr %117, align 1
  %118 = icmp eq i32 %111, 0
  %119 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %118, i32 noundef %108, i32 noundef %109, i32 noundef %111) #3
  %120 = zext i1 %119 to i8
  %121 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %120, ptr %121, align 1
  %122 = icmp slt i32 %111, 0
  %123 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %122, i32 noundef %108, i32 noundef %109, i32 noundef %111) #3
  %124 = zext i1 %123 to i8
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %124, ptr %125, align 1
  %126 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %126, align 1
  %127 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %127, align 1
  %128 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %128, ptr %127, align 1
  store ptr %110, ptr %MEMORY, align 4
  br label %129

129:                                              ; preds = %105
  %130 = load i32, ptr %NEXT_PC, align 4
  store i32 %130, ptr %PC, align 4
  %131 = add i32 %130, 6
  store i32 %131, ptr %NEXT_PC, align 4
  %132 = load i32, ptr %NEXT_PC, align 4
  %133 = add i32 %132, 144
  %134 = load i32, ptr %NEXT_PC, align 4
  %135 = load ptr, ptr %MEMORY, align 4
  %136 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %137 = load i8, ptr %136, align 1
  store i8 %137, ptr %BRANCH_TAKEN, align 1
  %138 = icmp eq i8 %137, 0
  %139 = select i1 %138, i32 %134, i32 %133
  store i32 %139, ptr %NEXT_PC, align 4
  store ptr %135, ptr %MEMORY, align 4
  %140 = load i8, ptr %BRANCH_TAKEN, align 1
  %141 = icmp eq i8 %140, 1
  br i1 %141, label %142, label %153

142:                                              ; preds = %601, %195, %129
  %143 = load i32, ptr %NEXT_PC, align 4
  store i32 %143, ptr %PC, align 4
  %144 = add i32 %143, 1
  store i32 %144, ptr %NEXT_PC, align 4
  %145 = load ptr, ptr %MEMORY, align 4
  %146 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %147 = load i32, ptr %146, align 8
  %148 = add i32 %147, 4
  store i32 %148, ptr %146, align 8
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %150 = load i32, ptr %149, align 8
  %151 = add i32 %150, %147
  %152 = call noundef i32 @__remill_read_memory_32(ptr noundef %145, i32 noundef %151) #3
  store i32 %152, ptr %EDI, align 4
  store ptr %145, ptr %MEMORY, align 4
  br label %985

153:                                              ; preds = %129
  %154 = load i32, ptr %NEXT_PC, align 4
  store i32 %154, ptr %PC, align 4
  %155 = add i32 %154, 6
  store i32 %155, ptr %NEXT_PC, align 4
  %156 = load i32, ptr %EAX, align 4
  %157 = load i32, ptr %EBX, align 4
  %158 = load i32, ptr %DSBASE, align 4
  %159 = add i32 %157, 128
  %160 = add i32 %159, %158
  %161 = load ptr, ptr %MEMORY, align 4
  %162 = call noundef i32 @__remill_read_memory_32(ptr noundef %161, i32 noundef %160) #3
  %163 = sub i32 %156, %162
  %164 = icmp ult i32 %156, %162
  %165 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %164, i32 noundef %156, i32 noundef %162, i32 noundef %163) #3
  %166 = zext i1 %165 to i8
  %167 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %166, ptr %167, align 1
  %168 = trunc i32 %163 to i8
  %169 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %168)
  %170 = and i8 %169, 1
  %171 = xor i8 %170, 1
  %172 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %171, ptr %172, align 1
  %173 = xor i32 %163, %156
  %174 = xor i32 %173, %162
  %175 = trunc i32 %174 to i8
  %176 = lshr i8 %175, 4
  %177 = and i8 %176, 1
  %178 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %177, ptr %178, align 1
  %179 = icmp eq i32 %156, %162
  %180 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %179, i32 noundef %156, i32 noundef %162, i32 noundef %163) #3
  %181 = zext i1 %180 to i8
  %182 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %181, ptr %182, align 1
  %183 = icmp slt i32 %163, 0
  %184 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %183, i32 noundef %156, i32 noundef %162, i32 noundef %163) #3
  %185 = zext i1 %184 to i8
  %186 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %185, ptr %186, align 1
  %187 = xor i32 %162, %156
  %188 = lshr i32 %187, 31
  %189 = lshr i32 %173, 31
  %190 = add nuw nsw i32 %189, %188
  %191 = icmp eq i32 %190, 2
  %192 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %191, i32 noundef %156, i32 noundef %162, i32 noundef %163) #3
  %193 = zext i1 %192 to i8
  %194 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %193, ptr %194, align 1
  store ptr %161, ptr %MEMORY, align 4
  br label %195

195:                                              ; preds = %153
  %196 = load i32, ptr %NEXT_PC, align 4
  store i32 %196, ptr %PC, align 4
  %197 = add i32 %196, 6
  store i32 %197, ptr %NEXT_PC, align 4
  %198 = load i32, ptr %NEXT_PC, align 4
  %199 = add i32 %198, 132
  %200 = load i32, ptr %NEXT_PC, align 4
  %201 = load ptr, ptr %MEMORY, align 4
  %202 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %203 = load i8, ptr %202, align 1
  %204 = icmp ne i8 %203, 0
  %205 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %206 = load i8, ptr %205, align 1
  %207 = icmp eq i8 %206, 0
  %208 = xor i1 %204, %207
  %209 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %208) #4
  %210 = zext i1 %209 to i8
  store i8 %210, ptr %BRANCH_TAKEN, align 1
  %211 = select i1 %209, i32 %199, i32 %200
  store i32 %211, ptr %NEXT_PC, align 4
  store ptr %201, ptr %MEMORY, align 4
  %212 = load i8, ptr %BRANCH_TAKEN, align 1
  %213 = icmp eq i8 %212, 1
  br i1 %213, label %142, label %214

214:                                              ; preds = %195
  %215 = load i32, ptr %NEXT_PC, align 4
  store i32 %215, ptr %PC, align 4
  %216 = add i32 %215, 3
  store i32 %216, ptr %NEXT_PC, align 4
  %217 = load i32, ptr %EBX, align 4
  %218 = load i32, ptr %DSBASE, align 4
  %219 = add i32 %217, 124
  %220 = add i32 %219, %218
  %221 = load ptr, ptr %MEMORY, align 4
  %222 = call noundef i32 @__remill_read_memory_32(ptr noundef %221, i32 noundef %220) #3
  store i32 %222, ptr %ECX, align 4
  store ptr %221, ptr %MEMORY, align 4
  br label %223

223:                                              ; preds = %214
  %224 = load i32, ptr %NEXT_PC, align 4
  store i32 %224, ptr %PC, align 4
  %225 = add i32 %224, 3
  store i32 %225, ptr %NEXT_PC, align 4
  %226 = load i32, ptr %EAX, align 4
  %227 = load i32, ptr %EAX, align 4
  %228 = mul i32 %227, 4
  %229 = add i32 %226, %228
  %230 = load ptr, ptr %MEMORY, align 4
  store i32 %229, ptr %EAX, align 4
  store ptr %230, ptr %MEMORY, align 4
  br label %231

231:                                              ; preds = %223
  %232 = load i32, ptr %NEXT_PC, align 4
  store i32 %232, ptr %PC, align 4
  %233 = add i32 %232, 3
  store i32 %233, ptr %NEXT_PC, align 4
  %234 = load i32, ptr %EAX, align 4
  %235 = load ptr, ptr %MEMORY, align 4
  %236 = shl i32 %234, 4
  %237 = call zeroext i8 @__remill_undefined_8() #4
  %238 = icmp ne i8 %237, 0
  %239 = shl i32 %236, 1
  store i32 %239, ptr %EAX, align 4
  %240 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %241 = lshr i32 %236, 31
  %242 = trunc nuw nsw i32 %241 to i8
  store i8 %242, ptr %240, align 1
  %243 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %244 = trunc i32 %239 to i8
  %245 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %244)
  %246 = and i8 %245, 1
  %247 = xor i8 %246, 1
  store i8 %247, ptr %243, align 1
  %248 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %249 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %249, ptr %248, align 1
  %250 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %251 = icmp eq i32 %239, 0
  %252 = zext i1 %251 to i8
  store i8 %252, ptr %250, align 1
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %254 = lshr i32 %239, 31
  %255 = trunc nuw nsw i32 %254 to i8
  store i8 %255, ptr %253, align 1
  %256 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %257 = zext i1 %238 to i8
  store i8 %257, ptr %256, align 1
  store ptr %235, ptr %MEMORY, align 4
  br label %258

258:                                              ; preds = %231
  %259 = load i32, ptr %NEXT_PC, align 4
  store i32 %259, ptr %PC, align 4
  %260 = add i32 %259, 3
  store i32 %260, ptr %NEXT_PC, align 4
  %261 = load i32, ptr %EBP, align 4
  %262 = load i32, ptr %SSBASE, align 4
  %263 = sub i32 %261, 8
  %264 = add i32 %263, %262
  %265 = load i32, ptr %EAX, align 4
  %266 = load ptr, ptr %MEMORY, align 4
  %267 = call noundef ptr @__remill_write_memory_32(ptr noundef %266, i32 noundef %264, i32 noundef %265) #3
  store ptr %267, ptr %MEMORY, align 4
  br label %268

268:                                              ; preds = %258
  %269 = load i32, ptr %NEXT_PC, align 4
  store i32 %269, ptr %PC, align 4
  %270 = add i32 %269, 3
  store i32 %270, ptr %NEXT_PC, align 4
  %271 = load i32, ptr %EBP, align 4
  %272 = load i32, ptr %SSBASE, align 4
  %273 = sub i32 %271, 4
  %274 = add i32 %273, %272
  %275 = load i32, ptr %ECX, align 4
  %276 = load ptr, ptr %MEMORY, align 4
  %277 = call noundef ptr @__remill_write_memory_32(ptr noundef %276, i32 noundef %274, i32 noundef %275) #3
  store ptr %277, ptr %MEMORY, align 4
  br label %278

278:                                              ; preds = %268
  %279 = load i32, ptr %NEXT_PC, align 4
  store i32 %279, ptr %PC, align 4
  %280 = add i32 %279, 3
  store i32 %280, ptr %NEXT_PC, align 4
  %281 = load i32, ptr %EAX, align 4
  %282 = add i32 %281, 8
  %283 = load ptr, ptr %MEMORY, align 4
  store i32 %282, ptr %EDI, align 4
  store ptr %283, ptr %MEMORY, align 4
  br label %284

284:                                              ; preds = %278
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 2
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i32, ptr %EDI, align 4
  %288 = load i32, ptr %ECX, align 4
  %289 = load ptr, ptr %MEMORY, align 4
  %290 = add i32 %288, %287
  store i32 %290, ptr %EDI, align 4
  %291 = icmp ult i32 %290, %287
  %292 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %291, i32 noundef %287, i32 noundef %288, i32 noundef %290) #3
  %293 = zext i1 %292 to i8
  %294 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %293, ptr %294, align 1
  %295 = trunc i32 %290 to i8
  %296 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %295)
  %297 = and i8 %296, 1
  %298 = xor i8 %297, 1
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %298, ptr %299, align 1
  %300 = xor i32 %290, %287
  %301 = xor i32 %300, %288
  %302 = trunc i32 %301 to i8
  %303 = lshr i8 %302, 4
  %304 = and i8 %303, 1
  %305 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %304, ptr %305, align 1
  %306 = icmp eq i32 %290, 0
  %307 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %306, i32 noundef %287, i32 noundef %288, i32 noundef %290) #3
  %308 = zext i1 %307 to i8
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %308, ptr %309, align 1
  %310 = icmp slt i32 %290, 0
  %311 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %310, i32 noundef %287, i32 noundef %288, i32 noundef %290) #3
  %312 = zext i1 %311 to i8
  %313 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %312, ptr %313, align 1
  %314 = lshr i32 %300, 31
  %315 = xor i32 %290, %288
  %316 = lshr i32 %315, 31
  %317 = add nuw nsw i32 %314, %316
  %318 = icmp eq i32 %317, 2
  %319 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %318, i32 noundef %287, i32 noundef %288, i32 noundef %290) #3
  %320 = zext i1 %319 to i8
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %320, ptr %321, align 1
  store ptr %289, ptr %MEMORY, align 4
  br label %322

322:                                              ; preds = %284
  %323 = load i32, ptr %NEXT_PC, align 4
  store i32 %323, ptr %PC, align 4
  %324 = add i32 %323, 2
  store i32 %324, ptr %NEXT_PC, align 4
  %325 = load i32, ptr %EDI, align 4
  %326 = load ptr, ptr %MEMORY, align 4
  store i32 %325, ptr %EAX, align 4
  store ptr %326, ptr %MEMORY, align 4
  br label %327

327:                                              ; preds = %322
  %328 = load i32, ptr %NEXT_PC, align 4
  store i32 %328, ptr %PC, align 4
  %329 = add i32 %328, 4
  store i32 %329, ptr %NEXT_PC, align 4
  %330 = load i32, ptr %EDI, align 4
  %331 = load i32, ptr %DSBASE, align 4
  %332 = add i32 %330, 20
  %333 = add i32 %332, %331
  %334 = load ptr, ptr %MEMORY, align 4
  %335 = call noundef i32 @__remill_read_memory_32(ptr noundef %334, i32 noundef %333) #3
  %336 = sub i32 %335, 16
  %337 = icmp ult i32 %335, 16
  %338 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %337, i32 noundef %335, i32 noundef 16, i32 noundef %336) #3
  %339 = zext i1 %338 to i8
  %340 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %339, ptr %340, align 1
  %341 = trunc i32 %336 to i8
  %342 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %341)
  %343 = and i8 %342, 1
  %344 = xor i8 %343, 1
  %345 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %344, ptr %345, align 1
  %346 = xor i32 %336, %335
  %347 = xor i32 %346, 16
  %348 = trunc i32 %347 to i8
  %349 = lshr i8 %348, 4
  %350 = and i8 %349, 1
  %351 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %350, ptr %351, align 1
  %352 = icmp eq i32 %335, 16
  %353 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %352, i32 noundef %335, i32 noundef 16, i32 noundef %336) #3
  %354 = zext i1 %353 to i8
  %355 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %354, ptr %355, align 1
  %356 = icmp slt i32 %336, 0
  %357 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %356, i32 noundef %335, i32 noundef 16, i32 noundef %336) #3
  %358 = zext i1 %357 to i8
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %358, ptr %359, align 1
  %360 = xor i32 %335, 16
  %361 = lshr i32 %360, 31
  %362 = lshr i32 %346, 31
  %363 = add nuw nsw i32 %362, %361
  %364 = icmp eq i32 %363, 2
  %365 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %364, i32 noundef %335, i32 noundef 16, i32 noundef %336) #3
  %366 = zext i1 %365 to i8
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %366, ptr %367, align 1
  store ptr %334, ptr %MEMORY, align 4
  br label %368

368:                                              ; preds = %327
  %369 = load i32, ptr %NEXT_PC, align 4
  store i32 %369, ptr %PC, align 4
  %370 = add i32 %369, 2
  store i32 %370, ptr %NEXT_PC, align 4
  %371 = load i32, ptr %NEXT_PC, align 4
  %372 = add i32 %371, 2
  %373 = load i32, ptr %NEXT_PC, align 4
  %374 = load ptr, ptr %MEMORY, align 4
  %375 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %376 = load i8, ptr %375, align 1
  %377 = icmp ne i8 %376, 0
  %378 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %377) #4
  %379 = zext i1 %378 to i8
  store i8 %379, ptr %BRANCH_TAKEN, align 1
  %380 = select i1 %378, i32 %372, i32 %373
  store i32 %380, ptr %NEXT_PC, align 4
  store ptr %374, ptr %MEMORY, align 4
  %381 = load i8, ptr %BRANCH_TAKEN, align 1
  %382 = icmp eq i8 %381, 1
  br i1 %382, label %383, label %392

383:                                              ; preds = %392, %368
  %384 = load i32, ptr %NEXT_PC, align 4
  store i32 %384, ptr %PC, align 4
  %385 = add i32 %384, 3
  store i32 %385, ptr %NEXT_PC, align 4
  %386 = load i32, ptr %EBP, align 4
  %387 = load i32, ptr %SSBASE, align 4
  %388 = add i32 %386, 12
  %389 = add i32 %388, %387
  %390 = load ptr, ptr %MEMORY, align 4
  %391 = call noundef i32 @__remill_read_memory_32(ptr noundef %390, i32 noundef %389) #3
  store i32 %391, ptr %ESI, align 4
  store ptr %390, ptr %MEMORY, align 4
  br label %400

392:                                              ; preds = %368
  %393 = load i32, ptr %NEXT_PC, align 4
  store i32 %393, ptr %PC, align 4
  %394 = add i32 %393, 2
  store i32 %394, ptr %NEXT_PC, align 4
  %395 = load i32, ptr %EDI, align 4
  %396 = load i32, ptr %DSBASE, align 4
  %397 = add i32 %395, %396
  %398 = load ptr, ptr %MEMORY, align 4
  %399 = call noundef i32 @__remill_read_memory_32(ptr noundef %398, i32 noundef %397) #3
  store i32 %399, ptr %EAX, align 4
  store ptr %398, ptr %MEMORY, align 4
  br label %383

400:                                              ; preds = %383
  %401 = load i32, ptr %NEXT_PC, align 4
  store i32 %401, ptr %PC, align 4
  %402 = add i32 %401, 2
  store i32 %402, ptr %NEXT_PC, align 4
  %403 = load i32, ptr %ESI, align 4
  %404 = load ptr, ptr %MEMORY, align 4
  store i32 %403, ptr %ECX, align 4
  store ptr %404, ptr %MEMORY, align 4
  br label %405

405:                                              ; preds = %400
  %406 = load i32, ptr %NEXT_PC, align 4
  store i32 %406, ptr %PC, align 4
  %407 = add i32 %406, 4
  store i32 %407, ptr %NEXT_PC, align 4
  %408 = load i32, ptr %ESI, align 4
  %409 = load i32, ptr %DSBASE, align 4
  %410 = add i32 %408, 20
  %411 = add i32 %410, %409
  %412 = load ptr, ptr %MEMORY, align 4
  %413 = call noundef i32 @__remill_read_memory_32(ptr noundef %412, i32 noundef %411) #3
  %414 = sub i32 %413, 16
  %415 = icmp ult i32 %413, 16
  %416 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %415, i32 noundef %413, i32 noundef 16, i32 noundef %414) #3
  %417 = zext i1 %416 to i8
  %418 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %417, ptr %418, align 1
  %419 = trunc i32 %414 to i8
  %420 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %419)
  %421 = and i8 %420, 1
  %422 = xor i8 %421, 1
  %423 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %422, ptr %423, align 1
  %424 = xor i32 %414, %413
  %425 = xor i32 %424, 16
  %426 = trunc i32 %425 to i8
  %427 = lshr i8 %426, 4
  %428 = and i8 %427, 1
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %428, ptr %429, align 1
  %430 = icmp eq i32 %413, 16
  %431 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %430, i32 noundef %413, i32 noundef 16, i32 noundef %414) #3
  %432 = zext i1 %431 to i8
  %433 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %432, ptr %433, align 1
  %434 = icmp slt i32 %414, 0
  %435 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %434, i32 noundef %413, i32 noundef 16, i32 noundef %414) #3
  %436 = zext i1 %435 to i8
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %436, ptr %437, align 1
  %438 = xor i32 %413, 16
  %439 = lshr i32 %438, 31
  %440 = lshr i32 %424, 31
  %441 = add nuw nsw i32 %440, %439
  %442 = icmp eq i32 %441, 2
  %443 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %442, i32 noundef %413, i32 noundef 16, i32 noundef %414) #3
  %444 = zext i1 %443 to i8
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %444, ptr %445, align 1
  store ptr %412, ptr %MEMORY, align 4
  br label %446

446:                                              ; preds = %405
  %447 = load i32, ptr %NEXT_PC, align 4
  store i32 %447, ptr %PC, align 4
  %448 = add i32 %447, 3
  store i32 %448, ptr %NEXT_PC, align 4
  %449 = load i32, ptr %ESI, align 4
  %450 = load i32, ptr %DSBASE, align 4
  %451 = add i32 %449, 16
  %452 = add i32 %451, %450
  %453 = load ptr, ptr %MEMORY, align 4
  %454 = call noundef i32 @__remill_read_memory_32(ptr noundef %453, i32 noundef %452) #3
  store i32 %454, ptr %EDX, align 4
  store ptr %453, ptr %MEMORY, align 4
  br label %455

455:                                              ; preds = %446
  %456 = load i32, ptr %NEXT_PC, align 4
  store i32 %456, ptr %PC, align 4
  %457 = add i32 %456, 3
  store i32 %457, ptr %NEXT_PC, align 4
  %458 = load i32, ptr %EBP, align 4
  %459 = load i32, ptr %SSBASE, align 4
  %460 = add i32 %458, 8
  %461 = add i32 %460, %459
  %462 = load i32, ptr %EDX, align 4
  %463 = load ptr, ptr %MEMORY, align 4
  %464 = call noundef ptr @__remill_write_memory_32(ptr noundef %463, i32 noundef %461, i32 noundef %462) #3
  store ptr %464, ptr %MEMORY, align 4
  br label %465

465:                                              ; preds = %455
  %466 = load i32, ptr %NEXT_PC, align 4
  store i32 %466, ptr %PC, align 4
  %467 = add i32 %466, 2
  store i32 %467, ptr %NEXT_PC, align 4
  %468 = load i32, ptr %NEXT_PC, align 4
  %469 = add i32 %468, 2
  %470 = load i32, ptr %NEXT_PC, align 4
  %471 = load ptr, ptr %MEMORY, align 4
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %473 = load i8, ptr %472, align 1
  %474 = icmp ne i8 %473, 0
  %475 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %474) #4
  %476 = zext i1 %475 to i8
  store i8 %476, ptr %BRANCH_TAKEN, align 1
  %477 = select i1 %475, i32 %469, i32 %470
  store i32 %477, ptr %NEXT_PC, align 4
  store ptr %471, ptr %MEMORY, align 4
  %478 = load i8, ptr %BRANCH_TAKEN, align 1
  %479 = icmp eq i8 %478, 1
  br i1 %479, label %480, label %496

480:                                              ; preds = %496, %465
  %481 = load i32, ptr %NEXT_PC, align 4
  store i32 %481, ptr %PC, align 4
  %482 = add i32 %481, 3
  store i32 %482, ptr %NEXT_PC, align 4
  %483 = load i32, ptr %EDI, align 4
  %484 = load i32, ptr %DSBASE, align 4
  %485 = add i32 %483, 16
  %486 = add i32 %485, %484
  %487 = load ptr, ptr %MEMORY, align 4
  %488 = call noundef i32 @__remill_read_memory_32(ptr noundef %487, i32 noundef %486) #3
  %489 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %490 = load i32, ptr %489, align 8
  %491 = add i32 %490, -4
  %492 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %493 = load i32, ptr %492, align 8
  %494 = add i32 %491, %493
  %495 = call noundef ptr @__remill_write_memory_32(ptr noundef %487, i32 noundef %494, i32 noundef %488) #3
  store i32 %491, ptr %489, align 8
  store ptr %495, ptr %MEMORY, align 4
  br label %504

496:                                              ; preds = %465
  %497 = load i32, ptr %NEXT_PC, align 4
  store i32 %497, ptr %PC, align 4
  %498 = add i32 %497, 2
  store i32 %498, ptr %NEXT_PC, align 4
  %499 = load i32, ptr %ESI, align 4
  %500 = load i32, ptr %DSBASE, align 4
  %501 = add i32 %499, %500
  %502 = load ptr, ptr %MEMORY, align 4
  %503 = call noundef i32 @__remill_read_memory_32(ptr noundef %502, i32 noundef %501) #3
  store i32 %503, ptr %ECX, align 4
  store ptr %502, ptr %MEMORY, align 4
  br label %480

504:                                              ; preds = %480
  %505 = load i32, ptr %NEXT_PC, align 4
  store i32 %505, ptr %PC, align 4
  %506 = add i32 %505, 1
  store i32 %506, ptr %NEXT_PC, align 4
  %507 = load i32, ptr %EAX, align 4
  %508 = load ptr, ptr %MEMORY, align 4
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %510 = load i32, ptr %509, align 8
  %511 = add i32 %510, -4
  %512 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %513 = load i32, ptr %512, align 8
  %514 = add i32 %511, %513
  %515 = call noundef ptr @__remill_write_memory_32(ptr noundef %508, i32 noundef %514, i32 noundef %507) #3
  store i32 %511, ptr %509, align 8
  store ptr %515, ptr %MEMORY, align 4
  br label %516

516:                                              ; preds = %504
  %517 = load i32, ptr %NEXT_PC, align 4
  store i32 %517, ptr %PC, align 4
  %518 = add i32 %517, 5
  store i32 %518, ptr %NEXT_PC, align 4
  %519 = load i32, ptr %NEXT_PC, align 4
  %520 = add i32 %519, 2820
  %521 = load i32, ptr %NEXT_PC, align 4
  %522 = load ptr, ptr %MEMORY, align 4
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %524 = load i32, ptr %523, align 8
  %525 = add i32 %524, -4
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %527 = load i32, ptr %526, align 8
  %528 = add i32 %525, %527
  %529 = call noundef ptr @__remill_write_memory_32(ptr noundef %522, i32 noundef %528, i32 noundef %521) #3
  store i32 %525, ptr %523, align 8
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %520, ptr %530, align 8
  store i32 %520, ptr %NEXT_PC, align 4
  store i32 %521, ptr %RETURN_PC, align 4
  store ptr %529, ptr %MEMORY, align 4
  %531 = load ptr, ptr %MEMORY, align 4
  %532 = load i32, ptr %PC, align 4
  %533 = call ptr @sub_40dd50(ptr %state, i32 %532, ptr %531)
  %534 = load i32, ptr %RETURN_PC, align 4
  store i32 %534, ptr %NEXT_PC, align 4
  br label %535

535:                                              ; preds = %516
  %536 = load i32, ptr %NEXT_PC, align 4
  store i32 %536, ptr %PC, align 4
  %537 = add i32 %536, 3
  store i32 %537, ptr %NEXT_PC, align 4
  %538 = load i32, ptr %ESP, align 4
  %539 = load ptr, ptr %MEMORY, align 4
  %540 = add i32 8, %538
  store i32 %540, ptr %ESP, align 4
  %541 = icmp ult i32 %540, %538
  %542 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %541, i32 noundef %538, i32 noundef 8, i32 noundef %540) #3
  %543 = zext i1 %542 to i8
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %543, ptr %544, align 1
  %545 = trunc i32 %540 to i8
  %546 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %545)
  %547 = and i8 %546, 1
  %548 = xor i8 %547, 1
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %548, ptr %549, align 1
  %550 = xor i32 %540, %538
  %551 = xor i32 %550, 8
  %552 = trunc i32 %551 to i8
  %553 = lshr i8 %552, 4
  %554 = and i8 %553, 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %554, ptr %555, align 1
  %556 = icmp eq i32 %540, 0
  %557 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %556, i32 noundef %538, i32 noundef 8, i32 noundef %540) #3
  %558 = zext i1 %557 to i8
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %558, ptr %559, align 1
  %560 = icmp slt i32 %540, 0
  %561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %560, i32 noundef %538, i32 noundef 8, i32 noundef %540) #3
  %562 = zext i1 %561 to i8
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %562, ptr %563, align 1
  %564 = lshr i32 %550, 31
  %565 = xor i32 %540, 8
  %566 = lshr i32 %565, 31
  %567 = add nuw nsw i32 %564, %566
  %568 = icmp eq i32 %567, 2
  %569 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %568, i32 noundef %538, i32 noundef 8, i32 noundef %540) #3
  %570 = zext i1 %569 to i8
  %571 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %570, ptr %571, align 1
  store ptr %539, ptr %MEMORY, align 4
  br label %572

572:                                              ; preds = %535
  %573 = load i32, ptr %NEXT_PC, align 4
  store i32 %573, ptr %PC, align 4
  %574 = add i32 %573, 2
  store i32 %574, ptr %NEXT_PC, align 4
  %575 = load i8, ptr %AL, align 1
  %576 = zext i8 %575 to i32
  %577 = load i8, ptr %AL, align 1
  %578 = zext i8 %577 to i32
  %579 = load ptr, ptr %MEMORY, align 4
  %580 = and i32 %578, %576
  %581 = trunc i32 %580 to i8
  %582 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %582, align 1
  %583 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %581)
  %584 = and i8 %583, 1
  %585 = xor i8 %584, 1
  %586 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %585, ptr %586, align 1
  %587 = and i32 %580, 255
  %588 = icmp eq i8 %581, 0
  %589 = and i32 %576, 255
  %590 = and i32 %578, 255
  %591 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %588, i32 noundef %589, i32 noundef %590, i32 noundef %587) #3
  %592 = zext i1 %591 to i8
  %593 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %592, ptr %593, align 1
  %594 = icmp slt i8 %581, 0
  %595 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %594, i32 noundef %589, i32 noundef %590, i32 noundef %587) #3
  %596 = zext i1 %595 to i8
  %597 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %596, ptr %597, align 1
  %598 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %598, align 1
  %599 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %599, align 1
  %600 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %600, ptr %599, align 1
  store ptr %579, ptr %MEMORY, align 4
  br label %601

601:                                              ; preds = %572
  %602 = load i32, ptr %NEXT_PC, align 4
  store i32 %602, ptr %PC, align 4
  %603 = add i32 %602, 2
  store i32 %603, ptr %NEXT_PC, align 4
  %604 = load i32, ptr %NEXT_PC, align 4
  %605 = add i32 %604, 67
  %606 = load i32, ptr %NEXT_PC, align 4
  %607 = load ptr, ptr %MEMORY, align 4
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %609 = load i8, ptr %608, align 1
  %610 = icmp eq i8 %609, 0
  %611 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %610) #4
  %612 = zext i1 %611 to i8
  store i8 %612, ptr %BRANCH_TAKEN, align 1
  %613 = select i1 %611, i32 %605, i32 %606
  store i32 %613, ptr %NEXT_PC, align 4
  store ptr %607, ptr %MEMORY, align 4
  %614 = load i8, ptr %BRANCH_TAKEN, align 1
  %615 = icmp eq i8 %614, 1
  br i1 %615, label %142, label %616

616:                                              ; preds = %601
  %617 = load i32, ptr %NEXT_PC, align 4
  store i32 %617, ptr %PC, align 4
  %618 = add i32 %617, 2
  store i32 %618, ptr %NEXT_PC, align 4
  %619 = load i32, ptr %EDI, align 4
  %620 = load i32, ptr %ESI, align 4
  %621 = load ptr, ptr %MEMORY, align 4
  %622 = sub i32 %619, %620
  %623 = icmp ult i32 %619, %620
  %624 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %623, i32 noundef %619, i32 noundef %620, i32 noundef %622) #3
  %625 = zext i1 %624 to i8
  %626 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %625, ptr %626, align 1
  %627 = trunc i32 %622 to i8
  %628 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %627)
  %629 = and i8 %628, 1
  %630 = xor i8 %629, 1
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %630, ptr %631, align 1
  %632 = xor i32 %622, %619
  %633 = xor i32 %632, %620
  %634 = trunc i32 %633 to i8
  %635 = lshr i8 %634, 4
  %636 = and i8 %635, 1
  %637 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %636, ptr %637, align 1
  %638 = icmp eq i32 %619, %620
  %639 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %638, i32 noundef %619, i32 noundef %620, i32 noundef %622) #3
  %640 = zext i1 %639 to i8
  %641 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %640, ptr %641, align 1
  %642 = icmp slt i32 %622, 0
  %643 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %642, i32 noundef %619, i32 noundef %620, i32 noundef %622) #3
  %644 = zext i1 %643 to i8
  %645 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %644, ptr %645, align 1
  %646 = xor i32 %620, %619
  %647 = lshr i32 %646, 31
  %648 = lshr i32 %632, 31
  %649 = add nuw nsw i32 %648, %647
  %650 = icmp eq i32 %649, 2
  %651 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %650, i32 noundef %619, i32 noundef %620, i32 noundef %622) #3
  %652 = zext i1 %651 to i8
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %652, ptr %653, align 1
  store ptr %621, ptr %MEMORY, align 4
  br label %654

654:                                              ; preds = %616
  %655 = load i32, ptr %NEXT_PC, align 4
  store i32 %655, ptr %PC, align 4
  %656 = add i32 %655, 2
  store i32 %656, ptr %NEXT_PC, align 4
  %657 = load i32, ptr %NEXT_PC, align 4
  %658 = add i32 %657, 41
  %659 = load i32, ptr %NEXT_PC, align 4
  %660 = load ptr, ptr %MEMORY, align 4
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %662 = load i8, ptr %661, align 1
  %663 = icmp ne i8 %662, 0
  %664 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %663) #4
  %665 = zext i1 %664 to i8
  store i8 %665, ptr %BRANCH_TAKEN, align 1
  %666 = select i1 %664, i32 %658, i32 %659
  store i32 %666, ptr %NEXT_PC, align 4
  store ptr %660, ptr %MEMORY, align 4
  %667 = load i8, ptr %BRANCH_TAKEN, align 1
  %668 = icmp eq i8 %667, 1
  br i1 %668, label %669, label %678

669:                                              ; preds = %654
  %670 = load i32, ptr %NEXT_PC, align 4
  store i32 %670, ptr %PC, align 4
  %671 = add i32 %670, 3
  store i32 %671, ptr %NEXT_PC, align 4
  %672 = load i32, ptr %EBP, align 4
  %673 = load i32, ptr %SSBASE, align 4
  %674 = sub i32 %672, 8
  %675 = add i32 %674, %673
  %676 = load ptr, ptr %MEMORY, align 4
  %677 = call noundef i32 @__remill_read_memory_32(ptr noundef %676, i32 noundef %675) #3
  store i32 %677, ptr %EAX, align 4
  store ptr %676, ptr %MEMORY, align 4
  br label %894

678:                                              ; preds = %654
  %679 = load i32, ptr %NEXT_PC, align 4
  store i32 %679, ptr %PC, align 4
  %680 = add i32 %679, 4
  store i32 %680, ptr %NEXT_PC, align 4
  %681 = load i32, ptr %ESI, align 4
  %682 = load i32, ptr %DSBASE, align 4
  %683 = add i32 %681, 20
  %684 = add i32 %683, %682
  %685 = load ptr, ptr %MEMORY, align 4
  %686 = call noundef i32 @__remill_read_memory_32(ptr noundef %685, i32 noundef %684) #3
  %687 = sub i32 %686, 16
  %688 = icmp ult i32 %686, 16
  %689 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %688, i32 noundef %686, i32 noundef 16, i32 noundef %687) #3
  %690 = zext i1 %689 to i8
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %690, ptr %691, align 1
  %692 = trunc i32 %687 to i8
  %693 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %692)
  %694 = and i8 %693, 1
  %695 = xor i8 %694, 1
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %695, ptr %696, align 1
  %697 = xor i32 %687, %686
  %698 = xor i32 %697, 16
  %699 = trunc i32 %698 to i8
  %700 = lshr i8 %699, 4
  %701 = and i8 %700, 1
  %702 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %701, ptr %702, align 1
  %703 = icmp eq i32 %686, 16
  %704 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %703, i32 noundef %686, i32 noundef 16, i32 noundef %687) #3
  %705 = zext i1 %704 to i8
  %706 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %705, ptr %706, align 1
  %707 = icmp slt i32 %687, 0
  %708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %707, i32 noundef %686, i32 noundef 16, i32 noundef %687) #3
  %709 = zext i1 %708 to i8
  %710 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %709, ptr %710, align 1
  %711 = xor i32 %686, 16
  %712 = lshr i32 %711, 31
  %713 = lshr i32 %697, 31
  %714 = add nuw nsw i32 %713, %712
  %715 = icmp eq i32 %714, 2
  %716 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %715, i32 noundef %686, i32 noundef 16, i32 noundef %687) #3
  %717 = zext i1 %716 to i8
  %718 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %717, ptr %718, align 1
  store ptr %685, ptr %MEMORY, align 4
  br label %719

719:                                              ; preds = %678
  %720 = load i32, ptr %NEXT_PC, align 4
  store i32 %720, ptr %PC, align 4
  %721 = add i32 %720, 2
  store i32 %721, ptr %NEXT_PC, align 4
  %722 = load i32, ptr %NEXT_PC, align 4
  %723 = add i32 %722, 2
  %724 = load i32, ptr %NEXT_PC, align 4
  %725 = load ptr, ptr %MEMORY, align 4
  %726 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %727 = load i8, ptr %726, align 1
  %728 = icmp ne i8 %727, 0
  %729 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %728) #4
  %730 = zext i1 %729 to i8
  store i8 %730, ptr %BRANCH_TAKEN, align 1
  %731 = select i1 %729, i32 %723, i32 %724
  store i32 %731, ptr %NEXT_PC, align 4
  store ptr %725, ptr %MEMORY, align 4
  %732 = load i8, ptr %BRANCH_TAKEN, align 1
  %733 = icmp eq i8 %732, 1
  br i1 %733, label %734, label %750

734:                                              ; preds = %750, %719
  %735 = load i32, ptr %NEXT_PC, align 4
  store i32 %735, ptr %PC, align 4
  %736 = add i32 %735, 3
  store i32 %736, ptr %NEXT_PC, align 4
  %737 = load i32, ptr %EBP, align 4
  %738 = load i32, ptr %SSBASE, align 4
  %739 = add i32 %737, 8
  %740 = add i32 %739, %738
  %741 = load ptr, ptr %MEMORY, align 4
  %742 = call noundef i32 @__remill_read_memory_32(ptr noundef %741, i32 noundef %740) #3
  %743 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %744 = load i32, ptr %743, align 8
  %745 = add i32 %744, -4
  %746 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %747 = load i32, ptr %746, align 8
  %748 = add i32 %745, %747
  %749 = call noundef ptr @__remill_write_memory_32(ptr noundef %741, i32 noundef %748, i32 noundef %742) #3
  store i32 %745, ptr %743, align 8
  store ptr %749, ptr %MEMORY, align 4
  br label %758

750:                                              ; preds = %719
  %751 = load i32, ptr %NEXT_PC, align 4
  store i32 %751, ptr %PC, align 4
  %752 = add i32 %751, 2
  store i32 %752, ptr %NEXT_PC, align 4
  %753 = load i32, ptr %ESI, align 4
  %754 = load i32, ptr %DSBASE, align 4
  %755 = add i32 %753, %754
  %756 = load ptr, ptr %MEMORY, align 4
  %757 = call noundef i32 @__remill_read_memory_32(ptr noundef %756, i32 noundef %755) #3
  store i32 %757, ptr %ESI, align 4
  store ptr %756, ptr %MEMORY, align 4
  br label %734

758:                                              ; preds = %734
  %759 = load i32, ptr %NEXT_PC, align 4
  store i32 %759, ptr %PC, align 4
  %760 = add i32 %759, 2
  store i32 %760, ptr %NEXT_PC, align 4
  %761 = load i32, ptr %EDI, align 4
  %762 = load ptr, ptr %MEMORY, align 4
  store i32 %761, ptr %ECX, align 4
  store ptr %762, ptr %MEMORY, align 4
  br label %763

763:                                              ; preds = %758
  %764 = load i32, ptr %NEXT_PC, align 4
  store i32 %764, ptr %PC, align 4
  %765 = add i32 %764, 1
  store i32 %765, ptr %NEXT_PC, align 4
  %766 = load i32, ptr %ESI, align 4
  %767 = load ptr, ptr %MEMORY, align 4
  %768 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %769 = load i32, ptr %768, align 8
  %770 = add i32 %769, -4
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %772 = load i32, ptr %771, align 8
  %773 = add i32 %770, %772
  %774 = call noundef ptr @__remill_write_memory_32(ptr noundef %767, i32 noundef %773, i32 noundef %766) #3
  store i32 %770, ptr %768, align 8
  store ptr %774, ptr %MEMORY, align 4
  br label %775

775:                                              ; preds = %763
  %776 = load i32, ptr %NEXT_PC, align 4
  store i32 %776, ptr %PC, align 4
  %777 = add i32 %776, 5
  store i32 %777, ptr %NEXT_PC, align 4
  %778 = load i32, ptr %NEXT_PC, align 4
  %779 = add i32 %778, 3942
  %780 = load i32, ptr %NEXT_PC, align 4
  %781 = load ptr, ptr %MEMORY, align 4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %783, -4
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %786 = load i32, ptr %785, align 8
  %787 = add i32 %784, %786
  %788 = call noundef ptr @__remill_write_memory_32(ptr noundef %781, i32 noundef %787, i32 noundef %780) #3
  store i32 %784, ptr %782, align 8
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %779, ptr %789, align 8
  store i32 %779, ptr %NEXT_PC, align 4
  store i32 %780, ptr %RETURN_PC, align 4
  store ptr %788, ptr %MEMORY, align 4
  %790 = load ptr, ptr %MEMORY, align 4
  %791 = load i32, ptr %PC, align 4
  %792 = call ptr @sub_40e1d0(ptr %state, i32 %791, ptr %790)
  %793 = load i32, ptr %RETURN_PC, align 4
  store i32 %793, ptr %NEXT_PC, align 4
  br label %794

794:                                              ; preds = %775
  %795 = load i32, ptr %NEXT_PC, align 4
  store i32 %795, ptr %PC, align 4
  %796 = add i32 %795, 3
  store i32 %796, ptr %NEXT_PC, align 4
  %797 = load i32, ptr %EBP, align 4
  %798 = load i32, ptr %SSBASE, align 4
  %799 = sub i32 %797, 8
  %800 = add i32 %799, %798
  %801 = load ptr, ptr %MEMORY, align 4
  %802 = call noundef i32 @__remill_read_memory_32(ptr noundef %801, i32 noundef %800) #3
  store i32 %802, ptr %EAX, align 4
  store ptr %801, ptr %MEMORY, align 4
  br label %803

803:                                              ; preds = %794
  %804 = load i32, ptr %NEXT_PC, align 4
  store i32 %804, ptr %PC, align 4
  %805 = add i32 %804, 3
  store i32 %805, ptr %NEXT_PC, align 4
  %806 = load i32, ptr %EBX, align 4
  %807 = load i32, ptr %DSBASE, align 4
  %808 = add i32 %806, 124
  %809 = add i32 %808, %807
  %810 = load ptr, ptr %MEMORY, align 4
  %811 = call noundef i32 @__remill_read_memory_32(ptr noundef %810, i32 noundef %809) #3
  store i32 %811, ptr %ECX, align 4
  store ptr %810, ptr %MEMORY, align 4
  br label %812

812:                                              ; preds = %803
  %813 = load i32, ptr %NEXT_PC, align 4
  store i32 %813, ptr %PC, align 4
  %814 = add i32 %813, 5
  store i32 %814, ptr %NEXT_PC, align 4
  %815 = load i32, ptr %EAX, align 4
  %816 = load i32, ptr %ECX, align 4
  %817 = load i32, ptr %DSBASE, align 4
  %818 = mul i32 %816, 1
  %819 = add i32 %815, %818
  %820 = add i32 %819, 48
  %821 = add i32 %820, %817
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = call noundef ptr @__remill_write_memory_8(ptr noundef %822, i32 noundef %821, i8 noundef zeroext 0) #3
  store ptr %823, ptr %MEMORY, align 4
  br label %824

824:                                              ; preds = %812
  %825 = load i32, ptr %NEXT_PC, align 4
  store i32 %825, ptr %PC, align 4
  %826 = add i32 %825, 2
  store i32 %826, ptr %NEXT_PC, align 4
  %827 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %827, ptr %MEMORY, align 4
  br label %828

828:                                              ; preds = %824
  %829 = load i32, ptr %NEXT_PC, align 4
  store i32 %829, ptr %PC, align 4
  %830 = add i32 %829, 1
  store i32 %830, ptr %NEXT_PC, align 4
  %831 = load ptr, ptr %MEMORY, align 4
  %832 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %833 = load i32, ptr %832, align 8
  %834 = add i32 %833, 4
  store i32 %834, ptr %832, align 8
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %836 = load i32, ptr %835, align 8
  %837 = add i32 %836, %833
  %838 = call noundef i32 @__remill_read_memory_32(ptr noundef %831, i32 noundef %837) #3
  store i32 %838, ptr %EDI, align 4
  store ptr %831, ptr %MEMORY, align 4
  br label %839

839:                                              ; preds = %828
  %840 = load i32, ptr %NEXT_PC, align 4
  store i32 %840, ptr %PC, align 4
  %841 = add i32 %840, 1
  store i32 %841, ptr %NEXT_PC, align 4
  %842 = load ptr, ptr %MEMORY, align 4
  %843 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %844 = load i32, ptr %843, align 8
  %845 = add i32 %844, 4
  store i32 %845, ptr %843, align 8
  %846 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %847 = load i32, ptr %846, align 8
  %848 = add i32 %847, %844
  %849 = call noundef i32 @__remill_read_memory_32(ptr noundef %842, i32 noundef %848) #3
  store i32 %849, ptr %ESI, align 4
  store ptr %842, ptr %MEMORY, align 4
  br label %850

850:                                              ; preds = %839
  %851 = load i32, ptr %NEXT_PC, align 4
  store i32 %851, ptr %PC, align 4
  %852 = add i32 %851, 1
  store i32 %852, ptr %NEXT_PC, align 4
  %853 = load ptr, ptr %MEMORY, align 4
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %855 = load i32, ptr %854, align 8
  %856 = add i32 %855, 4
  store i32 %856, ptr %854, align 8
  %857 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %858 = load i32, ptr %857, align 8
  %859 = add i32 %858, %855
  %860 = call noundef i32 @__remill_read_memory_32(ptr noundef %853, i32 noundef %859) #3
  store i32 %860, ptr %EBX, align 4
  store ptr %853, ptr %MEMORY, align 4
  br label %861

861:                                              ; preds = %850
  %862 = load i32, ptr %NEXT_PC, align 4
  store i32 %862, ptr %PC, align 4
  %863 = add i32 %862, 2
  store i32 %863, ptr %NEXT_PC, align 4
  %864 = load i32, ptr %EBP, align 4
  %865 = load ptr, ptr %MEMORY, align 4
  store i32 %864, ptr %ESP, align 4
  store ptr %865, ptr %MEMORY, align 4
  br label %866

866:                                              ; preds = %861
  %867 = load i32, ptr %NEXT_PC, align 4
  store i32 %867, ptr %PC, align 4
  %868 = add i32 %867, 1
  store i32 %868, ptr %NEXT_PC, align 4
  %869 = load ptr, ptr %MEMORY, align 4
  %870 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %871 = load i32, ptr %870, align 8
  %872 = add i32 %871, 4
  store i32 %872, ptr %870, align 8
  %873 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %874 = load i32, ptr %873, align 8
  %875 = add i32 %874, %871
  %876 = call noundef i32 @__remill_read_memory_32(ptr noundef %869, i32 noundef %875) #3
  store i32 %876, ptr %EBP, align 4
  store ptr %869, ptr %MEMORY, align 4
  br label %877

877:                                              ; preds = %866
  %878 = load i32, ptr %NEXT_PC, align 4
  store i32 %878, ptr %PC, align 4
  %879 = add i32 %878, 3
  store i32 %879, ptr %NEXT_PC, align 4
  %880 = load ptr, ptr %MEMORY, align 4
  %881 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %882 = load i32, ptr %881, align 8
  %883 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %884 = load i32, ptr %883, align 8
  %885 = add i32 %884, %882
  %886 = call noundef i32 @__remill_read_memory_32(ptr noundef %880, i32 noundef %885) #3
  %887 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %886, ptr %887, align 8
  store i32 %886, ptr %NEXT_PC, align 4
  %888 = load i32, ptr %881, align 8
  %889 = add i32 12, %888
  store i32 %889, ptr %881, align 8
  store ptr %880, ptr %MEMORY, align 4
  %890 = load i32, ptr %NEXT_PC, align 4
  store i32 %890, ptr %PC, align 4
  %891 = load ptr, ptr %MEMORY, align 4
  %892 = load i32, ptr %PC, align 4
  %893 = tail call ptr @__remill_function_return(ptr %state, i32 %892, ptr %891)
  ret ptr %893

894:                                              ; preds = %669
  %895 = load i32, ptr %NEXT_PC, align 4
  store i32 %895, ptr %PC, align 4
  %896 = add i32 %895, 3
  store i32 %896, ptr %NEXT_PC, align 4
  %897 = load i32, ptr %EBP, align 4
  %898 = load i32, ptr %SSBASE, align 4
  %899 = sub i32 %897, 4
  %900 = add i32 %899, %898
  %901 = load ptr, ptr %MEMORY, align 4
  %902 = call noundef i32 @__remill_read_memory_32(ptr noundef %901, i32 noundef %900) #3
  store i32 %902, ptr %ECX, align 4
  store ptr %901, ptr %MEMORY, align 4
  br label %903

903:                                              ; preds = %894
  %904 = load i32, ptr %NEXT_PC, align 4
  store i32 %904, ptr %PC, align 4
  %905 = add i32 %904, 5
  store i32 %905, ptr %NEXT_PC, align 4
  %906 = load i32, ptr %EAX, align 4
  %907 = load i32, ptr %ECX, align 4
  %908 = load i32, ptr %DSBASE, align 4
  %909 = mul i32 %907, 1
  %910 = add i32 %906, %909
  %911 = add i32 %910, 48
  %912 = add i32 %911, %908
  %913 = load ptr, ptr %MEMORY, align 4
  %914 = call noundef ptr @__remill_write_memory_8(ptr noundef %913, i32 noundef %912, i8 noundef zeroext 0) #3
  store ptr %914, ptr %MEMORY, align 4
  br label %915

915:                                              ; preds = %903
  %916 = load i32, ptr %NEXT_PC, align 4
  store i32 %916, ptr %PC, align 4
  %917 = add i32 %916, 2
  store i32 %917, ptr %NEXT_PC, align 4
  %918 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %918, ptr %MEMORY, align 4
  br label %919

919:                                              ; preds = %915
  %920 = load i32, ptr %NEXT_PC, align 4
  store i32 %920, ptr %PC, align 4
  %921 = add i32 %920, 1
  store i32 %921, ptr %NEXT_PC, align 4
  %922 = load ptr, ptr %MEMORY, align 4
  %923 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %924 = load i32, ptr %923, align 8
  %925 = add i32 %924, 4
  store i32 %925, ptr %923, align 8
  %926 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %927 = load i32, ptr %926, align 8
  %928 = add i32 %927, %924
  %929 = call noundef i32 @__remill_read_memory_32(ptr noundef %922, i32 noundef %928) #3
  store i32 %929, ptr %EDI, align 4
  store ptr %922, ptr %MEMORY, align 4
  br label %930

930:                                              ; preds = %919
  %931 = load i32, ptr %NEXT_PC, align 4
  store i32 %931, ptr %PC, align 4
  %932 = add i32 %931, 1
  store i32 %932, ptr %NEXT_PC, align 4
  %933 = load ptr, ptr %MEMORY, align 4
  %934 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %935 = load i32, ptr %934, align 8
  %936 = add i32 %935, 4
  store i32 %936, ptr %934, align 8
  %937 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %938 = load i32, ptr %937, align 8
  %939 = add i32 %938, %935
  %940 = call noundef i32 @__remill_read_memory_32(ptr noundef %933, i32 noundef %939) #3
  store i32 %940, ptr %ESI, align 4
  store ptr %933, ptr %MEMORY, align 4
  br label %941

941:                                              ; preds = %930
  %942 = load i32, ptr %NEXT_PC, align 4
  store i32 %942, ptr %PC, align 4
  %943 = add i32 %942, 1
  store i32 %943, ptr %NEXT_PC, align 4
  %944 = load ptr, ptr %MEMORY, align 4
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %946 = load i32, ptr %945, align 8
  %947 = add i32 %946, 4
  store i32 %947, ptr %945, align 8
  %948 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %949 = load i32, ptr %948, align 8
  %950 = add i32 %949, %946
  %951 = call noundef i32 @__remill_read_memory_32(ptr noundef %944, i32 noundef %950) #3
  store i32 %951, ptr %EBX, align 4
  store ptr %944, ptr %MEMORY, align 4
  br label %952

952:                                              ; preds = %941
  %953 = load i32, ptr %NEXT_PC, align 4
  store i32 %953, ptr %PC, align 4
  %954 = add i32 %953, 2
  store i32 %954, ptr %NEXT_PC, align 4
  %955 = load i32, ptr %EBP, align 4
  %956 = load ptr, ptr %MEMORY, align 4
  store i32 %955, ptr %ESP, align 4
  store ptr %956, ptr %MEMORY, align 4
  br label %957

957:                                              ; preds = %952
  %958 = load i32, ptr %NEXT_PC, align 4
  store i32 %958, ptr %PC, align 4
  %959 = add i32 %958, 1
  store i32 %959, ptr %NEXT_PC, align 4
  %960 = load ptr, ptr %MEMORY, align 4
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %962 = load i32, ptr %961, align 8
  %963 = add i32 %962, 4
  store i32 %963, ptr %961, align 8
  %964 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %965 = load i32, ptr %964, align 8
  %966 = add i32 %965, %962
  %967 = call noundef i32 @__remill_read_memory_32(ptr noundef %960, i32 noundef %966) #3
  store i32 %967, ptr %EBP, align 4
  store ptr %960, ptr %MEMORY, align 4
  br label %968

968:                                              ; preds = %957
  %969 = load i32, ptr %NEXT_PC, align 4
  store i32 %969, ptr %PC, align 4
  %970 = add i32 %969, 3
  store i32 %970, ptr %NEXT_PC, align 4
  %971 = load ptr, ptr %MEMORY, align 4
  %972 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %973 = load i32, ptr %972, align 8
  %974 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %975 = load i32, ptr %974, align 8
  %976 = add i32 %975, %973
  %977 = call noundef i32 @__remill_read_memory_32(ptr noundef %971, i32 noundef %976) #3
  %978 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %977, ptr %978, align 8
  store i32 %977, ptr %NEXT_PC, align 4
  %979 = load i32, ptr %972, align 8
  %980 = add i32 12, %979
  store i32 %980, ptr %972, align 8
  store ptr %971, ptr %MEMORY, align 4
  %981 = load i32, ptr %NEXT_PC, align 4
  store i32 %981, ptr %PC, align 4
  %982 = load ptr, ptr %MEMORY, align 4
  %983 = load i32, ptr %PC, align 4
  %984 = tail call ptr @__remill_function_return(ptr %state, i32 %983, ptr %982)
  ret ptr %984

985:                                              ; preds = %142
  %986 = load i32, ptr %NEXT_PC, align 4
  store i32 %986, ptr %PC, align 4
  %987 = add i32 %986, 1
  store i32 %987, ptr %NEXT_PC, align 4
  %988 = load ptr, ptr %MEMORY, align 4
  %989 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %990 = load i32, ptr %989, align 8
  %991 = add i32 %990, 4
  store i32 %991, ptr %989, align 8
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %993 = load i32, ptr %992, align 8
  %994 = add i32 %993, %990
  %995 = call noundef i32 @__remill_read_memory_32(ptr noundef %988, i32 noundef %994) #3
  store i32 %995, ptr %ESI, align 4
  store ptr %988, ptr %MEMORY, align 4
  br label %996

996:                                              ; preds = %985
  %997 = load i32, ptr %NEXT_PC, align 4
  store i32 %997, ptr %PC, align 4
  %998 = add i32 %997, 2
  store i32 %998, ptr %NEXT_PC, align 4
  %999 = load i8, ptr %AL, align 1
  %1000 = zext i8 %999 to i32
  %1001 = load i8, ptr %AL, align 1
  %1002 = zext i8 %1001 to i32
  %1003 = load ptr, ptr %MEMORY, align 4
  %1004 = xor i8 %1001, %999
  store i8 %1004, ptr %AL, align 1
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1005, align 1
  %1006 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1004)
  %1007 = and i8 %1006, 1
  %1008 = xor i8 %1007, 1
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1008, ptr %1009, align 1
  %1010 = zext i8 %1004 to i32
  %1011 = icmp eq i8 %999, %1001
  %1012 = and i32 %1000, 255
  %1013 = and i32 %1002, 255
  %1014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1011, i32 noundef %1012, i32 noundef %1013, i32 noundef %1010) #3
  %1015 = zext i1 %1014 to i8
  %1016 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1015, ptr %1016, align 1
  %1017 = icmp slt i8 %1004, 0
  %1018 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1017, i32 noundef %1012, i32 noundef %1013, i32 noundef %1010) #3
  %1019 = zext i1 %1018 to i8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1019, ptr %1020, align 1
  %1021 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1021, align 1
  %1022 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1022, align 1
  %1023 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1023, ptr %1022, align 1
  store ptr %1003, ptr %MEMORY, align 4
  br label %1024

1024:                                             ; preds = %996
  %1025 = load i32, ptr %NEXT_PC, align 4
  store i32 %1025, ptr %PC, align 4
  %1026 = add i32 %1025, 1
  store i32 %1026, ptr %NEXT_PC, align 4
  %1027 = load ptr, ptr %MEMORY, align 4
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1029 = load i32, ptr %1028, align 8
  %1030 = add i32 %1029, 4
  store i32 %1030, ptr %1028, align 8
  %1031 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1032 = load i32, ptr %1031, align 8
  %1033 = add i32 %1032, %1029
  %1034 = call noundef i32 @__remill_read_memory_32(ptr noundef %1027, i32 noundef %1033) #3
  store i32 %1034, ptr %EBX, align 4
  store ptr %1027, ptr %MEMORY, align 4
  br label %1035

1035:                                             ; preds = %1024
  %1036 = load i32, ptr %NEXT_PC, align 4
  store i32 %1036, ptr %PC, align 4
  %1037 = add i32 %1036, 2
  store i32 %1037, ptr %NEXT_PC, align 4
  %1038 = load i32, ptr %EBP, align 4
  %1039 = load ptr, ptr %MEMORY, align 4
  store i32 %1038, ptr %ESP, align 4
  store ptr %1039, ptr %MEMORY, align 4
  br label %1040

1040:                                             ; preds = %1035
  %1041 = load i32, ptr %NEXT_PC, align 4
  store i32 %1041, ptr %PC, align 4
  %1042 = add i32 %1041, 1
  store i32 %1042, ptr %NEXT_PC, align 4
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1045 = load i32, ptr %1044, align 8
  %1046 = add i32 %1045, 4
  store i32 %1046, ptr %1044, align 8
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1048 = load i32, ptr %1047, align 8
  %1049 = add i32 %1048, %1045
  %1050 = call noundef i32 @__remill_read_memory_32(ptr noundef %1043, i32 noundef %1049) #3
  store i32 %1050, ptr %EBP, align 4
  store ptr %1043, ptr %MEMORY, align 4
  br label %1051

1051:                                             ; preds = %1040
  %1052 = load i32, ptr %NEXT_PC, align 4
  store i32 %1052, ptr %PC, align 4
  %1053 = add i32 %1052, 3
  store i32 %1053, ptr %NEXT_PC, align 4
  %1054 = load ptr, ptr %MEMORY, align 4
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1056 = load i32, ptr %1055, align 8
  %1057 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1058 = load i32, ptr %1057, align 8
  %1059 = add i32 %1058, %1056
  %1060 = call noundef i32 @__remill_read_memory_32(ptr noundef %1054, i32 noundef %1059) #3
  %1061 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1060, ptr %1061, align 8
  store i32 %1060, ptr %NEXT_PC, align 4
  %1062 = load i32, ptr %1055, align 8
  %1063 = add i32 12, %1062
  store i32 %1063, ptr %1055, align 8
  store ptr %1054, ptr %MEMORY, align 4
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = load ptr, ptr %MEMORY, align 4
  %1066 = load i32, ptr %PC, align 4
  %1067 = tail call ptr @__remill_function_return(ptr %state, i32 %1066, ptr %1065)
  ret ptr %1067
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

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
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_40dd50(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_40e1d0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
