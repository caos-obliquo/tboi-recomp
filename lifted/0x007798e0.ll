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

define ptr @sub_7798e0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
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
  %42 = add i32 %41, 1
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %ECX, align 4
  %44 = load ptr, ptr %MEMORY, align 4
  %45 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %46 = load i32, ptr %45, align 8
  %47 = add i32 %46, -4
  %48 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %49 = load i32, ptr %48, align 8
  %50 = add i32 %47, %49
  %51 = call noundef ptr @__remill_write_memory_32(ptr noundef %44, i32 noundef %50, i32 noundef %43) #3
  store i32 %47, ptr %45, align 8
  store ptr %51, ptr %MEMORY, align 4
  br label %52

52:                                               ; preds = %40
  %53 = load i32, ptr %NEXT_PC, align 4
  store i32 %53, ptr %PC, align 4
  %54 = add i32 %53, 1
  store i32 %54, ptr %NEXT_PC, align 4
  %55 = load i32, ptr %EBX, align 4
  %56 = load ptr, ptr %MEMORY, align 4
  %57 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %58 = load i32, ptr %57, align 8
  %59 = add i32 %58, -4
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %61 = load i32, ptr %60, align 8
  %62 = add i32 %59, %61
  %63 = call noundef ptr @__remill_write_memory_32(ptr noundef %56, i32 noundef %62, i32 noundef %55) #3
  store i32 %59, ptr %57, align 8
  store ptr %63, ptr %MEMORY, align 4
  br label %64

64:                                               ; preds = %52
  %65 = load i32, ptr %NEXT_PC, align 4
  store i32 %65, ptr %PC, align 4
  %66 = add i32 %65, 1
  store i32 %66, ptr %NEXT_PC, align 4
  %67 = load i32, ptr %ESI, align 4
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
  store i32 %79, ptr %ESI, align 4
  store ptr %80, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %76
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 1
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %EDI, align 4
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
  %95 = add i32 %94, 3
  store i32 %95, ptr %NEXT_PC, align 4
  %96 = load i32, ptr %EBP, align 4
  %97 = load i32, ptr %SSBASE, align 4
  %98 = add i32 %96, 8
  %99 = add i32 %98, %97
  %100 = load ptr, ptr %MEMORY, align 4
  %101 = call noundef i32 @__remill_read_memory_32(ptr noundef %100, i32 noundef %99) #3
  store i32 %101, ptr %EDI, align 4
  store ptr %100, ptr %MEMORY, align 4
  br label %102

102:                                              ; preds = %93
  %103 = load i32, ptr %NEXT_PC, align 4
  store i32 %103, ptr %PC, align 4
  %104 = add i32 %103, 6
  store i32 %104, ptr %NEXT_PC, align 4
  %105 = load i32, ptr %ESI, align 4
  %106 = load i32, ptr %DSBASE, align 4
  %107 = add i32 %105, 12068
  %108 = add i32 %107, %106
  %109 = load ptr, ptr %MEMORY, align 4
  %110 = call noundef i32 @__remill_read_memory_32(ptr noundef %109, i32 noundef %108) #3
  store i32 %110, ptr %EAX, align 4
  store ptr %109, ptr %MEMORY, align 4
  br label %111

111:                                              ; preds = %102
  %112 = load i32, ptr %NEXT_PC, align 4
  store i32 %112, ptr %PC, align 4
  %113 = add i32 %112, 2
  store i32 %113, ptr %NEXT_PC, align 4
  %114 = load i32, ptr %EAX, align 4
  %115 = load i32, ptr %EAX, align 4
  %116 = load ptr, ptr %MEMORY, align 4
  %117 = and i32 %115, %114
  %118 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %118, align 1
  %119 = trunc i32 %117 to i8
  %120 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %119)
  %121 = and i8 %120, 1
  %122 = xor i8 %121, 1
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %122, ptr %123, align 1
  %124 = icmp eq i32 %117, 0
  %125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %124, i32 noundef %114, i32 noundef %115, i32 noundef %117) #3
  %126 = zext i1 %125 to i8
  %127 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %126, ptr %127, align 1
  %128 = icmp slt i32 %117, 0
  %129 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %128, i32 noundef %114, i32 noundef %115, i32 noundef %117) #3
  %130 = zext i1 %129 to i8
  %131 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %130, ptr %131, align 1
  %132 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %132, align 1
  %133 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %133, align 1
  %134 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %134, ptr %133, align 1
  store ptr %116, ptr %MEMORY, align 4
  br label %135

135:                                              ; preds = %111
  %136 = load i32, ptr %NEXT_PC, align 4
  store i32 %136, ptr %PC, align 4
  %137 = add i32 %136, 2
  store i32 %137, ptr %NEXT_PC, align 4
  %138 = load i32, ptr %NEXT_PC, align 4
  %139 = add i32 %138, 13
  %140 = load i32, ptr %NEXT_PC, align 4
  %141 = load ptr, ptr %MEMORY, align 4
  %142 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %143 = load i8, ptr %142, align 1
  %144 = icmp ne i8 %143, 0
  %145 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %144) #4
  %146 = zext i1 %145 to i8
  store i8 %146, ptr %BRANCH_TAKEN, align 1
  %147 = select i1 %145, i32 %139, i32 %140
  store i32 %147, ptr %NEXT_PC, align 4
  store ptr %141, ptr %MEMORY, align 4
  %148 = load i8, ptr %BRANCH_TAKEN, align 1
  %149 = icmp eq i8 %148, 1
  br i1 %149, label %150, label %181

150:                                              ; preds = %265, %219, %135
  %151 = load i32, ptr %NEXT_PC, align 4
  store i32 %151, ptr %PC, align 4
  %152 = add i32 %151, 4
  store i32 %152, ptr %NEXT_PC, align 4
  %153 = load i32, ptr %EBP, align 4
  %154 = load i32, ptr %SSBASE, align 4
  %155 = add i32 %153, 12
  %156 = add i32 %155, %154
  %157 = load ptr, ptr %MEMORY, align 4
  %158 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %157, i32 noundef %156) #3
  %159 = zext i8 %158 to i32
  %160 = zext i8 %158 to i32
  %161 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %159, i32 noundef 0, i32 noundef %160) #3
  %162 = zext i1 %161 to i8
  %163 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %162, ptr %163, align 1
  %164 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %158)
  %165 = and i8 %164, 1
  %166 = xor i8 %165, 1
  %167 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %166, ptr %167, align 1
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %168, align 1
  %169 = icmp eq i8 %158, 0
  %170 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %169, i32 noundef %159, i32 noundef 0, i32 noundef %160) #3
  %171 = zext i1 %170 to i8
  %172 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %171, ptr %172, align 1
  %173 = icmp slt i8 %158, 0
  %174 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %173, i32 noundef %159, i32 noundef 0, i32 noundef %160) #3
  %175 = zext i1 %174 to i8
  %176 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %175, ptr %176, align 1
  %177 = lshr i8 %158, 7
  %178 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %159, i32 noundef 0, i32 noundef %160) #3
  %179 = zext i1 %178 to i8
  %180 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %179, ptr %180, align 1
  store ptr %157, ptr %MEMORY, align 4
  br label %284

181:                                              ; preds = %135
  %182 = load i32, ptr %NEXT_PC, align 4
  store i32 %182, ptr %PC, align 4
  %183 = add i32 %182, 2
  store i32 %183, ptr %NEXT_PC, align 4
  %184 = load i32, ptr %EAX, align 4
  %185 = load i32, ptr %EDI, align 4
  %186 = load ptr, ptr %MEMORY, align 4
  %187 = sub i32 %184, %185
  %188 = icmp ult i32 %184, %185
  %189 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %188, i32 noundef %184, i32 noundef %185, i32 noundef %187) #3
  %190 = zext i1 %189 to i8
  %191 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %190, ptr %191, align 1
  %192 = trunc i32 %187 to i8
  %193 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %192)
  %194 = and i8 %193, 1
  %195 = xor i8 %194, 1
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %195, ptr %196, align 1
  %197 = xor i32 %187, %184
  %198 = xor i32 %197, %185
  %199 = trunc i32 %198 to i8
  %200 = lshr i8 %199, 4
  %201 = and i8 %200, 1
  %202 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %201, ptr %202, align 1
  %203 = icmp eq i32 %184, %185
  %204 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %203, i32 noundef %184, i32 noundef %185, i32 noundef %187) #3
  %205 = zext i1 %204 to i8
  %206 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %205, ptr %206, align 1
  %207 = icmp slt i32 %187, 0
  %208 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %207, i32 noundef %184, i32 noundef %185, i32 noundef %187) #3
  %209 = zext i1 %208 to i8
  %210 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %209, ptr %210, align 1
  %211 = xor i32 %185, %184
  %212 = lshr i32 %211, 31
  %213 = lshr i32 %197, 31
  %214 = add nuw nsw i32 %213, %212
  %215 = icmp eq i32 %214, 2
  %216 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %215, i32 noundef %184, i32 noundef %185, i32 noundef %187) #3
  %217 = zext i1 %216 to i8
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %217, ptr %218, align 1
  store ptr %186, ptr %MEMORY, align 4
  br label %219

219:                                              ; preds = %181
  %220 = load i32, ptr %NEXT_PC, align 4
  store i32 %220, ptr %PC, align 4
  %221 = add i32 %220, 2
  store i32 %221, ptr %NEXT_PC, align 4
  %222 = load i32, ptr %NEXT_PC, align 4
  %223 = add i32 %222, 9
  %224 = load i32, ptr %NEXT_PC, align 4
  %225 = load ptr, ptr %MEMORY, align 4
  %226 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %227 = load i8, ptr %226, align 1
  %228 = icmp eq i8 %227, 0
  %229 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %228) #4
  %230 = zext i1 %229 to i8
  store i8 %230, ptr %BRANCH_TAKEN, align 1
  %231 = select i1 %229, i32 %223, i32 %224
  store i32 %231, ptr %NEXT_PC, align 4
  store ptr %225, ptr %MEMORY, align 4
  %232 = load i8, ptr %BRANCH_TAKEN, align 1
  %233 = icmp eq i8 %232, 1
  br i1 %233, label %150, label %234

234:                                              ; preds = %219
  %235 = load i32, ptr %NEXT_PC, align 4
  store i32 %235, ptr %PC, align 4
  %236 = add i32 %235, 7
  store i32 %236, ptr %NEXT_PC, align 4
  %237 = load i32, ptr %ESI, align 4
  %238 = load i32, ptr %DSBASE, align 4
  %239 = add i32 %237, 12060
  %240 = add i32 %239, %238
  %241 = load ptr, ptr %MEMORY, align 4
  %242 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %241, i32 noundef %240) #3
  %243 = zext i8 %242 to i32
  %244 = zext i8 %242 to i32
  %245 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %243, i32 noundef 0, i32 noundef %244) #3
  %246 = zext i1 %245 to i8
  %247 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %246, ptr %247, align 1
  %248 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %242)
  %249 = and i8 %248, 1
  %250 = xor i8 %249, 1
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %250, ptr %251, align 1
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %252, align 1
  %253 = icmp eq i8 %242, 0
  %254 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %253, i32 noundef %243, i32 noundef 0, i32 noundef %244) #3
  %255 = zext i1 %254 to i8
  %256 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %255, ptr %256, align 1
  %257 = icmp slt i8 %242, 0
  %258 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %257, i32 noundef %243, i32 noundef 0, i32 noundef %244) #3
  %259 = zext i1 %258 to i8
  %260 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %259, ptr %260, align 1
  %261 = lshr i8 %242, 7
  %262 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %243, i32 noundef 0, i32 noundef %244) #3
  %263 = zext i1 %262 to i8
  %264 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %263, ptr %264, align 1
  store ptr %241, ptr %MEMORY, align 4
  br label %265

265:                                              ; preds = %234
  %266 = load i32, ptr %NEXT_PC, align 4
  store i32 %266, ptr %PC, align 4
  %267 = add i32 %266, 2
  store i32 %267, ptr %NEXT_PC, align 4
  %268 = load i32, ptr %NEXT_PC, align 4
  %269 = add i32 %268, 88
  %270 = load i32, ptr %NEXT_PC, align 4
  %271 = load ptr, ptr %MEMORY, align 4
  %272 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %273 = load i8, ptr %272, align 1
  %274 = icmp eq i8 %273, 0
  %275 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %274) #4
  %276 = zext i1 %275 to i8
  store i8 %276, ptr %BRANCH_TAKEN, align 1
  %277 = select i1 %275, i32 %269, i32 %270
  store i32 %277, ptr %NEXT_PC, align 4
  store ptr %271, ptr %MEMORY, align 4
  %278 = load i8, ptr %BRANCH_TAKEN, align 1
  %279 = icmp eq i8 %278, 1
  br i1 %279, label %280, label %150

280:                                              ; preds = %603, %265
  %281 = load i32, ptr %NEXT_PC, align 4
  store i32 %281, ptr %PC, align 4
  %282 = add i32 %281, 2
  store i32 %282, ptr %NEXT_PC, align 4
  %283 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %283, ptr %MEMORY, align 4
  br label %833

284:                                              ; preds = %150
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 2
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i32, ptr %NEXT_PC, align 4
  %288 = add i32 %287, 93
  %289 = load i32, ptr %NEXT_PC, align 4
  %290 = load ptr, ptr %MEMORY, align 4
  %291 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %292 = load i8, ptr %291, align 1
  %293 = icmp ne i8 %292, 0
  %294 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %293) #4
  %295 = zext i1 %294 to i8
  store i8 %295, ptr %BRANCH_TAKEN, align 1
  %296 = select i1 %294, i32 %288, i32 %289
  store i32 %296, ptr %NEXT_PC, align 4
  store ptr %290, ptr %MEMORY, align 4
  %297 = load i8, ptr %BRANCH_TAKEN, align 1
  %298 = icmp eq i8 %297, 1
  br i1 %298, label %299, label %323

299:                                              ; preds = %284
  %300 = load i32, ptr %NEXT_PC, align 4
  store i32 %300, ptr %PC, align 4
  %301 = add i32 %300, 2
  store i32 %301, ptr %NEXT_PC, align 4
  %302 = load i32, ptr %EAX, align 4
  %303 = load i32, ptr %EAX, align 4
  %304 = load ptr, ptr %MEMORY, align 4
  %305 = and i32 %303, %302
  %306 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %306, align 1
  %307 = trunc i32 %305 to i8
  %308 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %307)
  %309 = and i8 %308, 1
  %310 = xor i8 %309, 1
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %310, ptr %311, align 1
  %312 = icmp eq i32 %305, 0
  %313 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %312, i32 noundef %302, i32 noundef %303, i32 noundef %305) #3
  %314 = zext i1 %313 to i8
  %315 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %314, ptr %315, align 1
  %316 = icmp slt i32 %305, 0
  %317 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %316, i32 noundef %302, i32 noundef %303, i32 noundef %305) #3
  %318 = zext i1 %317 to i8
  %319 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %318, ptr %319, align 1
  %320 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %320, align 1
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %321, align 1
  %322 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %322, ptr %321, align 1
  store ptr %304, ptr %MEMORY, align 4
  br label %899

323:                                              ; preds = %284
  %324 = load i32, ptr %NEXT_PC, align 4
  store i32 %324, ptr %PC, align 4
  %325 = add i32 %324, 2
  store i32 %325, ptr %NEXT_PC, align 4
  %326 = load ptr, ptr %MEMORY, align 4
  %327 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %328 = load i32, ptr %327, align 8
  %329 = add i32 %328, -4
  %330 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %331 = load i32, ptr %330, align 8
  %332 = add i32 %329, %331
  %333 = call noundef ptr @__remill_write_memory_32(ptr noundef %326, i32 noundef %332, i32 noundef 0) #3
  store i32 %329, ptr %327, align 8
  store ptr %333, ptr %MEMORY, align 4
  br label %334

334:                                              ; preds = %323
  %335 = load i32, ptr %NEXT_PC, align 4
  store i32 %335, ptr %PC, align 4
  %336 = add i32 %335, 5
  store i32 %336, ptr %NEXT_PC, align 4
  %337 = load ptr, ptr %MEMORY, align 4
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %339 = load i32, ptr %338, align 8
  %340 = add i32 %339, -4
  %341 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %342 = load i32, ptr %341, align 8
  %343 = add i32 %340, %342
  %344 = call noundef ptr @__remill_write_memory_32(ptr noundef %337, i32 noundef %343, i32 noundef 139) #3
  store i32 %340, ptr %338, align 8
  store ptr %344, ptr %MEMORY, align 4
  br label %345

345:                                              ; preds = %334
  %346 = load i32, ptr %NEXT_PC, align 4
  store i32 %346, ptr %PC, align 4
  %347 = add i32 %346, 5
  store i32 %347, ptr %NEXT_PC, align 4
  %348 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EBX, align 4
  store ptr %348, ptr %MEMORY, align 4
  br label %349

349:                                              ; preds = %345
  %350 = load i32, ptr %NEXT_PC, align 4
  store i32 %350, ptr %PC, align 4
  %351 = add i32 %350, 5
  store i32 %351, ptr %NEXT_PC, align 4
  %352 = load i32, ptr %NEXT_PC, align 4
  %353 = sub i32 %352, 3661
  %354 = load i32, ptr %NEXT_PC, align 4
  %355 = load ptr, ptr %MEMORY, align 4
  %356 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %357 = load i32, ptr %356, align 8
  %358 = add i32 %357, -4
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %360 = load i32, ptr %359, align 8
  %361 = add i32 %358, %360
  %362 = call noundef ptr @__remill_write_memory_32(ptr noundef %355, i32 noundef %361, i32 noundef %354) #3
  store i32 %358, ptr %356, align 8
  %363 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %353, ptr %363, align 8
  store i32 %353, ptr %NEXT_PC, align 4
  store i32 %354, ptr %RETURN_PC, align 4
  store ptr %362, ptr %MEMORY, align 4
  %364 = load ptr, ptr %MEMORY, align 4
  %365 = load i32, ptr %PC, align 4
  %366 = call ptr @sub_778ad0(ptr %state, i32 %365, ptr %364)
  %367 = load i32, ptr %RETURN_PC, align 4
  store i32 %367, ptr %NEXT_PC, align 4
  br label %368

368:                                              ; preds = %349
  %369 = load i32, ptr %NEXT_PC, align 4
  store i32 %369, ptr %PC, align 4
  %370 = add i32 %369, 2
  store i32 %370, ptr %NEXT_PC, align 4
  %371 = load i8, ptr %AL, align 1
  %372 = zext i8 %371 to i32
  %373 = load i8, ptr %AL, align 1
  %374 = zext i8 %373 to i32
  %375 = load ptr, ptr %MEMORY, align 4
  %376 = and i32 %374, %372
  %377 = trunc i32 %376 to i8
  %378 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %378, align 1
  %379 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %377)
  %380 = and i8 %379, 1
  %381 = xor i8 %380, 1
  %382 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %381, ptr %382, align 1
  %383 = and i32 %376, 255
  %384 = icmp eq i8 %377, 0
  %385 = and i32 %372, 255
  %386 = and i32 %374, 255
  %387 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %384, i32 noundef %385, i32 noundef %386, i32 noundef %383) #3
  %388 = zext i1 %387 to i8
  %389 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %388, ptr %389, align 1
  %390 = icmp slt i8 %377, 0
  %391 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %390, i32 noundef %385, i32 noundef %386, i32 noundef %383) #3
  %392 = zext i1 %391 to i8
  %393 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %392, ptr %393, align 1
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %394, align 1
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %395, align 1
  %396 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %396, ptr %395, align 1
  store ptr %375, ptr %MEMORY, align 4
  br label %397

397:                                              ; preds = %368
  %398 = load i32, ptr %NEXT_PC, align 4
  store i32 %398, ptr %PC, align 4
  %399 = add i32 %398, 2
  store i32 %399, ptr %NEXT_PC, align 4
  %400 = load i32, ptr %NEXT_PC, align 4
  %401 = add i32 %400, 18
  %402 = load i32, ptr %NEXT_PC, align 4
  %403 = load ptr, ptr %MEMORY, align 4
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %405 = load i8, ptr %404, align 1
  %406 = icmp eq i8 %405, 0
  %407 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %406) #4
  %408 = zext i1 %407 to i8
  store i8 %408, ptr %BRANCH_TAKEN, align 1
  %409 = select i1 %407, i32 %401, i32 %402
  store i32 %409, ptr %NEXT_PC, align 4
  store ptr %403, ptr %MEMORY, align 4
  %410 = load i8, ptr %BRANCH_TAKEN, align 1
  %411 = icmp eq i8 %410, 1
  br i1 %411, label %412, label %416

412:                                              ; preds = %491, %397
  %413 = load i32, ptr %NEXT_PC, align 4
  store i32 %413, ptr %PC, align 4
  %414 = add i32 %413, 5
  store i32 %414, ptr %NEXT_PC, align 4
  %415 = load ptr, ptr %MEMORY, align 4
  store i32 2, ptr %EBX, align 4
  store ptr %415, ptr %MEMORY, align 4
  br label %506

416:                                              ; preds = %397
  %417 = load i32, ptr %NEXT_PC, align 4
  store i32 %417, ptr %PC, align 4
  %418 = add i32 %417, 2
  store i32 %418, ptr %NEXT_PC, align 4
  %419 = load ptr, ptr %MEMORY, align 4
  %420 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %421 = load i32, ptr %420, align 8
  %422 = add i32 %421, -4
  %423 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %424 = load i32, ptr %423, align 8
  %425 = add i32 %422, %424
  %426 = call noundef ptr @__remill_write_memory_32(ptr noundef %419, i32 noundef %425, i32 noundef 0) #3
  store i32 %422, ptr %420, align 8
  store ptr %426, ptr %MEMORY, align 4
  br label %427

427:                                              ; preds = %416
  %428 = load i32, ptr %NEXT_PC, align 4
  store i32 %428, ptr %PC, align 4
  %429 = add i32 %428, 5
  store i32 %429, ptr %NEXT_PC, align 4
  %430 = load ptr, ptr %MEMORY, align 4
  %431 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %432 = load i32, ptr %431, align 8
  %433 = add i32 %432, -4
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %435 = load i32, ptr %434, align 8
  %436 = add i32 %433, %435
  %437 = call noundef ptr @__remill_write_memory_32(ptr noundef %430, i32 noundef %436, i32 noundef 458) #3
  store i32 %433, ptr %431, align 8
  store ptr %437, ptr %MEMORY, align 4
  br label %438

438:                                              ; preds = %427
  %439 = load i32, ptr %NEXT_PC, align 4
  store i32 %439, ptr %PC, align 4
  %440 = add i32 %439, 2
  store i32 %440, ptr %NEXT_PC, align 4
  %441 = load i32, ptr %ESI, align 4
  %442 = load ptr, ptr %MEMORY, align 4
  store i32 %441, ptr %ECX, align 4
  store ptr %442, ptr %MEMORY, align 4
  br label %443

443:                                              ; preds = %438
  %444 = load i32, ptr %NEXT_PC, align 4
  store i32 %444, ptr %PC, align 4
  %445 = add i32 %444, 5
  store i32 %445, ptr %NEXT_PC, align 4
  %446 = load i32, ptr %NEXT_PC, align 4
  %447 = sub i32 %446, 3679
  %448 = load i32, ptr %NEXT_PC, align 4
  %449 = load ptr, ptr %MEMORY, align 4
  %450 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %451 = load i32, ptr %450, align 8
  %452 = add i32 %451, -4
  %453 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %454 = load i32, ptr %453, align 8
  %455 = add i32 %452, %454
  %456 = call noundef ptr @__remill_write_memory_32(ptr noundef %449, i32 noundef %455, i32 noundef %448) #3
  store i32 %452, ptr %450, align 8
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %447, ptr %457, align 8
  store i32 %447, ptr %NEXT_PC, align 4
  store i32 %448, ptr %RETURN_PC, align 4
  store ptr %456, ptr %MEMORY, align 4
  %458 = load ptr, ptr %MEMORY, align 4
  %459 = load i32, ptr %PC, align 4
  %460 = call ptr @sub_778ad0(ptr %state, i32 %459, ptr %458)
  %461 = load i32, ptr %RETURN_PC, align 4
  store i32 %461, ptr %NEXT_PC, align 4
  br label %462

462:                                              ; preds = %443
  %463 = load i32, ptr %NEXT_PC, align 4
  store i32 %463, ptr %PC, align 4
  %464 = add i32 %463, 2
  store i32 %464, ptr %NEXT_PC, align 4
  %465 = load i8, ptr %AL, align 1
  %466 = zext i8 %465 to i32
  %467 = load i8, ptr %AL, align 1
  %468 = zext i8 %467 to i32
  %469 = load ptr, ptr %MEMORY, align 4
  %470 = and i32 %468, %466
  %471 = trunc i32 %470 to i8
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %472, align 1
  %473 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %471)
  %474 = and i8 %473, 1
  %475 = xor i8 %474, 1
  %476 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %475, ptr %476, align 1
  %477 = and i32 %470, 255
  %478 = icmp eq i8 %471, 0
  %479 = and i32 %466, 255
  %480 = and i32 %468, 255
  %481 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %478, i32 noundef %479, i32 noundef %480, i32 noundef %477) #3
  %482 = zext i1 %481 to i8
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %482, ptr %483, align 1
  %484 = icmp slt i8 %471, 0
  %485 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %484, i32 noundef %479, i32 noundef %480, i32 noundef %477) #3
  %486 = zext i1 %485 to i8
  %487 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %486, ptr %487, align 1
  %488 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %488, align 1
  %489 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %489, align 1
  %490 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %490, ptr %489, align 1
  store ptr %469, ptr %MEMORY, align 4
  br label %491

491:                                              ; preds = %462
  %492 = load i32, ptr %NEXT_PC, align 4
  store i32 %492, ptr %PC, align 4
  %493 = add i32 %492, 2
  store i32 %493, ptr %NEXT_PC, align 4
  %494 = load i32, ptr %NEXT_PC, align 4
  %495 = add i32 %494, 5
  %496 = load i32, ptr %NEXT_PC, align 4
  %497 = load ptr, ptr %MEMORY, align 4
  %498 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %499 = load i8, ptr %498, align 1
  %500 = icmp ne i8 %499, 0
  %501 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %500) #4
  %502 = zext i1 %501 to i8
  store i8 %502, ptr %BRANCH_TAKEN, align 1
  %503 = select i1 %501, i32 %495, i32 %496
  store i32 %503, ptr %NEXT_PC, align 4
  store ptr %497, ptr %MEMORY, align 4
  %504 = load i8, ptr %BRANCH_TAKEN, align 1
  %505 = icmp eq i8 %504, 1
  br i1 %505, label %506, label %412

506:                                              ; preds = %491, %412
  %507 = load i32, ptr %NEXT_PC, align 4
  store i32 %507, ptr %PC, align 4
  %508 = add i32 %507, 2
  store i32 %508, ptr %NEXT_PC, align 4
  %509 = load i32, ptr %ECX, align 4
  %510 = load i32, ptr %ECX, align 4
  %511 = load ptr, ptr %MEMORY, align 4
  %512 = xor i32 %510, %509
  store i32 %512, ptr %ECX, align 4
  %513 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %513, align 1
  %514 = trunc i32 %512 to i8
  %515 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %514)
  %516 = and i8 %515, 1
  %517 = xor i8 %516, 1
  %518 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %517, ptr %518, align 1
  %519 = icmp eq i32 %509, %510
  %520 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %519, i32 noundef %509, i32 noundef %510, i32 noundef %512) #3
  %521 = zext i1 %520 to i8
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %521, ptr %522, align 1
  %523 = icmp slt i32 %512, 0
  %524 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %523, i32 noundef %509, i32 noundef %510, i32 noundef %512) #3
  %525 = zext i1 %524 to i8
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %525, ptr %526, align 1
  %527 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %527, align 1
  %528 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %528, align 1
  %529 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %529, ptr %528, align 1
  store ptr %511, ptr %MEMORY, align 4
  br label %530

530:                                              ; preds = %506
  %531 = load i32, ptr %NEXT_PC, align 4
  store i32 %531, ptr %PC, align 4
  %532 = add i32 %531, 6
  store i32 %532, ptr %NEXT_PC, align 4
  %533 = load i32, ptr %ESI, align 4
  %534 = add i32 %533, 5824
  %535 = load ptr, ptr %MEMORY, align 4
  store i32 %534, ptr %EDX, align 4
  store ptr %535, ptr %MEMORY, align 4
  br label %536

536:                                              ; preds = %724, %530
  %537 = load i32, ptr %NEXT_PC, align 4
  store i32 %537, ptr %PC, align 4
  %538 = add i32 %537, 2
  store i32 %538, ptr %NEXT_PC, align 4
  %539 = load i32, ptr %EDX, align 4
  %540 = load i32, ptr %DSBASE, align 4
  %541 = add i32 %539, %540
  %542 = load ptr, ptr %MEMORY, align 4
  %543 = call noundef i32 @__remill_read_memory_32(ptr noundef %542, i32 noundef %541) #3
  store i32 %543, ptr %EAX, align 4
  store ptr %542, ptr %MEMORY, align 4
  br label %544

544:                                              ; preds = %536
  %545 = load i32, ptr %NEXT_PC, align 4
  store i32 %545, ptr %PC, align 4
  %546 = add i32 %545, 5
  store i32 %546, ptr %NEXT_PC, align 4
  %547 = load i32, ptr %EAX, align 4
  %548 = load ptr, ptr %MEMORY, align 4
  %549 = and i32 32767, %547
  store i32 %549, ptr %EAX, align 4
  %550 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %550, align 1
  %551 = trunc i32 %549 to i8
  %552 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %551)
  %553 = and i8 %552, 1
  %554 = xor i8 %553, 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %554, ptr %555, align 1
  %556 = icmp eq i32 %549, 0
  %557 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %556, i32 noundef %547, i32 noundef 32767, i32 noundef %549) #3
  %558 = zext i1 %557 to i8
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %558, ptr %559, align 1
  %560 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %547, i32 noundef 32767, i32 noundef %549) #3
  %561 = zext i1 %560 to i8
  %562 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %561, ptr %562, align 1
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %563, align 1
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %564, align 1
  store ptr %548, ptr %MEMORY, align 4
  br label %565

565:                                              ; preds = %544
  %566 = load i32, ptr %NEXT_PC, align 4
  store i32 %566, ptr %PC, align 4
  %567 = add i32 %566, 2
  store i32 %567, ptr %NEXT_PC, align 4
  %568 = load i32, ptr %EAX, align 4
  %569 = load i32, ptr %EDI, align 4
  %570 = load ptr, ptr %MEMORY, align 4
  %571 = sub i32 %568, %569
  %572 = icmp ult i32 %568, %569
  %573 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %572, i32 noundef %568, i32 noundef %569, i32 noundef %571) #3
  %574 = zext i1 %573 to i8
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %574, ptr %575, align 1
  %576 = trunc i32 %571 to i8
  %577 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %576)
  %578 = and i8 %577, 1
  %579 = xor i8 %578, 1
  %580 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %579, ptr %580, align 1
  %581 = xor i32 %571, %568
  %582 = xor i32 %581, %569
  %583 = trunc i32 %582 to i8
  %584 = lshr i8 %583, 4
  %585 = and i8 %584, 1
  %586 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %585, ptr %586, align 1
  %587 = icmp eq i32 %568, %569
  %588 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %587, i32 noundef %568, i32 noundef %569, i32 noundef %571) #3
  %589 = zext i1 %588 to i8
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %589, ptr %590, align 1
  %591 = icmp slt i32 %571, 0
  %592 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %591, i32 noundef %568, i32 noundef %569, i32 noundef %571) #3
  %593 = zext i1 %592 to i8
  %594 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %593, ptr %594, align 1
  %595 = xor i32 %569, %568
  %596 = lshr i32 %595, 31
  %597 = lshr i32 %581, 31
  %598 = add nuw nsw i32 %597, %596
  %599 = icmp eq i32 %598, 2
  %600 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %599, i32 noundef %568, i32 noundef %569, i32 noundef %571) #3
  %601 = zext i1 %600 to i8
  %602 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %601, ptr %602, align 1
  store ptr %570, ptr %MEMORY, align 4
  br label %603

603:                                              ; preds = %565
  %604 = load i32, ptr %NEXT_PC, align 4
  store i32 %604, ptr %PC, align 4
  %605 = add i32 %604, 2
  store i32 %605, ptr %NEXT_PC, align 4
  %606 = load i32, ptr %NEXT_PC, align 4
  %607 = add i32 %606, 19
  %608 = load i32, ptr %NEXT_PC, align 4
  %609 = load ptr, ptr %MEMORY, align 4
  %610 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %611 = load i8, ptr %610, align 1
  %612 = icmp ne i8 %611, 0
  %613 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %612) #4
  %614 = zext i1 %613 to i8
  store i8 %614, ptr %BRANCH_TAKEN, align 1
  %615 = select i1 %613, i32 %607, i32 %608
  store i32 %615, ptr %NEXT_PC, align 4
  store ptr %609, ptr %MEMORY, align 4
  %616 = load i8, ptr %BRANCH_TAKEN, align 1
  %617 = icmp eq i8 %616, 1
  br i1 %617, label %280, label %618

618:                                              ; preds = %603
  %619 = load i32, ptr %NEXT_PC, align 4
  store i32 %619, ptr %PC, align 4
  %620 = add i32 %619, 1
  store i32 %620, ptr %NEXT_PC, align 4
  %621 = load i32, ptr %ECX, align 4
  %622 = load ptr, ptr %MEMORY, align 4
  %623 = add i32 %621, 1
  store i32 %623, ptr %ECX, align 4
  %624 = trunc i32 %623 to i8
  %625 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %624)
  %626 = and i8 %625, 1
  %627 = xor i8 %626, 1
  %628 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %627, ptr %628, align 1
  %629 = xor i32 %623, %621
  %630 = trunc i32 %629 to i8
  %631 = lshr i8 %630, 4
  %632 = and i8 %631, 1
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %632, ptr %633, align 1
  %634 = icmp eq i32 %623, 0
  %635 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %634, i32 noundef %621, i32 noundef 1, i32 noundef %623) #3
  %636 = zext i1 %635 to i8
  %637 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %636, ptr %637, align 1
  %638 = icmp slt i32 %623, 0
  %639 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %638, i32 noundef %621, i32 noundef 1, i32 noundef %623) #3
  %640 = zext i1 %639 to i8
  %641 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %640, ptr %641, align 1
  %642 = lshr i32 %629, 31
  %643 = lshr i32 %623, 31
  %644 = add nuw nsw i32 %642, %643
  %645 = icmp eq i32 %644, 2
  %646 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %645, i32 noundef %621, i32 noundef 1, i32 noundef %623) #3
  %647 = zext i1 %646 to i8
  %648 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %647, ptr %648, align 1
  store ptr %622, ptr %MEMORY, align 4
  br label %649

649:                                              ; preds = %618
  %650 = load i32, ptr %NEXT_PC, align 4
  store i32 %650, ptr %PC, align 4
  %651 = add i32 %650, 3
  store i32 %651, ptr %NEXT_PC, align 4
  %652 = load i32, ptr %EDX, align 4
  %653 = load ptr, ptr %MEMORY, align 4
  %654 = add i32 4, %652
  store i32 %654, ptr %EDX, align 4
  %655 = icmp ult i32 %654, %652
  %656 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %655, i32 noundef %652, i32 noundef 4, i32 noundef %654) #3
  %657 = zext i1 %656 to i8
  %658 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %657, ptr %658, align 1
  %659 = trunc i32 %654 to i8
  %660 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %659)
  %661 = and i8 %660, 1
  %662 = xor i8 %661, 1
  %663 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %662, ptr %663, align 1
  %664 = xor i32 %654, %652
  %665 = xor i32 %664, 4
  %666 = trunc i32 %665 to i8
  %667 = lshr i8 %666, 4
  %668 = and i8 %667, 1
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %668, ptr %669, align 1
  %670 = icmp eq i32 %654, 0
  %671 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %670, i32 noundef %652, i32 noundef 4, i32 noundef %654) #3
  %672 = zext i1 %671 to i8
  %673 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %672, ptr %673, align 1
  %674 = icmp slt i32 %654, 0
  %675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %674, i32 noundef %652, i32 noundef 4, i32 noundef %654) #3
  %676 = zext i1 %675 to i8
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %676, ptr %677, align 1
  %678 = lshr i32 %664, 31
  %679 = xor i32 %654, 4
  %680 = lshr i32 %679, 31
  %681 = add nuw nsw i32 %678, %680
  %682 = icmp eq i32 %681, 2
  %683 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %682, i32 noundef %652, i32 noundef 4, i32 noundef %654) #3
  %684 = zext i1 %683 to i8
  %685 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %684, ptr %685, align 1
  store ptr %653, ptr %MEMORY, align 4
  br label %686

686:                                              ; preds = %649
  %687 = load i32, ptr %NEXT_PC, align 4
  store i32 %687, ptr %PC, align 4
  %688 = add i32 %687, 2
  store i32 %688, ptr %NEXT_PC, align 4
  %689 = load i32, ptr %ECX, align 4
  %690 = load i32, ptr %EBX, align 4
  %691 = load ptr, ptr %MEMORY, align 4
  %692 = sub i32 %689, %690
  %693 = icmp ult i32 %689, %690
  %694 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %693, i32 noundef %689, i32 noundef %690, i32 noundef %692) #3
  %695 = zext i1 %694 to i8
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %695, ptr %696, align 1
  %697 = trunc i32 %692 to i8
  %698 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %697)
  %699 = and i8 %698, 1
  %700 = xor i8 %699, 1
  %701 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %700, ptr %701, align 1
  %702 = xor i32 %692, %689
  %703 = xor i32 %702, %690
  %704 = trunc i32 %703 to i8
  %705 = lshr i8 %704, 4
  %706 = and i8 %705, 1
  %707 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %706, ptr %707, align 1
  %708 = icmp eq i32 %689, %690
  %709 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %708, i32 noundef %689, i32 noundef %690, i32 noundef %692) #3
  %710 = zext i1 %709 to i8
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %710, ptr %711, align 1
  %712 = icmp slt i32 %692, 0
  %713 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %712, i32 noundef %689, i32 noundef %690, i32 noundef %692) #3
  %714 = zext i1 %713 to i8
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %714, ptr %715, align 1
  %716 = xor i32 %690, %689
  %717 = lshr i32 %716, 31
  %718 = lshr i32 %702, 31
  %719 = add nuw nsw i32 %718, %717
  %720 = icmp eq i32 %719, 2
  %721 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %720, i32 noundef %689, i32 noundef %690, i32 noundef %692) #3
  %722 = zext i1 %721 to i8
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %722, ptr %723, align 1
  store ptr %691, ptr %MEMORY, align 4
  br label %724

724:                                              ; preds = %686
  %725 = load i32, ptr %NEXT_PC, align 4
  store i32 %725, ptr %PC, align 4
  %726 = add i32 %725, 2
  store i32 %726, ptr %NEXT_PC, align 4
  %727 = load i32, ptr %NEXT_PC, align 4
  %728 = sub i32 %727, 19
  %729 = load i32, ptr %NEXT_PC, align 4
  %730 = load ptr, ptr %MEMORY, align 4
  %731 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %732 = load i8, ptr %731, align 1
  %733 = icmp ne i8 %732, 0
  %734 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %733) #4
  %735 = zext i1 %734 to i8
  store i8 %735, ptr %BRANCH_TAKEN, align 1
  %736 = select i1 %734, i32 %728, i32 %729
  store i32 %736, ptr %NEXT_PC, align 4
  store ptr %730, ptr %MEMORY, align 4
  %737 = load i8, ptr %BRANCH_TAKEN, align 1
  %738 = icmp eq i8 %737, 1
  br i1 %738, label %536, label %739

739:                                              ; preds = %724
  %740 = load i32, ptr %NEXT_PC, align 4
  store i32 %740, ptr %PC, align 4
  %741 = add i32 %740, 2
  store i32 %741, ptr %NEXT_PC, align 4
  %742 = load i8, ptr %AL, align 1
  %743 = zext i8 %742 to i32
  %744 = load i8, ptr %AL, align 1
  %745 = zext i8 %744 to i32
  %746 = load ptr, ptr %MEMORY, align 4
  %747 = xor i8 %744, %742
  store i8 %747, ptr %AL, align 1
  %748 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %748, align 1
  %749 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %747)
  %750 = and i8 %749, 1
  %751 = xor i8 %750, 1
  %752 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %751, ptr %752, align 1
  %753 = zext i8 %747 to i32
  %754 = icmp eq i8 %742, %744
  %755 = and i32 %743, 255
  %756 = and i32 %745, 255
  %757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %754, i32 noundef %755, i32 noundef %756, i32 noundef %753) #3
  %758 = zext i1 %757 to i8
  %759 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %758, ptr %759, align 1
  %760 = icmp slt i8 %747, 0
  %761 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %760, i32 noundef %755, i32 noundef %756, i32 noundef %753) #3
  %762 = zext i1 %761 to i8
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %762, ptr %763, align 1
  %764 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %764, align 1
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %765, align 1
  %766 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %766, ptr %765, align 1
  store ptr %746, ptr %MEMORY, align 4
  br label %767

767:                                              ; preds = %739
  %768 = load i32, ptr %NEXT_PC, align 4
  store i32 %768, ptr %PC, align 4
  %769 = add i32 %768, 1
  store i32 %769, ptr %NEXT_PC, align 4
  %770 = load ptr, ptr %MEMORY, align 4
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %772 = load i32, ptr %771, align 8
  %773 = add i32 %772, 4
  store i32 %773, ptr %771, align 8
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %775 = load i32, ptr %774, align 8
  %776 = add i32 %775, %772
  %777 = call noundef i32 @__remill_read_memory_32(ptr noundef %770, i32 noundef %776) #3
  store i32 %777, ptr %EDI, align 4
  store ptr %770, ptr %MEMORY, align 4
  br label %778

778:                                              ; preds = %767
  %779 = load i32, ptr %NEXT_PC, align 4
  store i32 %779, ptr %PC, align 4
  %780 = add i32 %779, 1
  store i32 %780, ptr %NEXT_PC, align 4
  %781 = load ptr, ptr %MEMORY, align 4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %783, 4
  store i32 %784, ptr %782, align 8
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %786 = load i32, ptr %785, align 8
  %787 = add i32 %786, %783
  %788 = call noundef i32 @__remill_read_memory_32(ptr noundef %781, i32 noundef %787) #3
  store i32 %788, ptr %ESI, align 4
  store ptr %781, ptr %MEMORY, align 4
  br label %789

789:                                              ; preds = %778
  %790 = load i32, ptr %NEXT_PC, align 4
  store i32 %790, ptr %PC, align 4
  %791 = add i32 %790, 1
  store i32 %791, ptr %NEXT_PC, align 4
  %792 = load ptr, ptr %MEMORY, align 4
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %794 = load i32, ptr %793, align 8
  %795 = add i32 %794, 4
  store i32 %795, ptr %793, align 8
  %796 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %797 = load i32, ptr %796, align 8
  %798 = add i32 %797, %794
  %799 = call noundef i32 @__remill_read_memory_32(ptr noundef %792, i32 noundef %798) #3
  store i32 %799, ptr %EBX, align 4
  store ptr %792, ptr %MEMORY, align 4
  br label %800

800:                                              ; preds = %789
  %801 = load i32, ptr %NEXT_PC, align 4
  store i32 %801, ptr %PC, align 4
  %802 = add i32 %801, 2
  store i32 %802, ptr %NEXT_PC, align 4
  %803 = load i32, ptr %EBP, align 4
  %804 = load ptr, ptr %MEMORY, align 4
  store i32 %803, ptr %ESP, align 4
  store ptr %804, ptr %MEMORY, align 4
  br label %805

805:                                              ; preds = %800
  %806 = load i32, ptr %NEXT_PC, align 4
  store i32 %806, ptr %PC, align 4
  %807 = add i32 %806, 1
  store i32 %807, ptr %NEXT_PC, align 4
  %808 = load ptr, ptr %MEMORY, align 4
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %810 = load i32, ptr %809, align 8
  %811 = add i32 %810, 4
  store i32 %811, ptr %809, align 8
  %812 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %813 = load i32, ptr %812, align 8
  %814 = add i32 %813, %810
  %815 = call noundef i32 @__remill_read_memory_32(ptr noundef %808, i32 noundef %814) #3
  store i32 %815, ptr %EBP, align 4
  store ptr %808, ptr %MEMORY, align 4
  br label %816

816:                                              ; preds = %805
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 3
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load ptr, ptr %MEMORY, align 4
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %821 = load i32, ptr %820, align 8
  %822 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %823 = load i32, ptr %822, align 8
  %824 = add i32 %823, %821
  %825 = call noundef i32 @__remill_read_memory_32(ptr noundef %819, i32 noundef %824) #3
  %826 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %825, ptr %826, align 8
  store i32 %825, ptr %NEXT_PC, align 4
  %827 = load i32, ptr %820, align 8
  %828 = add i32 12, %827
  store i32 %828, ptr %820, align 8
  store ptr %819, ptr %MEMORY, align 4
  %829 = load i32, ptr %NEXT_PC, align 4
  store i32 %829, ptr %PC, align 4
  %830 = load ptr, ptr %MEMORY, align 4
  %831 = load i32, ptr %PC, align 4
  %832 = tail call ptr @__remill_function_return(ptr %state, i32 %831, ptr %830)
  ret ptr %832

833:                                              ; preds = %280
  %834 = load i32, ptr %NEXT_PC, align 4
  store i32 %834, ptr %PC, align 4
  %835 = add i32 %834, 1
  store i32 %835, ptr %NEXT_PC, align 4
  %836 = load ptr, ptr %MEMORY, align 4
  %837 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %838 = load i32, ptr %837, align 8
  %839 = add i32 %838, 4
  store i32 %839, ptr %837, align 8
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %841 = load i32, ptr %840, align 8
  %842 = add i32 %841, %838
  %843 = call noundef i32 @__remill_read_memory_32(ptr noundef %836, i32 noundef %842) #3
  store i32 %843, ptr %EDI, align 4
  store ptr %836, ptr %MEMORY, align 4
  br label %844

844:                                              ; preds = %833
  %845 = load i32, ptr %NEXT_PC, align 4
  store i32 %845, ptr %PC, align 4
  %846 = add i32 %845, 1
  store i32 %846, ptr %NEXT_PC, align 4
  %847 = load ptr, ptr %MEMORY, align 4
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %849 = load i32, ptr %848, align 8
  %850 = add i32 %849, 4
  store i32 %850, ptr %848, align 8
  %851 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %852 = load i32, ptr %851, align 8
  %853 = add i32 %852, %849
  %854 = call noundef i32 @__remill_read_memory_32(ptr noundef %847, i32 noundef %853) #3
  store i32 %854, ptr %ESI, align 4
  store ptr %847, ptr %MEMORY, align 4
  br label %855

855:                                              ; preds = %844
  %856 = load i32, ptr %NEXT_PC, align 4
  store i32 %856, ptr %PC, align 4
  %857 = add i32 %856, 1
  store i32 %857, ptr %NEXT_PC, align 4
  %858 = load ptr, ptr %MEMORY, align 4
  %859 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %860 = load i32, ptr %859, align 8
  %861 = add i32 %860, 4
  store i32 %861, ptr %859, align 8
  %862 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %863 = load i32, ptr %862, align 8
  %864 = add i32 %863, %860
  %865 = call noundef i32 @__remill_read_memory_32(ptr noundef %858, i32 noundef %864) #3
  store i32 %865, ptr %EBX, align 4
  store ptr %858, ptr %MEMORY, align 4
  br label %866

866:                                              ; preds = %855
  %867 = load i32, ptr %NEXT_PC, align 4
  store i32 %867, ptr %PC, align 4
  %868 = add i32 %867, 2
  store i32 %868, ptr %NEXT_PC, align 4
  %869 = load i32, ptr %EBP, align 4
  %870 = load ptr, ptr %MEMORY, align 4
  store i32 %869, ptr %ESP, align 4
  store ptr %870, ptr %MEMORY, align 4
  br label %871

871:                                              ; preds = %866
  %872 = load i32, ptr %NEXT_PC, align 4
  store i32 %872, ptr %PC, align 4
  %873 = add i32 %872, 1
  store i32 %873, ptr %NEXT_PC, align 4
  %874 = load ptr, ptr %MEMORY, align 4
  %875 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %876 = load i32, ptr %875, align 8
  %877 = add i32 %876, 4
  store i32 %877, ptr %875, align 8
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %879 = load i32, ptr %878, align 8
  %880 = add i32 %879, %876
  %881 = call noundef i32 @__remill_read_memory_32(ptr noundef %874, i32 noundef %880) #3
  store i32 %881, ptr %EBP, align 4
  store ptr %874, ptr %MEMORY, align 4
  br label %882

882:                                              ; preds = %871
  %883 = load i32, ptr %NEXT_PC, align 4
  store i32 %883, ptr %PC, align 4
  %884 = add i32 %883, 3
  store i32 %884, ptr %NEXT_PC, align 4
  %885 = load ptr, ptr %MEMORY, align 4
  %886 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %887 = load i32, ptr %886, align 8
  %888 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %889 = load i32, ptr %888, align 8
  %890 = add i32 %889, %887
  %891 = call noundef i32 @__remill_read_memory_32(ptr noundef %885, i32 noundef %890) #3
  %892 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %891, ptr %892, align 8
  store i32 %891, ptr %NEXT_PC, align 4
  %893 = load i32, ptr %886, align 8
  %894 = add i32 12, %893
  store i32 %894, ptr %886, align 8
  store ptr %885, ptr %MEMORY, align 4
  %895 = load i32, ptr %NEXT_PC, align 4
  store i32 %895, ptr %PC, align 4
  %896 = load ptr, ptr %MEMORY, align 4
  %897 = load i32, ptr %PC, align 4
  %898 = tail call ptr @__remill_function_return(ptr %state, i32 %897, ptr %896)
  ret ptr %898

899:                                              ; preds = %299
  %900 = load i32, ptr %NEXT_PC, align 4
  store i32 %900, ptr %PC, align 4
  %901 = add i32 %900, 2
  store i32 %901, ptr %NEXT_PC, align 4
  %902 = load i32, ptr %NEXT_PC, align 4
  %903 = add i32 %902, 34
  %904 = load i32, ptr %NEXT_PC, align 4
  %905 = load ptr, ptr %MEMORY, align 4
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %907 = load i8, ptr %906, align 1
  %908 = icmp ne i8 %907, 0
  %909 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %908) #4
  %910 = zext i1 %909 to i8
  store i8 %910, ptr %BRANCH_TAKEN, align 1
  %911 = select i1 %909, i32 %903, i32 %904
  store i32 %911, ptr %NEXT_PC, align 4
  store ptr %905, ptr %MEMORY, align 4
  %912 = load i8, ptr %BRANCH_TAKEN, align 1
  %913 = icmp eq i8 %912, 1
  br i1 %913, label %914, label %926

914:                                              ; preds = %1010, %964, %899
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 1
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load i32, ptr %EDI, align 4
  %918 = load ptr, ptr %MEMORY, align 4
  %919 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %920 = load i32, ptr %919, align 8
  %921 = add i32 %920, -4
  %922 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %923 = load i32, ptr %922, align 8
  %924 = add i32 %921, %923
  %925 = call noundef ptr @__remill_write_memory_32(ptr noundef %918, i32 noundef %924, i32 noundef %917) #3
  store i32 %921, ptr %919, align 8
  store ptr %925, ptr %MEMORY, align 4
  br label %1175

926:                                              ; preds = %899
  %927 = load i32, ptr %NEXT_PC, align 4
  store i32 %927, ptr %PC, align 4
  %928 = add i32 %927, 2
  store i32 %928, ptr %NEXT_PC, align 4
  %929 = load i32, ptr %EAX, align 4
  %930 = load i32, ptr %EDI, align 4
  %931 = load ptr, ptr %MEMORY, align 4
  %932 = sub i32 %929, %930
  %933 = icmp ult i32 %929, %930
  %934 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %933, i32 noundef %929, i32 noundef %930, i32 noundef %932) #3
  %935 = zext i1 %934 to i8
  %936 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %935, ptr %936, align 1
  %937 = trunc i32 %932 to i8
  %938 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %937)
  %939 = and i8 %938, 1
  %940 = xor i8 %939, 1
  %941 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %940, ptr %941, align 1
  %942 = xor i32 %932, %929
  %943 = xor i32 %942, %930
  %944 = trunc i32 %943 to i8
  %945 = lshr i8 %944, 4
  %946 = and i8 %945, 1
  %947 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %946, ptr %947, align 1
  %948 = icmp eq i32 %929, %930
  %949 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %948, i32 noundef %929, i32 noundef %930, i32 noundef %932) #3
  %950 = zext i1 %949 to i8
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %950, ptr %951, align 1
  %952 = icmp slt i32 %932, 0
  %953 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %952, i32 noundef %929, i32 noundef %930, i32 noundef %932) #3
  %954 = zext i1 %953 to i8
  %955 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %954, ptr %955, align 1
  %956 = xor i32 %930, %929
  %957 = lshr i32 %956, 31
  %958 = lshr i32 %942, 31
  %959 = add nuw nsw i32 %958, %957
  %960 = icmp eq i32 %959, 2
  %961 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %960, i32 noundef %929, i32 noundef %930, i32 noundef %932) #3
  %962 = zext i1 %961 to i8
  %963 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %962, ptr %963, align 1
  store ptr %931, ptr %MEMORY, align 4
  br label %964

964:                                              ; preds = %926
  %965 = load i32, ptr %NEXT_PC, align 4
  store i32 %965, ptr %PC, align 4
  %966 = add i32 %965, 2
  store i32 %966, ptr %NEXT_PC, align 4
  %967 = load i32, ptr %NEXT_PC, align 4
  %968 = add i32 %967, 30
  %969 = load i32, ptr %NEXT_PC, align 4
  %970 = load ptr, ptr %MEMORY, align 4
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %972 = load i8, ptr %971, align 1
  %973 = icmp eq i8 %972, 0
  %974 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %973) #4
  %975 = zext i1 %974 to i8
  store i8 %975, ptr %BRANCH_TAKEN, align 1
  %976 = select i1 %974, i32 %968, i32 %969
  store i32 %976, ptr %NEXT_PC, align 4
  store ptr %970, ptr %MEMORY, align 4
  %977 = load i8, ptr %BRANCH_TAKEN, align 1
  %978 = icmp eq i8 %977, 1
  br i1 %978, label %914, label %979

979:                                              ; preds = %964
  %980 = load i32, ptr %NEXT_PC, align 4
  store i32 %980, ptr %PC, align 4
  %981 = add i32 %980, 7
  store i32 %981, ptr %NEXT_PC, align 4
  %982 = load i32, ptr %ESI, align 4
  %983 = load i32, ptr %DSBASE, align 4
  %984 = add i32 %982, 12060
  %985 = add i32 %984, %983
  %986 = load ptr, ptr %MEMORY, align 4
  %987 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %986, i32 noundef %985) #3
  %988 = zext i8 %987 to i32
  %989 = zext i8 %987 to i32
  %990 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %988, i32 noundef 0, i32 noundef %989) #3
  %991 = zext i1 %990 to i8
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %991, ptr %992, align 1
  %993 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %987)
  %994 = and i8 %993, 1
  %995 = xor i8 %994, 1
  %996 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %995, ptr %996, align 1
  %997 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %997, align 1
  %998 = icmp eq i8 %987, 0
  %999 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %998, i32 noundef %988, i32 noundef 0, i32 noundef %989) #3
  %1000 = zext i1 %999 to i8
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1000, ptr %1001, align 1
  %1002 = icmp slt i8 %987, 0
  %1003 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1002, i32 noundef %988, i32 noundef 0, i32 noundef %989) #3
  %1004 = zext i1 %1003 to i8
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1004, ptr %1005, align 1
  %1006 = lshr i8 %987, 7
  %1007 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %988, i32 noundef 0, i32 noundef %989) #3
  %1008 = zext i1 %1007 to i8
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1008, ptr %1009, align 1
  store ptr %986, ptr %MEMORY, align 4
  br label %1010

1010:                                             ; preds = %979
  %1011 = load i32, ptr %NEXT_PC, align 4
  store i32 %1011, ptr %PC, align 4
  %1012 = add i32 %1011, 2
  store i32 %1012, ptr %NEXT_PC, align 4
  %1013 = load i32, ptr %NEXT_PC, align 4
  %1014 = add i32 %1013, 21
  %1015 = load i32, ptr %NEXT_PC, align 4
  %1016 = load ptr, ptr %MEMORY, align 4
  %1017 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1018 = load i8, ptr %1017, align 1
  %1019 = icmp eq i8 %1018, 0
  %1020 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1019) #4
  %1021 = zext i1 %1020 to i8
  store i8 %1021, ptr %BRANCH_TAKEN, align 1
  %1022 = select i1 %1020, i32 %1014, i32 %1015
  store i32 %1022, ptr %NEXT_PC, align 4
  store ptr %1016, ptr %MEMORY, align 4
  %1023 = load i8, ptr %BRANCH_TAKEN, align 1
  %1024 = icmp eq i8 %1023, 1
  br i1 %1024, label %914, label %1025

1025:                                             ; preds = %1010
  %1026 = load i32, ptr %NEXT_PC, align 4
  store i32 %1026, ptr %PC, align 4
  %1027 = add i32 %1026, 1
  store i32 %1027, ptr %NEXT_PC, align 4
  %1028 = load i32, ptr %EDI, align 4
  %1029 = load ptr, ptr %MEMORY, align 4
  %1030 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1031 = load i32, ptr %1030, align 8
  %1032 = add i32 %1031, -4
  %1033 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1034 = load i32, ptr %1033, align 8
  %1035 = add i32 %1032, %1034
  %1036 = call noundef ptr @__remill_write_memory_32(ptr noundef %1029, i32 noundef %1035, i32 noundef %1028) #3
  store i32 %1032, ptr %1030, align 8
  store ptr %1036, ptr %MEMORY, align 4
  br label %1037

1037:                                             ; preds = %1025
  %1038 = load i32, ptr %NEXT_PC, align 4
  store i32 %1038, ptr %PC, align 4
  %1039 = add i32 %1038, 5
  store i32 %1039, ptr %NEXT_PC, align 4
  %1040 = load i32, ptr %NEXT_PC, align 4
  %1041 = add i32 %1040, 371008
  %1042 = load i32, ptr %NEXT_PC, align 4
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1045 = load i32, ptr %1044, align 8
  %1046 = add i32 %1045, -4
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1048 = load i32, ptr %1047, align 8
  %1049 = add i32 %1046, %1048
  %1050 = call noundef ptr @__remill_write_memory_32(ptr noundef %1043, i32 noundef %1049, i32 noundef %1042) #3
  store i32 %1046, ptr %1044, align 8
  %1051 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1041, ptr %1051, align 8
  store i32 %1041, ptr %NEXT_PC, align 4
  store i32 %1042, ptr %RETURN_PC, align 4
  store ptr %1050, ptr %MEMORY, align 4
  %1052 = load ptr, ptr %MEMORY, align 4
  %1053 = load i32, ptr %PC, align 4
  %1054 = call ptr @sub_7d42c0(ptr %state, i32 %1053, ptr %1052)
  %1055 = load i32, ptr %RETURN_PC, align 4
  store i32 %1055, ptr %NEXT_PC, align 4
  br label %1056

1056:                                             ; preds = %1037
  %1057 = load i32, ptr %NEXT_PC, align 4
  store i32 %1057, ptr %PC, align 4
  %1058 = add i32 %1057, 3
  store i32 %1058, ptr %NEXT_PC, align 4
  %1059 = load i32, ptr %EAX, align 4
  %1060 = load ptr, ptr %MEMORY, align 4
  %1061 = sub i32 %1059, 1
  %1062 = icmp ult i32 %1059, 1
  %1063 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1062, i32 noundef %1059, i32 noundef 1, i32 noundef %1061) #3
  %1064 = zext i1 %1063 to i8
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1064, ptr %1065, align 1
  %1066 = trunc i32 %1061 to i8
  %1067 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1066)
  %1068 = and i8 %1067, 1
  %1069 = xor i8 %1068, 1
  %1070 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1069, ptr %1070, align 1
  %1071 = xor i32 %1061, %1059
  %1072 = xor i32 %1071, 1
  %1073 = trunc i32 %1072 to i8
  %1074 = lshr i8 %1073, 4
  %1075 = and i8 %1074, 1
  %1076 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1075, ptr %1076, align 1
  %1077 = icmp eq i32 %1059, 1
  %1078 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1077, i32 noundef %1059, i32 noundef 1, i32 noundef %1061) #3
  %1079 = zext i1 %1078 to i8
  %1080 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1079, ptr %1080, align 1
  %1081 = icmp slt i32 %1061, 0
  %1082 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1081, i32 noundef %1059, i32 noundef 1, i32 noundef %1061) #3
  %1083 = zext i1 %1082 to i8
  %1084 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1083, ptr %1084, align 1
  %1085 = xor i32 1, %1059
  %1086 = lshr i32 %1085, 31
  %1087 = lshr i32 %1071, 31
  %1088 = add nuw nsw i32 %1087, %1086
  %1089 = icmp eq i32 %1088, 2
  %1090 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1089, i32 noundef %1059, i32 noundef 1, i32 noundef %1061) #3
  %1091 = zext i1 %1090 to i8
  %1092 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1091, ptr %1092, align 1
  store ptr %1060, ptr %MEMORY, align 4
  br label %1093

1093:                                             ; preds = %1056
  %1094 = load i32, ptr %NEXT_PC, align 4
  store i32 %1094, ptr %PC, align 4
  %1095 = add i32 %1094, 3
  store i32 %1095, ptr %NEXT_PC, align 4
  %1096 = load ptr, ptr %MEMORY, align 4
  %1097 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1098 = load i8, ptr %1097, align 1
  %1099 = icmp eq i8 %1098, 0
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1101 = load i8, ptr %1100, align 1
  %1102 = icmp ne i8 %1101, 0
  %1103 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1104 = load i8, ptr %1103, align 1
  %1105 = icmp eq i8 %1104, 0
  %1106 = xor i1 %1102, %1105
  %1107 = and i1 %1099, %1106
  %1108 = zext i1 %1107 to i8
  store i8 %1108, ptr %AL, align 1
  store ptr %1096, ptr %MEMORY, align 4
  br label %1109

1109:                                             ; preds = %1093
  %1110 = load i32, ptr %NEXT_PC, align 4
  store i32 %1110, ptr %PC, align 4
  %1111 = add i32 %1110, 1
  store i32 %1111, ptr %NEXT_PC, align 4
  %1112 = load ptr, ptr %MEMORY, align 4
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1114 = load i32, ptr %1113, align 8
  %1115 = add i32 %1114, 4
  store i32 %1115, ptr %1113, align 8
  %1116 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1117 = load i32, ptr %1116, align 8
  %1118 = add i32 %1117, %1114
  %1119 = call noundef i32 @__remill_read_memory_32(ptr noundef %1112, i32 noundef %1118) #3
  store i32 %1119, ptr %EDI, align 4
  store ptr %1112, ptr %MEMORY, align 4
  br label %1120

1120:                                             ; preds = %1109
  %1121 = load i32, ptr %NEXT_PC, align 4
  store i32 %1121, ptr %PC, align 4
  %1122 = add i32 %1121, 1
  store i32 %1122, ptr %NEXT_PC, align 4
  %1123 = load ptr, ptr %MEMORY, align 4
  %1124 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1125 = load i32, ptr %1124, align 8
  %1126 = add i32 %1125, 4
  store i32 %1126, ptr %1124, align 8
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1128 = load i32, ptr %1127, align 8
  %1129 = add i32 %1128, %1125
  %1130 = call noundef i32 @__remill_read_memory_32(ptr noundef %1123, i32 noundef %1129) #3
  store i32 %1130, ptr %ESI, align 4
  store ptr %1123, ptr %MEMORY, align 4
  br label %1131

1131:                                             ; preds = %1120
  %1132 = load i32, ptr %NEXT_PC, align 4
  store i32 %1132, ptr %PC, align 4
  %1133 = add i32 %1132, 1
  store i32 %1133, ptr %NEXT_PC, align 4
  %1134 = load ptr, ptr %MEMORY, align 4
  %1135 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1136 = load i32, ptr %1135, align 8
  %1137 = add i32 %1136, 4
  store i32 %1137, ptr %1135, align 8
  %1138 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1139 = load i32, ptr %1138, align 8
  %1140 = add i32 %1139, %1136
  %1141 = call noundef i32 @__remill_read_memory_32(ptr noundef %1134, i32 noundef %1140) #3
  store i32 %1141, ptr %EBX, align 4
  store ptr %1134, ptr %MEMORY, align 4
  br label %1142

1142:                                             ; preds = %1131
  %1143 = load i32, ptr %NEXT_PC, align 4
  store i32 %1143, ptr %PC, align 4
  %1144 = add i32 %1143, 2
  store i32 %1144, ptr %NEXT_PC, align 4
  %1145 = load i32, ptr %EBP, align 4
  %1146 = load ptr, ptr %MEMORY, align 4
  store i32 %1145, ptr %ESP, align 4
  store ptr %1146, ptr %MEMORY, align 4
  br label %1147

1147:                                             ; preds = %1142
  %1148 = load i32, ptr %NEXT_PC, align 4
  store i32 %1148, ptr %PC, align 4
  %1149 = add i32 %1148, 1
  store i32 %1149, ptr %NEXT_PC, align 4
  %1150 = load ptr, ptr %MEMORY, align 4
  %1151 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1152 = load i32, ptr %1151, align 8
  %1153 = add i32 %1152, 4
  store i32 %1153, ptr %1151, align 8
  %1154 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1155 = load i32, ptr %1154, align 8
  %1156 = add i32 %1155, %1152
  %1157 = call noundef i32 @__remill_read_memory_32(ptr noundef %1150, i32 noundef %1156) #3
  store i32 %1157, ptr %EBP, align 4
  store ptr %1150, ptr %MEMORY, align 4
  br label %1158

1158:                                             ; preds = %1147
  %1159 = load i32, ptr %NEXT_PC, align 4
  store i32 %1159, ptr %PC, align 4
  %1160 = add i32 %1159, 3
  store i32 %1160, ptr %NEXT_PC, align 4
  %1161 = load ptr, ptr %MEMORY, align 4
  %1162 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1163 = load i32, ptr %1162, align 8
  %1164 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1165 = load i32, ptr %1164, align 8
  %1166 = add i32 %1165, %1163
  %1167 = call noundef i32 @__remill_read_memory_32(ptr noundef %1161, i32 noundef %1166) #3
  %1168 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1167, ptr %1168, align 8
  store i32 %1167, ptr %NEXT_PC, align 4
  %1169 = load i32, ptr %1162, align 8
  %1170 = add i32 12, %1169
  store i32 %1170, ptr %1162, align 8
  store ptr %1161, ptr %MEMORY, align 4
  %1171 = load i32, ptr %NEXT_PC, align 4
  store i32 %1171, ptr %PC, align 4
  %1172 = load ptr, ptr %MEMORY, align 4
  %1173 = load i32, ptr %PC, align 4
  %1174 = tail call ptr @__remill_function_return(ptr %state, i32 %1173, ptr %1172)
  ret ptr %1174

1175:                                             ; preds = %914
  %1176 = load i32, ptr %NEXT_PC, align 4
  store i32 %1176, ptr %PC, align 4
  %1177 = add i32 %1176, 5
  store i32 %1177, ptr %NEXT_PC, align 4
  %1178 = load i32, ptr %NEXT_PC, align 4
  %1179 = add i32 %1178, 370987
  %1180 = load i32, ptr %NEXT_PC, align 4
  %1181 = load ptr, ptr %MEMORY, align 4
  %1182 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1183 = load i32, ptr %1182, align 8
  %1184 = add i32 %1183, -4
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1186 = load i32, ptr %1185, align 8
  %1187 = add i32 %1184, %1186
  %1188 = call noundef ptr @__remill_write_memory_32(ptr noundef %1181, i32 noundef %1187, i32 noundef %1180) #3
  store i32 %1184, ptr %1182, align 8
  %1189 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1179, ptr %1189, align 8
  store i32 %1179, ptr %NEXT_PC, align 4
  store i32 %1180, ptr %RETURN_PC, align 4
  store ptr %1188, ptr %MEMORY, align 4
  %1190 = load ptr, ptr %MEMORY, align 4
  %1191 = load i32, ptr %PC, align 4
  %1192 = call ptr @sub_7d42c0(ptr %state, i32 %1191, ptr %1190)
  %1193 = load i32, ptr %RETURN_PC, align 4
  store i32 %1193, ptr %NEXT_PC, align 4
  br label %1194

1194:                                             ; preds = %1175
  %1195 = load i32, ptr %NEXT_PC, align 4
  store i32 %1195, ptr %PC, align 4
  %1196 = add i32 %1195, 1
  store i32 %1196, ptr %NEXT_PC, align 4
  %1197 = load ptr, ptr %MEMORY, align 4
  %1198 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1199 = load i32, ptr %1198, align 8
  %1200 = add i32 %1199, 4
  store i32 %1200, ptr %1198, align 8
  %1201 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1202 = load i32, ptr %1201, align 8
  %1203 = add i32 %1202, %1199
  %1204 = call noundef i32 @__remill_read_memory_32(ptr noundef %1197, i32 noundef %1203) #3
  store i32 %1204, ptr %EDI, align 4
  store ptr %1197, ptr %MEMORY, align 4
  br label %1205

1205:                                             ; preds = %1194
  %1206 = load i32, ptr %NEXT_PC, align 4
  store i32 %1206, ptr %PC, align 4
  %1207 = add i32 %1206, 2
  store i32 %1207, ptr %NEXT_PC, align 4
  %1208 = load i32, ptr %EAX, align 4
  %1209 = load i32, ptr %EAX, align 4
  %1210 = load ptr, ptr %MEMORY, align 4
  %1211 = and i32 %1209, %1208
  %1212 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1212, align 1
  %1213 = trunc i32 %1211 to i8
  %1214 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1213)
  %1215 = and i8 %1214, 1
  %1216 = xor i8 %1215, 1
  %1217 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1216, ptr %1217, align 1
  %1218 = icmp eq i32 %1211, 0
  %1219 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1218, i32 noundef %1208, i32 noundef %1209, i32 noundef %1211) #3
  %1220 = zext i1 %1219 to i8
  %1221 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1220, ptr %1221, align 1
  %1222 = icmp slt i32 %1211, 0
  %1223 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1222, i32 noundef %1208, i32 noundef %1209, i32 noundef %1211) #3
  %1224 = zext i1 %1223 to i8
  %1225 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1224, ptr %1225, align 1
  %1226 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1226, align 1
  %1227 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1227, align 1
  %1228 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1228, ptr %1227, align 1
  store ptr %1210, ptr %MEMORY, align 4
  br label %1229

1229:                                             ; preds = %1205
  %1230 = load i32, ptr %NEXT_PC, align 4
  store i32 %1230, ptr %PC, align 4
  %1231 = add i32 %1230, 1
  store i32 %1231, ptr %NEXT_PC, align 4
  %1232 = load ptr, ptr %MEMORY, align 4
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1234 = load i32, ptr %1233, align 8
  %1235 = add i32 %1234, 4
  store i32 %1235, ptr %1233, align 8
  %1236 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1237 = load i32, ptr %1236, align 8
  %1238 = add i32 %1237, %1234
  %1239 = call noundef i32 @__remill_read_memory_32(ptr noundef %1232, i32 noundef %1238) #3
  store i32 %1239, ptr %ESI, align 4
  store ptr %1232, ptr %MEMORY, align 4
  br label %1240

1240:                                             ; preds = %1229
  %1241 = load i32, ptr %NEXT_PC, align 4
  store i32 %1241, ptr %PC, align 4
  %1242 = add i32 %1241, 3
  store i32 %1242, ptr %NEXT_PC, align 4
  %1243 = load ptr, ptr %MEMORY, align 4
  %1244 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1245 = load i8, ptr %1244, align 1
  %1246 = icmp eq i8 %1245, 0
  %1247 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1248 = load i8, ptr %1247, align 1
  %1249 = icmp ne i8 %1248, 0
  %1250 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1251 = load i8, ptr %1250, align 1
  %1252 = icmp eq i8 %1251, 0
  %1253 = xor i1 %1249, %1252
  %1254 = and i1 %1246, %1253
  %1255 = zext i1 %1254 to i8
  store i8 %1255, ptr %AL, align 1
  store ptr %1243, ptr %MEMORY, align 4
  br label %1256

1256:                                             ; preds = %1240
  %1257 = load i32, ptr %NEXT_PC, align 4
  store i32 %1257, ptr %PC, align 4
  %1258 = add i32 %1257, 1
  store i32 %1258, ptr %NEXT_PC, align 4
  %1259 = load ptr, ptr %MEMORY, align 4
  %1260 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1261 = load i32, ptr %1260, align 8
  %1262 = add i32 %1261, 4
  store i32 %1262, ptr %1260, align 8
  %1263 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1264 = load i32, ptr %1263, align 8
  %1265 = add i32 %1264, %1261
  %1266 = call noundef i32 @__remill_read_memory_32(ptr noundef %1259, i32 noundef %1265) #3
  store i32 %1266, ptr %EBX, align 4
  store ptr %1259, ptr %MEMORY, align 4
  br label %1267

1267:                                             ; preds = %1256
  %1268 = load i32, ptr %NEXT_PC, align 4
  store i32 %1268, ptr %PC, align 4
  %1269 = add i32 %1268, 2
  store i32 %1269, ptr %NEXT_PC, align 4
  %1270 = load i32, ptr %EBP, align 4
  %1271 = load ptr, ptr %MEMORY, align 4
  store i32 %1270, ptr %ESP, align 4
  store ptr %1271, ptr %MEMORY, align 4
  br label %1272

1272:                                             ; preds = %1267
  %1273 = load i32, ptr %NEXT_PC, align 4
  store i32 %1273, ptr %PC, align 4
  %1274 = add i32 %1273, 1
  store i32 %1274, ptr %NEXT_PC, align 4
  %1275 = load ptr, ptr %MEMORY, align 4
  %1276 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1277 = load i32, ptr %1276, align 8
  %1278 = add i32 %1277, 4
  store i32 %1278, ptr %1276, align 8
  %1279 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1280 = load i32, ptr %1279, align 8
  %1281 = add i32 %1280, %1277
  %1282 = call noundef i32 @__remill_read_memory_32(ptr noundef %1275, i32 noundef %1281) #3
  store i32 %1282, ptr %EBP, align 4
  store ptr %1275, ptr %MEMORY, align 4
  br label %1283

1283:                                             ; preds = %1272
  %1284 = load i32, ptr %NEXT_PC, align 4
  store i32 %1284, ptr %PC, align 4
  %1285 = add i32 %1284, 3
  store i32 %1285, ptr %NEXT_PC, align 4
  %1286 = load ptr, ptr %MEMORY, align 4
  %1287 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1288 = load i32, ptr %1287, align 8
  %1289 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1290 = load i32, ptr %1289, align 8
  %1291 = add i32 %1290, %1288
  %1292 = call noundef i32 @__remill_read_memory_32(ptr noundef %1286, i32 noundef %1291) #3
  %1293 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1292, ptr %1293, align 8
  store i32 %1292, ptr %NEXT_PC, align 4
  %1294 = load i32, ptr %1287, align 8
  %1295 = add i32 12, %1294
  store i32 %1295, ptr %1287, align 8
  store ptr %1286, ptr %MEMORY, align 4
  %1296 = load i32, ptr %NEXT_PC, align 4
  store i32 %1296, ptr %PC, align 4
  %1297 = load ptr, ptr %MEMORY, align 4
  %1298 = load i32, ptr %PC, align 4
  %1299 = tail call ptr @__remill_function_return(ptr %state, i32 %1298, ptr %1297)
  ret ptr %1299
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
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_778ad0(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_7d42c0(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
