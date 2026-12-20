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

define ptr @sub_40bfa0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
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
  %23 = sub i32 %21, 8
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 8
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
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
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 8, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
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
  %58 = load i32, ptr %EBX, align 4
  %59 = load ptr, ptr %MEMORY, align 4
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %61 = load i32, ptr %60, align 8
  %62 = add i32 %61, -4
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %64 = load i32, ptr %63, align 8
  %65 = add i32 %62, %64
  %66 = call noundef ptr @__remill_write_memory_32(ptr noundef %59, i32 noundef %65, i32 noundef %58) #3
  store i32 %62, ptr %60, align 8
  store ptr %66, ptr %MEMORY, align 4
  br label %67

67:                                               ; preds = %55
  %68 = load i32, ptr %NEXT_PC, align 4
  store i32 %68, ptr %PC, align 4
  %69 = add i32 %68, 1
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %ESI, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %73 = load i32, ptr %72, align 8
  %74 = add i32 %73, -4
  %75 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %76 = load i32, ptr %75, align 8
  %77 = add i32 %74, %76
  %78 = call noundef ptr @__remill_write_memory_32(ptr noundef %71, i32 noundef %77, i32 noundef %70) #3
  store i32 %74, ptr %72, align 8
  store ptr %78, ptr %MEMORY, align 4
  br label %79

79:                                               ; preds = %67
  %80 = load i32, ptr %NEXT_PC, align 4
  store i32 %80, ptr %PC, align 4
  %81 = add i32 %80, 1
  store i32 %81, ptr %NEXT_PC, align 4
  %82 = load i32, ptr %EDI, align 4
  %83 = load ptr, ptr %MEMORY, align 4
  %84 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %85 = load i32, ptr %84, align 8
  %86 = add i32 %85, -4
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %88 = load i32, ptr %87, align 8
  %89 = add i32 %86, %88
  %90 = call noundef ptr @__remill_write_memory_32(ptr noundef %83, i32 noundef %89, i32 noundef %82) #3
  store i32 %86, ptr %84, align 8
  store ptr %90, ptr %MEMORY, align 4
  br label %91

91:                                               ; preds = %79
  %92 = load i32, ptr %NEXT_PC, align 4
  store i32 %92, ptr %PC, align 4
  %93 = add i32 %92, 2
  store i32 %93, ptr %NEXT_PC, align 4
  %94 = load i32, ptr %ECX, align 4
  %95 = load ptr, ptr %MEMORY, align 4
  store i32 %94, ptr %EDI, align 4
  store ptr %95, ptr %MEMORY, align 4
  br label %96

96:                                               ; preds = %91
  %97 = load i32, ptr %NEXT_PC, align 4
  store i32 %97, ptr %PC, align 4
  %98 = add i32 %97, 3
  store i32 %98, ptr %NEXT_PC, align 4
  %99 = load i32, ptr %EBP, align 4
  %100 = load i32, ptr %SSBASE, align 4
  %101 = sub i32 %99, 8
  %102 = add i32 %101, %100
  %103 = load i32, ptr %EDI, align 4
  %104 = load ptr, ptr %MEMORY, align 4
  %105 = call noundef ptr @__remill_write_memory_32(ptr noundef %104, i32 noundef %102, i32 noundef %103) #3
  store ptr %105, ptr %MEMORY, align 4
  br label %106

106:                                              ; preds = %96
  %107 = load i32, ptr %NEXT_PC, align 4
  store i32 %107, ptr %PC, align 4
  %108 = add i32 %107, 4
  store i32 %108, ptr %NEXT_PC, align 4
  %109 = load i32, ptr %EDI, align 4
  %110 = load i32, ptr %DSBASE, align 4
  %111 = add i32 %109, 4
  %112 = add i32 %111, %110
  %113 = load ptr, ptr %MEMORY, align 4
  %114 = call noundef i32 @__remill_read_memory_32(ptr noundef %113, i32 noundef %112) #3
  %115 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %114, i32 noundef 0, i32 noundef %114) #3
  %116 = zext i1 %115 to i8
  %117 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %116, ptr %117, align 1
  %118 = trunc i32 %114 to i8
  %119 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %118)
  %120 = and i8 %119, 1
  %121 = xor i8 %120, 1
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %121, ptr %122, align 1
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %123, align 1
  %124 = icmp eq i32 %114, 0
  %125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %124, i32 noundef %114, i32 noundef 0, i32 noundef %114) #3
  %126 = zext i1 %125 to i8
  %127 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %126, ptr %127, align 1
  %128 = icmp slt i32 %114, 0
  %129 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %128, i32 noundef %114, i32 noundef 0, i32 noundef %114) #3
  %130 = zext i1 %129 to i8
  %131 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %130, ptr %131, align 1
  %132 = lshr i32 %114, 31
  %133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %114, i32 noundef 0, i32 noundef %114) #3
  %134 = zext i1 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %134, ptr %135, align 1
  store ptr %113, ptr %MEMORY, align 4
  br label %136

136:                                              ; preds = %106
  %137 = load i32, ptr %NEXT_PC, align 4
  store i32 %137, ptr %PC, align 4
  %138 = add i32 %137, 2
  store i32 %138, ptr %NEXT_PC, align 4
  %139 = load i32, ptr %NEXT_PC, align 4
  %140 = add i32 %139, 15
  %141 = load i32, ptr %NEXT_PC, align 4
  %142 = load ptr, ptr %MEMORY, align 4
  %143 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %144 = load i8, ptr %143, align 1
  %145 = icmp eq i8 %144, 0
  %146 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %145) #4
  %147 = zext i1 %146 to i8
  store i8 %147, ptr %BRANCH_TAKEN, align 1
  %148 = select i1 %146, i32 %140, i32 %141
  store i32 %148, ptr %NEXT_PC, align 4
  store ptr %142, ptr %MEMORY, align 4
  %149 = load i8, ptr %BRANCH_TAKEN, align 1
  %150 = icmp eq i8 %149, 1
  br i1 %150, label %151, label %159

151:                                              ; preds = %200, %136
  %152 = load i32, ptr %NEXT_PC, align 4
  store i32 %152, ptr %PC, align 4
  %153 = add i32 %152, 2
  store i32 %153, ptr %NEXT_PC, align 4
  %154 = load i32, ptr %EDI, align 4
  %155 = load i32, ptr %DSBASE, align 4
  %156 = add i32 %154, %155
  %157 = load ptr, ptr %MEMORY, align 4
  %158 = call noundef i32 @__remill_read_memory_32(ptr noundef %157, i32 noundef %156) #3
  store i32 %158, ptr %ESI, align 4
  store ptr %157, ptr %MEMORY, align 4
  br label %237

159:                                              ; preds = %136
  %160 = load i32, ptr %NEXT_PC, align 4
  store i32 %160, ptr %PC, align 4
  %161 = add i32 %160, 5
  store i32 %161, ptr %NEXT_PC, align 4
  %162 = load ptr, ptr %MEMORY, align 4
  %163 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %164 = load i32, ptr %163, align 8
  %165 = add i32 %164, -4
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %167 = load i32, ptr %166, align 8
  %168 = add i32 %165, %167
  %169 = call noundef ptr @__remill_write_memory_32(ptr noundef %162, i32 noundef %168, i32 noundef 11785584) #3
  store i32 %165, ptr %163, align 8
  store ptr %169, ptr %MEMORY, align 4
  br label %170

170:                                              ; preds = %159
  %171 = load i32, ptr %NEXT_PC, align 4
  store i32 %171, ptr %PC, align 4
  %172 = add i32 %171, 2
  store i32 %172, ptr %NEXT_PC, align 4
  %173 = load ptr, ptr %MEMORY, align 4
  %174 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %175 = load i32, ptr %174, align 8
  %176 = add i32 %175, -4
  %177 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %178 = load i32, ptr %177, align 8
  %179 = add i32 %176, %178
  %180 = call noundef ptr @__remill_write_memory_32(ptr noundef %173, i32 noundef %179, i32 noundef 16) #3
  store i32 %176, ptr %174, align 8
  store ptr %180, ptr %MEMORY, align 4
  br label %181

181:                                              ; preds = %170
  %182 = load i32, ptr %NEXT_PC, align 4
  store i32 %182, ptr %PC, align 4
  %183 = add i32 %182, 5
  store i32 %183, ptr %NEXT_PC, align 4
  %184 = load i32, ptr %NEXT_PC, align 4
  %185 = add i32 %184, 6417504
  %186 = load i32, ptr %NEXT_PC, align 4
  %187 = load ptr, ptr %MEMORY, align 4
  %188 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %189 = load i32, ptr %188, align 8
  %190 = add i32 %189, -4
  %191 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %192 = load i32, ptr %191, align 8
  %193 = add i32 %190, %192
  %194 = call noundef ptr @__remill_write_memory_32(ptr noundef %187, i32 noundef %193, i32 noundef %186) #3
  store i32 %190, ptr %188, align 8
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %185, ptr %195, align 8
  store i32 %185, ptr %NEXT_PC, align 4
  store i32 %186, ptr %RETURN_PC, align 4
  store ptr %194, ptr %MEMORY, align 4
  %196 = load ptr, ptr %MEMORY, align 4
  %197 = load i32, ptr %PC, align 4
  %198 = call ptr @sub_a2ac20(ptr %state, i32 %197, ptr %196)
  %199 = load i32, ptr %RETURN_PC, align 4
  store i32 %199, ptr %NEXT_PC, align 4
  br label %200

200:                                              ; preds = %181
  %201 = load i32, ptr %NEXT_PC, align 4
  store i32 %201, ptr %PC, align 4
  %202 = add i32 %201, 3
  store i32 %202, ptr %NEXT_PC, align 4
  %203 = load i32, ptr %ESP, align 4
  %204 = load ptr, ptr %MEMORY, align 4
  %205 = add i32 8, %203
  store i32 %205, ptr %ESP, align 4
  %206 = icmp ult i32 %205, %203
  %207 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %206, i32 noundef %203, i32 noundef 8, i32 noundef %205) #3
  %208 = zext i1 %207 to i8
  %209 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %208, ptr %209, align 1
  %210 = trunc i32 %205 to i8
  %211 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %210)
  %212 = and i8 %211, 1
  %213 = xor i8 %212, 1
  %214 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %213, ptr %214, align 1
  %215 = xor i32 %205, %203
  %216 = xor i32 %215, 8
  %217 = trunc i32 %216 to i8
  %218 = lshr i8 %217, 4
  %219 = and i8 %218, 1
  %220 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %219, ptr %220, align 1
  %221 = icmp eq i32 %205, 0
  %222 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %221, i32 noundef %203, i32 noundef 8, i32 noundef %205) #3
  %223 = zext i1 %222 to i8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %223, ptr %224, align 1
  %225 = icmp slt i32 %205, 0
  %226 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %225, i32 noundef %203, i32 noundef 8, i32 noundef %205) #3
  %227 = zext i1 %226 to i8
  %228 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %227, ptr %228, align 1
  %229 = lshr i32 %215, 31
  %230 = xor i32 %205, 8
  %231 = lshr i32 %230, 31
  %232 = add nuw nsw i32 %229, %231
  %233 = icmp eq i32 %232, 2
  %234 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %233, i32 noundef %203, i32 noundef 8, i32 noundef %205) #3
  %235 = zext i1 %234 to i8
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %235, ptr %236, align 1
  store ptr %204, ptr %MEMORY, align 4
  br label %151

237:                                              ; preds = %151
  %238 = load i32, ptr %NEXT_PC, align 4
  store i32 %238, ptr %PC, align 4
  %239 = add i32 %238, 2
  store i32 %239, ptr %NEXT_PC, align 4
  %240 = load i32, ptr %EBX, align 4
  %241 = load i32, ptr %EBX, align 4
  %242 = load ptr, ptr %MEMORY, align 4
  %243 = xor i32 %241, %240
  store i32 %243, ptr %EBX, align 4
  %244 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %244, align 1
  %245 = trunc i32 %243 to i8
  %246 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %245)
  %247 = and i8 %246, 1
  %248 = xor i8 %247, 1
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %248, ptr %249, align 1
  %250 = icmp eq i32 %240, %241
  %251 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %250, i32 noundef %240, i32 noundef %241, i32 noundef %243) #3
  %252 = zext i1 %251 to i8
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %252, ptr %253, align 1
  %254 = icmp slt i32 %243, 0
  %255 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %254, i32 noundef %240, i32 noundef %241, i32 noundef %243) #3
  %256 = zext i1 %255 to i8
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %256, ptr %257, align 1
  %258 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %258, align 1
  %259 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %259, align 1
  %260 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %260, ptr %259, align 1
  store ptr %242, ptr %MEMORY, align 4
  br label %261

261:                                              ; preds = %237
  %262 = load i32, ptr %NEXT_PC, align 4
  store i32 %262, ptr %PC, align 4
  %263 = add i32 %262, 6
  store i32 %263, ptr %NEXT_PC, align 4
  %264 = load i32, ptr %ESI, align 4
  %265 = load i32, ptr %DSBASE, align 4
  %266 = add i32 %264, 136
  %267 = add i32 %266, %265
  %268 = load ptr, ptr %MEMORY, align 4
  %269 = call noundef i32 @__remill_read_memory_32(ptr noundef %268, i32 noundef %267) #3
  store i32 %269, ptr %EAX, align 4
  store ptr %268, ptr %MEMORY, align 4
  br label %270

270:                                              ; preds = %261
  %271 = load i32, ptr %NEXT_PC, align 4
  store i32 %271, ptr %PC, align 4
  %272 = add i32 %271, 3
  store i32 %272, ptr %NEXT_PC, align 4
  %273 = load i32, ptr %EBP, align 4
  %274 = load i32, ptr %SSBASE, align 4
  %275 = sub i32 %273, 4
  %276 = add i32 %275, %274
  %277 = load i32, ptr %EAX, align 4
  %278 = load ptr, ptr %MEMORY, align 4
  %279 = call noundef ptr @__remill_write_memory_32(ptr noundef %278, i32 noundef %276, i32 noundef %277) #3
  store ptr %279, ptr %MEMORY, align 4
  br label %280

280:                                              ; preds = %270
  %281 = load i32, ptr %NEXT_PC, align 4
  store i32 %281, ptr %PC, align 4
  %282 = add i32 %281, 2
  store i32 %282, ptr %NEXT_PC, align 4
  %283 = load i32, ptr %EAX, align 4
  %284 = load i32, ptr %EAX, align 4
  %285 = load ptr, ptr %MEMORY, align 4
  %286 = and i32 %284, %283
  %287 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %287, align 1
  %288 = trunc i32 %286 to i8
  %289 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %288)
  %290 = and i8 %289, 1
  %291 = xor i8 %290, 1
  %292 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %291, ptr %292, align 1
  %293 = icmp eq i32 %286, 0
  %294 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %293, i32 noundef %283, i32 noundef %284, i32 noundef %286) #3
  %295 = zext i1 %294 to i8
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %295, ptr %296, align 1
  %297 = icmp slt i32 %286, 0
  %298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %297, i32 noundef %283, i32 noundef %284, i32 noundef %286) #3
  %299 = zext i1 %298 to i8
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %299, ptr %300, align 1
  %301 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %301, align 1
  %302 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %302, align 1
  %303 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %303, ptr %302, align 1
  store ptr %285, ptr %MEMORY, align 4
  br label %304

304:                                              ; preds = %280
  %305 = load i32, ptr %NEXT_PC, align 4
  store i32 %305, ptr %PC, align 4
  %306 = add i32 %305, 2
  store i32 %306, ptr %NEXT_PC, align 4
  %307 = load i32, ptr %NEXT_PC, align 4
  %308 = add i32 %307, 78
  %309 = load i32, ptr %NEXT_PC, align 4
  %310 = load ptr, ptr %MEMORY, align 4
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %312 = load i8, ptr %311, align 1
  %313 = icmp ne i8 %312, 0
  %314 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %313) #4
  %315 = zext i1 %314 to i8
  store i8 %315, ptr %BRANCH_TAKEN, align 1
  %316 = select i1 %314, i32 %308, i32 %309
  store i32 %316, ptr %NEXT_PC, align 4
  store ptr %310, ptr %MEMORY, align 4
  %317 = load i8, ptr %BRANCH_TAKEN, align 1
  %318 = icmp eq i8 %317, 1
  br i1 %318, label %319, label %343

319:                                              ; preds = %999, %304
  %320 = load i32, ptr %NEXT_PC, align 4
  store i32 %320, ptr %PC, align 4
  %321 = add i32 %320, 2
  store i32 %321, ptr %NEXT_PC, align 4
  %322 = load i32, ptr %EAX, align 4
  %323 = load i32, ptr %EAX, align 4
  %324 = load ptr, ptr %MEMORY, align 4
  %325 = xor i32 %323, %322
  store i32 %325, ptr %EAX, align 4
  %326 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %326, align 1
  %327 = trunc i32 %325 to i8
  %328 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %327)
  %329 = and i8 %328, 1
  %330 = xor i8 %329, 1
  %331 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %330, ptr %331, align 1
  %332 = icmp eq i32 %322, %323
  %333 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %332, i32 noundef %322, i32 noundef %323, i32 noundef %325) #3
  %334 = zext i1 %333 to i8
  %335 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %334, ptr %335, align 1
  %336 = icmp slt i32 %325, 0
  %337 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %336, i32 noundef %322, i32 noundef %323, i32 noundef %325) #3
  %338 = zext i1 %337 to i8
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %338, ptr %339, align 1
  %340 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %340, align 1
  %341 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %341, align 1
  %342 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %342, ptr %341, align 1
  store ptr %324, ptr %MEMORY, align 4
  br label %1014

343:                                              ; preds = %304
  %344 = load i32, ptr %NEXT_PC, align 4
  store i32 %344, ptr %PC, align 4
  %345 = add i32 %344, 6
  store i32 %345, ptr %NEXT_PC, align 4
  %346 = load i32, ptr %ESI, align 4
  %347 = load i32, ptr %DSBASE, align 4
  %348 = add i32 %346, 132
  %349 = add i32 %348, %347
  %350 = load ptr, ptr %MEMORY, align 4
  %351 = call noundef i32 @__remill_read_memory_32(ptr noundef %350, i32 noundef %349) #3
  store i32 %351, ptr %ESI, align 4
  store ptr %350, ptr %MEMORY, align 4
  br label %352

352:                                              ; preds = %343
  %353 = load i32, ptr %NEXT_PC, align 4
  store i32 %353, ptr %PC, align 4
  %354 = add i32 %353, 6
  store i32 %354, ptr %NEXT_PC, align 4
  %355 = load i32, ptr %EAX, align 4
  %356 = load i32, ptr %EAX, align 4
  %357 = load i32, ptr %DSBASE, align 4
  %358 = mul i32 %356, 1
  %359 = add i32 %355, %358
  %360 = add i32 %359, %357
  %361 = load ptr, ptr %MEMORY, align 4
  store ptr %361, ptr %MEMORY, align 4
  br label %362

362:                                              ; preds = %999, %352
  %363 = load i32, ptr %NEXT_PC, align 4
  store i32 %363, ptr %PC, align 4
  %364 = add i32 %363, 4
  store i32 %364, ptr %NEXT_PC, align 4
  %365 = load i32, ptr %ESI, align 4
  %366 = load i32, ptr %DSBASE, align 4
  %367 = add i32 %365, 20
  %368 = add i32 %367, %366
  %369 = load ptr, ptr %MEMORY, align 4
  %370 = call noundef i32 @__remill_read_memory_32(ptr noundef %369, i32 noundef %368) #3
  %371 = sub i32 %370, 16
  %372 = icmp ult i32 %370, 16
  %373 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %372, i32 noundef %370, i32 noundef 16, i32 noundef %371) #3
  %374 = zext i1 %373 to i8
  %375 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %374, ptr %375, align 1
  %376 = trunc i32 %371 to i8
  %377 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %376)
  %378 = and i8 %377, 1
  %379 = xor i8 %378, 1
  %380 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %379, ptr %380, align 1
  %381 = xor i32 %371, %370
  %382 = xor i32 %381, 16
  %383 = trunc i32 %382 to i8
  %384 = lshr i8 %383, 4
  %385 = and i8 %384, 1
  %386 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %385, ptr %386, align 1
  %387 = icmp eq i32 %370, 16
  %388 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %387, i32 noundef %370, i32 noundef 16, i32 noundef %371) #3
  %389 = zext i1 %388 to i8
  %390 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %389, ptr %390, align 1
  %391 = icmp slt i32 %371, 0
  %392 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %391, i32 noundef %370, i32 noundef 16, i32 noundef %371) #3
  %393 = zext i1 %392 to i8
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %393, ptr %394, align 1
  %395 = xor i32 %370, 16
  %396 = lshr i32 %395, 31
  %397 = lshr i32 %381, 31
  %398 = add nuw nsw i32 %397, %396
  %399 = icmp eq i32 %398, 2
  %400 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %399, i32 noundef %370, i32 noundef 16, i32 noundef %371) #3
  %401 = zext i1 %400 to i8
  %402 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %401, ptr %402, align 1
  store ptr %369, ptr %MEMORY, align 4
  br label %403

403:                                              ; preds = %362
  %404 = load i32, ptr %NEXT_PC, align 4
  store i32 %404, ptr %PC, align 4
  %405 = add i32 %404, 2
  store i32 %405, ptr %NEXT_PC, align 4
  %406 = load i32, ptr %ESI, align 4
  %407 = load ptr, ptr %MEMORY, align 4
  store i32 %406, ptr %EAX, align 4
  store ptr %407, ptr %MEMORY, align 4
  br label %408

408:                                              ; preds = %403
  %409 = load i32, ptr %NEXT_PC, align 4
  store i32 %409, ptr %PC, align 4
  %410 = add i32 %409, 2
  store i32 %410, ptr %NEXT_PC, align 4
  %411 = load i32, ptr %NEXT_PC, align 4
  %412 = add i32 %411, 2
  %413 = load i32, ptr %NEXT_PC, align 4
  %414 = load ptr, ptr %MEMORY, align 4
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %416 = load i8, ptr %415, align 1
  %417 = icmp ne i8 %416, 0
  %418 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %417) #4
  %419 = zext i1 %418 to i8
  store i8 %419, ptr %BRANCH_TAKEN, align 1
  %420 = select i1 %418, i32 %412, i32 %413
  store i32 %420, ptr %NEXT_PC, align 4
  store ptr %414, ptr %MEMORY, align 4
  %421 = load i8, ptr %BRANCH_TAKEN, align 1
  %422 = icmp eq i8 %421, 1
  br i1 %422, label %423, label %432

423:                                              ; preds = %432, %408
  %424 = load i32, ptr %NEXT_PC, align 4
  store i32 %424, ptr %PC, align 4
  %425 = add i32 %424, 3
  store i32 %425, ptr %NEXT_PC, align 4
  %426 = load i32, ptr %EBP, align 4
  %427 = load i32, ptr %SSBASE, align 4
  %428 = add i32 %426, 8
  %429 = add i32 %428, %427
  %430 = load ptr, ptr %MEMORY, align 4
  %431 = call noundef i32 @__remill_read_memory_32(ptr noundef %430, i32 noundef %429) #3
  store i32 %431, ptr %ECX, align 4
  store ptr %430, ptr %MEMORY, align 4
  br label %440

432:                                              ; preds = %408
  %433 = load i32, ptr %NEXT_PC, align 4
  store i32 %433, ptr %PC, align 4
  %434 = add i32 %433, 2
  store i32 %434, ptr %NEXT_PC, align 4
  %435 = load i32, ptr %ESI, align 4
  %436 = load i32, ptr %DSBASE, align 4
  %437 = add i32 %435, %436
  %438 = load ptr, ptr %MEMORY, align 4
  %439 = call noundef i32 @__remill_read_memory_32(ptr noundef %438, i32 noundef %437) #3
  store i32 %439, ptr %EAX, align 4
  store ptr %438, ptr %MEMORY, align 4
  br label %423

440:                                              ; preds = %423
  %441 = load i32, ptr %NEXT_PC, align 4
  store i32 %441, ptr %PC, align 4
  %442 = add i32 %441, 3
  store i32 %442, ptr %NEXT_PC, align 4
  %443 = load i32, ptr %EAX, align 4
  %444 = load i32, ptr %DSBASE, align 4
  %445 = add i32 %443, %444
  %446 = load ptr, ptr %MEMORY, align 4
  store ptr %446, ptr %MEMORY, align 4
  br label %447

447:                                              ; preds = %797, %440
  %448 = load i32, ptr %NEXT_PC, align 4
  store i32 %448, ptr %PC, align 4
  %449 = add i32 %448, 2
  store i32 %449, ptr %NEXT_PC, align 4
  %450 = load i32, ptr %EAX, align 4
  %451 = load i32, ptr %DSBASE, align 4
  %452 = add i32 %450, %451
  %453 = load ptr, ptr %MEMORY, align 4
  %454 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %453, i32 noundef %452) #3
  store i8 %454, ptr %DL, align 1
  store ptr %453, ptr %MEMORY, align 4
  br label %455

455:                                              ; preds = %447
  %456 = load i32, ptr %NEXT_PC, align 4
  store i32 %456, ptr %PC, align 4
  %457 = add i32 %456, 2
  store i32 %457, ptr %NEXT_PC, align 4
  %458 = load i8, ptr %DL, align 1
  %459 = zext i8 %458 to i32
  %460 = load i32, ptr %ECX, align 4
  %461 = load i32, ptr %DSBASE, align 4
  %462 = add i32 %460, %461
  %463 = load ptr, ptr %MEMORY, align 4
  %464 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %463, i32 noundef %462) #3
  %465 = sub i8 %458, %464
  %466 = and i32 %459, 255
  %467 = zext i8 %464 to i32
  %468 = icmp ugt i8 %464, %458
  %469 = zext i8 %465 to i32
  %470 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %468, i32 noundef %466, i32 noundef %467, i32 noundef %469) #3
  %471 = zext i1 %470 to i8
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %471, ptr %472, align 1
  %473 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %465)
  %474 = and i8 %473, 1
  %475 = xor i8 %474, 1
  %476 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %475, ptr %476, align 1
  %477 = xor i8 %465, %458
  %478 = xor i8 %477, %464
  %479 = lshr i8 %478, 4
  %480 = and i8 %479, 1
  %481 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %480, ptr %481, align 1
  %482 = icmp eq i8 %464, %458
  %483 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %482, i32 noundef %466, i32 noundef %467, i32 noundef %469) #3
  %484 = zext i1 %483 to i8
  %485 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %484, ptr %485, align 1
  %486 = icmp slt i8 %465, 0
  %487 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %486, i32 noundef %466, i32 noundef %467, i32 noundef %469) #3
  %488 = zext i1 %487 to i8
  %489 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %488, ptr %489, align 1
  %490 = xor i8 %464, %458
  %491 = lshr i8 %490, 7
  %492 = lshr i8 %477, 7
  %493 = add nuw nsw i8 %492, %491
  %494 = icmp eq i8 %493, 2
  %495 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %494, i32 noundef %466, i32 noundef %467, i32 noundef %469) #3
  %496 = zext i1 %495 to i8
  %497 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %496, ptr %497, align 1
  store ptr %463, ptr %MEMORY, align 4
  br label %498

498:                                              ; preds = %455
  %499 = load i32, ptr %NEXT_PC, align 4
  store i32 %499, ptr %PC, align 4
  %500 = add i32 %499, 2
  store i32 %500, ptr %NEXT_PC, align 4
  %501 = load i32, ptr %NEXT_PC, align 4
  %502 = add i32 %501, 26
  %503 = load i32, ptr %NEXT_PC, align 4
  %504 = load ptr, ptr %MEMORY, align 4
  %505 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %506 = load i8, ptr %505, align 1
  %507 = icmp eq i8 %506, 0
  %508 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %507) #4
  %509 = zext i1 %508 to i8
  store i8 %509, ptr %BRANCH_TAKEN, align 1
  %510 = select i1 %508, i32 %502, i32 %503
  store i32 %510, ptr %NEXT_PC, align 4
  store ptr %504, ptr %MEMORY, align 4
  %511 = load i8, ptr %BRANCH_TAKEN, align 1
  %512 = icmp eq i8 %511, 1
  br i1 %512, label %513, label %558

513:                                              ; preds = %679, %498
  %514 = load i32, ptr %NEXT_PC, align 4
  store i32 %514, ptr %PC, align 4
  %515 = add i32 %514, 2
  store i32 %515, ptr %NEXT_PC, align 4
  %516 = load i32, ptr %EAX, align 4
  %517 = load i32, ptr %EAX, align 4
  %518 = load ptr, ptr %MEMORY, align 4
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %520 = load i8, ptr %519, align 1
  %521 = zext i8 %520 to i32
  %522 = sub i32 %516, %517
  %523 = sub i32 %522, %521
  store i32 %523, ptr %EAX, align 4
  %524 = icmp ult i32 %516, %517
  %525 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %524, i32 noundef %516, i32 noundef %517, i32 noundef %522) #3
  br i1 %525, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %526

526:                                              ; preds = %513
  %527 = icmp ult i32 %522, %521
  %528 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %527, i32 noundef %522, i32 noundef range(i32 0, 256) %521, i32 noundef %523) #3
  %529 = zext i1 %528 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %526, %513
  %530 = phi i8 [ 1, %513 ], [ %529, %526 ]
  store i8 %530, ptr %519, align 1
  %531 = trunc i32 %523 to i8
  %532 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %531)
  %533 = and i8 %532, 1
  %534 = xor i8 %533, 1
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %534, ptr %535, align 1
  %536 = xor i32 %523, %516
  %537 = xor i32 %536, %517
  %538 = trunc i32 %537 to i8
  %539 = lshr i8 %538, 4
  %540 = and i8 %539, 1
  %541 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %540, ptr %541, align 1
  %542 = icmp eq i32 %522, %521
  %543 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %542, i32 noundef %516, i32 noundef %517, i32 noundef %523) #3
  %544 = zext i1 %543 to i8
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %544, ptr %545, align 1
  %546 = icmp slt i32 %523, 0
  %547 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %546, i32 noundef %516, i32 noundef %517, i32 noundef %523) #3
  %548 = zext i1 %547 to i8
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %548, ptr %549, align 1
  %550 = xor i32 %517, %516
  %551 = lshr i32 %550, 31
  %552 = lshr i32 %536, 31
  %553 = add nuw nsw i32 %552, %551
  %554 = icmp eq i32 %553, 2
  %555 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %554, i32 noundef %516, i32 noundef %517, i32 noundef %523) #3
  %556 = zext i1 %555 to i8
  %557 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %556, ptr %557, align 1
  store ptr %518, ptr %MEMORY, align 4
  br label %843

558:                                              ; preds = %498
  %559 = load i32, ptr %NEXT_PC, align 4
  store i32 %559, ptr %PC, align 4
  %560 = add i32 %559, 2
  store i32 %560, ptr %NEXT_PC, align 4
  %561 = load i8, ptr %DL, align 1
  %562 = zext i8 %561 to i32
  %563 = load i8, ptr %DL, align 1
  %564 = zext i8 %563 to i32
  %565 = load ptr, ptr %MEMORY, align 4
  %566 = and i32 %564, %562
  %567 = trunc i32 %566 to i8
  %568 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %568, align 1
  %569 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %567)
  %570 = and i8 %569, 1
  %571 = xor i8 %570, 1
  %572 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %571, ptr %572, align 1
  %573 = and i32 %566, 255
  %574 = icmp eq i8 %567, 0
  %575 = and i32 %562, 255
  %576 = and i32 %564, 255
  %577 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %574, i32 noundef %575, i32 noundef %576, i32 noundef %573) #3
  %578 = zext i1 %577 to i8
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %578, ptr %579, align 1
  %580 = icmp slt i8 %567, 0
  %581 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %580, i32 noundef %575, i32 noundef %576, i32 noundef %573) #3
  %582 = zext i1 %581 to i8
  %583 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %582, ptr %583, align 1
  %584 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %584, align 1
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %585, align 1
  %586 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %586, ptr %585, align 1
  store ptr %565, ptr %MEMORY, align 4
  br label %587

587:                                              ; preds = %558
  %588 = load i32, ptr %NEXT_PC, align 4
  store i32 %588, ptr %PC, align 4
  %589 = add i32 %588, 2
  store i32 %589, ptr %NEXT_PC, align 4
  %590 = load i32, ptr %NEXT_PC, align 4
  %591 = add i32 %590, 18
  %592 = load i32, ptr %NEXT_PC, align 4
  %593 = load ptr, ptr %MEMORY, align 4
  %594 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %595 = load i8, ptr %594, align 1
  %596 = icmp ne i8 %595, 0
  %597 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %596) #4
  %598 = zext i1 %597 to i8
  store i8 %598, ptr %BRANCH_TAKEN, align 1
  %599 = select i1 %597, i32 %591, i32 %592
  store i32 %599, ptr %NEXT_PC, align 4
  store ptr %593, ptr %MEMORY, align 4
  %600 = load i8, ptr %BRANCH_TAKEN, align 1
  %601 = icmp eq i8 %600, 1
  br i1 %601, label %602, label %626

602:                                              ; preds = %797, %587
  %603 = load i32, ptr %NEXT_PC, align 4
  store i32 %603, ptr %PC, align 4
  %604 = add i32 %603, 2
  store i32 %604, ptr %NEXT_PC, align 4
  %605 = load i32, ptr %EAX, align 4
  %606 = load i32, ptr %EAX, align 4
  %607 = load ptr, ptr %MEMORY, align 4
  %608 = xor i32 %606, %605
  store i32 %608, ptr %EAX, align 4
  %609 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %609, align 1
  %610 = trunc i32 %608 to i8
  %611 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %610)
  %612 = and i8 %611, 1
  %613 = xor i8 %612, 1
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %613, ptr %614, align 1
  %615 = icmp eq i32 %605, %606
  %616 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %615, i32 noundef %605, i32 noundef %606, i32 noundef %608) #3
  %617 = zext i1 %616 to i8
  %618 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %617, ptr %618, align 1
  %619 = icmp slt i32 %608, 0
  %620 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %619, i32 noundef %605, i32 noundef %606, i32 noundef %608) #3
  %621 = zext i1 %620 to i8
  %622 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %621, ptr %622, align 1
  %623 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %623, align 1
  %624 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %624, align 1
  %625 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %625, ptr %624, align 1
  store ptr %607, ptr %MEMORY, align 4
  br label %812

626:                                              ; preds = %587
  %627 = load i32, ptr %NEXT_PC, align 4
  store i32 %627, ptr %PC, align 4
  %628 = add i32 %627, 3
  store i32 %628, ptr %NEXT_PC, align 4
  %629 = load i32, ptr %EAX, align 4
  %630 = load i32, ptr %DSBASE, align 4
  %631 = add i32 %629, 1
  %632 = add i32 %631, %630
  %633 = load ptr, ptr %MEMORY, align 4
  %634 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %633, i32 noundef %632) #3
  store i8 %634, ptr %DL, align 1
  store ptr %633, ptr %MEMORY, align 4
  br label %635

635:                                              ; preds = %626
  %636 = load i32, ptr %NEXT_PC, align 4
  store i32 %636, ptr %PC, align 4
  %637 = add i32 %636, 3
  store i32 %637, ptr %NEXT_PC, align 4
  %638 = load i8, ptr %DL, align 1
  %639 = zext i8 %638 to i32
  %640 = load i32, ptr %ECX, align 4
  %641 = load i32, ptr %DSBASE, align 4
  %642 = add i32 %640, 1
  %643 = add i32 %642, %641
  %644 = load ptr, ptr %MEMORY, align 4
  %645 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %644, i32 noundef %643) #3
  %646 = sub i8 %638, %645
  %647 = and i32 %639, 255
  %648 = zext i8 %645 to i32
  %649 = icmp ugt i8 %645, %638
  %650 = zext i8 %646 to i32
  %651 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %649, i32 noundef %647, i32 noundef %648, i32 noundef %650) #3
  %652 = zext i1 %651 to i8
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %652, ptr %653, align 1
  %654 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %646)
  %655 = and i8 %654, 1
  %656 = xor i8 %655, 1
  %657 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %656, ptr %657, align 1
  %658 = xor i8 %646, %638
  %659 = xor i8 %658, %645
  %660 = lshr i8 %659, 4
  %661 = and i8 %660, 1
  %662 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %661, ptr %662, align 1
  %663 = icmp eq i8 %645, %638
  %664 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %663, i32 noundef %647, i32 noundef %648, i32 noundef %650) #3
  %665 = zext i1 %664 to i8
  %666 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %665, ptr %666, align 1
  %667 = icmp slt i8 %646, 0
  %668 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %667, i32 noundef %647, i32 noundef %648, i32 noundef %650) #3
  %669 = zext i1 %668 to i8
  %670 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %669, ptr %670, align 1
  %671 = xor i8 %645, %638
  %672 = lshr i8 %671, 7
  %673 = lshr i8 %658, 7
  %674 = add nuw nsw i8 %673, %672
  %675 = icmp eq i8 %674, 2
  %676 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %675, i32 noundef %647, i32 noundef %648, i32 noundef %650) #3
  %677 = zext i1 %676 to i8
  %678 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %677, ptr %678, align 1
  store ptr %644, ptr %MEMORY, align 4
  br label %679

679:                                              ; preds = %635
  %680 = load i32, ptr %NEXT_PC, align 4
  store i32 %680, ptr %PC, align 4
  %681 = add i32 %680, 2
  store i32 %681, ptr %NEXT_PC, align 4
  %682 = load i32, ptr %NEXT_PC, align 4
  %683 = add i32 %682, 14
  %684 = load i32, ptr %NEXT_PC, align 4
  %685 = load ptr, ptr %MEMORY, align 4
  %686 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %687 = load i8, ptr %686, align 1
  %688 = icmp eq i8 %687, 0
  %689 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %688) #4
  %690 = zext i1 %689 to i8
  store i8 %690, ptr %BRANCH_TAKEN, align 1
  %691 = select i1 %689, i32 %683, i32 %684
  store i32 %691, ptr %NEXT_PC, align 4
  store ptr %685, ptr %MEMORY, align 4
  %692 = load i8, ptr %BRANCH_TAKEN, align 1
  %693 = icmp eq i8 %692, 1
  br i1 %693, label %513, label %694

694:                                              ; preds = %679
  %695 = load i32, ptr %NEXT_PC, align 4
  store i32 %695, ptr %PC, align 4
  %696 = add i32 %695, 3
  store i32 %696, ptr %NEXT_PC, align 4
  %697 = load i32, ptr %EAX, align 4
  %698 = load ptr, ptr %MEMORY, align 4
  %699 = add i32 2, %697
  store i32 %699, ptr %EAX, align 4
  %700 = icmp ult i32 %699, %697
  %701 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %700, i32 noundef %697, i32 noundef 2, i32 noundef %699) #3
  %702 = zext i1 %701 to i8
  %703 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %702, ptr %703, align 1
  %704 = trunc i32 %699 to i8
  %705 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %704)
  %706 = and i8 %705, 1
  %707 = xor i8 %706, 1
  %708 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %707, ptr %708, align 1
  %709 = xor i32 %699, %697
  %710 = xor i32 %709, 2
  %711 = trunc i32 %710 to i8
  %712 = lshr i8 %711, 4
  %713 = and i8 %712, 1
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %713, ptr %714, align 1
  %715 = icmp eq i32 %699, 0
  %716 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %715, i32 noundef %697, i32 noundef 2, i32 noundef %699) #3
  %717 = zext i1 %716 to i8
  %718 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %717, ptr %718, align 1
  %719 = icmp slt i32 %699, 0
  %720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %719, i32 noundef %697, i32 noundef 2, i32 noundef %699) #3
  %721 = zext i1 %720 to i8
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %721, ptr %722, align 1
  %723 = lshr i32 %709, 31
  %724 = xor i32 %699, 2
  %725 = lshr i32 %724, 31
  %726 = add nuw nsw i32 %723, %725
  %727 = icmp eq i32 %726, 2
  %728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %727, i32 noundef %697, i32 noundef 2, i32 noundef %699) #3
  %729 = zext i1 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %729, ptr %730, align 1
  store ptr %698, ptr %MEMORY, align 4
  br label %731

731:                                              ; preds = %694
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 3
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %ECX, align 4
  %735 = load ptr, ptr %MEMORY, align 4
  %736 = add i32 2, %734
  store i32 %736, ptr %ECX, align 4
  %737 = icmp ult i32 %736, %734
  %738 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %737, i32 noundef %734, i32 noundef 2, i32 noundef %736) #3
  %739 = zext i1 %738 to i8
  %740 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %739, ptr %740, align 1
  %741 = trunc i32 %736 to i8
  %742 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %741)
  %743 = and i8 %742, 1
  %744 = xor i8 %743, 1
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %744, ptr %745, align 1
  %746 = xor i32 %736, %734
  %747 = xor i32 %746, 2
  %748 = trunc i32 %747 to i8
  %749 = lshr i8 %748, 4
  %750 = and i8 %749, 1
  %751 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %750, ptr %751, align 1
  %752 = icmp eq i32 %736, 0
  %753 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %752, i32 noundef %734, i32 noundef 2, i32 noundef %736) #3
  %754 = zext i1 %753 to i8
  %755 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %754, ptr %755, align 1
  %756 = icmp slt i32 %736, 0
  %757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %756, i32 noundef %734, i32 noundef 2, i32 noundef %736) #3
  %758 = zext i1 %757 to i8
  %759 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %758, ptr %759, align 1
  %760 = lshr i32 %746, 31
  %761 = xor i32 %736, 2
  %762 = lshr i32 %761, 31
  %763 = add nuw nsw i32 %760, %762
  %764 = icmp eq i32 %763, 2
  %765 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %764, i32 noundef %734, i32 noundef 2, i32 noundef %736) #3
  %766 = zext i1 %765 to i8
  %767 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %766, ptr %767, align 1
  store ptr %735, ptr %MEMORY, align 4
  br label %768

768:                                              ; preds = %731
  %769 = load i32, ptr %NEXT_PC, align 4
  store i32 %769, ptr %PC, align 4
  %770 = add i32 %769, 2
  store i32 %770, ptr %NEXT_PC, align 4
  %771 = load i8, ptr %DL, align 1
  %772 = zext i8 %771 to i32
  %773 = load i8, ptr %DL, align 1
  %774 = zext i8 %773 to i32
  %775 = load ptr, ptr %MEMORY, align 4
  %776 = and i32 %774, %772
  %777 = trunc i32 %776 to i8
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %778, align 1
  %779 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %777)
  %780 = and i8 %779, 1
  %781 = xor i8 %780, 1
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %781, ptr %782, align 1
  %783 = and i32 %776, 255
  %784 = icmp eq i8 %777, 0
  %785 = and i32 %772, 255
  %786 = and i32 %774, 255
  %787 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %784, i32 noundef %785, i32 noundef %786, i32 noundef %783) #3
  %788 = zext i1 %787 to i8
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %788, ptr %789, align 1
  %790 = icmp slt i8 %777, 0
  %791 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %790, i32 noundef %785, i32 noundef %786, i32 noundef %783) #3
  %792 = zext i1 %791 to i8
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %792, ptr %793, align 1
  %794 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %794, align 1
  %795 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %795, align 1
  %796 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %796, ptr %795, align 1
  store ptr %775, ptr %MEMORY, align 4
  br label %797

797:                                              ; preds = %768
  %798 = load i32, ptr %NEXT_PC, align 4
  store i32 %798, ptr %PC, align 4
  %799 = add i32 %798, 2
  store i32 %799, ptr %NEXT_PC, align 4
  %800 = load i32, ptr %NEXT_PC, align 4
  %801 = sub i32 %800, 28
  %802 = load i32, ptr %NEXT_PC, align 4
  %803 = load ptr, ptr %MEMORY, align 4
  %804 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %805 = load i8, ptr %804, align 1
  %806 = icmp eq i8 %805, 0
  %807 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %806) #4
  %808 = zext i1 %807 to i8
  store i8 %808, ptr %BRANCH_TAKEN, align 1
  %809 = select i1 %807, i32 %801, i32 %802
  store i32 %809, ptr %NEXT_PC, align 4
  store ptr %803, ptr %MEMORY, align 4
  %810 = load i8, ptr %BRANCH_TAKEN, align 1
  %811 = icmp eq i8 %810, 1
  br i1 %811, label %447, label %602

812:                                              ; preds = %602
  %813 = load i32, ptr %NEXT_PC, align 4
  store i32 %813, ptr %PC, align 4
  %814 = add i32 %813, 2
  store i32 %814, ptr %NEXT_PC, align 4
  %815 = load i32, ptr %NEXT_PC, align 4
  %816 = add i32 %815, 5
  %817 = load ptr, ptr %MEMORY, align 4
  %818 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %816, ptr %818, align 8
  store i32 %816, ptr %NEXT_PC, align 4
  store ptr %817, ptr %MEMORY, align 4
  br label %819

819:                                              ; preds = %843, %812
  %820 = load i32, ptr %NEXT_PC, align 4
  store i32 %820, ptr %PC, align 4
  %821 = add i32 %820, 2
  store i32 %821, ptr %NEXT_PC, align 4
  %822 = load i32, ptr %EAX, align 4
  %823 = load i32, ptr %EAX, align 4
  %824 = load ptr, ptr %MEMORY, align 4
  %825 = and i32 %823, %822
  %826 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %826, align 1
  %827 = trunc i32 %825 to i8
  %828 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %827)
  %829 = and i8 %828, 1
  %830 = xor i8 %829, 1
  %831 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %830, ptr %831, align 1
  %832 = icmp eq i32 %825, 0
  %833 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %832, i32 noundef %822, i32 noundef %823, i32 noundef %825) #3
  %834 = zext i1 %833 to i8
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %834, ptr %835, align 1
  %836 = icmp slt i32 %825, 0
  %837 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %836, i32 noundef %822, i32 noundef %823, i32 noundef %825) #3
  %838 = zext i1 %837 to i8
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %838, ptr %839, align 1
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %840, align 1
  %841 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %841, align 1
  %842 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %842, ptr %841, align 1
  store ptr %824, ptr %MEMORY, align 4
  br label %865

843:                                              ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %844 = load i32, ptr %NEXT_PC, align 4
  store i32 %844, ptr %PC, align 4
  %845 = add i32 %844, 3
  store i32 %845, ptr %NEXT_PC, align 4
  %846 = load i32, ptr %EAX, align 4
  %847 = load ptr, ptr %MEMORY, align 4
  %848 = or i32 1, %846
  store i32 %848, ptr %EAX, align 4
  %849 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %849, align 1
  %850 = trunc i32 %848 to i8
  %851 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %850)
  %852 = and i8 %851, 1
  %853 = xor i8 %852, 1
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %853, ptr %854, align 1
  %855 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %846, i32 noundef 1, i32 noundef %848) #3
  %856 = zext i1 %855 to i8
  %857 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %856, ptr %857, align 1
  %858 = icmp slt i32 %848, 0
  %859 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %858, i32 noundef %846, i32 noundef 1, i32 noundef %848) #3
  %860 = zext i1 %859 to i8
  %861 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %860, ptr %861, align 1
  %862 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %862, align 1
  %863 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %863, align 1
  %864 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %864, ptr %863, align 1
  store ptr %847, ptr %MEMORY, align 4
  br label %819

865:                                              ; preds = %819
  %866 = load i32, ptr %NEXT_PC, align 4
  store i32 %866, ptr %PC, align 4
  %867 = add i32 %866, 2
  store i32 %867, ptr %NEXT_PC, align 4
  %868 = load i32, ptr %NEXT_PC, align 4
  %869 = add i32 %868, 20
  %870 = load i32, ptr %NEXT_PC, align 4
  %871 = load ptr, ptr %MEMORY, align 4
  %872 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %873 = load i8, ptr %872, align 1
  %874 = icmp ne i8 %873, 0
  %875 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %874) #4
  %876 = zext i1 %875 to i8
  store i8 %876, ptr %BRANCH_TAKEN, align 1
  %877 = select i1 %875, i32 %869, i32 %870
  store i32 %877, ptr %NEXT_PC, align 4
  store ptr %871, ptr %MEMORY, align 4
  %878 = load i8, ptr %BRANCH_TAKEN, align 1
  %879 = icmp eq i8 %878, 1
  br i1 %879, label %880, label %889

880:                                              ; preds = %865
  %881 = load i32, ptr %NEXT_PC, align 4
  store i32 %881, ptr %PC, align 4
  %882 = add i32 %881, 3
  store i32 %882, ptr %NEXT_PC, align 4
  %883 = load i32, ptr %EDI, align 4
  %884 = load i32, ptr %DSBASE, align 4
  %885 = add i32 %883, 4
  %886 = add i32 %885, %884
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = call noundef i32 @__remill_read_memory_32(ptr noundef %887, i32 noundef %886) #3
  store i32 %888, ptr %EAX, align 4
  store ptr %887, ptr %MEMORY, align 4
  br label %1080

889:                                              ; preds = %865
  %890 = load i32, ptr %NEXT_PC, align 4
  store i32 %890, ptr %PC, align 4
  %891 = add i32 %890, 1
  store i32 %891, ptr %NEXT_PC, align 4
  %892 = load i32, ptr %EBX, align 4
  %893 = load ptr, ptr %MEMORY, align 4
  %894 = add i32 %892, 1
  store i32 %894, ptr %EBX, align 4
  %895 = trunc i32 %894 to i8
  %896 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %895)
  %897 = and i8 %896, 1
  %898 = xor i8 %897, 1
  %899 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %898, ptr %899, align 1
  %900 = xor i32 %894, %892
  %901 = trunc i32 %900 to i8
  %902 = lshr i8 %901, 4
  %903 = and i8 %902, 1
  %904 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %903, ptr %904, align 1
  %905 = icmp eq i32 %894, 0
  %906 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %905, i32 noundef %892, i32 noundef 1, i32 noundef %894) #3
  %907 = zext i1 %906 to i8
  %908 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %907, ptr %908, align 1
  %909 = icmp slt i32 %894, 0
  %910 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %909, i32 noundef %892, i32 noundef 1, i32 noundef %894) #3
  %911 = zext i1 %910 to i8
  %912 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %911, ptr %912, align 1
  %913 = lshr i32 %900, 31
  %914 = lshr i32 %894, 31
  %915 = add nuw nsw i32 %913, %914
  %916 = icmp eq i32 %915, 2
  %917 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %916, i32 noundef %892, i32 noundef 1, i32 noundef %894) #3
  %918 = zext i1 %917 to i8
  %919 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %918, ptr %919, align 1
  store ptr %893, ptr %MEMORY, align 4
  br label %920

920:                                              ; preds = %889
  %921 = load i32, ptr %NEXT_PC, align 4
  store i32 %921, ptr %PC, align 4
  %922 = add i32 %921, 3
  store i32 %922, ptr %NEXT_PC, align 4
  %923 = load i32, ptr %ESI, align 4
  %924 = load ptr, ptr %MEMORY, align 4
  %925 = add i32 24, %923
  store i32 %925, ptr %ESI, align 4
  %926 = icmp ult i32 %925, %923
  %927 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %926, i32 noundef %923, i32 noundef 24, i32 noundef %925) #3
  %928 = zext i1 %927 to i8
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %928, ptr %929, align 1
  %930 = trunc i32 %925 to i8
  %931 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %930)
  %932 = and i8 %931, 1
  %933 = xor i8 %932, 1
  %934 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %933, ptr %934, align 1
  %935 = xor i32 %925, %923
  %936 = xor i32 %935, 24
  %937 = trunc i32 %936 to i8
  %938 = lshr i8 %937, 4
  %939 = and i8 %938, 1
  %940 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %939, ptr %940, align 1
  %941 = icmp eq i32 %925, 0
  %942 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %941, i32 noundef %923, i32 noundef 24, i32 noundef %925) #3
  %943 = zext i1 %942 to i8
  %944 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %943, ptr %944, align 1
  %945 = icmp slt i32 %925, 0
  %946 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %945, i32 noundef %923, i32 noundef 24, i32 noundef %925) #3
  %947 = zext i1 %946 to i8
  %948 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %947, ptr %948, align 1
  %949 = lshr i32 %935, 31
  %950 = xor i32 %925, 24
  %951 = lshr i32 %950, 31
  %952 = add nuw nsw i32 %949, %951
  %953 = icmp eq i32 %952, 2
  %954 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %953, i32 noundef %923, i32 noundef 24, i32 noundef %925) #3
  %955 = zext i1 %954 to i8
  %956 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %955, ptr %956, align 1
  store ptr %924, ptr %MEMORY, align 4
  br label %957

957:                                              ; preds = %920
  %958 = load i32, ptr %NEXT_PC, align 4
  store i32 %958, ptr %PC, align 4
  %959 = add i32 %958, 3
  store i32 %959, ptr %NEXT_PC, align 4
  %960 = load i32, ptr %EBX, align 4
  %961 = load i32, ptr %EBP, align 4
  %962 = load i32, ptr %SSBASE, align 4
  %963 = sub i32 %961, 4
  %964 = add i32 %963, %962
  %965 = load ptr, ptr %MEMORY, align 4
  %966 = call noundef i32 @__remill_read_memory_32(ptr noundef %965, i32 noundef %964) #3
  %967 = sub i32 %960, %966
  %968 = icmp ult i32 %960, %966
  %969 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %968, i32 noundef %960, i32 noundef %966, i32 noundef %967) #3
  %970 = zext i1 %969 to i8
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %970, ptr %971, align 1
  %972 = trunc i32 %967 to i8
  %973 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %972)
  %974 = and i8 %973, 1
  %975 = xor i8 %974, 1
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %975, ptr %976, align 1
  %977 = xor i32 %967, %960
  %978 = xor i32 %977, %966
  %979 = trunc i32 %978 to i8
  %980 = lshr i8 %979, 4
  %981 = and i8 %980, 1
  %982 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %981, ptr %982, align 1
  %983 = icmp eq i32 %960, %966
  %984 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %983, i32 noundef %960, i32 noundef %966, i32 noundef %967) #3
  %985 = zext i1 %984 to i8
  %986 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %985, ptr %986, align 1
  %987 = icmp slt i32 %967, 0
  %988 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %987, i32 noundef %960, i32 noundef %966, i32 noundef %967) #3
  %989 = zext i1 %988 to i8
  %990 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %989, ptr %990, align 1
  %991 = xor i32 %966, %960
  %992 = lshr i32 %991, 31
  %993 = lshr i32 %977, 31
  %994 = add nuw nsw i32 %993, %992
  %995 = icmp eq i32 %994, 2
  %996 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %995, i32 noundef %960, i32 noundef %966, i32 noundef %967) #3
  %997 = zext i1 %996 to i8
  %998 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %997, ptr %998, align 1
  store ptr %965, ptr %MEMORY, align 4
  br label %999

999:                                              ; preds = %957
  %1000 = load i32, ptr %NEXT_PC, align 4
  store i32 %1000, ptr %PC, align 4
  %1001 = add i32 %1000, 2
  store i32 %1001, ptr %NEXT_PC, align 4
  %1002 = load i32, ptr %NEXT_PC, align 4
  %1003 = sub i32 %1002, 66
  %1004 = load i32, ptr %NEXT_PC, align 4
  %1005 = load ptr, ptr %MEMORY, align 4
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1007 = load i8, ptr %1006, align 1
  %1008 = icmp ne i8 %1007, 0
  %1009 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1008) #4
  %1010 = zext i1 %1009 to i8
  store i8 %1010, ptr %BRANCH_TAKEN, align 1
  %1011 = select i1 %1009, i32 %1003, i32 %1004
  store i32 %1011, ptr %NEXT_PC, align 4
  store ptr %1005, ptr %MEMORY, align 4
  %1012 = load i8, ptr %BRANCH_TAKEN, align 1
  %1013 = icmp eq i8 %1012, 1
  br i1 %1013, label %362, label %319

1014:                                             ; preds = %319
  %1015 = load i32, ptr %NEXT_PC, align 4
  store i32 %1015, ptr %PC, align 4
  %1016 = add i32 %1015, 1
  store i32 %1016, ptr %NEXT_PC, align 4
  %1017 = load ptr, ptr %MEMORY, align 4
  %1018 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1019 = load i32, ptr %1018, align 8
  %1020 = add i32 %1019, 4
  store i32 %1020, ptr %1018, align 8
  %1021 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1022 = load i32, ptr %1021, align 8
  %1023 = add i32 %1022, %1019
  %1024 = call noundef i32 @__remill_read_memory_32(ptr noundef %1017, i32 noundef %1023) #3
  store i32 %1024, ptr %EDI, align 4
  store ptr %1017, ptr %MEMORY, align 4
  br label %1025

1025:                                             ; preds = %1014
  %1026 = load i32, ptr %NEXT_PC, align 4
  store i32 %1026, ptr %PC, align 4
  %1027 = add i32 %1026, 1
  store i32 %1027, ptr %NEXT_PC, align 4
  %1028 = load ptr, ptr %MEMORY, align 4
  %1029 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1030 = load i32, ptr %1029, align 8
  %1031 = add i32 %1030, 4
  store i32 %1031, ptr %1029, align 8
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1033 = load i32, ptr %1032, align 8
  %1034 = add i32 %1033, %1030
  %1035 = call noundef i32 @__remill_read_memory_32(ptr noundef %1028, i32 noundef %1034) #3
  store i32 %1035, ptr %ESI, align 4
  store ptr %1028, ptr %MEMORY, align 4
  br label %1036

1036:                                             ; preds = %1025
  %1037 = load i32, ptr %NEXT_PC, align 4
  store i32 %1037, ptr %PC, align 4
  %1038 = add i32 %1037, 1
  store i32 %1038, ptr %NEXT_PC, align 4
  %1039 = load ptr, ptr %MEMORY, align 4
  %1040 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1041 = load i32, ptr %1040, align 8
  %1042 = add i32 %1041, 4
  store i32 %1042, ptr %1040, align 8
  %1043 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1044 = load i32, ptr %1043, align 8
  %1045 = add i32 %1044, %1041
  %1046 = call noundef i32 @__remill_read_memory_32(ptr noundef %1039, i32 noundef %1045) #3
  store i32 %1046, ptr %EBX, align 4
  store ptr %1039, ptr %MEMORY, align 4
  br label %1047

1047:                                             ; preds = %1036
  %1048 = load i32, ptr %NEXT_PC, align 4
  store i32 %1048, ptr %PC, align 4
  %1049 = add i32 %1048, 2
  store i32 %1049, ptr %NEXT_PC, align 4
  %1050 = load i32, ptr %EBP, align 4
  %1051 = load ptr, ptr %MEMORY, align 4
  store i32 %1050, ptr %ESP, align 4
  store ptr %1051, ptr %MEMORY, align 4
  br label %1052

1052:                                             ; preds = %1047
  %1053 = load i32, ptr %NEXT_PC, align 4
  store i32 %1053, ptr %PC, align 4
  %1054 = add i32 %1053, 1
  store i32 %1054, ptr %NEXT_PC, align 4
  %1055 = load ptr, ptr %MEMORY, align 4
  %1056 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1057 = load i32, ptr %1056, align 8
  %1058 = add i32 %1057, 4
  store i32 %1058, ptr %1056, align 8
  %1059 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1060 = load i32, ptr %1059, align 8
  %1061 = add i32 %1060, %1057
  %1062 = call noundef i32 @__remill_read_memory_32(ptr noundef %1055, i32 noundef %1061) #3
  store i32 %1062, ptr %EBP, align 4
  store ptr %1055, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1052
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 3
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load ptr, ptr %MEMORY, align 4
  %1067 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1068 = load i32, ptr %1067, align 8
  %1069 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1070 = load i32, ptr %1069, align 8
  %1071 = add i32 %1070, %1068
  %1072 = call noundef i32 @__remill_read_memory_32(ptr noundef %1066, i32 noundef %1071) #3
  %1073 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1072, ptr %1073, align 8
  store i32 %1072, ptr %NEXT_PC, align 4
  %1074 = load i32, ptr %1067, align 8
  %1075 = add i32 8, %1074
  store i32 %1075, ptr %1067, align 8
  store ptr %1066, ptr %MEMORY, align 4
  %1076 = load i32, ptr %NEXT_PC, align 4
  store i32 %1076, ptr %PC, align 4
  %1077 = load ptr, ptr %MEMORY, align 4
  %1078 = load i32, ptr %PC, align 4
  %1079 = tail call ptr @__remill_function_return(ptr %state, i32 %1078, ptr %1077)
  ret ptr %1079

1080:                                             ; preds = %880
  %1081 = load i32, ptr %NEXT_PC, align 4
  store i32 %1081, ptr %PC, align 4
  %1082 = add i32 %1081, 2
  store i32 %1082, ptr %NEXT_PC, align 4
  %1083 = load i32, ptr %EAX, align 4
  %1084 = load i32, ptr %EAX, align 4
  %1085 = load ptr, ptr %MEMORY, align 4
  %1086 = and i32 %1084, %1083
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1087, align 1
  %1088 = trunc i32 %1086 to i8
  %1089 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1088)
  %1090 = and i8 %1089, 1
  %1091 = xor i8 %1090, 1
  %1092 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1091, ptr %1092, align 1
  %1093 = icmp eq i32 %1086, 0
  %1094 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1093, i32 noundef %1083, i32 noundef %1084, i32 noundef %1086) #3
  %1095 = zext i1 %1094 to i8
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1095, ptr %1096, align 1
  %1097 = icmp slt i32 %1086, 0
  %1098 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1097, i32 noundef %1083, i32 noundef %1084, i32 noundef %1086) #3
  %1099 = zext i1 %1098 to i8
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1099, ptr %1100, align 1
  %1101 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1101, align 1
  %1102 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1102, align 1
  %1103 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1103, ptr %1102, align 1
  store ptr %1085, ptr %MEMORY, align 4
  br label %1104

1104:                                             ; preds = %1080
  %1105 = load i32, ptr %NEXT_PC, align 4
  store i32 %1105, ptr %PC, align 4
  %1106 = add i32 %1105, 2
  store i32 %1106, ptr %NEXT_PC, align 4
  %1107 = load i32, ptr %NEXT_PC, align 4
  %1108 = add i32 %1107, 18
  %1109 = load i32, ptr %NEXT_PC, align 4
  %1110 = load ptr, ptr %MEMORY, align 4
  %1111 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1112 = load i8, ptr %1111, align 1
  %1113 = icmp eq i8 %1112, 0
  %1114 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1113) #4
  %1115 = zext i1 %1114 to i8
  store i8 %1115, ptr %BRANCH_TAKEN, align 1
  %1116 = select i1 %1114, i32 %1108, i32 %1109
  store i32 %1116, ptr %NEXT_PC, align 4
  store ptr %1110, ptr %MEMORY, align 4
  %1117 = load i8, ptr %BRANCH_TAKEN, align 1
  %1118 = icmp eq i8 %1117, 1
  br i1 %1118, label %1119, label %1128

1119:                                             ; preds = %1178, %1104
  %1120 = load i32, ptr %NEXT_PC, align 4
  store i32 %1120, ptr %PC, align 4
  %1121 = add i32 %1120, 3
  store i32 %1121, ptr %NEXT_PC, align 4
  %1122 = load i32, ptr %EAX, align 4
  %1123 = load i32, ptr %DSBASE, align 4
  %1124 = add i32 %1122, 36
  %1125 = add i32 %1124, %1123
  %1126 = load ptr, ptr %MEMORY, align 4
  %1127 = call noundef i32 @__remill_read_memory_32(ptr noundef %1126, i32 noundef %1125) #3
  store i32 %1127, ptr %EDI, align 4
  store ptr %1126, ptr %MEMORY, align 4
  br label %1215

1128:                                             ; preds = %1104
  %1129 = load i32, ptr %NEXT_PC, align 4
  store i32 %1129, ptr %PC, align 4
  %1130 = add i32 %1129, 5
  store i32 %1130, ptr %NEXT_PC, align 4
  %1131 = load ptr, ptr %MEMORY, align 4
  %1132 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1133 = load i32, ptr %1132, align 8
  %1134 = add i32 %1133, -4
  %1135 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1136 = load i32, ptr %1135, align 8
  %1137 = add i32 %1134, %1136
  %1138 = call noundef ptr @__remill_write_memory_32(ptr noundef %1131, i32 noundef %1137, i32 noundef 11785584) #3
  store i32 %1134, ptr %1132, align 8
  store ptr %1138, ptr %MEMORY, align 4
  br label %1139

1139:                                             ; preds = %1128
  %1140 = load i32, ptr %NEXT_PC, align 4
  store i32 %1140, ptr %PC, align 4
  %1141 = add i32 %1140, 2
  store i32 %1141, ptr %NEXT_PC, align 4
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1144 = load i32, ptr %1143, align 8
  %1145 = add i32 %1144, -4
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1147 = load i32, ptr %1146, align 8
  %1148 = add i32 %1145, %1147
  %1149 = call noundef ptr @__remill_write_memory_32(ptr noundef %1142, i32 noundef %1148, i32 noundef 16) #3
  store i32 %1145, ptr %1143, align 8
  store ptr %1149, ptr %MEMORY, align 4
  br label %1150

1150:                                             ; preds = %1139
  %1151 = load i32, ptr %NEXT_PC, align 4
  store i32 %1151, ptr %PC, align 4
  %1152 = add i32 %1151, 5
  store i32 %1152, ptr %NEXT_PC, align 4
  %1153 = load i32, ptr %NEXT_PC, align 4
  %1154 = add i32 %1153, 6417376
  %1155 = load i32, ptr %NEXT_PC, align 4
  %1156 = load ptr, ptr %MEMORY, align 4
  %1157 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1158 = load i32, ptr %1157, align 8
  %1159 = add i32 %1158, -4
  %1160 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1161 = load i32, ptr %1160, align 8
  %1162 = add i32 %1159, %1161
  %1163 = call noundef ptr @__remill_write_memory_32(ptr noundef %1156, i32 noundef %1162, i32 noundef %1155) #3
  store i32 %1159, ptr %1157, align 8
  %1164 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1154, ptr %1164, align 8
  store i32 %1154, ptr %NEXT_PC, align 4
  store i32 %1155, ptr %RETURN_PC, align 4
  store ptr %1163, ptr %MEMORY, align 4
  %1165 = load ptr, ptr %MEMORY, align 4
  %1166 = load i32, ptr %PC, align 4
  %1167 = call ptr @sub_a2ac20(ptr %state, i32 %1166, ptr %1165)
  %1168 = load i32, ptr %RETURN_PC, align 4
  store i32 %1168, ptr %NEXT_PC, align 4
  br label %1169

1169:                                             ; preds = %1150
  %1170 = load i32, ptr %NEXT_PC, align 4
  store i32 %1170, ptr %PC, align 4
  %1171 = add i32 %1170, 3
  store i32 %1171, ptr %NEXT_PC, align 4
  %1172 = load i32, ptr %EDI, align 4
  %1173 = load i32, ptr %DSBASE, align 4
  %1174 = add i32 %1172, 4
  %1175 = add i32 %1174, %1173
  %1176 = load ptr, ptr %MEMORY, align 4
  %1177 = call noundef i32 @__remill_read_memory_32(ptr noundef %1176, i32 noundef %1175) #3
  store i32 %1177, ptr %EAX, align 4
  store ptr %1176, ptr %MEMORY, align 4
  br label %1178

1178:                                             ; preds = %1169
  %1179 = load i32, ptr %NEXT_PC, align 4
  store i32 %1179, ptr %PC, align 4
  %1180 = add i32 %1179, 3
  store i32 %1180, ptr %NEXT_PC, align 4
  %1181 = load i32, ptr %ESP, align 4
  %1182 = load ptr, ptr %MEMORY, align 4
  %1183 = add i32 8, %1181
  store i32 %1183, ptr %ESP, align 4
  %1184 = icmp ult i32 %1183, %1181
  %1185 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1184, i32 noundef %1181, i32 noundef 8, i32 noundef %1183) #3
  %1186 = zext i1 %1185 to i8
  %1187 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1186, ptr %1187, align 1
  %1188 = trunc i32 %1183 to i8
  %1189 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1188)
  %1190 = and i8 %1189, 1
  %1191 = xor i8 %1190, 1
  %1192 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1191, ptr %1192, align 1
  %1193 = xor i32 %1183, %1181
  %1194 = xor i32 %1193, 8
  %1195 = trunc i32 %1194 to i8
  %1196 = lshr i8 %1195, 4
  %1197 = and i8 %1196, 1
  %1198 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1197, ptr %1198, align 1
  %1199 = icmp eq i32 %1183, 0
  %1200 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1199, i32 noundef %1181, i32 noundef 8, i32 noundef %1183) #3
  %1201 = zext i1 %1200 to i8
  %1202 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1201, ptr %1202, align 1
  %1203 = icmp slt i32 %1183, 0
  %1204 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1203, i32 noundef %1181, i32 noundef 8, i32 noundef %1183) #3
  %1205 = zext i1 %1204 to i8
  %1206 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1205, ptr %1206, align 1
  %1207 = lshr i32 %1193, 31
  %1208 = xor i32 %1183, 8
  %1209 = lshr i32 %1208, 31
  %1210 = add nuw nsw i32 %1207, %1209
  %1211 = icmp eq i32 %1210, 2
  %1212 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1211, i32 noundef %1181, i32 noundef 8, i32 noundef %1183) #3
  %1213 = zext i1 %1212 to i8
  %1214 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1213, ptr %1214, align 1
  store ptr %1182, ptr %MEMORY, align 4
  br label %1119

1215:                                             ; preds = %1119
  %1216 = load i32, ptr %NEXT_PC, align 4
  store i32 %1216, ptr %PC, align 4
  %1217 = add i32 %1216, 2
  store i32 %1217, ptr %NEXT_PC, align 4
  %1218 = load i32, ptr %EDX, align 4
  %1219 = load i32, ptr %EDX, align 4
  %1220 = load ptr, ptr %MEMORY, align 4
  %1221 = xor i32 %1219, %1218
  store i32 %1221, ptr %EDX, align 4
  %1222 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1222, align 1
  %1223 = trunc i32 %1221 to i8
  %1224 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1223)
  %1225 = and i8 %1224, 1
  %1226 = xor i8 %1225, 1
  %1227 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1226, ptr %1227, align 1
  %1228 = icmp eq i32 %1218, %1219
  %1229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1228, i32 noundef %1218, i32 noundef %1219, i32 noundef %1221) #3
  %1230 = zext i1 %1229 to i8
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1230, ptr %1231, align 1
  %1232 = icmp slt i32 %1221, 0
  %1233 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1232, i32 noundef %1218, i32 noundef %1219, i32 noundef %1221) #3
  %1234 = zext i1 %1233 to i8
  %1235 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1234, ptr %1235, align 1
  %1236 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1236, align 1
  %1237 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1237, align 1
  %1238 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1238, ptr %1237, align 1
  store ptr %1220, ptr %MEMORY, align 4
  br label %1239

1239:                                             ; preds = %1215
  %1240 = load i32, ptr %NEXT_PC, align 4
  store i32 %1240, ptr %PC, align 4
  %1241 = add i32 %1240, 2
  store i32 %1241, ptr %NEXT_PC, align 4
  %1242 = load i32, ptr %EDI, align 4
  %1243 = load i32, ptr %EDI, align 4
  %1244 = load ptr, ptr %MEMORY, align 4
  %1245 = and i32 %1243, %1242
  %1246 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1246, align 1
  %1247 = trunc i32 %1245 to i8
  %1248 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1247)
  %1249 = and i8 %1248, 1
  %1250 = xor i8 %1249, 1
  %1251 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1250, ptr %1251, align 1
  %1252 = icmp eq i32 %1245, 0
  %1253 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1252, i32 noundef %1242, i32 noundef %1243, i32 noundef %1245) #3
  %1254 = zext i1 %1253 to i8
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1254, ptr %1255, align 1
  %1256 = icmp slt i32 %1245, 0
  %1257 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1256, i32 noundef %1242, i32 noundef %1243, i32 noundef %1245) #3
  %1258 = zext i1 %1257 to i8
  %1259 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1258, ptr %1259, align 1
  %1260 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1260, align 1
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1261, align 1
  %1262 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1262, ptr %1261, align 1
  store ptr %1244, ptr %MEMORY, align 4
  br label %1263

1263:                                             ; preds = %1239
  %1264 = load i32, ptr %NEXT_PC, align 4
  store i32 %1264, ptr %PC, align 4
  %1265 = add i32 %1264, 2
  store i32 %1265, ptr %NEXT_PC, align 4
  %1266 = load i32, ptr %NEXT_PC, align 4
  %1267 = add i32 %1266, 35
  %1268 = load i32, ptr %NEXT_PC, align 4
  %1269 = load ptr, ptr %MEMORY, align 4
  %1270 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1271 = load i8, ptr %1270, align 1
  %1272 = icmp ne i8 %1271, 0
  %1273 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1272) #4
  %1274 = zext i1 %1273 to i8
  store i8 %1274, ptr %BRANCH_TAKEN, align 1
  %1275 = select i1 %1273, i32 %1267, i32 %1268
  store i32 %1275, ptr %NEXT_PC, align 4
  store ptr %1269, ptr %MEMORY, align 4
  %1276 = load i8, ptr %BRANCH_TAKEN, align 1
  %1277 = icmp eq i8 %1276, 1
  br i1 %1277, label %1278, label %1302

1278:                                             ; preds = %1656, %1263
  %1279 = load i32, ptr %NEXT_PC, align 4
  store i32 %1279, ptr %PC, align 4
  %1280 = add i32 %1279, 2
  store i32 %1280, ptr %NEXT_PC, align 4
  %1281 = load i32, ptr %ECX, align 4
  %1282 = load i32, ptr %ECX, align 4
  %1283 = load ptr, ptr %MEMORY, align 4
  %1284 = xor i32 %1282, %1281
  store i32 %1284, ptr %ECX, align 4
  %1285 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1285, align 1
  %1286 = trunc i32 %1284 to i8
  %1287 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1286)
  %1288 = and i8 %1287, 1
  %1289 = xor i8 %1288, 1
  %1290 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1289, ptr %1290, align 1
  %1291 = icmp eq i32 %1281, %1282
  %1292 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1291, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1293 = zext i1 %1292 to i8
  %1294 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1293, ptr %1294, align 1
  %1295 = icmp slt i32 %1284, 0
  %1296 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1295, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1297 = zext i1 %1296 to i8
  %1298 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1297, ptr %1298, align 1
  %1299 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1299, align 1
  %1300 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1300, align 1
  %1301 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1301, ptr %1300, align 1
  store ptr %1283, ptr %MEMORY, align 4
  br label %1671

1302:                                             ; preds = %1263
  %1303 = load i32, ptr %NEXT_PC, align 4
  store i32 %1303, ptr %PC, align 4
  %1304 = add i32 %1303, 3
  store i32 %1304, ptr %NEXT_PC, align 4
  %1305 = load i32, ptr %EBP, align 4
  %1306 = load i32, ptr %SSBASE, align 4
  %1307 = sub i32 %1305, 8
  %1308 = add i32 %1307, %1306
  %1309 = load ptr, ptr %MEMORY, align 4
  %1310 = call noundef i32 @__remill_read_memory_32(ptr noundef %1309, i32 noundef %1308) #3
  store i32 %1310, ptr %ESI, align 4
  store ptr %1309, ptr %MEMORY, align 4
  br label %1311

1311:                                             ; preds = %1302
  %1312 = load i32, ptr %NEXT_PC, align 4
  store i32 %1312, ptr %PC, align 4
  %1313 = add i32 %1312, 3
  store i32 %1313, ptr %NEXT_PC, align 4
  %1314 = load i32, ptr %EAX, align 4
  %1315 = load i32, ptr %DSBASE, align 4
  %1316 = add i32 %1314, 32
  %1317 = add i32 %1316, %1315
  %1318 = load ptr, ptr %MEMORY, align 4
  %1319 = call noundef i32 @__remill_read_memory_32(ptr noundef %1318, i32 noundef %1317) #3
  store i32 %1319, ptr %EAX, align 4
  store ptr %1318, ptr %MEMORY, align 4
  br label %1320

1320:                                             ; preds = %1311
  %1321 = load i32, ptr %NEXT_PC, align 4
  store i32 %1321, ptr %PC, align 4
  %1322 = add i32 %1321, 3
  store i32 %1322, ptr %NEXT_PC, align 4
  %1323 = load i32, ptr %ESI, align 4
  %1324 = load i32, ptr %DSBASE, align 4
  %1325 = add i32 %1323, 12
  %1326 = add i32 %1325, %1324
  %1327 = load ptr, ptr %MEMORY, align 4
  %1328 = call noundef i32 @__remill_read_memory_32(ptr noundef %1327, i32 noundef %1326) #3
  store i32 %1328, ptr %ESI, align 4
  store ptr %1327, ptr %MEMORY, align 4
  br label %1329

1329:                                             ; preds = %1656, %1320
  %1330 = load i32, ptr %NEXT_PC, align 4
  store i32 %1330, ptr %PC, align 4
  %1331 = add i32 %1330, 2
  store i32 %1331, ptr %NEXT_PC, align 4
  %1332 = load i32, ptr %EAX, align 4
  %1333 = load i32, ptr %DSBASE, align 4
  %1334 = add i32 %1332, %1333
  %1335 = load i32, ptr %EBX, align 4
  %1336 = load ptr, ptr %MEMORY, align 4
  %1337 = call noundef i32 @__remill_read_memory_32(ptr noundef %1336, i32 noundef %1334) #3
  %1338 = sub i32 %1337, %1335
  %1339 = icmp ult i32 %1337, %1335
  %1340 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1339, i32 noundef %1337, i32 noundef %1335, i32 noundef %1338) #3
  %1341 = zext i1 %1340 to i8
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1341, ptr %1342, align 1
  %1343 = trunc i32 %1338 to i8
  %1344 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1343)
  %1345 = and i8 %1344, 1
  %1346 = xor i8 %1345, 1
  %1347 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1346, ptr %1347, align 1
  %1348 = xor i32 %1338, %1337
  %1349 = xor i32 %1348, %1335
  %1350 = trunc i32 %1349 to i8
  %1351 = lshr i8 %1350, 4
  %1352 = and i8 %1351, 1
  %1353 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1352, ptr %1353, align 1
  %1354 = icmp eq i32 %1337, %1335
  %1355 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1354, i32 noundef %1337, i32 noundef %1335, i32 noundef %1338) #3
  %1356 = zext i1 %1355 to i8
  %1357 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1356, ptr %1357, align 1
  %1358 = icmp slt i32 %1338, 0
  %1359 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1358, i32 noundef %1337, i32 noundef %1335, i32 noundef %1338) #3
  %1360 = zext i1 %1359 to i8
  %1361 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1360, ptr %1361, align 1
  %1362 = xor i32 %1337, %1335
  %1363 = lshr i32 %1362, 31
  %1364 = lshr i32 %1348, 31
  %1365 = add nuw nsw i32 %1364, %1363
  %1366 = icmp eq i32 %1365, 2
  %1367 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1366, i32 noundef %1337, i32 noundef %1335, i32 noundef %1338) #3
  %1368 = zext i1 %1367 to i8
  %1369 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1368, ptr %1369, align 1
  store ptr %1336, ptr %MEMORY, align 4
  br label %1370

1370:                                             ; preds = %1329
  %1371 = load i32, ptr %NEXT_PC, align 4
  store i32 %1371, ptr %PC, align 4
  %1372 = add i32 %1371, 2
  store i32 %1372, ptr %NEXT_PC, align 4
  %1373 = load i32, ptr %NEXT_PC, align 4
  %1374 = add i32 %1373, 11
  %1375 = load i32, ptr %NEXT_PC, align 4
  %1376 = load ptr, ptr %MEMORY, align 4
  %1377 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1378 = load i8, ptr %1377, align 1
  %1379 = icmp eq i8 %1378, 0
  %1380 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1379) #4
  %1381 = zext i1 %1380 to i8
  store i8 %1381, ptr %BRANCH_TAKEN, align 1
  %1382 = select i1 %1380, i32 %1374, i32 %1375
  store i32 %1382, ptr %NEXT_PC, align 4
  store ptr %1376, ptr %MEMORY, align 4
  %1383 = load i8, ptr %BRANCH_TAKEN, align 1
  %1384 = icmp eq i8 %1383, 1
  br i1 %1384, label %1385, label %1416

1385:                                             ; preds = %1503, %1448, %1370
  %1386 = load i32, ptr %NEXT_PC, align 4
  store i32 %1386, ptr %PC, align 4
  %1387 = add i32 %1386, 1
  store i32 %1387, ptr %NEXT_PC, align 4
  %1388 = load i32, ptr %EDX, align 4
  %1389 = load ptr, ptr %MEMORY, align 4
  %1390 = add i32 %1388, 1
  store i32 %1390, ptr %EDX, align 4
  %1391 = trunc i32 %1390 to i8
  %1392 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1391)
  %1393 = and i8 %1392, 1
  %1394 = xor i8 %1393, 1
  %1395 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1394, ptr %1395, align 1
  %1396 = xor i32 %1390, %1388
  %1397 = trunc i32 %1396 to i8
  %1398 = lshr i8 %1397, 4
  %1399 = and i8 %1398, 1
  %1400 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1399, ptr %1400, align 1
  %1401 = icmp eq i32 %1390, 0
  %1402 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1401, i32 noundef %1388, i32 noundef 1, i32 noundef %1390) #3
  %1403 = zext i1 %1402 to i8
  %1404 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1403, ptr %1404, align 1
  %1405 = icmp slt i32 %1390, 0
  %1406 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1405, i32 noundef %1388, i32 noundef 1, i32 noundef %1390) #3
  %1407 = zext i1 %1406 to i8
  %1408 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1407, ptr %1408, align 1
  %1409 = lshr i32 %1396, 31
  %1410 = lshr i32 %1390, 31
  %1411 = add nuw nsw i32 %1409, %1410
  %1412 = icmp eq i32 %1411, 2
  %1413 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1412, i32 noundef %1388, i32 noundef 1, i32 noundef %1390) #3
  %1414 = zext i1 %1413 to i8
  %1415 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1414, ptr %1415, align 1
  store ptr %1389, ptr %MEMORY, align 4
  br label %1544

1416:                                             ; preds = %1370
  %1417 = load i32, ptr %NEXT_PC, align 4
  store i32 %1417, ptr %PC, align 4
  %1418 = add i32 %1417, 2
  store i32 %1418, ptr %NEXT_PC, align 4
  %1419 = load i32, ptr %ESI, align 4
  %1420 = load i32, ptr %DSBASE, align 4
  %1421 = add i32 %1419, %1420
  %1422 = load ptr, ptr %MEMORY, align 4
  %1423 = call noundef i32 @__remill_read_memory_32(ptr noundef %1422, i32 noundef %1421) #3
  store i32 %1423, ptr %ECX, align 4
  store ptr %1422, ptr %MEMORY, align 4
  br label %1424

1424:                                             ; preds = %1416
  %1425 = load i32, ptr %NEXT_PC, align 4
  store i32 %1425, ptr %PC, align 4
  %1426 = add i32 %1425, 2
  store i32 %1426, ptr %NEXT_PC, align 4
  %1427 = load i32, ptr %ECX, align 4
  %1428 = load i32, ptr %ECX, align 4
  %1429 = load ptr, ptr %MEMORY, align 4
  %1430 = and i32 %1428, %1427
  %1431 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1431, align 1
  %1432 = trunc i32 %1430 to i8
  %1433 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1432)
  %1434 = and i8 %1433, 1
  %1435 = xor i8 %1434, 1
  %1436 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1435, ptr %1436, align 1
  %1437 = icmp eq i32 %1430, 0
  %1438 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1437, i32 noundef %1427, i32 noundef %1428, i32 noundef %1430) #3
  %1439 = zext i1 %1438 to i8
  %1440 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1439, ptr %1440, align 1
  %1441 = icmp slt i32 %1430, 0
  %1442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1441, i32 noundef %1427, i32 noundef %1428, i32 noundef %1430) #3
  %1443 = zext i1 %1442 to i8
  %1444 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1443, ptr %1444, align 1
  %1445 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1445, align 1
  %1446 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1446, align 1
  %1447 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1447, ptr %1446, align 1
  store ptr %1429, ptr %MEMORY, align 4
  br label %1448

1448:                                             ; preds = %1424
  %1449 = load i32, ptr %NEXT_PC, align 4
  store i32 %1449, ptr %PC, align 4
  %1450 = add i32 %1449, 2
  store i32 %1450, ptr %NEXT_PC, align 4
  %1451 = load i32, ptr %NEXT_PC, align 4
  %1452 = add i32 %1451, 5
  %1453 = load i32, ptr %NEXT_PC, align 4
  %1454 = load ptr, ptr %MEMORY, align 4
  %1455 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1456 = load i8, ptr %1455, align 1
  store i8 %1456, ptr %BRANCH_TAKEN, align 1
  %1457 = icmp eq i8 %1456, 0
  %1458 = select i1 %1457, i32 %1453, i32 %1452
  store i32 %1458, ptr %NEXT_PC, align 4
  store ptr %1454, ptr %MEMORY, align 4
  %1459 = load i8, ptr %BRANCH_TAKEN, align 1
  %1460 = icmp eq i8 %1459, 1
  br i1 %1460, label %1385, label %1461

1461:                                             ; preds = %1448
  %1462 = load i32, ptr %NEXT_PC, align 4
  store i32 %1462, ptr %PC, align 4
  %1463 = add i32 %1462, 3
  store i32 %1463, ptr %NEXT_PC, align 4
  %1464 = load i32, ptr %ECX, align 4
  %1465 = load i32, ptr %EAX, align 4
  %1466 = load i32, ptr %DSBASE, align 4
  %1467 = add i32 %1465, 12
  %1468 = add i32 %1467, %1466
  %1469 = load ptr, ptr %MEMORY, align 4
  %1470 = call noundef i32 @__remill_read_memory_32(ptr noundef %1469, i32 noundef %1468) #3
  %1471 = sub i32 %1464, %1470
  %1472 = icmp ult i32 %1464, %1470
  %1473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1472, i32 noundef %1464, i32 noundef %1470, i32 noundef %1471) #3
  %1474 = zext i1 %1473 to i8
  %1475 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1474, ptr %1475, align 1
  %1476 = trunc i32 %1471 to i8
  %1477 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1476)
  %1478 = and i8 %1477, 1
  %1479 = xor i8 %1478, 1
  %1480 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1479, ptr %1480, align 1
  %1481 = xor i32 %1471, %1464
  %1482 = xor i32 %1481, %1470
  %1483 = trunc i32 %1482 to i8
  %1484 = lshr i8 %1483, 4
  %1485 = and i8 %1484, 1
  %1486 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1485, ptr %1486, align 1
  %1487 = icmp eq i32 %1464, %1470
  %1488 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1487, i32 noundef %1464, i32 noundef %1470, i32 noundef %1471) #3
  %1489 = zext i1 %1488 to i8
  %1490 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1489, ptr %1490, align 1
  %1491 = icmp slt i32 %1471, 0
  %1492 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1491, i32 noundef %1464, i32 noundef %1470, i32 noundef %1471) #3
  %1493 = zext i1 %1492 to i8
  %1494 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1493, ptr %1494, align 1
  %1495 = xor i32 %1470, %1464
  %1496 = lshr i32 %1495, 31
  %1497 = lshr i32 %1481, 31
  %1498 = add nuw nsw i32 %1497, %1496
  %1499 = icmp eq i32 %1498, 2
  %1500 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1499, i32 noundef %1464, i32 noundef %1470, i32 noundef %1471) #3
  %1501 = zext i1 %1500 to i8
  %1502 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1501, ptr %1502, align 1
  store ptr %1469, ptr %MEMORY, align 4
  br label %1503

1503:                                             ; preds = %1461
  %1504 = load i32, ptr %NEXT_PC, align 4
  store i32 %1504, ptr %PC, align 4
  %1505 = add i32 %1504, 2
  store i32 %1505, ptr %NEXT_PC, align 4
  %1506 = load i32, ptr %NEXT_PC, align 4
  %1507 = add i32 %1506, 24
  %1508 = load i32, ptr %NEXT_PC, align 4
  %1509 = load ptr, ptr %MEMORY, align 4
  %1510 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1511 = load i8, ptr %1510, align 1
  %1512 = icmp ne i8 %1511, 0
  %1513 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1514 = load i8, ptr %1513, align 1
  %1515 = icmp ne i8 %1514, 0
  %1516 = xor i1 %1512, %1515
  %1517 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %1516) #4
  %1518 = zext i1 %1517 to i8
  store i8 %1518, ptr %BRANCH_TAKEN, align 1
  %1519 = select i1 %1517, i32 %1507, i32 %1508
  store i32 %1519, ptr %NEXT_PC, align 4
  store ptr %1509, ptr %MEMORY, align 4
  %1520 = load i8, ptr %BRANCH_TAKEN, align 1
  %1521 = icmp eq i8 %1520, 1
  br i1 %1521, label %1522, label %1385

1522:                                             ; preds = %1503
  %1523 = load i32, ptr %NEXT_PC, align 4
  store i32 %1523, ptr %PC, align 4
  %1524 = add i32 %1523, 3
  store i32 %1524, ptr %NEXT_PC, align 4
  %1525 = load i32, ptr %ECX, align 4
  %1526 = load ptr, ptr %MEMORY, align 4
  %1527 = sext i32 %1525 to i64
  %1528 = mul nsw i64 84, %1527
  %1529 = trunc i64 %1528 to i32
  store i32 %1529, ptr %ECX, align 4
  %1530 = add nsw i64 %1528, -2147483648
  %1531 = icmp ult i64 %1530, -4294967296
  %1532 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1531, i32 noundef %1525, i32 noundef 84, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1528) #3
  %1533 = zext i1 %1532 to i8
  %1534 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1533, ptr %1534, align 1
  %1535 = call zeroext i8 @__remill_undefined_8() #3
  %1536 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1535, ptr %1536, align 1
  %1537 = call zeroext i8 @__remill_undefined_8() #3
  %1538 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1537, ptr %1538, align 1
  %1539 = call zeroext i8 @__remill_undefined_8() #3
  %1540 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1539, ptr %1540, align 1
  %1541 = call zeroext i8 @__remill_undefined_8() #3
  %1542 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1541, ptr %1542, align 1
  %1543 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1533, ptr %1543, align 1
  store ptr %1526, ptr %MEMORY, align 4
  br label %1742

1544:                                             ; preds = %1385
  %1545 = load i32, ptr %NEXT_PC, align 4
  store i32 %1545, ptr %PC, align 4
  %1546 = add i32 %1545, 3
  store i32 %1546, ptr %NEXT_PC, align 4
  %1547 = load i32, ptr %EAX, align 4
  %1548 = load ptr, ptr %MEMORY, align 4
  %1549 = add i32 16, %1547
  store i32 %1549, ptr %EAX, align 4
  %1550 = icmp ult i32 %1549, %1547
  %1551 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1550, i32 noundef %1547, i32 noundef 16, i32 noundef %1549) #3
  %1552 = zext i1 %1551 to i8
  %1553 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1552, ptr %1553, align 1
  %1554 = trunc i32 %1549 to i8
  %1555 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1554)
  %1556 = and i8 %1555, 1
  %1557 = xor i8 %1556, 1
  %1558 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1557, ptr %1558, align 1
  %1559 = xor i32 %1549, %1547
  %1560 = xor i32 %1559, 16
  %1561 = trunc i32 %1560 to i8
  %1562 = lshr i8 %1561, 4
  %1563 = and i8 %1562, 1
  %1564 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1563, ptr %1564, align 1
  %1565 = icmp eq i32 %1549, 0
  %1566 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1565, i32 noundef %1547, i32 noundef 16, i32 noundef %1549) #3
  %1567 = zext i1 %1566 to i8
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1567, ptr %1568, align 1
  %1569 = icmp slt i32 %1549, 0
  %1570 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1569, i32 noundef %1547, i32 noundef 16, i32 noundef %1549) #3
  %1571 = zext i1 %1570 to i8
  %1572 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1571, ptr %1572, align 1
  %1573 = lshr i32 %1559, 31
  %1574 = xor i32 %1549, 16
  %1575 = lshr i32 %1574, 31
  %1576 = add nuw nsw i32 %1573, %1575
  %1577 = icmp eq i32 %1576, 2
  %1578 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1577, i32 noundef %1547, i32 noundef 16, i32 noundef %1549) #3
  %1579 = zext i1 %1578 to i8
  %1580 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1579, ptr %1580, align 1
  store ptr %1548, ptr %MEMORY, align 4
  br label %1581

1581:                                             ; preds = %1544
  %1582 = load i32, ptr %NEXT_PC, align 4
  store i32 %1582, ptr %PC, align 4
  %1583 = add i32 %1582, 3
  store i32 %1583, ptr %NEXT_PC, align 4
  %1584 = load i32, ptr %ESI, align 4
  %1585 = load ptr, ptr %MEMORY, align 4
  %1586 = add i32 4, %1584
  store i32 %1586, ptr %ESI, align 4
  %1587 = icmp ult i32 %1586, %1584
  %1588 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1587, i32 noundef %1584, i32 noundef 4, i32 noundef %1586) #3
  %1589 = zext i1 %1588 to i8
  %1590 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1589, ptr %1590, align 1
  %1591 = trunc i32 %1586 to i8
  %1592 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1591)
  %1593 = and i8 %1592, 1
  %1594 = xor i8 %1593, 1
  %1595 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1594, ptr %1595, align 1
  %1596 = xor i32 %1586, %1584
  %1597 = xor i32 %1596, 4
  %1598 = trunc i32 %1597 to i8
  %1599 = lshr i8 %1598, 4
  %1600 = and i8 %1599, 1
  %1601 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1600, ptr %1601, align 1
  %1602 = icmp eq i32 %1586, 0
  %1603 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1602, i32 noundef %1584, i32 noundef 4, i32 noundef %1586) #3
  %1604 = zext i1 %1603 to i8
  %1605 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1604, ptr %1605, align 1
  %1606 = icmp slt i32 %1586, 0
  %1607 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1606, i32 noundef %1584, i32 noundef 4, i32 noundef %1586) #3
  %1608 = zext i1 %1607 to i8
  %1609 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1608, ptr %1609, align 1
  %1610 = lshr i32 %1596, 31
  %1611 = xor i32 %1586, 4
  %1612 = lshr i32 %1611, 31
  %1613 = add nuw nsw i32 %1610, %1612
  %1614 = icmp eq i32 %1613, 2
  %1615 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1614, i32 noundef %1584, i32 noundef 4, i32 noundef %1586) #3
  %1616 = zext i1 %1615 to i8
  %1617 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1616, ptr %1617, align 1
  store ptr %1585, ptr %MEMORY, align 4
  br label %1618

1618:                                             ; preds = %1581
  %1619 = load i32, ptr %NEXT_PC, align 4
  store i32 %1619, ptr %PC, align 4
  %1620 = add i32 %1619, 2
  store i32 %1620, ptr %NEXT_PC, align 4
  %1621 = load i32, ptr %EDX, align 4
  %1622 = load i32, ptr %EDI, align 4
  %1623 = load ptr, ptr %MEMORY, align 4
  %1624 = sub i32 %1621, %1622
  %1625 = icmp ult i32 %1621, %1622
  %1626 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1625, i32 noundef %1621, i32 noundef %1622, i32 noundef %1624) #3
  %1627 = zext i1 %1626 to i8
  %1628 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1627, ptr %1628, align 1
  %1629 = trunc i32 %1624 to i8
  %1630 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1629)
  %1631 = and i8 %1630, 1
  %1632 = xor i8 %1631, 1
  %1633 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1632, ptr %1633, align 1
  %1634 = xor i32 %1624, %1621
  %1635 = xor i32 %1634, %1622
  %1636 = trunc i32 %1635 to i8
  %1637 = lshr i8 %1636, 4
  %1638 = and i8 %1637, 1
  %1639 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1638, ptr %1639, align 1
  %1640 = icmp eq i32 %1621, %1622
  %1641 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1640, i32 noundef %1621, i32 noundef %1622, i32 noundef %1624) #3
  %1642 = zext i1 %1641 to i8
  %1643 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1642, ptr %1643, align 1
  %1644 = icmp slt i32 %1624, 0
  %1645 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1644, i32 noundef %1621, i32 noundef %1622, i32 noundef %1624) #3
  %1646 = zext i1 %1645 to i8
  %1647 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1646, ptr %1647, align 1
  %1648 = xor i32 %1622, %1621
  %1649 = lshr i32 %1648, 31
  %1650 = lshr i32 %1634, 31
  %1651 = add nuw nsw i32 %1650, %1649
  %1652 = icmp eq i32 %1651, 2
  %1653 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1652, i32 noundef %1621, i32 noundef %1622, i32 noundef %1624) #3
  %1654 = zext i1 %1653 to i8
  %1655 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1654, ptr %1655, align 1
  store ptr %1623, ptr %MEMORY, align 4
  br label %1656

1656:                                             ; preds = %1618
  %1657 = load i32, ptr %NEXT_PC, align 4
  store i32 %1657, ptr %PC, align 4
  %1658 = add i32 %1657, 2
  store i32 %1658, ptr %NEXT_PC, align 4
  %1659 = load i32, ptr %NEXT_PC, align 4
  %1660 = sub i32 %1659, 26
  %1661 = load i32, ptr %NEXT_PC, align 4
  %1662 = load ptr, ptr %MEMORY, align 4
  %1663 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1664 = load i8, ptr %1663, align 1
  %1665 = icmp ne i8 %1664, 0
  %1666 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1665) #4
  %1667 = zext i1 %1666 to i8
  store i8 %1667, ptr %BRANCH_TAKEN, align 1
  %1668 = select i1 %1666, i32 %1660, i32 %1661
  store i32 %1668, ptr %NEXT_PC, align 4
  store ptr %1662, ptr %MEMORY, align 4
  %1669 = load i8, ptr %BRANCH_TAKEN, align 1
  %1670 = icmp eq i8 %1669, 1
  br i1 %1670, label %1329, label %1278

1671:                                             ; preds = %1278
  %1672 = load i32, ptr %NEXT_PC, align 4
  store i32 %1672, ptr %PC, align 4
  %1673 = add i32 %1672, 2
  store i32 %1673, ptr %NEXT_PC, align 4
  %1674 = load i32, ptr %ECX, align 4
  %1675 = load ptr, ptr %MEMORY, align 4
  store i32 %1674, ptr %EAX, align 4
  store ptr %1675, ptr %MEMORY, align 4
  br label %1676

1676:                                             ; preds = %1671
  %1677 = load i32, ptr %NEXT_PC, align 4
  store i32 %1677, ptr %PC, align 4
  %1678 = add i32 %1677, 1
  store i32 %1678, ptr %NEXT_PC, align 4
  %1679 = load ptr, ptr %MEMORY, align 4
  %1680 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1681 = load i32, ptr %1680, align 8
  %1682 = add i32 %1681, 4
  store i32 %1682, ptr %1680, align 8
  %1683 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1684 = load i32, ptr %1683, align 8
  %1685 = add i32 %1684, %1681
  %1686 = call noundef i32 @__remill_read_memory_32(ptr noundef %1679, i32 noundef %1685) #3
  store i32 %1686, ptr %EDI, align 4
  store ptr %1679, ptr %MEMORY, align 4
  br label %1687

1687:                                             ; preds = %1676
  %1688 = load i32, ptr %NEXT_PC, align 4
  store i32 %1688, ptr %PC, align 4
  %1689 = add i32 %1688, 1
  store i32 %1689, ptr %NEXT_PC, align 4
  %1690 = load ptr, ptr %MEMORY, align 4
  %1691 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1692 = load i32, ptr %1691, align 8
  %1693 = add i32 %1692, 4
  store i32 %1693, ptr %1691, align 8
  %1694 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1695 = load i32, ptr %1694, align 8
  %1696 = add i32 %1695, %1692
  %1697 = call noundef i32 @__remill_read_memory_32(ptr noundef %1690, i32 noundef %1696) #3
  store i32 %1697, ptr %ESI, align 4
  store ptr %1690, ptr %MEMORY, align 4
  br label %1698

1698:                                             ; preds = %1687
  %1699 = load i32, ptr %NEXT_PC, align 4
  store i32 %1699, ptr %PC, align 4
  %1700 = add i32 %1699, 1
  store i32 %1700, ptr %NEXT_PC, align 4
  %1701 = load ptr, ptr %MEMORY, align 4
  %1702 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1703 = load i32, ptr %1702, align 8
  %1704 = add i32 %1703, 4
  store i32 %1704, ptr %1702, align 8
  %1705 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1706 = load i32, ptr %1705, align 8
  %1707 = add i32 %1706, %1703
  %1708 = call noundef i32 @__remill_read_memory_32(ptr noundef %1701, i32 noundef %1707) #3
  store i32 %1708, ptr %EBX, align 4
  store ptr %1701, ptr %MEMORY, align 4
  br label %1709

1709:                                             ; preds = %1698
  %1710 = load i32, ptr %NEXT_PC, align 4
  store i32 %1710, ptr %PC, align 4
  %1711 = add i32 %1710, 2
  store i32 %1711, ptr %NEXT_PC, align 4
  %1712 = load i32, ptr %EBP, align 4
  %1713 = load ptr, ptr %MEMORY, align 4
  store i32 %1712, ptr %ESP, align 4
  store ptr %1713, ptr %MEMORY, align 4
  br label %1714

1714:                                             ; preds = %1709
  %1715 = load i32, ptr %NEXT_PC, align 4
  store i32 %1715, ptr %PC, align 4
  %1716 = add i32 %1715, 1
  store i32 %1716, ptr %NEXT_PC, align 4
  %1717 = load ptr, ptr %MEMORY, align 4
  %1718 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1719 = load i32, ptr %1718, align 8
  %1720 = add i32 %1719, 4
  store i32 %1720, ptr %1718, align 8
  %1721 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1722 = load i32, ptr %1721, align 8
  %1723 = add i32 %1722, %1719
  %1724 = call noundef i32 @__remill_read_memory_32(ptr noundef %1717, i32 noundef %1723) #3
  store i32 %1724, ptr %EBP, align 4
  store ptr %1717, ptr %MEMORY, align 4
  br label %1725

1725:                                             ; preds = %1714
  %1726 = load i32, ptr %NEXT_PC, align 4
  store i32 %1726, ptr %PC, align 4
  %1727 = add i32 %1726, 3
  store i32 %1727, ptr %NEXT_PC, align 4
  %1728 = load ptr, ptr %MEMORY, align 4
  %1729 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1730 = load i32, ptr %1729, align 8
  %1731 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1732 = load i32, ptr %1731, align 8
  %1733 = add i32 %1732, %1730
  %1734 = call noundef i32 @__remill_read_memory_32(ptr noundef %1728, i32 noundef %1733) #3
  %1735 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1734, ptr %1735, align 8
  store i32 %1734, ptr %NEXT_PC, align 4
  %1736 = load i32, ptr %1729, align 8
  %1737 = add i32 8, %1736
  store i32 %1737, ptr %1729, align 8
  store ptr %1728, ptr %MEMORY, align 4
  %1738 = load i32, ptr %NEXT_PC, align 4
  store i32 %1738, ptr %PC, align 4
  %1739 = load ptr, ptr %MEMORY, align 4
  %1740 = load i32, ptr %PC, align 4
  %1741 = tail call ptr @__remill_function_return(ptr %state, i32 %1740, ptr %1739)
  ret ptr %1741

1742:                                             ; preds = %1522
  %1743 = load i32, ptr %NEXT_PC, align 4
  store i32 %1743, ptr %PC, align 4
  %1744 = add i32 %1743, 1
  store i32 %1744, ptr %NEXT_PC, align 4
  %1745 = load ptr, ptr %MEMORY, align 4
  %1746 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1747 = load i32, ptr %1746, align 8
  %1748 = add i32 %1747, 4
  store i32 %1748, ptr %1746, align 8
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1750 = load i32, ptr %1749, align 8
  %1751 = add i32 %1750, %1747
  %1752 = call noundef i32 @__remill_read_memory_32(ptr noundef %1745, i32 noundef %1751) #3
  store i32 %1752, ptr %EDI, align 4
  store ptr %1745, ptr %MEMORY, align 4
  br label %1753

1753:                                             ; preds = %1742
  %1754 = load i32, ptr %NEXT_PC, align 4
  store i32 %1754, ptr %PC, align 4
  %1755 = add i32 %1754, 1
  store i32 %1755, ptr %NEXT_PC, align 4
  %1756 = load ptr, ptr %MEMORY, align 4
  %1757 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1758 = load i32, ptr %1757, align 8
  %1759 = add i32 %1758, 4
  store i32 %1759, ptr %1757, align 8
  %1760 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1761 = load i32, ptr %1760, align 8
  %1762 = add i32 %1761, %1758
  %1763 = call noundef i32 @__remill_read_memory_32(ptr noundef %1756, i32 noundef %1762) #3
  store i32 %1763, ptr %ESI, align 4
  store ptr %1756, ptr %MEMORY, align 4
  br label %1764

1764:                                             ; preds = %1753
  %1765 = load i32, ptr %NEXT_PC, align 4
  store i32 %1765, ptr %PC, align 4
  %1766 = add i32 %1765, 1
  store i32 %1766, ptr %NEXT_PC, align 4
  %1767 = load ptr, ptr %MEMORY, align 4
  %1768 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1769 = load i32, ptr %1768, align 8
  %1770 = add i32 %1769, 4
  store i32 %1770, ptr %1768, align 8
  %1771 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1772 = load i32, ptr %1771, align 8
  %1773 = add i32 %1772, %1769
  %1774 = call noundef i32 @__remill_read_memory_32(ptr noundef %1767, i32 noundef %1773) #3
  store i32 %1774, ptr %EBX, align 4
  store ptr %1767, ptr %MEMORY, align 4
  br label %1775

1775:                                             ; preds = %1764
  %1776 = load i32, ptr %NEXT_PC, align 4
  store i32 %1776, ptr %PC, align 4
  %1777 = add i32 %1776, 3
  store i32 %1777, ptr %NEXT_PC, align 4
  %1778 = load i32, ptr %ECX, align 4
  %1779 = load i32, ptr %EAX, align 4
  %1780 = load i32, ptr %DSBASE, align 4
  %1781 = add i32 %1779, 8
  %1782 = add i32 %1781, %1780
  %1783 = load ptr, ptr %MEMORY, align 4
  %1784 = call noundef i32 @__remill_read_memory_32(ptr noundef %1783, i32 noundef %1782) #3
  %1785 = add i32 %1784, %1778
  store i32 %1785, ptr %ECX, align 4
  %1786 = icmp ult i32 %1785, %1778
  %1787 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1786, i32 noundef %1778, i32 noundef %1784, i32 noundef %1785) #3
  %1788 = zext i1 %1787 to i8
  %1789 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1788, ptr %1789, align 1
  %1790 = trunc i32 %1785 to i8
  %1791 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1790)
  %1792 = and i8 %1791, 1
  %1793 = xor i8 %1792, 1
  %1794 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1793, ptr %1794, align 1
  %1795 = xor i32 %1785, %1778
  %1796 = xor i32 %1795, %1784
  %1797 = trunc i32 %1796 to i8
  %1798 = lshr i8 %1797, 4
  %1799 = and i8 %1798, 1
  %1800 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1799, ptr %1800, align 1
  %1801 = icmp eq i32 %1785, 0
  %1802 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1801, i32 noundef %1778, i32 noundef %1784, i32 noundef %1785) #3
  %1803 = zext i1 %1802 to i8
  %1804 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1803, ptr %1804, align 1
  %1805 = icmp slt i32 %1785, 0
  %1806 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1805, i32 noundef %1778, i32 noundef %1784, i32 noundef %1785) #3
  %1807 = zext i1 %1806 to i8
  %1808 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1807, ptr %1808, align 1
  %1809 = lshr i32 %1795, 31
  %1810 = xor i32 %1785, %1784
  %1811 = lshr i32 %1810, 31
  %1812 = add nuw nsw i32 %1809, %1811
  %1813 = icmp eq i32 %1812, 2
  %1814 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1813, i32 noundef %1778, i32 noundef %1784, i32 noundef %1785) #3
  %1815 = zext i1 %1814 to i8
  %1816 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1815, ptr %1816, align 1
  store ptr %1783, ptr %MEMORY, align 4
  br label %1817

1817:                                             ; preds = %1775
  %1818 = load i32, ptr %NEXT_PC, align 4
  store i32 %1818, ptr %PC, align 4
  %1819 = add i32 %1818, 2
  store i32 %1819, ptr %NEXT_PC, align 4
  %1820 = load i32, ptr %ECX, align 4
  %1821 = load ptr, ptr %MEMORY, align 4
  store i32 %1820, ptr %EAX, align 4
  store ptr %1821, ptr %MEMORY, align 4
  br label %1822

1822:                                             ; preds = %1817
  %1823 = load i32, ptr %NEXT_PC, align 4
  store i32 %1823, ptr %PC, align 4
  %1824 = add i32 %1823, 2
  store i32 %1824, ptr %NEXT_PC, align 4
  %1825 = load i32, ptr %EBP, align 4
  %1826 = load ptr, ptr %MEMORY, align 4
  store i32 %1825, ptr %ESP, align 4
  store ptr %1826, ptr %MEMORY, align 4
  br label %1827

1827:                                             ; preds = %1822
  %1828 = load i32, ptr %NEXT_PC, align 4
  store i32 %1828, ptr %PC, align 4
  %1829 = add i32 %1828, 1
  store i32 %1829, ptr %NEXT_PC, align 4
  %1830 = load ptr, ptr %MEMORY, align 4
  %1831 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1832 = load i32, ptr %1831, align 8
  %1833 = add i32 %1832, 4
  store i32 %1833, ptr %1831, align 8
  %1834 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1835 = load i32, ptr %1834, align 8
  %1836 = add i32 %1835, %1832
  %1837 = call noundef i32 @__remill_read_memory_32(ptr noundef %1830, i32 noundef %1836) #3
  store i32 %1837, ptr %EBP, align 4
  store ptr %1830, ptr %MEMORY, align 4
  br label %1838

1838:                                             ; preds = %1827
  %1839 = load i32, ptr %NEXT_PC, align 4
  store i32 %1839, ptr %PC, align 4
  %1840 = add i32 %1839, 3
  store i32 %1840, ptr %NEXT_PC, align 4
  %1841 = load ptr, ptr %MEMORY, align 4
  %1842 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1843 = load i32, ptr %1842, align 8
  %1844 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1845 = load i32, ptr %1844, align 8
  %1846 = add i32 %1845, %1843
  %1847 = call noundef i32 @__remill_read_memory_32(ptr noundef %1841, i32 noundef %1846) #3
  %1848 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1847, ptr %1848, align 8
  store i32 %1847, ptr %NEXT_PC, align 4
  %1849 = load i32, ptr %1842, align 8
  %1850 = add i32 8, %1849
  store i32 %1850, ptr %1842, align 8
  store ptr %1841, ptr %MEMORY, align 4
  %1851 = load i32, ptr %NEXT_PC, align 4
  store i32 %1851, ptr %PC, align 4
  %1852 = load ptr, ptr %MEMORY, align 4
  %1853 = load i32, ptr %PC, align 4
  %1854 = tail call ptr @__remill_function_return(ptr %state, i32 %1853, ptr %1852)
  ret ptr %1854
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
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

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

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #2

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
