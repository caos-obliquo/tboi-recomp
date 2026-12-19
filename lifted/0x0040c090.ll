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

define ptr @sub_40c090(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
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
  %20 = add i32 %19, 1
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ECX, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %24 = load i32, ptr %23, align 8
  %25 = add i32 %24, -4
  %26 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %27 = load i32, ptr %26, align 8
  %28 = add i32 %25, %27
  %29 = call noundef ptr @__remill_write_memory_32(ptr noundef %22, i32 noundef %28, i32 noundef %21) #3
  store i32 %25, ptr %23, align 8
  store ptr %29, ptr %MEMORY, align 4
  br label %30

30:                                               ; preds = %18
  %31 = load i32, ptr %NEXT_PC, align 4
  store i32 %31, ptr %PC, align 4
  %32 = add i32 %31, 1
  store i32 %32, ptr %NEXT_PC, align 4
  %33 = load i32, ptr %EBX, align 4
  %34 = load ptr, ptr %MEMORY, align 4
  %35 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %36 = load i32, ptr %35, align 8
  %37 = add i32 %36, -4
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %39 = load i32, ptr %38, align 8
  %40 = add i32 %37, %39
  %41 = call noundef ptr @__remill_write_memory_32(ptr noundef %34, i32 noundef %40, i32 noundef %33) #3
  store i32 %37, ptr %35, align 8
  store ptr %41, ptr %MEMORY, align 4
  br label %42

42:                                               ; preds = %30
  %43 = load i32, ptr %NEXT_PC, align 4
  store i32 %43, ptr %PC, align 4
  %44 = add i32 %43, 2
  store i32 %44, ptr %NEXT_PC, align 4
  %45 = load i32, ptr %ECX, align 4
  %46 = load ptr, ptr %MEMORY, align 4
  store i32 %45, ptr %EBX, align 4
  store ptr %46, ptr %MEMORY, align 4
  br label %47

47:                                               ; preds = %42
  %48 = load i32, ptr %NEXT_PC, align 4
  store i32 %48, ptr %PC, align 4
  %49 = add i32 %48, 1
  store i32 %49, ptr %NEXT_PC, align 4
  %50 = load i32, ptr %ESI, align 4
  %51 = load ptr, ptr %MEMORY, align 4
  %52 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %53 = load i32, ptr %52, align 8
  %54 = add i32 %53, -4
  %55 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %56 = load i32, ptr %55, align 8
  %57 = add i32 %54, %56
  %58 = call noundef ptr @__remill_write_memory_32(ptr noundef %51, i32 noundef %57, i32 noundef %50) #3
  store i32 %54, ptr %52, align 8
  store ptr %58, ptr %MEMORY, align 4
  br label %59

59:                                               ; preds = %47
  %60 = load i32, ptr %NEXT_PC, align 4
  store i32 %60, ptr %PC, align 4
  %61 = add i32 %60, 1
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %EDI, align 4
  %63 = load ptr, ptr %MEMORY, align 4
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %65 = load i32, ptr %64, align 8
  %66 = add i32 %65, -4
  %67 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %68 = load i32, ptr %67, align 8
  %69 = add i32 %66, %68
  %70 = call noundef ptr @__remill_write_memory_32(ptr noundef %63, i32 noundef %69, i32 noundef %62) #3
  store i32 %66, ptr %64, align 8
  store ptr %70, ptr %MEMORY, align 4
  br label %71

71:                                               ; preds = %59
  %72 = load i32, ptr %NEXT_PC, align 4
  store i32 %72, ptr %PC, align 4
  %73 = add i32 %72, 3
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %EBP, align 4
  %75 = load i32, ptr %SSBASE, align 4
  %76 = sub i32 %74, 4
  %77 = add i32 %76, %75
  %78 = load i32, ptr %EBX, align 4
  %79 = load ptr, ptr %MEMORY, align 4
  %80 = call noundef ptr @__remill_write_memory_32(ptr noundef %79, i32 noundef %77, i32 noundef %78) #3
  store ptr %80, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %71
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 4
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %EBX, align 4
  %85 = load i32, ptr %DSBASE, align 4
  %86 = add i32 %84, 4
  %87 = add i32 %86, %85
  %88 = load ptr, ptr %MEMORY, align 4
  %89 = call noundef i32 @__remill_read_memory_32(ptr noundef %88, i32 noundef %87) #3
  %90 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %89, i32 noundef 0, i32 noundef %89) #3
  %91 = zext i1 %90 to i8
  %92 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %91, ptr %92, align 1
  %93 = trunc i32 %89 to i8
  %94 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %93)
  %95 = and i8 %94, 1
  %96 = xor i8 %95, 1
  %97 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %96, ptr %97, align 1
  %98 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %98, align 1
  %99 = icmp eq i32 %89, 0
  %100 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %99, i32 noundef %89, i32 noundef 0, i32 noundef %89) #3
  %101 = zext i1 %100 to i8
  %102 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %101, ptr %102, align 1
  %103 = icmp slt i32 %89, 0
  %104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %103, i32 noundef %89, i32 noundef 0, i32 noundef %89) #3
  %105 = zext i1 %104 to i8
  %106 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %105, ptr %106, align 1
  %107 = lshr i32 %89, 31
  %108 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %89, i32 noundef 0, i32 noundef %89) #3
  %109 = zext i1 %108 to i8
  %110 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %109, ptr %110, align 1
  store ptr %88, ptr %MEMORY, align 4
  br label %111

111:                                              ; preds = %81
  %112 = load i32, ptr %NEXT_PC, align 4
  store i32 %112, ptr %PC, align 4
  %113 = add i32 %112, 2
  store i32 %113, ptr %NEXT_PC, align 4
  %114 = load i32, ptr %NEXT_PC, align 4
  %115 = add i32 %114, 15
  %116 = load i32, ptr %NEXT_PC, align 4
  %117 = load ptr, ptr %MEMORY, align 4
  %118 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %119 = load i8, ptr %118, align 1
  %120 = icmp eq i8 %119, 0
  %121 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %120) #4
  %122 = zext i1 %121 to i8
  store i8 %122, ptr %BRANCH_TAKEN, align 1
  %123 = select i1 %121, i32 %115, i32 %116
  store i32 %123, ptr %NEXT_PC, align 4
  store ptr %117, ptr %MEMORY, align 4
  %124 = load i8, ptr %BRANCH_TAKEN, align 1
  %125 = icmp eq i8 %124, 1
  br i1 %125, label %126, label %134

126:                                              ; preds = %175, %111
  %127 = load i32, ptr %NEXT_PC, align 4
  store i32 %127, ptr %PC, align 4
  %128 = add i32 %127, 2
  store i32 %128, ptr %NEXT_PC, align 4
  %129 = load i32, ptr %EBX, align 4
  %130 = load i32, ptr %DSBASE, align 4
  %131 = add i32 %129, %130
  %132 = load ptr, ptr %MEMORY, align 4
  %133 = call noundef i32 @__remill_read_memory_32(ptr noundef %132, i32 noundef %131) #3
  store i32 %133, ptr %ESI, align 4
  store ptr %132, ptr %MEMORY, align 4
  br label %212

134:                                              ; preds = %111
  %135 = load i32, ptr %NEXT_PC, align 4
  store i32 %135, ptr %PC, align 4
  %136 = add i32 %135, 5
  store i32 %136, ptr %NEXT_PC, align 4
  %137 = load ptr, ptr %MEMORY, align 4
  %138 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %139 = load i32, ptr %138, align 8
  %140 = add i32 %139, -4
  %141 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %142 = load i32, ptr %141, align 8
  %143 = add i32 %140, %142
  %144 = call noundef ptr @__remill_write_memory_32(ptr noundef %137, i32 noundef %143, i32 noundef 11785584) #3
  store i32 %140, ptr %138, align 8
  store ptr %144, ptr %MEMORY, align 4
  br label %145

145:                                              ; preds = %134
  %146 = load i32, ptr %NEXT_PC, align 4
  store i32 %146, ptr %PC, align 4
  %147 = add i32 %146, 2
  store i32 %147, ptr %NEXT_PC, align 4
  %148 = load ptr, ptr %MEMORY, align 4
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %150 = load i32, ptr %149, align 8
  %151 = add i32 %150, -4
  %152 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %153 = load i32, ptr %152, align 8
  %154 = add i32 %151, %153
  %155 = call noundef ptr @__remill_write_memory_32(ptr noundef %148, i32 noundef %154, i32 noundef 16) #3
  store i32 %151, ptr %149, align 8
  store ptr %155, ptr %MEMORY, align 4
  br label %156

156:                                              ; preds = %145
  %157 = load i32, ptr %NEXT_PC, align 4
  store i32 %157, ptr %PC, align 4
  %158 = add i32 %157, 5
  store i32 %158, ptr %NEXT_PC, align 4
  %159 = load i32, ptr %NEXT_PC, align 4
  %160 = add i32 %159, 6417266
  %161 = load i32, ptr %NEXT_PC, align 4
  %162 = load ptr, ptr %MEMORY, align 4
  %163 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %164 = load i32, ptr %163, align 8
  %165 = add i32 %164, -4
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %167 = load i32, ptr %166, align 8
  %168 = add i32 %165, %167
  %169 = call noundef ptr @__remill_write_memory_32(ptr noundef %162, i32 noundef %168, i32 noundef %161) #3
  store i32 %165, ptr %163, align 8
  %170 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %160, ptr %170, align 8
  store i32 %160, ptr %NEXT_PC, align 4
  store i32 %161, ptr %RETURN_PC, align 4
  store ptr %169, ptr %MEMORY, align 4
  %171 = load ptr, ptr %MEMORY, align 4
  %172 = load i32, ptr %PC, align 4
  %173 = call ptr @sub_a2ac20(ptr %state, i32 %172, ptr %171)
  %174 = load i32, ptr %RETURN_PC, align 4
  store i32 %174, ptr %NEXT_PC, align 4
  br label %175

175:                                              ; preds = %156
  %176 = load i32, ptr %NEXT_PC, align 4
  store i32 %176, ptr %PC, align 4
  %177 = add i32 %176, 3
  store i32 %177, ptr %NEXT_PC, align 4
  %178 = load i32, ptr %ESP, align 4
  %179 = load ptr, ptr %MEMORY, align 4
  %180 = add i32 8, %178
  store i32 %180, ptr %ESP, align 4
  %181 = icmp ult i32 %180, %178
  %182 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %181, i32 noundef %178, i32 noundef 8, i32 noundef %180) #3
  %183 = zext i1 %182 to i8
  %184 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %183, ptr %184, align 1
  %185 = trunc i32 %180 to i8
  %186 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %185)
  %187 = and i8 %186, 1
  %188 = xor i8 %187, 1
  %189 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %188, ptr %189, align 1
  %190 = xor i32 %180, %178
  %191 = xor i32 %190, 8
  %192 = trunc i32 %191 to i8
  %193 = lshr i8 %192, 4
  %194 = and i8 %193, 1
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %194, ptr %195, align 1
  %196 = icmp eq i32 %180, 0
  %197 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %196, i32 noundef %178, i32 noundef 8, i32 noundef %180) #3
  %198 = zext i1 %197 to i8
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %198, ptr %199, align 1
  %200 = icmp slt i32 %180, 0
  %201 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %200, i32 noundef %178, i32 noundef 8, i32 noundef %180) #3
  %202 = zext i1 %201 to i8
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %202, ptr %203, align 1
  %204 = lshr i32 %190, 31
  %205 = xor i32 %180, 8
  %206 = lshr i32 %205, 31
  %207 = add nuw nsw i32 %204, %206
  %208 = icmp eq i32 %207, 2
  %209 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %208, i32 noundef %178, i32 noundef 8, i32 noundef %180) #3
  %210 = zext i1 %209 to i8
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %210, ptr %211, align 1
  store ptr %179, ptr %MEMORY, align 4
  br label %126

212:                                              ; preds = %126
  %213 = load i32, ptr %NEXT_PC, align 4
  store i32 %213, ptr %PC, align 4
  %214 = add i32 %213, 2
  store i32 %214, ptr %NEXT_PC, align 4
  %215 = load i32, ptr %EDI, align 4
  %216 = load i32, ptr %EDI, align 4
  %217 = load ptr, ptr %MEMORY, align 4
  %218 = xor i32 %216, %215
  store i32 %218, ptr %EDI, align 4
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %219, align 1
  %220 = trunc i32 %218 to i8
  %221 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %220)
  %222 = and i8 %221, 1
  %223 = xor i8 %222, 1
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %223, ptr %224, align 1
  %225 = icmp eq i32 %215, %216
  %226 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %225, i32 noundef %215, i32 noundef %216, i32 noundef %218) #3
  %227 = zext i1 %226 to i8
  %228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %227, ptr %228, align 1
  %229 = icmp slt i32 %218, 0
  %230 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %229, i32 noundef %215, i32 noundef %216, i32 noundef %218) #3
  %231 = zext i1 %230 to i8
  %232 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %231, ptr %232, align 1
  %233 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %233, align 1
  %234 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %234, align 1
  %235 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %235, ptr %234, align 1
  store ptr %217, ptr %MEMORY, align 4
  br label %236

236:                                              ; preds = %212
  %237 = load i32, ptr %NEXT_PC, align 4
  store i32 %237, ptr %PC, align 4
  %238 = add i32 %237, 6
  store i32 %238, ptr %NEXT_PC, align 4
  %239 = load i32, ptr %ESI, align 4
  %240 = load i32, ptr %DSBASE, align 4
  %241 = add i32 %239, 144
  %242 = add i32 %241, %240
  %243 = load ptr, ptr %MEMORY, align 4
  %244 = call noundef i32 @__remill_read_memory_32(ptr noundef %243, i32 noundef %242) #3
  store i32 %244, ptr %EBX, align 4
  store ptr %243, ptr %MEMORY, align 4
  br label %245

245:                                              ; preds = %236
  %246 = load i32, ptr %NEXT_PC, align 4
  store i32 %246, ptr %PC, align 4
  %247 = add i32 %246, 2
  store i32 %247, ptr %NEXT_PC, align 4
  %248 = load i32, ptr %EBX, align 4
  %249 = load i32, ptr %EBX, align 4
  %250 = load ptr, ptr %MEMORY, align 4
  %251 = and i32 %249, %248
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %252, align 1
  %253 = trunc i32 %251 to i8
  %254 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %253)
  %255 = and i8 %254, 1
  %256 = xor i8 %255, 1
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %256, ptr %257, align 1
  %258 = icmp eq i32 %251, 0
  %259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %258, i32 noundef %248, i32 noundef %249, i32 noundef %251) #3
  %260 = zext i1 %259 to i8
  %261 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %260, ptr %261, align 1
  %262 = icmp slt i32 %251, 0
  %263 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %262, i32 noundef %248, i32 noundef %249, i32 noundef %251) #3
  %264 = zext i1 %263 to i8
  %265 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %264, ptr %265, align 1
  %266 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %266, align 1
  %267 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %267, align 1
  %268 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %268, ptr %267, align 1
  store ptr %250, ptr %MEMORY, align 4
  br label %269

269:                                              ; preds = %245
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 2
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %NEXT_PC, align 4
  %273 = add i32 %272, 68
  %274 = load i32, ptr %NEXT_PC, align 4
  %275 = load ptr, ptr %MEMORY, align 4
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %277 = load i8, ptr %276, align 1
  %278 = icmp ne i8 %277, 0
  %279 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %278) #4
  %280 = zext i1 %279 to i8
  store i8 %280, ptr %BRANCH_TAKEN, align 1
  %281 = select i1 %279, i32 %273, i32 %274
  store i32 %281, ptr %NEXT_PC, align 4
  store ptr %275, ptr %MEMORY, align 4
  %282 = load i8, ptr %BRANCH_TAKEN, align 1
  %283 = icmp eq i8 %282, 1
  br i1 %283, label %284, label %312

284:                                              ; preds = %1043, %962, %269
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 2
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i8, ptr %AL, align 1
  %288 = zext i8 %287 to i32
  %289 = load i8, ptr %AL, align 1
  %290 = zext i8 %289 to i32
  %291 = load ptr, ptr %MEMORY, align 4
  %292 = xor i8 %289, %287
  store i8 %292, ptr %AL, align 1
  %293 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %293, align 1
  %294 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %292)
  %295 = and i8 %294, 1
  %296 = xor i8 %295, 1
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %296, ptr %297, align 1
  %298 = zext i8 %292 to i32
  %299 = icmp eq i8 %287, %289
  %300 = and i32 %288, 255
  %301 = and i32 %290, 255
  %302 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %299, i32 noundef %300, i32 noundef %301, i32 noundef %298) #3
  %303 = zext i1 %302 to i8
  %304 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %303, ptr %304, align 1
  %305 = icmp slt i8 %292, 0
  %306 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %305, i32 noundef %300, i32 noundef %301, i32 noundef %298) #3
  %307 = zext i1 %306 to i8
  %308 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %307, ptr %308, align 1
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %309, align 1
  %310 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %310, align 1
  %311 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %311, ptr %310, align 1
  store ptr %291, ptr %MEMORY, align 4
  br label %977

312:                                              ; preds = %269
  %313 = load i32, ptr %NEXT_PC, align 4
  store i32 %313, ptr %PC, align 4
  %314 = add i32 %313, 6
  store i32 %314, ptr %NEXT_PC, align 4
  %315 = load i32, ptr %ESI, align 4
  %316 = load i32, ptr %DSBASE, align 4
  %317 = add i32 %315, 140
  %318 = add i32 %317, %316
  %319 = load ptr, ptr %MEMORY, align 4
  %320 = call noundef i32 @__remill_read_memory_32(ptr noundef %319, i32 noundef %318) #3
  store i32 %320, ptr %ESI, align 4
  store ptr %319, ptr %MEMORY, align 4
  br label %321

321:                                              ; preds = %962, %312
  %322 = load i32, ptr %NEXT_PC, align 4
  store i32 %322, ptr %PC, align 4
  %323 = add i32 %322, 4
  store i32 %323, ptr %NEXT_PC, align 4
  %324 = load i32, ptr %ESI, align 4
  %325 = load i32, ptr %DSBASE, align 4
  %326 = add i32 %324, 20
  %327 = add i32 %326, %325
  %328 = load ptr, ptr %MEMORY, align 4
  %329 = call noundef i32 @__remill_read_memory_32(ptr noundef %328, i32 noundef %327) #3
  %330 = sub i32 %329, 16
  %331 = icmp ult i32 %329, 16
  %332 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %331, i32 noundef %329, i32 noundef 16, i32 noundef %330) #3
  %333 = zext i1 %332 to i8
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %333, ptr %334, align 1
  %335 = trunc i32 %330 to i8
  %336 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %335)
  %337 = and i8 %336, 1
  %338 = xor i8 %337, 1
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %338, ptr %339, align 1
  %340 = xor i32 %330, %329
  %341 = xor i32 %340, 16
  %342 = trunc i32 %341 to i8
  %343 = lshr i8 %342, 4
  %344 = and i8 %343, 1
  %345 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %344, ptr %345, align 1
  %346 = icmp eq i32 %329, 16
  %347 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %346, i32 noundef %329, i32 noundef 16, i32 noundef %330) #3
  %348 = zext i1 %347 to i8
  %349 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %348, ptr %349, align 1
  %350 = icmp slt i32 %330, 0
  %351 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %350, i32 noundef %329, i32 noundef 16, i32 noundef %330) #3
  %352 = zext i1 %351 to i8
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %352, ptr %353, align 1
  %354 = xor i32 %329, 16
  %355 = lshr i32 %354, 31
  %356 = lshr i32 %340, 31
  %357 = add nuw nsw i32 %356, %355
  %358 = icmp eq i32 %357, 2
  %359 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %358, i32 noundef %329, i32 noundef 16, i32 noundef %330) #3
  %360 = zext i1 %359 to i8
  %361 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %360, ptr %361, align 1
  store ptr %328, ptr %MEMORY, align 4
  br label %362

362:                                              ; preds = %321
  %363 = load i32, ptr %NEXT_PC, align 4
  store i32 %363, ptr %PC, align 4
  %364 = add i32 %363, 2
  store i32 %364, ptr %NEXT_PC, align 4
  %365 = load i32, ptr %ESI, align 4
  %366 = load ptr, ptr %MEMORY, align 4
  store i32 %365, ptr %EAX, align 4
  store ptr %366, ptr %MEMORY, align 4
  br label %367

367:                                              ; preds = %362
  %368 = load i32, ptr %NEXT_PC, align 4
  store i32 %368, ptr %PC, align 4
  %369 = add i32 %368, 2
  store i32 %369, ptr %NEXT_PC, align 4
  %370 = load i32, ptr %NEXT_PC, align 4
  %371 = add i32 %370, 2
  %372 = load i32, ptr %NEXT_PC, align 4
  %373 = load ptr, ptr %MEMORY, align 4
  %374 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %375 = load i8, ptr %374, align 1
  %376 = icmp ne i8 %375, 0
  %377 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %376) #4
  %378 = zext i1 %377 to i8
  store i8 %378, ptr %BRANCH_TAKEN, align 1
  %379 = select i1 %377, i32 %371, i32 %372
  store i32 %379, ptr %NEXT_PC, align 4
  store ptr %373, ptr %MEMORY, align 4
  %380 = load i8, ptr %BRANCH_TAKEN, align 1
  %381 = icmp eq i8 %380, 1
  br i1 %381, label %382, label %391

382:                                              ; preds = %391, %367
  %383 = load i32, ptr %NEXT_PC, align 4
  store i32 %383, ptr %PC, align 4
  %384 = add i32 %383, 3
  store i32 %384, ptr %NEXT_PC, align 4
  %385 = load i32, ptr %EBP, align 4
  %386 = load i32, ptr %SSBASE, align 4
  %387 = add i32 %385, 8
  %388 = add i32 %387, %386
  %389 = load ptr, ptr %MEMORY, align 4
  %390 = call noundef i32 @__remill_read_memory_32(ptr noundef %389, i32 noundef %388) #3
  store i32 %390, ptr %ECX, align 4
  store ptr %389, ptr %MEMORY, align 4
  br label %399

391:                                              ; preds = %367
  %392 = load i32, ptr %NEXT_PC, align 4
  store i32 %392, ptr %PC, align 4
  %393 = add i32 %392, 2
  store i32 %393, ptr %NEXT_PC, align 4
  %394 = load i32, ptr %ESI, align 4
  %395 = load i32, ptr %DSBASE, align 4
  %396 = add i32 %394, %395
  %397 = load ptr, ptr %MEMORY, align 4
  %398 = call noundef i32 @__remill_read_memory_32(ptr noundef %397, i32 noundef %396) #3
  store i32 %398, ptr %EAX, align 4
  store ptr %397, ptr %MEMORY, align 4
  br label %382

399:                                              ; preds = %749, %382
  %400 = load i32, ptr %NEXT_PC, align 4
  store i32 %400, ptr %PC, align 4
  %401 = add i32 %400, 2
  store i32 %401, ptr %NEXT_PC, align 4
  %402 = load i32, ptr %EAX, align 4
  %403 = load i32, ptr %DSBASE, align 4
  %404 = add i32 %402, %403
  %405 = load ptr, ptr %MEMORY, align 4
  %406 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %405, i32 noundef %404) #3
  store i8 %406, ptr %DL, align 1
  store ptr %405, ptr %MEMORY, align 4
  br label %407

407:                                              ; preds = %399
  %408 = load i32, ptr %NEXT_PC, align 4
  store i32 %408, ptr %PC, align 4
  %409 = add i32 %408, 2
  store i32 %409, ptr %NEXT_PC, align 4
  %410 = load i8, ptr %DL, align 1
  %411 = zext i8 %410 to i32
  %412 = load i32, ptr %ECX, align 4
  %413 = load i32, ptr %DSBASE, align 4
  %414 = add i32 %412, %413
  %415 = load ptr, ptr %MEMORY, align 4
  %416 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %415, i32 noundef %414) #3
  %417 = sub i8 %410, %416
  %418 = and i32 %411, 255
  %419 = zext i8 %416 to i32
  %420 = icmp ugt i8 %416, %410
  %421 = zext i8 %417 to i32
  %422 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %420, i32 noundef %418, i32 noundef %419, i32 noundef %421) #3
  %423 = zext i1 %422 to i8
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %423, ptr %424, align 1
  %425 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %417)
  %426 = and i8 %425, 1
  %427 = xor i8 %426, 1
  %428 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %427, ptr %428, align 1
  %429 = xor i8 %417, %410
  %430 = xor i8 %429, %416
  %431 = lshr i8 %430, 4
  %432 = and i8 %431, 1
  %433 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %432, ptr %433, align 1
  %434 = icmp eq i8 %416, %410
  %435 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %434, i32 noundef %418, i32 noundef %419, i32 noundef %421) #3
  %436 = zext i1 %435 to i8
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %436, ptr %437, align 1
  %438 = icmp slt i8 %417, 0
  %439 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %438, i32 noundef %418, i32 noundef %419, i32 noundef %421) #3
  %440 = zext i1 %439 to i8
  %441 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %440, ptr %441, align 1
  %442 = xor i8 %416, %410
  %443 = lshr i8 %442, 7
  %444 = lshr i8 %429, 7
  %445 = add nuw nsw i8 %444, %443
  %446 = icmp eq i8 %445, 2
  %447 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %446, i32 noundef %418, i32 noundef %419, i32 noundef %421) #3
  %448 = zext i1 %447 to i8
  %449 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %448, ptr %449, align 1
  store ptr %415, ptr %MEMORY, align 4
  br label %450

450:                                              ; preds = %407
  %451 = load i32, ptr %NEXT_PC, align 4
  store i32 %451, ptr %PC, align 4
  %452 = add i32 %451, 2
  store i32 %452, ptr %NEXT_PC, align 4
  %453 = load i32, ptr %NEXT_PC, align 4
  %454 = add i32 %453, 26
  %455 = load i32, ptr %NEXT_PC, align 4
  %456 = load ptr, ptr %MEMORY, align 4
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %458 = load i8, ptr %457, align 1
  %459 = icmp eq i8 %458, 0
  %460 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %459) #4
  %461 = zext i1 %460 to i8
  store i8 %461, ptr %BRANCH_TAKEN, align 1
  %462 = select i1 %460, i32 %454, i32 %455
  store i32 %462, ptr %NEXT_PC, align 4
  store ptr %456, ptr %MEMORY, align 4
  %463 = load i8, ptr %BRANCH_TAKEN, align 1
  %464 = icmp eq i8 %463, 1
  br i1 %464, label %465, label %510

465:                                              ; preds = %631, %450
  %466 = load i32, ptr %NEXT_PC, align 4
  store i32 %466, ptr %PC, align 4
  %467 = add i32 %466, 2
  store i32 %467, ptr %NEXT_PC, align 4
  %468 = load i32, ptr %EAX, align 4
  %469 = load i32, ptr %EAX, align 4
  %470 = load ptr, ptr %MEMORY, align 4
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %472 = load i8, ptr %471, align 1
  %473 = zext i8 %472 to i32
  %474 = sub i32 %468, %469
  %475 = sub i32 %474, %473
  store i32 %475, ptr %EAX, align 4
  %476 = icmp ult i32 %468, %469
  %477 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %476, i32 noundef %468, i32 noundef %469, i32 noundef %474) #3
  br i1 %477, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %478

478:                                              ; preds = %465
  %479 = icmp ult i32 %474, %473
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %479, i32 noundef %474, i32 noundef range(i32 0, 256) %473, i32 noundef %475) #3
  %481 = zext i1 %480 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %478, %465
  %482 = phi i8 [ 1, %465 ], [ %481, %478 ]
  store i8 %482, ptr %471, align 1
  %483 = trunc i32 %475 to i8
  %484 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %483)
  %485 = and i8 %484, 1
  %486 = xor i8 %485, 1
  %487 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %486, ptr %487, align 1
  %488 = xor i32 %475, %468
  %489 = xor i32 %488, %469
  %490 = trunc i32 %489 to i8
  %491 = lshr i8 %490, 4
  %492 = and i8 %491, 1
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %492, ptr %493, align 1
  %494 = icmp eq i32 %474, %473
  %495 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %494, i32 noundef %468, i32 noundef %469, i32 noundef %475) #3
  %496 = zext i1 %495 to i8
  %497 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %496, ptr %497, align 1
  %498 = icmp slt i32 %475, 0
  %499 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %498, i32 noundef %468, i32 noundef %469, i32 noundef %475) #3
  %500 = zext i1 %499 to i8
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %500, ptr %501, align 1
  %502 = xor i32 %469, %468
  %503 = lshr i32 %502, 31
  %504 = lshr i32 %488, 31
  %505 = add nuw nsw i32 %504, %503
  %506 = icmp eq i32 %505, 2
  %507 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %506, i32 noundef %468, i32 noundef %469, i32 noundef %475) #3
  %508 = zext i1 %507 to i8
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %508, ptr %509, align 1
  store ptr %470, ptr %MEMORY, align 4
  br label %795

510:                                              ; preds = %450
  %511 = load i32, ptr %NEXT_PC, align 4
  store i32 %511, ptr %PC, align 4
  %512 = add i32 %511, 2
  store i32 %512, ptr %NEXT_PC, align 4
  %513 = load i8, ptr %DL, align 1
  %514 = zext i8 %513 to i32
  %515 = load i8, ptr %DL, align 1
  %516 = zext i8 %515 to i32
  %517 = load ptr, ptr %MEMORY, align 4
  %518 = and i32 %516, %514
  %519 = trunc i32 %518 to i8
  %520 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %520, align 1
  %521 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %519)
  %522 = and i8 %521, 1
  %523 = xor i8 %522, 1
  %524 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %523, ptr %524, align 1
  %525 = and i32 %518, 255
  %526 = icmp eq i8 %519, 0
  %527 = and i32 %514, 255
  %528 = and i32 %516, 255
  %529 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %526, i32 noundef %527, i32 noundef %528, i32 noundef %525) #3
  %530 = zext i1 %529 to i8
  %531 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %530, ptr %531, align 1
  %532 = icmp slt i8 %519, 0
  %533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %532, i32 noundef %527, i32 noundef %528, i32 noundef %525) #3
  %534 = zext i1 %533 to i8
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %534, ptr %535, align 1
  %536 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %536, align 1
  %537 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %537, align 1
  %538 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %538, ptr %537, align 1
  store ptr %517, ptr %MEMORY, align 4
  br label %539

539:                                              ; preds = %510
  %540 = load i32, ptr %NEXT_PC, align 4
  store i32 %540, ptr %PC, align 4
  %541 = add i32 %540, 2
  store i32 %541, ptr %NEXT_PC, align 4
  %542 = load i32, ptr %NEXT_PC, align 4
  %543 = add i32 %542, 18
  %544 = load i32, ptr %NEXT_PC, align 4
  %545 = load ptr, ptr %MEMORY, align 4
  %546 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %547 = load i8, ptr %546, align 1
  %548 = icmp ne i8 %547, 0
  %549 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %548) #4
  %550 = zext i1 %549 to i8
  store i8 %550, ptr %BRANCH_TAKEN, align 1
  %551 = select i1 %549, i32 %543, i32 %544
  store i32 %551, ptr %NEXT_PC, align 4
  store ptr %545, ptr %MEMORY, align 4
  %552 = load i8, ptr %BRANCH_TAKEN, align 1
  %553 = icmp eq i8 %552, 1
  br i1 %553, label %554, label %578

554:                                              ; preds = %749, %539
  %555 = load i32, ptr %NEXT_PC, align 4
  store i32 %555, ptr %PC, align 4
  %556 = add i32 %555, 2
  store i32 %556, ptr %NEXT_PC, align 4
  %557 = load i32, ptr %EAX, align 4
  %558 = load i32, ptr %EAX, align 4
  %559 = load ptr, ptr %MEMORY, align 4
  %560 = xor i32 %558, %557
  store i32 %560, ptr %EAX, align 4
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %561, align 1
  %562 = trunc i32 %560 to i8
  %563 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %562)
  %564 = and i8 %563, 1
  %565 = xor i8 %564, 1
  %566 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %565, ptr %566, align 1
  %567 = icmp eq i32 %557, %558
  %568 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %567, i32 noundef %557, i32 noundef %558, i32 noundef %560) #3
  %569 = zext i1 %568 to i8
  %570 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %569, ptr %570, align 1
  %571 = icmp slt i32 %560, 0
  %572 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %571, i32 noundef %557, i32 noundef %558, i32 noundef %560) #3
  %573 = zext i1 %572 to i8
  %574 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %573, ptr %574, align 1
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %575, align 1
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %576, align 1
  %577 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %577, ptr %576, align 1
  store ptr %559, ptr %MEMORY, align 4
  br label %764

578:                                              ; preds = %539
  %579 = load i32, ptr %NEXT_PC, align 4
  store i32 %579, ptr %PC, align 4
  %580 = add i32 %579, 3
  store i32 %580, ptr %NEXT_PC, align 4
  %581 = load i32, ptr %EAX, align 4
  %582 = load i32, ptr %DSBASE, align 4
  %583 = add i32 %581, 1
  %584 = add i32 %583, %582
  %585 = load ptr, ptr %MEMORY, align 4
  %586 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %585, i32 noundef %584) #3
  store i8 %586, ptr %DL, align 1
  store ptr %585, ptr %MEMORY, align 4
  br label %587

587:                                              ; preds = %578
  %588 = load i32, ptr %NEXT_PC, align 4
  store i32 %588, ptr %PC, align 4
  %589 = add i32 %588, 3
  store i32 %589, ptr %NEXT_PC, align 4
  %590 = load i8, ptr %DL, align 1
  %591 = zext i8 %590 to i32
  %592 = load i32, ptr %ECX, align 4
  %593 = load i32, ptr %DSBASE, align 4
  %594 = add i32 %592, 1
  %595 = add i32 %594, %593
  %596 = load ptr, ptr %MEMORY, align 4
  %597 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %596, i32 noundef %595) #3
  %598 = sub i8 %590, %597
  %599 = and i32 %591, 255
  %600 = zext i8 %597 to i32
  %601 = icmp ugt i8 %597, %590
  %602 = zext i8 %598 to i32
  %603 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %601, i32 noundef %599, i32 noundef %600, i32 noundef %602) #3
  %604 = zext i1 %603 to i8
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %604, ptr %605, align 1
  %606 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %598)
  %607 = and i8 %606, 1
  %608 = xor i8 %607, 1
  %609 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %608, ptr %609, align 1
  %610 = xor i8 %598, %590
  %611 = xor i8 %610, %597
  %612 = lshr i8 %611, 4
  %613 = and i8 %612, 1
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %613, ptr %614, align 1
  %615 = icmp eq i8 %597, %590
  %616 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %615, i32 noundef %599, i32 noundef %600, i32 noundef %602) #3
  %617 = zext i1 %616 to i8
  %618 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %617, ptr %618, align 1
  %619 = icmp slt i8 %598, 0
  %620 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %619, i32 noundef %599, i32 noundef %600, i32 noundef %602) #3
  %621 = zext i1 %620 to i8
  %622 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %621, ptr %622, align 1
  %623 = xor i8 %597, %590
  %624 = lshr i8 %623, 7
  %625 = lshr i8 %610, 7
  %626 = add nuw nsw i8 %625, %624
  %627 = icmp eq i8 %626, 2
  %628 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %627, i32 noundef %599, i32 noundef %600, i32 noundef %602) #3
  %629 = zext i1 %628 to i8
  %630 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %629, ptr %630, align 1
  store ptr %596, ptr %MEMORY, align 4
  br label %631

631:                                              ; preds = %587
  %632 = load i32, ptr %NEXT_PC, align 4
  store i32 %632, ptr %PC, align 4
  %633 = add i32 %632, 2
  store i32 %633, ptr %NEXT_PC, align 4
  %634 = load i32, ptr %NEXT_PC, align 4
  %635 = add i32 %634, 14
  %636 = load i32, ptr %NEXT_PC, align 4
  %637 = load ptr, ptr %MEMORY, align 4
  %638 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %639 = load i8, ptr %638, align 1
  %640 = icmp eq i8 %639, 0
  %641 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %640) #4
  %642 = zext i1 %641 to i8
  store i8 %642, ptr %BRANCH_TAKEN, align 1
  %643 = select i1 %641, i32 %635, i32 %636
  store i32 %643, ptr %NEXT_PC, align 4
  store ptr %637, ptr %MEMORY, align 4
  %644 = load i8, ptr %BRANCH_TAKEN, align 1
  %645 = icmp eq i8 %644, 1
  br i1 %645, label %465, label %646

646:                                              ; preds = %631
  %647 = load i32, ptr %NEXT_PC, align 4
  store i32 %647, ptr %PC, align 4
  %648 = add i32 %647, 3
  store i32 %648, ptr %NEXT_PC, align 4
  %649 = load i32, ptr %EAX, align 4
  %650 = load ptr, ptr %MEMORY, align 4
  %651 = add i32 2, %649
  store i32 %651, ptr %EAX, align 4
  %652 = icmp ult i32 %651, %649
  %653 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %652, i32 noundef %649, i32 noundef 2, i32 noundef %651) #3
  %654 = zext i1 %653 to i8
  %655 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %654, ptr %655, align 1
  %656 = trunc i32 %651 to i8
  %657 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %656)
  %658 = and i8 %657, 1
  %659 = xor i8 %658, 1
  %660 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %659, ptr %660, align 1
  %661 = xor i32 %651, %649
  %662 = xor i32 %661, 2
  %663 = trunc i32 %662 to i8
  %664 = lshr i8 %663, 4
  %665 = and i8 %664, 1
  %666 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %665, ptr %666, align 1
  %667 = icmp eq i32 %651, 0
  %668 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %667, i32 noundef %649, i32 noundef 2, i32 noundef %651) #3
  %669 = zext i1 %668 to i8
  %670 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %669, ptr %670, align 1
  %671 = icmp slt i32 %651, 0
  %672 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %671, i32 noundef %649, i32 noundef 2, i32 noundef %651) #3
  %673 = zext i1 %672 to i8
  %674 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %673, ptr %674, align 1
  %675 = lshr i32 %661, 31
  %676 = xor i32 %651, 2
  %677 = lshr i32 %676, 31
  %678 = add nuw nsw i32 %675, %677
  %679 = icmp eq i32 %678, 2
  %680 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %679, i32 noundef %649, i32 noundef 2, i32 noundef %651) #3
  %681 = zext i1 %680 to i8
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %681, ptr %682, align 1
  store ptr %650, ptr %MEMORY, align 4
  br label %683

683:                                              ; preds = %646
  %684 = load i32, ptr %NEXT_PC, align 4
  store i32 %684, ptr %PC, align 4
  %685 = add i32 %684, 3
  store i32 %685, ptr %NEXT_PC, align 4
  %686 = load i32, ptr %ECX, align 4
  %687 = load ptr, ptr %MEMORY, align 4
  %688 = add i32 2, %686
  store i32 %688, ptr %ECX, align 4
  %689 = icmp ult i32 %688, %686
  %690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %689, i32 noundef %686, i32 noundef 2, i32 noundef %688) #3
  %691 = zext i1 %690 to i8
  %692 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %691, ptr %692, align 1
  %693 = trunc i32 %688 to i8
  %694 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %693)
  %695 = and i8 %694, 1
  %696 = xor i8 %695, 1
  %697 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %696, ptr %697, align 1
  %698 = xor i32 %688, %686
  %699 = xor i32 %698, 2
  %700 = trunc i32 %699 to i8
  %701 = lshr i8 %700, 4
  %702 = and i8 %701, 1
  %703 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %702, ptr %703, align 1
  %704 = icmp eq i32 %688, 0
  %705 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %704, i32 noundef %686, i32 noundef 2, i32 noundef %688) #3
  %706 = zext i1 %705 to i8
  %707 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %706, ptr %707, align 1
  %708 = icmp slt i32 %688, 0
  %709 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %708, i32 noundef %686, i32 noundef 2, i32 noundef %688) #3
  %710 = zext i1 %709 to i8
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %710, ptr %711, align 1
  %712 = lshr i32 %698, 31
  %713 = xor i32 %688, 2
  %714 = lshr i32 %713, 31
  %715 = add nuw nsw i32 %712, %714
  %716 = icmp eq i32 %715, 2
  %717 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %716, i32 noundef %686, i32 noundef 2, i32 noundef %688) #3
  %718 = zext i1 %717 to i8
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %718, ptr %719, align 1
  store ptr %687, ptr %MEMORY, align 4
  br label %720

720:                                              ; preds = %683
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 2
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load i8, ptr %DL, align 1
  %724 = zext i8 %723 to i32
  %725 = load i8, ptr %DL, align 1
  %726 = zext i8 %725 to i32
  %727 = load ptr, ptr %MEMORY, align 4
  %728 = and i32 %726, %724
  %729 = trunc i32 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %730, align 1
  %731 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %729)
  %732 = and i8 %731, 1
  %733 = xor i8 %732, 1
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %733, ptr %734, align 1
  %735 = and i32 %728, 255
  %736 = icmp eq i8 %729, 0
  %737 = and i32 %724, 255
  %738 = and i32 %726, 255
  %739 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %736, i32 noundef %737, i32 noundef %738, i32 noundef %735) #3
  %740 = zext i1 %739 to i8
  %741 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %740, ptr %741, align 1
  %742 = icmp slt i8 %729, 0
  %743 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %742, i32 noundef %737, i32 noundef %738, i32 noundef %735) #3
  %744 = zext i1 %743 to i8
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %744, ptr %745, align 1
  %746 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %746, align 1
  %747 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %747, align 1
  %748 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %748, ptr %747, align 1
  store ptr %727, ptr %MEMORY, align 4
  br label %749

749:                                              ; preds = %720
  %750 = load i32, ptr %NEXT_PC, align 4
  store i32 %750, ptr %PC, align 4
  %751 = add i32 %750, 2
  store i32 %751, ptr %NEXT_PC, align 4
  %752 = load i32, ptr %NEXT_PC, align 4
  %753 = sub i32 %752, 28
  %754 = load i32, ptr %NEXT_PC, align 4
  %755 = load ptr, ptr %MEMORY, align 4
  %756 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %757 = load i8, ptr %756, align 1
  %758 = icmp eq i8 %757, 0
  %759 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %758) #4
  %760 = zext i1 %759 to i8
  store i8 %760, ptr %BRANCH_TAKEN, align 1
  %761 = select i1 %759, i32 %753, i32 %754
  store i32 %761, ptr %NEXT_PC, align 4
  store ptr %755, ptr %MEMORY, align 4
  %762 = load i8, ptr %BRANCH_TAKEN, align 1
  %763 = icmp eq i8 %762, 1
  br i1 %763, label %399, label %554

764:                                              ; preds = %554
  %765 = load i32, ptr %NEXT_PC, align 4
  store i32 %765, ptr %PC, align 4
  %766 = add i32 %765, 2
  store i32 %766, ptr %NEXT_PC, align 4
  %767 = load i32, ptr %NEXT_PC, align 4
  %768 = add i32 %767, 5
  %769 = load ptr, ptr %MEMORY, align 4
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %768, ptr %770, align 8
  store i32 %768, ptr %NEXT_PC, align 4
  store ptr %769, ptr %MEMORY, align 4
  br label %771

771:                                              ; preds = %795, %764
  %772 = load i32, ptr %NEXT_PC, align 4
  store i32 %772, ptr %PC, align 4
  %773 = add i32 %772, 2
  store i32 %773, ptr %NEXT_PC, align 4
  %774 = load i32, ptr %EAX, align 4
  %775 = load i32, ptr %EAX, align 4
  %776 = load ptr, ptr %MEMORY, align 4
  %777 = and i32 %775, %774
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %778, align 1
  %779 = trunc i32 %777 to i8
  %780 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %779)
  %781 = and i8 %780, 1
  %782 = xor i8 %781, 1
  %783 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %782, ptr %783, align 1
  %784 = icmp eq i32 %777, 0
  %785 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %784, i32 noundef %774, i32 noundef %775, i32 noundef %777) #3
  %786 = zext i1 %785 to i8
  %787 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %786, ptr %787, align 1
  %788 = icmp slt i32 %777, 0
  %789 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %788, i32 noundef %774, i32 noundef %775, i32 noundef %777) #3
  %790 = zext i1 %789 to i8
  %791 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %790, ptr %791, align 1
  %792 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %792, align 1
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %793, align 1
  %794 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %794, ptr %793, align 1
  store ptr %776, ptr %MEMORY, align 4
  br label %817

795:                                              ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %796 = load i32, ptr %NEXT_PC, align 4
  store i32 %796, ptr %PC, align 4
  %797 = add i32 %796, 3
  store i32 %797, ptr %NEXT_PC, align 4
  %798 = load i32, ptr %EAX, align 4
  %799 = load ptr, ptr %MEMORY, align 4
  %800 = or i32 1, %798
  store i32 %800, ptr %EAX, align 4
  %801 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %801, align 1
  %802 = trunc i32 %800 to i8
  %803 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %802)
  %804 = and i8 %803, 1
  %805 = xor i8 %804, 1
  %806 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %805, ptr %806, align 1
  %807 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %798, i32 noundef 1, i32 noundef %800) #3
  %808 = zext i1 %807 to i8
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %808, ptr %809, align 1
  %810 = icmp slt i32 %800, 0
  %811 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %810, i32 noundef %798, i32 noundef 1, i32 noundef %800) #3
  %812 = zext i1 %811 to i8
  %813 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %812, ptr %813, align 1
  %814 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %814, align 1
  %815 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %815, align 1
  %816 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %816, ptr %815, align 1
  store ptr %799, ptr %MEMORY, align 4
  br label %771

817:                                              ; preds = %771
  %818 = load i32, ptr %NEXT_PC, align 4
  store i32 %818, ptr %PC, align 4
  %819 = add i32 %818, 2
  store i32 %819, ptr %NEXT_PC, align 4
  %820 = load i32, ptr %NEXT_PC, align 4
  %821 = add i32 %820, 19
  %822 = load i32, ptr %NEXT_PC, align 4
  %823 = load ptr, ptr %MEMORY, align 4
  %824 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %825 = load i8, ptr %824, align 1
  %826 = icmp ne i8 %825, 0
  %827 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %826) #4
  %828 = zext i1 %827 to i8
  store i8 %828, ptr %BRANCH_TAKEN, align 1
  %829 = select i1 %827, i32 %821, i32 %822
  store i32 %829, ptr %NEXT_PC, align 4
  store ptr %823, ptr %MEMORY, align 4
  %830 = load i8, ptr %BRANCH_TAKEN, align 1
  %831 = icmp eq i8 %830, 1
  br i1 %831, label %832, label %856

832:                                              ; preds = %817
  %833 = load i32, ptr %NEXT_PC, align 4
  store i32 %833, ptr %PC, align 4
  %834 = add i32 %833, 2
  store i32 %834, ptr %NEXT_PC, align 4
  %835 = load i32, ptr %EDI, align 4
  %836 = load i32, ptr %EDI, align 4
  %837 = load ptr, ptr %MEMORY, align 4
  %838 = and i32 %836, %835
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %839, align 1
  %840 = trunc i32 %838 to i8
  %841 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %840)
  %842 = and i8 %841, 1
  %843 = xor i8 %842, 1
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %843, ptr %844, align 1
  %845 = icmp eq i32 %838, 0
  %846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %845, i32 noundef %835, i32 noundef %836, i32 noundef %838) #3
  %847 = zext i1 %846 to i8
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %847, ptr %848, align 1
  %849 = icmp slt i32 %838, 0
  %850 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %849, i32 noundef %835, i32 noundef %836, i32 noundef %838) #3
  %851 = zext i1 %850 to i8
  %852 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %851, ptr %852, align 1
  %853 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %853, align 1
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %854, align 1
  %855 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %855, ptr %854, align 1
  store ptr %837, ptr %MEMORY, align 4
  br label %1043

856:                                              ; preds = %817
  %857 = load i32, ptr %NEXT_PC, align 4
  store i32 %857, ptr %PC, align 4
  %858 = add i32 %857, 1
  store i32 %858, ptr %NEXT_PC, align 4
  %859 = load i32, ptr %EDI, align 4
  %860 = load ptr, ptr %MEMORY, align 4
  %861 = add i32 %859, 1
  store i32 %861, ptr %EDI, align 4
  %862 = trunc i32 %861 to i8
  %863 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %862)
  %864 = and i8 %863, 1
  %865 = xor i8 %864, 1
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %865, ptr %866, align 1
  %867 = xor i32 %861, %859
  %868 = trunc i32 %867 to i8
  %869 = lshr i8 %868, 4
  %870 = and i8 %869, 1
  %871 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %870, ptr %871, align 1
  %872 = icmp eq i32 %861, 0
  %873 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %872, i32 noundef %859, i32 noundef 1, i32 noundef %861) #3
  %874 = zext i1 %873 to i8
  %875 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %874, ptr %875, align 1
  %876 = icmp slt i32 %861, 0
  %877 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %876, i32 noundef %859, i32 noundef 1, i32 noundef %861) #3
  %878 = zext i1 %877 to i8
  %879 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %878, ptr %879, align 1
  %880 = lshr i32 %867, 31
  %881 = lshr i32 %861, 31
  %882 = add nuw nsw i32 %880, %881
  %883 = icmp eq i32 %882, 2
  %884 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %883, i32 noundef %859, i32 noundef 1, i32 noundef %861) #3
  %885 = zext i1 %884 to i8
  %886 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %885, ptr %886, align 1
  store ptr %860, ptr %MEMORY, align 4
  br label %887

887:                                              ; preds = %856
  %888 = load i32, ptr %NEXT_PC, align 4
  store i32 %888, ptr %PC, align 4
  %889 = add i32 %888, 3
  store i32 %889, ptr %NEXT_PC, align 4
  %890 = load i32, ptr %ESI, align 4
  %891 = load ptr, ptr %MEMORY, align 4
  %892 = add i32 24, %890
  store i32 %892, ptr %ESI, align 4
  %893 = icmp ult i32 %892, %890
  %894 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %893, i32 noundef %890, i32 noundef 24, i32 noundef %892) #3
  %895 = zext i1 %894 to i8
  %896 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %895, ptr %896, align 1
  %897 = trunc i32 %892 to i8
  %898 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %897)
  %899 = and i8 %898, 1
  %900 = xor i8 %899, 1
  %901 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %900, ptr %901, align 1
  %902 = xor i32 %892, %890
  %903 = xor i32 %902, 24
  %904 = trunc i32 %903 to i8
  %905 = lshr i8 %904, 4
  %906 = and i8 %905, 1
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %906, ptr %907, align 1
  %908 = icmp eq i32 %892, 0
  %909 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %908, i32 noundef %890, i32 noundef 24, i32 noundef %892) #3
  %910 = zext i1 %909 to i8
  %911 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %910, ptr %911, align 1
  %912 = icmp slt i32 %892, 0
  %913 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %912, i32 noundef %890, i32 noundef 24, i32 noundef %892) #3
  %914 = zext i1 %913 to i8
  %915 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %914, ptr %915, align 1
  %916 = lshr i32 %902, 31
  %917 = xor i32 %892, 24
  %918 = lshr i32 %917, 31
  %919 = add nuw nsw i32 %916, %918
  %920 = icmp eq i32 %919, 2
  %921 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %920, i32 noundef %890, i32 noundef 24, i32 noundef %892) #3
  %922 = zext i1 %921 to i8
  %923 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %922, ptr %923, align 1
  store ptr %891, ptr %MEMORY, align 4
  br label %924

924:                                              ; preds = %887
  %925 = load i32, ptr %NEXT_PC, align 4
  store i32 %925, ptr %PC, align 4
  %926 = add i32 %925, 2
  store i32 %926, ptr %NEXT_PC, align 4
  %927 = load i32, ptr %EDI, align 4
  %928 = load i32, ptr %EBX, align 4
  %929 = load ptr, ptr %MEMORY, align 4
  %930 = sub i32 %927, %928
  %931 = icmp ult i32 %927, %928
  %932 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %931, i32 noundef %927, i32 noundef %928, i32 noundef %930) #3
  %933 = zext i1 %932 to i8
  %934 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %933, ptr %934, align 1
  %935 = trunc i32 %930 to i8
  %936 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %935)
  %937 = and i8 %936, 1
  %938 = xor i8 %937, 1
  %939 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %938, ptr %939, align 1
  %940 = xor i32 %930, %927
  %941 = xor i32 %940, %928
  %942 = trunc i32 %941 to i8
  %943 = lshr i8 %942, 4
  %944 = and i8 %943, 1
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %944, ptr %945, align 1
  %946 = icmp eq i32 %927, %928
  %947 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %946, i32 noundef %927, i32 noundef %928, i32 noundef %930) #3
  %948 = zext i1 %947 to i8
  %949 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %948, ptr %949, align 1
  %950 = icmp slt i32 %930, 0
  %951 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %950, i32 noundef %927, i32 noundef %928, i32 noundef %930) #3
  %952 = zext i1 %951 to i8
  %953 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %952, ptr %953, align 1
  %954 = xor i32 %928, %927
  %955 = lshr i32 %954, 31
  %956 = lshr i32 %940, 31
  %957 = add nuw nsw i32 %956, %955
  %958 = icmp eq i32 %957, 2
  %959 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %958, i32 noundef %927, i32 noundef %928, i32 noundef %930) #3
  %960 = zext i1 %959 to i8
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %960, ptr %961, align 1
  store ptr %929, ptr %MEMORY, align 4
  br label %962

962:                                              ; preds = %924
  %963 = load i32, ptr %NEXT_PC, align 4
  store i32 %963, ptr %PC, align 4
  %964 = add i32 %963, 2
  store i32 %964, ptr %NEXT_PC, align 4
  %965 = load i32, ptr %NEXT_PC, align 4
  %966 = sub i32 %965, 62
  %967 = load i32, ptr %NEXT_PC, align 4
  %968 = load ptr, ptr %MEMORY, align 4
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %970 = load i8, ptr %969, align 1
  %971 = icmp ne i8 %970, 0
  %972 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %971) #4
  %973 = zext i1 %972 to i8
  store i8 %973, ptr %BRANCH_TAKEN, align 1
  %974 = select i1 %972, i32 %966, i32 %967
  store i32 %974, ptr %NEXT_PC, align 4
  store ptr %968, ptr %MEMORY, align 4
  %975 = load i8, ptr %BRANCH_TAKEN, align 1
  %976 = icmp eq i8 %975, 1
  br i1 %976, label %321, label %284

977:                                              ; preds = %284
  %978 = load i32, ptr %NEXT_PC, align 4
  store i32 %978, ptr %PC, align 4
  %979 = add i32 %978, 1
  store i32 %979, ptr %NEXT_PC, align 4
  %980 = load ptr, ptr %MEMORY, align 4
  %981 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %982 = load i32, ptr %981, align 8
  %983 = add i32 %982, 4
  store i32 %983, ptr %981, align 8
  %984 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %985 = load i32, ptr %984, align 8
  %986 = add i32 %985, %982
  %987 = call noundef i32 @__remill_read_memory_32(ptr noundef %980, i32 noundef %986) #3
  store i32 %987, ptr %EDI, align 4
  store ptr %980, ptr %MEMORY, align 4
  br label %988

988:                                              ; preds = %977
  %989 = load i32, ptr %NEXT_PC, align 4
  store i32 %989, ptr %PC, align 4
  %990 = add i32 %989, 1
  store i32 %990, ptr %NEXT_PC, align 4
  %991 = load ptr, ptr %MEMORY, align 4
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %993 = load i32, ptr %992, align 8
  %994 = add i32 %993, 4
  store i32 %994, ptr %992, align 8
  %995 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %996 = load i32, ptr %995, align 8
  %997 = add i32 %996, %993
  %998 = call noundef i32 @__remill_read_memory_32(ptr noundef %991, i32 noundef %997) #3
  store i32 %998, ptr %ESI, align 4
  store ptr %991, ptr %MEMORY, align 4
  br label %999

999:                                              ; preds = %988
  %1000 = load i32, ptr %NEXT_PC, align 4
  store i32 %1000, ptr %PC, align 4
  %1001 = add i32 %1000, 1
  store i32 %1001, ptr %NEXT_PC, align 4
  %1002 = load ptr, ptr %MEMORY, align 4
  %1003 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1004 = load i32, ptr %1003, align 8
  %1005 = add i32 %1004, 4
  store i32 %1005, ptr %1003, align 8
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1007 = load i32, ptr %1006, align 8
  %1008 = add i32 %1007, %1004
  %1009 = call noundef i32 @__remill_read_memory_32(ptr noundef %1002, i32 noundef %1008) #3
  store i32 %1009, ptr %EBX, align 4
  store ptr %1002, ptr %MEMORY, align 4
  br label %1010

1010:                                             ; preds = %999
  %1011 = load i32, ptr %NEXT_PC, align 4
  store i32 %1011, ptr %PC, align 4
  %1012 = add i32 %1011, 2
  store i32 %1012, ptr %NEXT_PC, align 4
  %1013 = load i32, ptr %EBP, align 4
  %1014 = load ptr, ptr %MEMORY, align 4
  store i32 %1013, ptr %ESP, align 4
  store ptr %1014, ptr %MEMORY, align 4
  br label %1015

1015:                                             ; preds = %1010
  %1016 = load i32, ptr %NEXT_PC, align 4
  store i32 %1016, ptr %PC, align 4
  %1017 = add i32 %1016, 1
  store i32 %1017, ptr %NEXT_PC, align 4
  %1018 = load ptr, ptr %MEMORY, align 4
  %1019 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1020 = load i32, ptr %1019, align 8
  %1021 = add i32 %1020, 4
  store i32 %1021, ptr %1019, align 8
  %1022 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1023 = load i32, ptr %1022, align 8
  %1024 = add i32 %1023, %1020
  %1025 = call noundef i32 @__remill_read_memory_32(ptr noundef %1018, i32 noundef %1024) #3
  store i32 %1025, ptr %EBP, align 4
  store ptr %1018, ptr %MEMORY, align 4
  br label %1026

1026:                                             ; preds = %1015
  %1027 = load i32, ptr %NEXT_PC, align 4
  store i32 %1027, ptr %PC, align 4
  %1028 = add i32 %1027, 3
  store i32 %1028, ptr %NEXT_PC, align 4
  %1029 = load ptr, ptr %MEMORY, align 4
  %1030 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1031 = load i32, ptr %1030, align 8
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1033 = load i32, ptr %1032, align 8
  %1034 = add i32 %1033, %1031
  %1035 = call noundef i32 @__remill_read_memory_32(ptr noundef %1029, i32 noundef %1034) #3
  %1036 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1035, ptr %1036, align 8
  store i32 %1035, ptr %NEXT_PC, align 4
  %1037 = load i32, ptr %1030, align 8
  %1038 = add i32 8, %1037
  store i32 %1038, ptr %1030, align 8
  store ptr %1029, ptr %MEMORY, align 4
  %1039 = load i32, ptr %NEXT_PC, align 4
  store i32 %1039, ptr %PC, align 4
  %1040 = load ptr, ptr %MEMORY, align 4
  %1041 = load i32, ptr %PC, align 4
  %1042 = tail call ptr @__remill_function_return(ptr %state, i32 %1041, ptr %1040)
  ret ptr %1042

1043:                                             ; preds = %832
  %1044 = load i32, ptr %NEXT_PC, align 4
  store i32 %1044, ptr %PC, align 4
  %1045 = add i32 %1044, 2
  store i32 %1045, ptr %NEXT_PC, align 4
  %1046 = load i32, ptr %NEXT_PC, align 4
  %1047 = sub i32 %1046, 15
  %1048 = load i32, ptr %NEXT_PC, align 4
  %1049 = load ptr, ptr %MEMORY, align 4
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1051 = load i8, ptr %1050, align 1
  store i8 %1051, ptr %BRANCH_TAKEN, align 1
  %1052 = icmp eq i8 %1051, 0
  %1053 = select i1 %1052, i32 %1048, i32 %1047
  store i32 %1053, ptr %NEXT_PC, align 4
  store ptr %1049, ptr %MEMORY, align 4
  %1054 = load i8, ptr %BRANCH_TAKEN, align 1
  %1055 = icmp eq i8 %1054, 1
  br i1 %1055, label %284, label %1056

1056:                                             ; preds = %1043
  %1057 = load i32, ptr %NEXT_PC, align 4
  store i32 %1057, ptr %PC, align 4
  %1058 = add i32 %1057, 2
  store i32 %1058, ptr %NEXT_PC, align 4
  %1059 = load i32, ptr %EDI, align 4
  %1060 = load ptr, ptr %MEMORY, align 4
  store i32 %1059, ptr %ECX, align 4
  store ptr %1060, ptr %MEMORY, align 4
  br label %1061

1061:                                             ; preds = %1056
  %1062 = load i32, ptr %NEXT_PC, align 4
  store i32 %1062, ptr %PC, align 4
  %1063 = add i32 %1062, 5
  store i32 %1063, ptr %NEXT_PC, align 4
  %1064 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EAX, align 4
  store ptr %1064, ptr %MEMORY, align 4
  br label %1065

1065:                                             ; preds = %1061
  %1066 = load i32, ptr %NEXT_PC, align 4
  store i32 %1066, ptr %PC, align 4
  %1067 = add i32 %1066, 2
  store i32 %1067, ptr %NEXT_PC, align 4
  %1068 = load i32, ptr %EAX, align 4
  %1069 = load i8, ptr %CL, align 1
  %1070 = zext i8 %1069 to i32
  %1071 = load ptr, ptr %MEMORY, align 4
  %1072 = and i32 %1070, 31
  switch i32 %1072, label %1078 [
    i32 0, label %1073
    i32 1, label %1074
  ]

1073:                                             ; preds = %1065
  store i32 %1068, ptr %EAX, align 4
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

1074:                                             ; preds = %1065
  %1075 = shl i32 %1068, 1
  %1076 = xor i32 %1075, %1068
  %1077 = icmp slt i32 %1076, 0
  br label %1084

1078:                                             ; preds = %1065
  %1079 = add nsw i32 %1072, -1
  %1080 = shl i32 %1068, %1079
  %1081 = call zeroext i8 @__remill_undefined_8() #4
  %1082 = icmp ne i8 %1081, 0
  %1083 = shl i32 %1080, 1
  br label %1084

1084:                                             ; preds = %1078, %1074
  %1085 = phi i32 [ %1068, %1074 ], [ %1080, %1078 ]
  %1086 = phi i1 [ %1077, %1074 ], [ %1082, %1078 ]
  %1087 = phi i32 [ %1075, %1074 ], [ %1083, %1078 ]
  store i32 %1087, ptr %EAX, align 4
  %1088 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1089 = lshr i32 %1085, 31
  %1090 = trunc nuw nsw i32 %1089 to i8
  store i8 %1090, ptr %1088, align 1
  %1091 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1092 = trunc i32 %1087 to i8
  %1093 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %1092)
  %1094 = and i8 %1093, 1
  %1095 = xor i8 %1094, 1
  store i8 %1095, ptr %1091, align 1
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1097 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1097, ptr %1096, align 1
  %1098 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1099 = icmp eq i32 %1087, 0
  %1100 = zext i1 %1099 to i8
  store i8 %1100, ptr %1098, align 1
  %1101 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1102 = lshr i32 %1087, 31
  %1103 = trunc nuw nsw i32 %1102 to i8
  store i8 %1103, ptr %1101, align 1
  %1104 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1105 = zext i1 %1086 to i8
  store i8 %1105, ptr %1104, align 1
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %1084, %1073
  store ptr %1071, ptr %MEMORY, align 4
  br label %1106

1106:                                             ; preds = %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %1107 = load i32, ptr %NEXT_PC, align 4
  store i32 %1107, ptr %PC, align 4
  %1108 = add i32 %1107, 3
  store i32 %1108, ptr %NEXT_PC, align 4
  %1109 = load i32, ptr %EBP, align 4
  %1110 = load i32, ptr %SSBASE, align 4
  %1111 = sub i32 %1109, 4
  %1112 = add i32 %1111, %1110
  %1113 = load ptr, ptr %MEMORY, align 4
  %1114 = call noundef i32 @__remill_read_memory_32(ptr noundef %1113, i32 noundef %1112) #3
  store i32 %1114, ptr %ECX, align 4
  store ptr %1113, ptr %MEMORY, align 4
  br label %1115

1115:                                             ; preds = %1106
  %1116 = load i32, ptr %NEXT_PC, align 4
  store i32 %1116, ptr %PC, align 4
  %1117 = add i32 %1116, 1
  store i32 %1117, ptr %NEXT_PC, align 4
  %1118 = load ptr, ptr %MEMORY, align 4
  %1119 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1120 = load i32, ptr %1119, align 8
  %1121 = add i32 %1120, 4
  store i32 %1121, ptr %1119, align 8
  %1122 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1123 = load i32, ptr %1122, align 8
  %1124 = add i32 %1123, %1120
  %1125 = call noundef i32 @__remill_read_memory_32(ptr noundef %1118, i32 noundef %1124) #3
  store i32 %1125, ptr %EDI, align 4
  store ptr %1118, ptr %MEMORY, align 4
  br label %1126

1126:                                             ; preds = %1115
  %1127 = load i32, ptr %NEXT_PC, align 4
  store i32 %1127, ptr %PC, align 4
  %1128 = add i32 %1127, 1
  store i32 %1128, ptr %NEXT_PC, align 4
  %1129 = load ptr, ptr %MEMORY, align 4
  %1130 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1131 = load i32, ptr %1130, align 8
  %1132 = add i32 %1131, 4
  store i32 %1132, ptr %1130, align 8
  %1133 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1134 = load i32, ptr %1133, align 8
  %1135 = add i32 %1134, %1131
  %1136 = call noundef i32 @__remill_read_memory_32(ptr noundef %1129, i32 noundef %1135) #3
  store i32 %1136, ptr %ESI, align 4
  store ptr %1129, ptr %MEMORY, align 4
  br label %1137

1137:                                             ; preds = %1126
  %1138 = load i32, ptr %NEXT_PC, align 4
  store i32 %1138, ptr %PC, align 4
  %1139 = add i32 %1138, 1
  store i32 %1139, ptr %NEXT_PC, align 4
  %1140 = load ptr, ptr %MEMORY, align 4
  %1141 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1142 = load i32, ptr %1141, align 8
  %1143 = add i32 %1142, 4
  store i32 %1143, ptr %1141, align 8
  %1144 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1145 = load i32, ptr %1144, align 8
  %1146 = add i32 %1145, %1142
  %1147 = call noundef i32 @__remill_read_memory_32(ptr noundef %1140, i32 noundef %1146) #3
  store i32 %1147, ptr %EBX, align 4
  store ptr %1140, ptr %MEMORY, align 4
  br label %1148

1148:                                             ; preds = %1137
  %1149 = load i32, ptr %NEXT_PC, align 4
  store i32 %1149, ptr %PC, align 4
  %1150 = add i32 %1149, 3
  store i32 %1150, ptr %NEXT_PC, align 4
  %1151 = load i32, ptr %ECX, align 4
  %1152 = load i32, ptr %DSBASE, align 4
  %1153 = add i32 %1151, 24
  %1154 = add i32 %1153, %1152
  %1155 = load i32, ptr %EAX, align 4
  %1156 = load ptr, ptr %MEMORY, align 4
  %1157 = call noundef i32 @__remill_read_memory_32(ptr noundef %1156, i32 noundef %1154) #3
  %1158 = and i32 %1157, %1155
  %1159 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1159, align 1
  %1160 = trunc i32 %1158 to i8
  %1161 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1160)
  %1162 = and i8 %1161, 1
  %1163 = xor i8 %1162, 1
  %1164 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1163, ptr %1164, align 1
  %1165 = icmp eq i32 %1158, 0
  %1166 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1165, i32 noundef %1157, i32 noundef %1155, i32 noundef %1158) #3
  %1167 = zext i1 %1166 to i8
  %1168 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1167, ptr %1168, align 1
  %1169 = icmp slt i32 %1158, 0
  %1170 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1169, i32 noundef %1157, i32 noundef %1155, i32 noundef %1158) #3
  %1171 = zext i1 %1170 to i8
  %1172 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1171, ptr %1172, align 1
  %1173 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1173, align 1
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1174, align 1
  %1175 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1175, ptr %1174, align 1
  store ptr %1156, ptr %MEMORY, align 4
  br label %1176

1176:                                             ; preds = %1148
  %1177 = load i32, ptr %NEXT_PC, align 4
  store i32 %1177, ptr %PC, align 4
  %1178 = add i32 %1177, 3
  store i32 %1178, ptr %NEXT_PC, align 4
  %1179 = load ptr, ptr %MEMORY, align 4
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1181 = load i8, ptr %1180, align 1
  %1182 = icmp eq i8 %1181, 0
  %1183 = zext i1 %1182 to i8
  store i8 %1183, ptr %AL, align 1
  store ptr %1179, ptr %MEMORY, align 4
  br label %1184

1184:                                             ; preds = %1176
  %1185 = load i32, ptr %NEXT_PC, align 4
  store i32 %1185, ptr %PC, align 4
  %1186 = add i32 %1185, 2
  store i32 %1186, ptr %NEXT_PC, align 4
  %1187 = load i32, ptr %EBP, align 4
  %1188 = load ptr, ptr %MEMORY, align 4
  store i32 %1187, ptr %ESP, align 4
  store ptr %1188, ptr %MEMORY, align 4
  br label %1189

1189:                                             ; preds = %1184
  %1190 = load i32, ptr %NEXT_PC, align 4
  store i32 %1190, ptr %PC, align 4
  %1191 = add i32 %1190, 1
  store i32 %1191, ptr %NEXT_PC, align 4
  %1192 = load ptr, ptr %MEMORY, align 4
  %1193 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1194 = load i32, ptr %1193, align 8
  %1195 = add i32 %1194, 4
  store i32 %1195, ptr %1193, align 8
  %1196 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1197 = load i32, ptr %1196, align 8
  %1198 = add i32 %1197, %1194
  %1199 = call noundef i32 @__remill_read_memory_32(ptr noundef %1192, i32 noundef %1198) #3
  store i32 %1199, ptr %EBP, align 4
  store ptr %1192, ptr %MEMORY, align 4
  br label %1200

1200:                                             ; preds = %1189
  %1201 = load i32, ptr %NEXT_PC, align 4
  store i32 %1201, ptr %PC, align 4
  %1202 = add i32 %1201, 3
  store i32 %1202, ptr %NEXT_PC, align 4
  %1203 = load ptr, ptr %MEMORY, align 4
  %1204 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1205 = load i32, ptr %1204, align 8
  %1206 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1207 = load i32, ptr %1206, align 8
  %1208 = add i32 %1207, %1205
  %1209 = call noundef i32 @__remill_read_memory_32(ptr noundef %1203, i32 noundef %1208) #3
  %1210 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1209, ptr %1210, align 8
  store i32 %1209, ptr %NEXT_PC, align 4
  %1211 = load i32, ptr %1204, align 8
  %1212 = add i32 8, %1211
  store i32 %1212, ptr %1204, align 8
  store ptr %1203, ptr %MEMORY, align 4
  %1213 = load i32, ptr %NEXT_PC, align 4
  store i32 %1213, ptr %PC, align 4
  %1214 = load ptr, ptr %MEMORY, align 4
  %1215 = load i32, ptr %PC, align 4
  %1216 = tail call ptr @__remill_function_return(ptr %state, i32 %1215, ptr %1214)
  ret ptr %1216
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
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
