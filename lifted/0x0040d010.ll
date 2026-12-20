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

define ptr @sub_40d010(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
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
  %44 = add i32 %43, 1
  store i32 %44, ptr %NEXT_PC, align 4
  %45 = load i32, ptr %ESI, align 4
  %46 = load ptr, ptr %MEMORY, align 4
  %47 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %48 = load i32, ptr %47, align 8
  %49 = add i32 %48, -4
  %50 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %51 = load i32, ptr %50, align 8
  %52 = add i32 %49, %51
  %53 = call noundef ptr @__remill_write_memory_32(ptr noundef %46, i32 noundef %52, i32 noundef %45) #3
  store i32 %49, ptr %47, align 8
  store ptr %53, ptr %MEMORY, align 4
  br label %54

54:                                               ; preds = %42
  %55 = load i32, ptr %NEXT_PC, align 4
  store i32 %55, ptr %PC, align 4
  %56 = add i32 %55, 2
  store i32 %56, ptr %NEXT_PC, align 4
  %57 = load i32, ptr %ECX, align 4
  %58 = load ptr, ptr %MEMORY, align 4
  store i32 %57, ptr %ESI, align 4
  store ptr %58, ptr %MEMORY, align 4
  br label %59

59:                                               ; preds = %54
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
  %73 = add i32 %72, 4
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %ESI, align 4
  %75 = load i32, ptr %DSBASE, align 4
  %76 = add i32 %74, 16
  %77 = add i32 %76, %75
  %78 = load ptr, ptr %MEMORY, align 4
  %79 = call noundef i32 @__remill_read_memory_32(ptr noundef %78, i32 noundef %77) #3
  %80 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %79, i32 noundef 0, i32 noundef %79) #3
  %81 = zext i1 %80 to i8
  %82 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %81, ptr %82, align 1
  %83 = trunc i32 %79 to i8
  %84 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %83)
  %85 = and i8 %84, 1
  %86 = xor i8 %85, 1
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %86, ptr %87, align 1
  %88 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %88, align 1
  %89 = icmp eq i32 %79, 0
  %90 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %89, i32 noundef %79, i32 noundef 0, i32 noundef %79) #3
  %91 = zext i1 %90 to i8
  %92 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %91, ptr %92, align 1
  %93 = icmp slt i32 %79, 0
  %94 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %93, i32 noundef %79, i32 noundef 0, i32 noundef %79) #3
  %95 = zext i1 %94 to i8
  %96 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %95, ptr %96, align 1
  %97 = lshr i32 %79, 31
  %98 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %79, i32 noundef 0, i32 noundef %79) #3
  %99 = zext i1 %98 to i8
  %100 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %99, ptr %100, align 1
  store ptr %78, ptr %MEMORY, align 4
  br label %101

101:                                              ; preds = %71
  %102 = load i32, ptr %NEXT_PC, align 4
  store i32 %102, ptr %PC, align 4
  %103 = add i32 %102, 2
  store i32 %103, ptr %NEXT_PC, align 4
  %104 = load i32, ptr %NEXT_PC, align 4
  %105 = add i32 %104, 6
  %106 = load i32, ptr %NEXT_PC, align 4
  %107 = load ptr, ptr %MEMORY, align 4
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %109 = load i8, ptr %108, align 1
  %110 = icmp ne i8 %109, 0
  %111 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %110) #4
  %112 = zext i1 %111 to i8
  store i8 %112, ptr %BRANCH_TAKEN, align 1
  %113 = select i1 %111, i32 %105, i32 %106
  store i32 %113, ptr %NEXT_PC, align 4
  store ptr %107, ptr %MEMORY, align 4
  %114 = load i8, ptr %BRANCH_TAKEN, align 1
  %115 = icmp eq i8 %114, 1
  br i1 %115, label %116, label %125

116:                                              ; preds = %137, %101
  %117 = load i32, ptr %NEXT_PC, align 4
  store i32 %117, ptr %PC, align 4
  %118 = add i32 %117, 3
  store i32 %118, ptr %NEXT_PC, align 4
  %119 = load i32, ptr %EBP, align 4
  %120 = load i32, ptr %SSBASE, align 4
  %121 = add i32 %119, 8
  %122 = add i32 %121, %120
  %123 = load ptr, ptr %MEMORY, align 4
  %124 = call noundef i32 @__remill_read_memory_32(ptr noundef %123, i32 noundef %122) #3
  store i32 %124, ptr %EDI, align 4
  store ptr %123, ptr %MEMORY, align 4
  br label %156

125:                                              ; preds = %101
  %126 = load i32, ptr %NEXT_PC, align 4
  store i32 %126, ptr %PC, align 4
  %127 = add i32 %126, 1
  store i32 %127, ptr %NEXT_PC, align 4
  %128 = load i32, ptr %ESI, align 4
  %129 = load ptr, ptr %MEMORY, align 4
  %130 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %131 = load i32, ptr %130, align 8
  %132 = add i32 %131, -4
  %133 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %134 = load i32, ptr %133, align 8
  %135 = add i32 %132, %134
  %136 = call noundef ptr @__remill_write_memory_32(ptr noundef %129, i32 noundef %135, i32 noundef %128) #3
  store i32 %132, ptr %130, align 8
  store ptr %136, ptr %MEMORY, align 4
  br label %137

137:                                              ; preds = %125
  %138 = load i32, ptr %NEXT_PC, align 4
  store i32 %138, ptr %PC, align 4
  %139 = add i32 %138, 5
  store i32 %139, ptr %NEXT_PC, align 4
  %140 = load i32, ptr %NEXT_PC, align 4
  %141 = add i32 %140, 9227
  %142 = load i32, ptr %NEXT_PC, align 4
  %143 = load ptr, ptr %MEMORY, align 4
  %144 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %145 = load i32, ptr %144, align 8
  %146 = add i32 %145, -4
  %147 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %148 = load i32, ptr %147, align 8
  %149 = add i32 %146, %148
  %150 = call noundef ptr @__remill_write_memory_32(ptr noundef %143, i32 noundef %149, i32 noundef %142) #3
  store i32 %146, ptr %144, align 8
  %151 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %141, ptr %151, align 8
  store i32 %141, ptr %NEXT_PC, align 4
  store i32 %142, ptr %RETURN_PC, align 4
  store ptr %150, ptr %MEMORY, align 4
  %152 = load ptr, ptr %MEMORY, align 4
  %153 = load i32, ptr %PC, align 4
  %154 = call ptr @sub_40f430(ptr %state, i32 %153, ptr %152)
  %155 = load i32, ptr %RETURN_PC, align 4
  store i32 %155, ptr %NEXT_PC, align 4
  br label %116

156:                                              ; preds = %116
  %157 = load i32, ptr %NEXT_PC, align 4
  store i32 %157, ptr %PC, align 4
  %158 = add i32 %157, 2
  store i32 %158, ptr %NEXT_PC, align 4
  %159 = load i32, ptr %ESI, align 4
  %160 = load i32, ptr %EDI, align 4
  %161 = load ptr, ptr %MEMORY, align 4
  %162 = sub i32 %159, %160
  %163 = icmp ult i32 %159, %160
  %164 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %163, i32 noundef %159, i32 noundef %160, i32 noundef %162) #3
  %165 = zext i1 %164 to i8
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %165, ptr %166, align 1
  %167 = trunc i32 %162 to i8
  %168 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %167)
  %169 = and i8 %168, 1
  %170 = xor i8 %169, 1
  %171 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %170, ptr %171, align 1
  %172 = xor i32 %162, %159
  %173 = xor i32 %172, %160
  %174 = trunc i32 %173 to i8
  %175 = lshr i8 %174, 4
  %176 = and i8 %175, 1
  %177 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %176, ptr %177, align 1
  %178 = icmp eq i32 %159, %160
  %179 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %178, i32 noundef %159, i32 noundef %160, i32 noundef %162) #3
  %180 = zext i1 %179 to i8
  %181 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %180, ptr %181, align 1
  %182 = icmp slt i32 %162, 0
  %183 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %182, i32 noundef %159, i32 noundef %160, i32 noundef %162) #3
  %184 = zext i1 %183 to i8
  %185 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %184, ptr %185, align 1
  %186 = xor i32 %160, %159
  %187 = lshr i32 %186, 31
  %188 = lshr i32 %172, 31
  %189 = add nuw nsw i32 %188, %187
  %190 = icmp eq i32 %189, 2
  %191 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %190, i32 noundef %159, i32 noundef %160, i32 noundef %162) #3
  %192 = zext i1 %191 to i8
  %193 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %192, ptr %193, align 1
  store ptr %161, ptr %MEMORY, align 4
  br label %194

194:                                              ; preds = %156
  %195 = load i32, ptr %NEXT_PC, align 4
  store i32 %195, ptr %PC, align 4
  %196 = add i32 %195, 2
  store i32 %196, ptr %NEXT_PC, align 4
  %197 = load i32, ptr %NEXT_PC, align 4
  %198 = add i32 %197, 21
  %199 = load i32, ptr %NEXT_PC, align 4
  %200 = load ptr, ptr %MEMORY, align 4
  %201 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %202 = load i8, ptr %201, align 1
  %203 = icmp ne i8 %202, 0
  %204 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %203) #4
  %205 = zext i1 %204 to i8
  store i8 %205, ptr %BRANCH_TAKEN, align 1
  %206 = select i1 %204, i32 %198, i32 %199
  store i32 %206, ptr %NEXT_PC, align 4
  store ptr %200, ptr %MEMORY, align 4
  %207 = load i8, ptr %BRANCH_TAKEN, align 1
  %208 = icmp eq i8 %207, 1
  br i1 %208, label %209, label %221

209:                                              ; preds = %323, %194
  %210 = load i32, ptr %NEXT_PC, align 4
  store i32 %210, ptr %PC, align 4
  %211 = add i32 %210, 1
  store i32 %211, ptr %NEXT_PC, align 4
  %212 = load i32, ptr %ESI, align 4
  %213 = load ptr, ptr %MEMORY, align 4
  %214 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %215 = load i32, ptr %214, align 8
  %216 = add i32 %215, -4
  %217 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %218 = load i32, ptr %217, align 8
  %219 = add i32 %216, %218
  %220 = call noundef ptr @__remill_write_memory_32(ptr noundef %213, i32 noundef %219, i32 noundef %212) #3
  store i32 %216, ptr %214, align 8
  store ptr %220, ptr %MEMORY, align 4
  br label %342

221:                                              ; preds = %194
  %222 = load i32, ptr %NEXT_PC, align 4
  store i32 %222, ptr %PC, align 4
  %223 = add i32 %222, 4
  store i32 %223, ptr %NEXT_PC, align 4
  %224 = load i32, ptr %EDI, align 4
  %225 = load i32, ptr %DSBASE, align 4
  %226 = add i32 %224, 20
  %227 = add i32 %226, %225
  %228 = load ptr, ptr %MEMORY, align 4
  %229 = call noundef i32 @__remill_read_memory_32(ptr noundef %228, i32 noundef %227) #3
  %230 = sub i32 %229, 16
  %231 = icmp ult i32 %229, 16
  %232 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %231, i32 noundef %229, i32 noundef 16, i32 noundef %230) #3
  %233 = zext i1 %232 to i8
  %234 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %233, ptr %234, align 1
  %235 = trunc i32 %230 to i8
  %236 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %235)
  %237 = and i8 %236, 1
  %238 = xor i8 %237, 1
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %238, ptr %239, align 1
  %240 = xor i32 %230, %229
  %241 = xor i32 %240, 16
  %242 = trunc i32 %241 to i8
  %243 = lshr i8 %242, 4
  %244 = and i8 %243, 1
  %245 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %244, ptr %245, align 1
  %246 = icmp eq i32 %229, 16
  %247 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %246, i32 noundef %229, i32 noundef 16, i32 noundef %230) #3
  %248 = zext i1 %247 to i8
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %248, ptr %249, align 1
  %250 = icmp slt i32 %230, 0
  %251 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %250, i32 noundef %229, i32 noundef 16, i32 noundef %230) #3
  %252 = zext i1 %251 to i8
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %252, ptr %253, align 1
  %254 = xor i32 %229, 16
  %255 = lshr i32 %254, 31
  %256 = lshr i32 %240, 31
  %257 = add nuw nsw i32 %256, %255
  %258 = icmp eq i32 %257, 2
  %259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %258, i32 noundef %229, i32 noundef 16, i32 noundef %230) #3
  %260 = zext i1 %259 to i8
  %261 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %260, ptr %261, align 1
  store ptr %228, ptr %MEMORY, align 4
  br label %262

262:                                              ; preds = %221
  %263 = load i32, ptr %NEXT_PC, align 4
  store i32 %263, ptr %PC, align 4
  %264 = add i32 %263, 2
  store i32 %264, ptr %NEXT_PC, align 4
  %265 = load i32, ptr %EDI, align 4
  %266 = load ptr, ptr %MEMORY, align 4
  store i32 %265, ptr %EAX, align 4
  store ptr %266, ptr %MEMORY, align 4
  br label %267

267:                                              ; preds = %262
  %268 = load i32, ptr %NEXT_PC, align 4
  store i32 %268, ptr %PC, align 4
  %269 = add i32 %268, 2
  store i32 %269, ptr %NEXT_PC, align 4
  %270 = load i32, ptr %NEXT_PC, align 4
  %271 = add i32 %270, 2
  %272 = load i32, ptr %NEXT_PC, align 4
  %273 = load ptr, ptr %MEMORY, align 4
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %275 = load i8, ptr %274, align 1
  %276 = icmp ne i8 %275, 0
  %277 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %276) #4
  %278 = zext i1 %277 to i8
  store i8 %278, ptr %BRANCH_TAKEN, align 1
  %279 = select i1 %277, i32 %271, i32 %272
  store i32 %279, ptr %NEXT_PC, align 4
  store ptr %273, ptr %MEMORY, align 4
  %280 = load i8, ptr %BRANCH_TAKEN, align 1
  %281 = icmp eq i8 %280, 1
  br i1 %281, label %282, label %298

282:                                              ; preds = %298, %267
  %283 = load i32, ptr %NEXT_PC, align 4
  store i32 %283, ptr %PC, align 4
  %284 = add i32 %283, 3
  store i32 %284, ptr %NEXT_PC, align 4
  %285 = load i32, ptr %EDI, align 4
  %286 = load i32, ptr %DSBASE, align 4
  %287 = add i32 %285, 16
  %288 = add i32 %287, %286
  %289 = load ptr, ptr %MEMORY, align 4
  %290 = call noundef i32 @__remill_read_memory_32(ptr noundef %289, i32 noundef %288) #3
  %291 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %292 = load i32, ptr %291, align 8
  %293 = add i32 %292, -4
  %294 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %295 = load i32, ptr %294, align 8
  %296 = add i32 %293, %295
  %297 = call noundef ptr @__remill_write_memory_32(ptr noundef %289, i32 noundef %296, i32 noundef %290) #3
  store i32 %293, ptr %291, align 8
  store ptr %297, ptr %MEMORY, align 4
  br label %306

298:                                              ; preds = %267
  %299 = load i32, ptr %NEXT_PC, align 4
  store i32 %299, ptr %PC, align 4
  %300 = add i32 %299, 2
  store i32 %300, ptr %NEXT_PC, align 4
  %301 = load i32, ptr %EDI, align 4
  %302 = load i32, ptr %DSBASE, align 4
  %303 = add i32 %301, %302
  %304 = load ptr, ptr %MEMORY, align 4
  %305 = call noundef i32 @__remill_read_memory_32(ptr noundef %304, i32 noundef %303) #3
  store i32 %305, ptr %EAX, align 4
  store ptr %304, ptr %MEMORY, align 4
  br label %282

306:                                              ; preds = %282
  %307 = load i32, ptr %NEXT_PC, align 4
  store i32 %307, ptr %PC, align 4
  %308 = add i32 %307, 2
  store i32 %308, ptr %NEXT_PC, align 4
  %309 = load i32, ptr %ESI, align 4
  %310 = load ptr, ptr %MEMORY, align 4
  store i32 %309, ptr %ECX, align 4
  store ptr %310, ptr %MEMORY, align 4
  br label %311

311:                                              ; preds = %306
  %312 = load i32, ptr %NEXT_PC, align 4
  store i32 %312, ptr %PC, align 4
  %313 = add i32 %312, 1
  store i32 %313, ptr %NEXT_PC, align 4
  %314 = load i32, ptr %EAX, align 4
  %315 = load ptr, ptr %MEMORY, align 4
  %316 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %317 = load i32, ptr %316, align 8
  %318 = add i32 %317, -4
  %319 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %320 = load i32, ptr %319, align 8
  %321 = add i32 %318, %320
  %322 = call noundef ptr @__remill_write_memory_32(ptr noundef %315, i32 noundef %321, i32 noundef %314) #3
  store i32 %318, ptr %316, align 8
  store ptr %322, ptr %MEMORY, align 4
  br label %323

323:                                              ; preds = %311
  %324 = load i32, ptr %NEXT_PC, align 4
  store i32 %324, ptr %PC, align 4
  %325 = add i32 %324, 5
  store i32 %325, ptr %NEXT_PC, align 4
  %326 = load i32, ptr %NEXT_PC, align 4
  %327 = add i32 %326, 4495
  %328 = load i32, ptr %NEXT_PC, align 4
  %329 = load ptr, ptr %MEMORY, align 4
  %330 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %331 = load i32, ptr %330, align 8
  %332 = add i32 %331, -4
  %333 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %334 = load i32, ptr %333, align 8
  %335 = add i32 %332, %334
  %336 = call noundef ptr @__remill_write_memory_32(ptr noundef %329, i32 noundef %335, i32 noundef %328) #3
  store i32 %332, ptr %330, align 8
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %327, ptr %337, align 8
  store i32 %327, ptr %NEXT_PC, align 4
  store i32 %328, ptr %RETURN_PC, align 4
  store ptr %336, ptr %MEMORY, align 4
  %338 = load ptr, ptr %MEMORY, align 4
  %339 = load i32, ptr %PC, align 4
  %340 = call ptr @sub_40e1d0(ptr %state, i32 %339, ptr %338)
  %341 = load i32, ptr %RETURN_PC, align 4
  store i32 %341, ptr %NEXT_PC, align 4
  br label %209

342:                                              ; preds = %209
  %343 = load i32, ptr %NEXT_PC, align 4
  store i32 %343, ptr %PC, align 4
  %344 = add i32 %343, 1
  store i32 %344, ptr %NEXT_PC, align 4
  %345 = load i32, ptr %EDI, align 4
  %346 = load ptr, ptr %MEMORY, align 4
  %347 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %348 = load i32, ptr %347, align 8
  %349 = add i32 %348, -4
  %350 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %351 = load i32, ptr %350, align 8
  %352 = add i32 %349, %351
  %353 = call noundef ptr @__remill_write_memory_32(ptr noundef %346, i32 noundef %352, i32 noundef %345) #3
  store i32 %349, ptr %347, align 8
  store ptr %353, ptr %MEMORY, align 4
  br label %354

354:                                              ; preds = %342
  %355 = load i32, ptr %NEXT_PC, align 4
  store i32 %355, ptr %PC, align 4
  %356 = add i32 %355, 5
  store i32 %356, ptr %NEXT_PC, align 4
  %357 = load i32, ptr %NEXT_PC, align 4
  %358 = add i32 %357, 7400
  %359 = load i32, ptr %NEXT_PC, align 4
  %360 = load ptr, ptr %MEMORY, align 4
  %361 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %362 = load i32, ptr %361, align 8
  %363 = add i32 %362, -4
  %364 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %365 = load i32, ptr %364, align 8
  %366 = add i32 %363, %365
  %367 = call noundef ptr @__remill_write_memory_32(ptr noundef %360, i32 noundef %366, i32 noundef %359) #3
  store i32 %363, ptr %361, align 8
  %368 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %358, ptr %368, align 8
  store i32 %358, ptr %NEXT_PC, align 4
  store i32 %359, ptr %RETURN_PC, align 4
  store ptr %367, ptr %MEMORY, align 4
  %369 = load ptr, ptr %MEMORY, align 4
  %370 = load i32, ptr %PC, align 4
  %371 = call ptr @sub_40ed30(ptr %state, i32 %370, ptr %369)
  %372 = load i32, ptr %RETURN_PC, align 4
  store i32 %372, ptr %NEXT_PC, align 4
  br label %373

373:                                              ; preds = %354
  %374 = load i32, ptr %NEXT_PC, align 4
  store i32 %374, ptr %PC, align 4
  %375 = add i32 %374, 1
  store i32 %375, ptr %NEXT_PC, align 4
  %376 = load i32, ptr %EDI, align 4
  %377 = load ptr, ptr %MEMORY, align 4
  %378 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %379 = load i32, ptr %378, align 8
  %380 = add i32 %379, -4
  %381 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %382 = load i32, ptr %381, align 8
  %383 = add i32 %380, %382
  %384 = call noundef ptr @__remill_write_memory_32(ptr noundef %377, i32 noundef %383, i32 noundef %376) #3
  store i32 %380, ptr %378, align 8
  store ptr %384, ptr %MEMORY, align 4
  br label %385

385:                                              ; preds = %373
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 5
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %NEXT_PC, align 4
  %389 = add i32 %388, 8770
  %390 = load i32, ptr %NEXT_PC, align 4
  %391 = load ptr, ptr %MEMORY, align 4
  %392 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %393 = load i32, ptr %392, align 8
  %394 = add i32 %393, -4
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %396 = load i32, ptr %395, align 8
  %397 = add i32 %394, %396
  %398 = call noundef ptr @__remill_write_memory_32(ptr noundef %391, i32 noundef %397, i32 noundef %390) #3
  store i32 %394, ptr %392, align 8
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %389, ptr %399, align 8
  store i32 %389, ptr %NEXT_PC, align 4
  store i32 %390, ptr %RETURN_PC, align 4
  store ptr %398, ptr %MEMORY, align 4
  %400 = load ptr, ptr %MEMORY, align 4
  %401 = load i32, ptr %PC, align 4
  %402 = call ptr @sub_40f290(ptr %state, i32 %401, ptr %400)
  %403 = load i32, ptr %RETURN_PC, align 4
  store i32 %403, ptr %NEXT_PC, align 4
  br label %404

404:                                              ; preds = %385
  %405 = load i32, ptr %NEXT_PC, align 4
  store i32 %405, ptr %PC, align 4
  %406 = add i32 %405, 4
  store i32 %406, ptr %NEXT_PC, align 4
  %407 = load i32, ptr %EBP, align 4
  %408 = load i32, ptr %SSBASE, align 4
  %409 = add i32 %407, 12
  %410 = add i32 %409, %408
  %411 = load ptr, ptr %MEMORY, align 4
  %412 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %411, i32 noundef %410) #3
  %413 = zext i8 %412 to i32
  %414 = zext i8 %412 to i32
  %415 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %413, i32 noundef 0, i32 noundef %414) #3
  %416 = zext i1 %415 to i8
  %417 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %416, ptr %417, align 1
  %418 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %412)
  %419 = and i8 %418, 1
  %420 = xor i8 %419, 1
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %420, ptr %421, align 1
  %422 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %422, align 1
  %423 = icmp eq i8 %412, 0
  %424 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %423, i32 noundef %413, i32 noundef 0, i32 noundef %414) #3
  %425 = zext i1 %424 to i8
  %426 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %425, ptr %426, align 1
  %427 = icmp slt i8 %412, 0
  %428 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %427, i32 noundef %413, i32 noundef 0, i32 noundef %414) #3
  %429 = zext i1 %428 to i8
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %429, ptr %430, align 1
  %431 = lshr i8 %412, 7
  %432 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %413, i32 noundef 0, i32 noundef %414) #3
  %433 = zext i1 %432 to i8
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %433, ptr %434, align 1
  store ptr %411, ptr %MEMORY, align 4
  br label %435

435:                                              ; preds = %404
  %436 = load i32, ptr %NEXT_PC, align 4
  store i32 %436, ptr %PC, align 4
  %437 = add i32 %436, 2
  store i32 %437, ptr %NEXT_PC, align 4
  %438 = load i32, ptr %NEXT_PC, align 4
  %439 = add i32 %438, 8
  %440 = load i32, ptr %NEXT_PC, align 4
  %441 = load ptr, ptr %MEMORY, align 4
  %442 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %443 = load i8, ptr %442, align 1
  %444 = icmp ne i8 %443, 0
  %445 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %444) #4
  %446 = zext i1 %445 to i8
  store i8 %446, ptr %BRANCH_TAKEN, align 1
  %447 = select i1 %445, i32 %439, i32 %440
  store i32 %447, ptr %NEXT_PC, align 4
  store ptr %441, ptr %MEMORY, align 4
  %448 = load i8, ptr %BRANCH_TAKEN, align 1
  %449 = icmp eq i8 %448, 1
  br i1 %449, label %450, label %461

450:                                              ; preds = %478, %435
  %451 = load i32, ptr %NEXT_PC, align 4
  store i32 %451, ptr %PC, align 4
  %452 = add i32 %451, 2
  store i32 %452, ptr %NEXT_PC, align 4
  %453 = load ptr, ptr %MEMORY, align 4
  %454 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %455 = load i32, ptr %454, align 8
  %456 = add i32 %455, -4
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %458 = load i32, ptr %457, align 8
  %459 = add i32 %456, %458
  %460 = call noundef ptr @__remill_write_memory_32(ptr noundef %453, i32 noundef %459, i32 noundef 0) #3
  store i32 %456, ptr %454, align 8
  store ptr %460, ptr %MEMORY, align 4
  br label %497

461:                                              ; preds = %435
  %462 = load i32, ptr %NEXT_PC, align 4
  store i32 %462, ptr %PC, align 4
  %463 = add i32 %462, 1
  store i32 %463, ptr %NEXT_PC, align 4
  %464 = load i32, ptr %ECX, align 4
  %465 = load ptr, ptr %MEMORY, align 4
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %467 = load i32, ptr %466, align 8
  %468 = add i32 %467, -4
  %469 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %470 = load i32, ptr %469, align 8
  %471 = add i32 %468, %470
  %472 = call noundef ptr @__remill_write_memory_32(ptr noundef %465, i32 noundef %471, i32 noundef %464) #3
  store i32 %468, ptr %466, align 8
  store ptr %472, ptr %MEMORY, align 4
  br label %473

473:                                              ; preds = %461
  %474 = load i32, ptr %NEXT_PC, align 4
  store i32 %474, ptr %PC, align 4
  %475 = add i32 %474, 2
  store i32 %475, ptr %NEXT_PC, align 4
  %476 = load i32, ptr %ESI, align 4
  %477 = load ptr, ptr %MEMORY, align 4
  store i32 %476, ptr %ECX, align 4
  store ptr %477, ptr %MEMORY, align 4
  br label %478

478:                                              ; preds = %473
  %479 = load i32, ptr %NEXT_PC, align 4
  store i32 %479, ptr %PC, align 4
  %480 = add i32 %479, 5
  store i32 %480, ptr %NEXT_PC, align 4
  %481 = load i32, ptr %NEXT_PC, align 4
  %482 = add i32 %481, 612
  %483 = load i32, ptr %NEXT_PC, align 4
  %484 = load ptr, ptr %MEMORY, align 4
  %485 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %486 = load i32, ptr %485, align 8
  %487 = add i32 %486, -4
  %488 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %489 = load i32, ptr %488, align 8
  %490 = add i32 %487, %489
  %491 = call noundef ptr @__remill_write_memory_32(ptr noundef %484, i32 noundef %490, i32 noundef %483) #3
  store i32 %487, ptr %485, align 8
  %492 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %482, ptr %492, align 8
  store i32 %482, ptr %NEXT_PC, align 4
  store i32 %483, ptr %RETURN_PC, align 4
  store ptr %491, ptr %MEMORY, align 4
  %493 = load ptr, ptr %MEMORY, align 4
  %494 = load i32, ptr %PC, align 4
  %495 = call ptr @sub_40d2c0(ptr %state, i32 %494, ptr %493)
  %496 = load i32, ptr %RETURN_PC, align 4
  store i32 %496, ptr %NEXT_PC, align 4
  br label %450

497:                                              ; preds = %450
  %498 = load i32, ptr %NEXT_PC, align 4
  store i32 %498, ptr %PC, align 4
  %499 = add i32 %498, 3
  store i32 %499, ptr %NEXT_PC, align 4
  %500 = load i32, ptr %ESI, align 4
  %501 = add i32 %500, 48
  %502 = load ptr, ptr %MEMORY, align 4
  store i32 %501, ptr %ECX, align 4
  store ptr %502, ptr %MEMORY, align 4
  br label %503

503:                                              ; preds = %497
  %504 = load i32, ptr %NEXT_PC, align 4
  store i32 %504, ptr %PC, align 4
  %505 = add i32 %504, 5
  store i32 %505, ptr %NEXT_PC, align 4
  %506 = load i32, ptr %NEXT_PC, align 4
  %507 = sub i32 %506, 13702
  %508 = load i32, ptr %NEXT_PC, align 4
  %509 = load ptr, ptr %MEMORY, align 4
  %510 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %511 = load i32, ptr %510, align 8
  %512 = add i32 %511, -4
  %513 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %514 = load i32, ptr %513, align 8
  %515 = add i32 %512, %514
  %516 = call noundef ptr @__remill_write_memory_32(ptr noundef %509, i32 noundef %515, i32 noundef %508) #3
  store i32 %512, ptr %510, align 8
  %517 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %507, ptr %517, align 8
  store i32 %507, ptr %NEXT_PC, align 4
  store i32 %508, ptr %RETURN_PC, align 4
  store ptr %516, ptr %MEMORY, align 4
  %518 = load ptr, ptr %MEMORY, align 4
  %519 = load i32, ptr %PC, align 4
  %520 = call ptr @sub_409ae0(ptr %state, i32 %519, ptr %518)
  %521 = load i32, ptr %RETURN_PC, align 4
  store i32 %521, ptr %NEXT_PC, align 4
  br label %522

522:                                              ; preds = %503
  %523 = load i32, ptr %NEXT_PC, align 4
  store i32 %523, ptr %PC, align 4
  %524 = add i32 %523, 2
  store i32 %524, ptr %NEXT_PC, align 4
  %525 = load ptr, ptr %MEMORY, align 4
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %527 = load i32, ptr %526, align 8
  %528 = add i32 %527, -4
  %529 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %530 = load i32, ptr %529, align 8
  %531 = add i32 %528, %530
  %532 = call noundef ptr @__remill_write_memory_32(ptr noundef %525, i32 noundef %531, i32 noundef 0) #3
  store i32 %528, ptr %526, align 8
  store ptr %532, ptr %MEMORY, align 4
  br label %533

533:                                              ; preds = %522
  %534 = load i32, ptr %NEXT_PC, align 4
  store i32 %534, ptr %PC, align 4
  %535 = add i32 %534, 3
  store i32 %535, ptr %NEXT_PC, align 4
  %536 = load i32, ptr %ESI, align 4
  %537 = add i32 %536, 80
  %538 = load ptr, ptr %MEMORY, align 4
  store i32 %537, ptr %ECX, align 4
  store ptr %538, ptr %MEMORY, align 4
  br label %539

539:                                              ; preds = %533
  %540 = load i32, ptr %NEXT_PC, align 4
  store i32 %540, ptr %PC, align 4
  %541 = add i32 %540, 5
  store i32 %541, ptr %NEXT_PC, align 4
  %542 = load i32, ptr %NEXT_PC, align 4
  %543 = sub i32 %542, 13712
  %544 = load i32, ptr %NEXT_PC, align 4
  %545 = load ptr, ptr %MEMORY, align 4
  %546 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %547 = load i32, ptr %546, align 8
  %548 = add i32 %547, -4
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %550 = load i32, ptr %549, align 8
  %551 = add i32 %548, %550
  %552 = call noundef ptr @__remill_write_memory_32(ptr noundef %545, i32 noundef %551, i32 noundef %544) #3
  store i32 %548, ptr %546, align 8
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %543, ptr %553, align 8
  store i32 %543, ptr %NEXT_PC, align 4
  store i32 %544, ptr %RETURN_PC, align 4
  store ptr %552, ptr %MEMORY, align 4
  %554 = load ptr, ptr %MEMORY, align 4
  %555 = load i32, ptr %PC, align 4
  %556 = call ptr @sub_409ae0(ptr %state, i32 %555, ptr %554)
  %557 = load i32, ptr %RETURN_PC, align 4
  store i32 %557, ptr %NEXT_PC, align 4
  br label %558

558:                                              ; preds = %539
  %559 = load i32, ptr %NEXT_PC, align 4
  store i32 %559, ptr %PC, align 4
  %560 = add i32 %559, 2
  store i32 %560, ptr %NEXT_PC, align 4
  %561 = load i32, ptr %EBX, align 4
  %562 = load i32, ptr %EBX, align 4
  %563 = load ptr, ptr %MEMORY, align 4
  %564 = xor i32 %562, %561
  store i32 %564, ptr %EBX, align 4
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %565, align 1
  %566 = trunc i32 %564 to i8
  %567 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %566)
  %568 = and i8 %567, 1
  %569 = xor i8 %568, 1
  %570 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %569, ptr %570, align 1
  %571 = icmp eq i32 %561, %562
  %572 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %571, i32 noundef %561, i32 noundef %562, i32 noundef %564) #3
  %573 = zext i1 %572 to i8
  %574 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %573, ptr %574, align 1
  %575 = icmp slt i32 %564, 0
  %576 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %575, i32 noundef %561, i32 noundef %562, i32 noundef %564) #3
  %577 = zext i1 %576 to i8
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %577, ptr %578, align 1
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %579, align 1
  %580 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %580, align 1
  %581 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %581, ptr %580, align 1
  store ptr %563, ptr %MEMORY, align 4
  br label %582

582:                                              ; preds = %558
  %583 = load i32, ptr %NEXT_PC, align 4
  store i32 %583, ptr %PC, align 4
  %584 = add i32 %583, 7
  store i32 %584, ptr %NEXT_PC, align 4
  %585 = load i32, ptr %ESI, align 4
  %586 = load i32, ptr %DSBASE, align 4
  %587 = add i32 %585, 265
  %588 = add i32 %587, %586
  %589 = load ptr, ptr %MEMORY, align 4
  %590 = call noundef ptr @__remill_write_memory_8(ptr noundef %589, i32 noundef %588, i8 noundef zeroext 1) #3
  store ptr %590, ptr %MEMORY, align 4
  br label %591

591:                                              ; preds = %582
  %592 = load i32, ptr %NEXT_PC, align 4
  store i32 %592, ptr %PC, align 4
  %593 = add i32 %592, 10
  store i32 %593, ptr %NEXT_PC, align 4
  %594 = load i32, ptr %ESI, align 4
  %595 = load i32, ptr %DSBASE, align 4
  %596 = add i32 %594, 268
  %597 = add i32 %596, %595
  %598 = load ptr, ptr %MEMORY, align 4
  %599 = call noundef ptr @__remill_write_memory_32(ptr noundef %598, i32 noundef %597, i32 noundef -1) #3
  store ptr %599, ptr %MEMORY, align 4
  br label %600

600:                                              ; preds = %591
  %601 = load i32, ptr %NEXT_PC, align 4
  store i32 %601, ptr %PC, align 4
  %602 = add i32 %601, 6
  store i32 %602, ptr %NEXT_PC, align 4
  %603 = load i32, ptr %ESI, align 4
  %604 = load i32, ptr %DSBASE, align 4
  %605 = add i32 %603, 128
  %606 = add i32 %605, %604
  %607 = load i32, ptr %EBX, align 4
  %608 = load ptr, ptr %MEMORY, align 4
  %609 = call noundef i32 @__remill_read_memory_32(ptr noundef %608, i32 noundef %606) #3
  %610 = sub i32 %609, %607
  %611 = icmp ult i32 %609, %607
  %612 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %611, i32 noundef %609, i32 noundef %607, i32 noundef %610) #3
  %613 = zext i1 %612 to i8
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %613, ptr %614, align 1
  %615 = trunc i32 %610 to i8
  %616 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %615)
  %617 = and i8 %616, 1
  %618 = xor i8 %617, 1
  %619 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %618, ptr %619, align 1
  %620 = xor i32 %610, %609
  %621 = xor i32 %620, %607
  %622 = trunc i32 %621 to i8
  %623 = lshr i8 %622, 4
  %624 = and i8 %623, 1
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %624, ptr %625, align 1
  %626 = icmp eq i32 %609, %607
  %627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %626, i32 noundef %609, i32 noundef %607, i32 noundef %610) #3
  %628 = zext i1 %627 to i8
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %628, ptr %629, align 1
  %630 = icmp slt i32 %610, 0
  %631 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %630, i32 noundef %609, i32 noundef %607, i32 noundef %610) #3
  %632 = zext i1 %631 to i8
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %632, ptr %633, align 1
  %634 = xor i32 %609, %607
  %635 = lshr i32 %634, 31
  %636 = lshr i32 %620, 31
  %637 = add nuw nsw i32 %636, %635
  %638 = icmp eq i32 %637, 2
  %639 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %638, i32 noundef %609, i32 noundef %607, i32 noundef %610) #3
  %640 = zext i1 %639 to i8
  %641 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %640, ptr %641, align 1
  store ptr %608, ptr %MEMORY, align 4
  br label %642

642:                                              ; preds = %600
  %643 = load i32, ptr %NEXT_PC, align 4
  store i32 %643, ptr %PC, align 4
  %644 = add i32 %643, 6
  store i32 %644, ptr %NEXT_PC, align 4
  %645 = load i32, ptr %NEXT_PC, align 4
  %646 = add i32 %645, 148
  %647 = load i32, ptr %NEXT_PC, align 4
  %648 = load ptr, ptr %MEMORY, align 4
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %650 = load i8, ptr %649, align 1
  %651 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %652 = load i8, ptr %651, align 1
  %653 = or i8 %652, %650
  %654 = icmp ne i8 %653, 0
  %655 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %654) #4
  %656 = zext i1 %655 to i8
  store i8 %656, ptr %BRANCH_TAKEN, align 1
  %657 = select i1 %655, i32 %646, i32 %647
  store i32 %657, ptr %NEXT_PC, align 4
  store ptr %648, ptr %MEMORY, align 4
  %658 = load i8, ptr %BRANCH_TAKEN, align 1
  %659 = icmp eq i8 %658, 1
  br i1 %659, label %660, label %669

660:                                              ; preds = %1643, %642
  %661 = load i32, ptr %NEXT_PC, align 4
  store i32 %661, ptr %PC, align 4
  %662 = add i32 %661, 6
  store i32 %662, ptr %NEXT_PC, align 4
  %663 = load i32, ptr %ESI, align 4
  %664 = load i32, ptr %DSBASE, align 4
  %665 = add i32 %663, 136
  %666 = add i32 %665, %664
  %667 = load ptr, ptr %MEMORY, align 4
  %668 = call noundef i32 @__remill_read_memory_32(ptr noundef %667, i32 noundef %666) #3
  store i32 %668, ptr %EDX, align 4
  store ptr %667, ptr %MEMORY, align 4
  br label %1658

669:                                              ; preds = %642
  %670 = load i32, ptr %NEXT_PC, align 4
  store i32 %670, ptr %PC, align 4
  %671 = add i32 %670, 2
  store i32 %671, ptr %NEXT_PC, align 4
  %672 = load i32, ptr %ECX, align 4
  %673 = load i32, ptr %ECX, align 4
  %674 = load ptr, ptr %MEMORY, align 4
  %675 = xor i32 %673, %672
  store i32 %675, ptr %ECX, align 4
  %676 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %676, align 1
  %677 = trunc i32 %675 to i8
  %678 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %677)
  %679 = and i8 %678, 1
  %680 = xor i8 %679, 1
  %681 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %680, ptr %681, align 1
  %682 = icmp eq i32 %672, %673
  %683 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %682, i32 noundef %672, i32 noundef %673, i32 noundef %675) #3
  %684 = zext i1 %683 to i8
  %685 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %684, ptr %685, align 1
  %686 = icmp slt i32 %675, 0
  %687 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %686, i32 noundef %672, i32 noundef %673, i32 noundef %675) #3
  %688 = zext i1 %687 to i8
  %689 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %688, ptr %689, align 1
  %690 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %690, align 1
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %691, align 1
  %692 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %692, ptr %691, align 1
  store ptr %674, ptr %MEMORY, align 4
  br label %693

693:                                              ; preds = %669
  %694 = load i32, ptr %NEXT_PC, align 4
  store i32 %694, ptr %PC, align 4
  %695 = add i32 %694, 3
  store i32 %695, ptr %NEXT_PC, align 4
  %696 = load i32, ptr %EBP, align 4
  %697 = load i32, ptr %SSBASE, align 4
  %698 = add i32 %696, 12
  %699 = add i32 %698, %697
  %700 = load i32, ptr %ECX, align 4
  %701 = load ptr, ptr %MEMORY, align 4
  %702 = call noundef ptr @__remill_write_memory_32(ptr noundef %701, i32 noundef %699, i32 noundef %700) #3
  store ptr %702, ptr %MEMORY, align 4
  br label %703

703:                                              ; preds = %1643, %693
  %704 = load i32, ptr %NEXT_PC, align 4
  store i32 %704, ptr %PC, align 4
  %705 = add i32 %704, 3
  store i32 %705, ptr %NEXT_PC, align 4
  %706 = load i32, ptr %ESI, align 4
  %707 = load i32, ptr %DSBASE, align 4
  %708 = add i32 %706, 124
  %709 = add i32 %708, %707
  %710 = load ptr, ptr %MEMORY, align 4
  %711 = call noundef i32 @__remill_read_memory_32(ptr noundef %710, i32 noundef %709) #3
  store i32 %711, ptr %EAX, align 4
  store ptr %710, ptr %MEMORY, align 4
  br label %712

712:                                              ; preds = %703
  %713 = load i32, ptr %NEXT_PC, align 4
  store i32 %713, ptr %PC, align 4
  %714 = add i32 %713, 2
  store i32 %714, ptr %NEXT_PC, align 4
  %715 = load i32, ptr %EAX, align 4
  %716 = load i32, ptr %ECX, align 4
  %717 = load ptr, ptr %MEMORY, align 4
  %718 = add i32 %716, %715
  store i32 %718, ptr %EAX, align 4
  %719 = icmp ult i32 %718, %715
  %720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %719, i32 noundef %715, i32 noundef %716, i32 noundef %718) #3
  %721 = zext i1 %720 to i8
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %721, ptr %722, align 1
  %723 = trunc i32 %718 to i8
  %724 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %723)
  %725 = and i8 %724, 1
  %726 = xor i8 %725, 1
  %727 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %726, ptr %727, align 1
  %728 = xor i32 %718, %715
  %729 = xor i32 %728, %716
  %730 = trunc i32 %729 to i8
  %731 = lshr i8 %730, 4
  %732 = and i8 %731, 1
  %733 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %732, ptr %733, align 1
  %734 = icmp eq i32 %718, 0
  %735 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %734, i32 noundef %715, i32 noundef %716, i32 noundef %718) #3
  %736 = zext i1 %735 to i8
  %737 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %736, ptr %737, align 1
  %738 = icmp slt i32 %718, 0
  %739 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %738, i32 noundef %715, i32 noundef %716, i32 noundef %718) #3
  %740 = zext i1 %739 to i8
  %741 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %740, ptr %741, align 1
  %742 = lshr i32 %728, 31
  %743 = xor i32 %718, %716
  %744 = lshr i32 %743, 31
  %745 = add nuw nsw i32 %742, %744
  %746 = icmp eq i32 %745, 2
  %747 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %746, i32 noundef %715, i32 noundef %716, i32 noundef %718) #3
  %748 = zext i1 %747 to i8
  %749 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %748, ptr %749, align 1
  store ptr %717, ptr %MEMORY, align 4
  br label %750

750:                                              ; preds = %712
  %751 = load i32, ptr %NEXT_PC, align 4
  store i32 %751, ptr %PC, align 4
  %752 = add i32 %751, 3
  store i32 %752, ptr %NEXT_PC, align 4
  %753 = load i32, ptr %EBP, align 4
  %754 = load i32, ptr %SSBASE, align 4
  %755 = add i32 %753, 8
  %756 = add i32 %755, %754
  %757 = load i32, ptr %EAX, align 4
  %758 = load ptr, ptr %MEMORY, align 4
  %759 = call noundef ptr @__remill_write_memory_32(ptr noundef %758, i32 noundef %756, i32 noundef %757) #3
  store ptr %759, ptr %MEMORY, align 4
  br label %760

760:                                              ; preds = %750
  %761 = load i32, ptr %NEXT_PC, align 4
  store i32 %761, ptr %PC, align 4
  %762 = add i32 %761, 2
  store i32 %762, ptr %NEXT_PC, align 4
  %763 = load i32, ptr %EAX, align 4
  %764 = load i32, ptr %DSBASE, align 4
  %765 = add i32 %763, %764
  %766 = load ptr, ptr %MEMORY, align 4
  %767 = call noundef i32 @__remill_read_memory_32(ptr noundef %766, i32 noundef %765) #3
  store i32 %767, ptr %EDI, align 4
  store ptr %766, ptr %MEMORY, align 4
  br label %768

768:                                              ; preds = %760
  %769 = load i32, ptr %NEXT_PC, align 4
  store i32 %769, ptr %PC, align 4
  %770 = add i32 %769, 2
  store i32 %770, ptr %NEXT_PC, align 4
  %771 = load i32, ptr %EDI, align 4
  %772 = load i32, ptr %EDI, align 4
  %773 = load ptr, ptr %MEMORY, align 4
  %774 = and i32 %772, %771
  %775 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %775, align 1
  %776 = trunc i32 %774 to i8
  %777 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %776)
  %778 = and i8 %777, 1
  %779 = xor i8 %778, 1
  %780 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %779, ptr %780, align 1
  %781 = icmp eq i32 %774, 0
  %782 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %781, i32 noundef %771, i32 noundef %772, i32 noundef %774) #3
  %783 = zext i1 %782 to i8
  %784 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %783, ptr %784, align 1
  %785 = icmp slt i32 %774, 0
  %786 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %785, i32 noundef %771, i32 noundef %772, i32 noundef %774) #3
  %787 = zext i1 %786 to i8
  %788 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %787, ptr %788, align 1
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %789, align 1
  %790 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %790, align 1
  %791 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %791, ptr %790, align 1
  store ptr %773, ptr %MEMORY, align 4
  br label %792

792:                                              ; preds = %768
  %793 = load i32, ptr %NEXT_PC, align 4
  store i32 %793, ptr %PC, align 4
  %794 = add i32 %793, 2
  store i32 %794, ptr %NEXT_PC, align 4
  %795 = load i32, ptr %NEXT_PC, align 4
  %796 = add i32 %795, 13
  %797 = load i32, ptr %NEXT_PC, align 4
  %798 = load ptr, ptr %MEMORY, align 4
  %799 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %800 = load i8, ptr %799, align 1
  %801 = icmp ne i8 %800, 0
  %802 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %801) #4
  %803 = zext i1 %802 to i8
  store i8 %803, ptr %BRANCH_TAKEN, align 1
  %804 = select i1 %802, i32 %796, i32 %797
  store i32 %804, ptr %NEXT_PC, align 4
  store ptr %798, ptr %MEMORY, align 4
  %805 = load i8, ptr %BRANCH_TAKEN, align 1
  %806 = icmp eq i8 %805, 1
  br i1 %806, label %807, label %811

807:                                              ; preds = %792
  %808 = load i32, ptr %NEXT_PC, align 4
  store i32 %808, ptr %PC, align 4
  %809 = add i32 %808, 5
  store i32 %809, ptr %NEXT_PC, align 4
  %810 = load ptr, ptr %MEMORY, align 4
  store i32 11786100, ptr %EDI, align 4
  store ptr %810, ptr %MEMORY, align 4
  br label %904

811:                                              ; preds = %792
  %812 = load i32, ptr %NEXT_PC, align 4
  store i32 %812, ptr %PC, align 4
  %813 = add i32 %812, 3
  store i32 %813, ptr %NEXT_PC, align 4
  %814 = load i32, ptr %EDI, align 4
  %815 = load ptr, ptr %MEMORY, align 4
  %816 = add i32 8, %814
  store i32 %816, ptr %EDI, align 4
  %817 = icmp ult i32 %816, %814
  %818 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %817, i32 noundef %814, i32 noundef 8, i32 noundef %816) #3
  %819 = zext i1 %818 to i8
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %819, ptr %820, align 1
  %821 = trunc i32 %816 to i8
  %822 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %821)
  %823 = and i8 %822, 1
  %824 = xor i8 %823, 1
  %825 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %824, ptr %825, align 1
  %826 = xor i32 %816, %814
  %827 = xor i32 %826, 8
  %828 = trunc i32 %827 to i8
  %829 = lshr i8 %828, 4
  %830 = and i8 %829, 1
  %831 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %830, ptr %831, align 1
  %832 = icmp eq i32 %816, 0
  %833 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %832, i32 noundef %814, i32 noundef 8, i32 noundef %816) #3
  %834 = zext i1 %833 to i8
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %834, ptr %835, align 1
  %836 = icmp slt i32 %816, 0
  %837 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %836, i32 noundef %814, i32 noundef 8, i32 noundef %816) #3
  %838 = zext i1 %837 to i8
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %838, ptr %839, align 1
  %840 = lshr i32 %826, 31
  %841 = xor i32 %816, 8
  %842 = lshr i32 %841, 31
  %843 = add nuw nsw i32 %840, %842
  %844 = icmp eq i32 %843, 2
  %845 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %844, i32 noundef %814, i32 noundef 8, i32 noundef %816) #3
  %846 = zext i1 %845 to i8
  %847 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %846, ptr %847, align 1
  store ptr %815, ptr %MEMORY, align 4
  br label %848

848:                                              ; preds = %811
  %849 = load i32, ptr %NEXT_PC, align 4
  store i32 %849, ptr %PC, align 4
  %850 = add i32 %849, 4
  store i32 %850, ptr %NEXT_PC, align 4
  %851 = load i32, ptr %EDI, align 4
  %852 = load i32, ptr %DSBASE, align 4
  %853 = add i32 %851, 20
  %854 = add i32 %853, %852
  %855 = load ptr, ptr %MEMORY, align 4
  %856 = call noundef i32 @__remill_read_memory_32(ptr noundef %855, i32 noundef %854) #3
  %857 = sub i32 %856, 16
  %858 = icmp ult i32 %856, 16
  %859 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %858, i32 noundef %856, i32 noundef 16, i32 noundef %857) #3
  %860 = zext i1 %859 to i8
  %861 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %860, ptr %861, align 1
  %862 = trunc i32 %857 to i8
  %863 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %862)
  %864 = and i8 %863, 1
  %865 = xor i8 %864, 1
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %865, ptr %866, align 1
  %867 = xor i32 %857, %856
  %868 = xor i32 %867, 16
  %869 = trunc i32 %868 to i8
  %870 = lshr i8 %869, 4
  %871 = and i8 %870, 1
  %872 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %871, ptr %872, align 1
  %873 = icmp eq i32 %856, 16
  %874 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %873, i32 noundef %856, i32 noundef 16, i32 noundef %857) #3
  %875 = zext i1 %874 to i8
  %876 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %875, ptr %876, align 1
  %877 = icmp slt i32 %857, 0
  %878 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %877, i32 noundef %856, i32 noundef 16, i32 noundef %857) #3
  %879 = zext i1 %878 to i8
  %880 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %879, ptr %880, align 1
  %881 = xor i32 %856, 16
  %882 = lshr i32 %881, 31
  %883 = lshr i32 %867, 31
  %884 = add nuw nsw i32 %883, %882
  %885 = icmp eq i32 %884, 2
  %886 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %885, i32 noundef %856, i32 noundef 16, i32 noundef %857) #3
  %887 = zext i1 %886 to i8
  %888 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %887, ptr %888, align 1
  store ptr %855, ptr %MEMORY, align 4
  br label %889

889:                                              ; preds = %848
  %890 = load i32, ptr %NEXT_PC, align 4
  store i32 %890, ptr %PC, align 4
  %891 = add i32 %890, 2
  store i32 %891, ptr %NEXT_PC, align 4
  %892 = load i32, ptr %NEXT_PC, align 4
  %893 = add i32 %892, 9
  %894 = load i32, ptr %NEXT_PC, align 4
  %895 = load ptr, ptr %MEMORY, align 4
  %896 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %897 = load i8, ptr %896, align 1
  %898 = icmp ne i8 %897, 0
  %899 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %898) #4
  %900 = zext i1 %899 to i8
  store i8 %900, ptr %BRANCH_TAKEN, align 1
  %901 = select i1 %899, i32 %893, i32 %894
  store i32 %901, ptr %NEXT_PC, align 4
  store ptr %895, ptr %MEMORY, align 4
  %902 = load i8, ptr %BRANCH_TAKEN, align 1
  %903 = icmp eq i8 %902, 1
  br i1 %903, label %904, label %908

904:                                              ; preds = %916, %889, %807
  %905 = load i32, ptr %NEXT_PC, align 4
  store i32 %905, ptr %PC, align 4
  %906 = add i32 %905, 5
  store i32 %906, ptr %NEXT_PC, align 4
  %907 = load ptr, ptr %MEMORY, align 4
  store i32 11786016, ptr %ECX, align 4
  store ptr %907, ptr %MEMORY, align 4
  br label %923

908:                                              ; preds = %889
  %909 = load i32, ptr %NEXT_PC, align 4
  store i32 %909, ptr %PC, align 4
  %910 = add i32 %909, 2
  store i32 %910, ptr %NEXT_PC, align 4
  %911 = load i32, ptr %EDI, align 4
  %912 = load i32, ptr %DSBASE, align 4
  %913 = add i32 %911, %912
  %914 = load ptr, ptr %MEMORY, align 4
  %915 = call noundef i32 @__remill_read_memory_32(ptr noundef %914, i32 noundef %913) #3
  store i32 %915, ptr %EDI, align 4
  store ptr %914, ptr %MEMORY, align 4
  br label %916

916:                                              ; preds = %908
  %917 = load i32, ptr %NEXT_PC, align 4
  store i32 %917, ptr %PC, align 4
  %918 = add i32 %917, 2
  store i32 %918, ptr %NEXT_PC, align 4
  %919 = load i32, ptr %NEXT_PC, align 4
  %920 = add i32 %919, 5
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %920, ptr %922, align 8
  store i32 %920, ptr %NEXT_PC, align 4
  store ptr %921, ptr %MEMORY, align 4
  br label %904

923:                                              ; preds = %904
  %924 = load i32, ptr %NEXT_PC, align 4
  store i32 %924, ptr %PC, align 4
  %925 = add i32 %924, 2
  store i32 %925, ptr %NEXT_PC, align 4
  %926 = load i32, ptr %EDI, align 4
  %927 = load ptr, ptr %MEMORY, align 4
  store i32 %926, ptr %EAX, align 4
  store ptr %927, ptr %MEMORY, align 4
  br label %928

928:                                              ; preds = %923
  %929 = load i32, ptr %NEXT_PC, align 4
  store i32 %929, ptr %PC, align 4
  %930 = add i32 %929, 5
  store i32 %930, ptr %NEXT_PC, align 4
  %931 = load i32, ptr %EAX, align 4
  %932 = load i32, ptr %EAX, align 4
  %933 = load i32, ptr %DSBASE, align 4
  %934 = mul i32 %932, 1
  %935 = add i32 %931, %934
  %936 = add i32 %935, %933
  %937 = load ptr, ptr %MEMORY, align 4
  store ptr %937, ptr %MEMORY, align 4
  br label %938

938:                                              ; preds = %1288, %928
  %939 = load i32, ptr %NEXT_PC, align 4
  store i32 %939, ptr %PC, align 4
  %940 = add i32 %939, 2
  store i32 %940, ptr %NEXT_PC, align 4
  %941 = load i32, ptr %EAX, align 4
  %942 = load i32, ptr %DSBASE, align 4
  %943 = add i32 %941, %942
  %944 = load ptr, ptr %MEMORY, align 4
  %945 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %944, i32 noundef %943) #3
  store i8 %945, ptr %DL, align 1
  store ptr %944, ptr %MEMORY, align 4
  br label %946

946:                                              ; preds = %938
  %947 = load i32, ptr %NEXT_PC, align 4
  store i32 %947, ptr %PC, align 4
  %948 = add i32 %947, 2
  store i32 %948, ptr %NEXT_PC, align 4
  %949 = load i8, ptr %DL, align 1
  %950 = zext i8 %949 to i32
  %951 = load i32, ptr %ECX, align 4
  %952 = load i32, ptr %DSBASE, align 4
  %953 = add i32 %951, %952
  %954 = load ptr, ptr %MEMORY, align 4
  %955 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %954, i32 noundef %953) #3
  %956 = sub i8 %949, %955
  %957 = and i32 %950, 255
  %958 = zext i8 %955 to i32
  %959 = icmp ugt i8 %955, %949
  %960 = zext i8 %956 to i32
  %961 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %959, i32 noundef %957, i32 noundef %958, i32 noundef %960) #3
  %962 = zext i1 %961 to i8
  %963 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %962, ptr %963, align 1
  %964 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %956)
  %965 = and i8 %964, 1
  %966 = xor i8 %965, 1
  %967 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %966, ptr %967, align 1
  %968 = xor i8 %956, %949
  %969 = xor i8 %968, %955
  %970 = lshr i8 %969, 4
  %971 = and i8 %970, 1
  %972 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %971, ptr %972, align 1
  %973 = icmp eq i8 %955, %949
  %974 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %973, i32 noundef %957, i32 noundef %958, i32 noundef %960) #3
  %975 = zext i1 %974 to i8
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %975, ptr %976, align 1
  %977 = icmp slt i8 %956, 0
  %978 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %977, i32 noundef %957, i32 noundef %958, i32 noundef %960) #3
  %979 = zext i1 %978 to i8
  %980 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %979, ptr %980, align 1
  %981 = xor i8 %955, %949
  %982 = lshr i8 %981, 7
  %983 = lshr i8 %968, 7
  %984 = add nuw nsw i8 %983, %982
  %985 = icmp eq i8 %984, 2
  %986 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %985, i32 noundef %957, i32 noundef %958, i32 noundef %960) #3
  %987 = zext i1 %986 to i8
  %988 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %987, ptr %988, align 1
  store ptr %954, ptr %MEMORY, align 4
  br label %989

989:                                              ; preds = %946
  %990 = load i32, ptr %NEXT_PC, align 4
  store i32 %990, ptr %PC, align 4
  %991 = add i32 %990, 2
  store i32 %991, ptr %NEXT_PC, align 4
  %992 = load i32, ptr %NEXT_PC, align 4
  %993 = add i32 %992, 26
  %994 = load i32, ptr %NEXT_PC, align 4
  %995 = load ptr, ptr %MEMORY, align 4
  %996 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %997 = load i8, ptr %996, align 1
  %998 = icmp eq i8 %997, 0
  %999 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %998) #4
  %1000 = zext i1 %999 to i8
  store i8 %1000, ptr %BRANCH_TAKEN, align 1
  %1001 = select i1 %999, i32 %993, i32 %994
  store i32 %1001, ptr %NEXT_PC, align 4
  store ptr %995, ptr %MEMORY, align 4
  %1002 = load i8, ptr %BRANCH_TAKEN, align 1
  %1003 = icmp eq i8 %1002, 1
  br i1 %1003, label %1004, label %1049

1004:                                             ; preds = %1170, %989
  %1005 = load i32, ptr %NEXT_PC, align 4
  store i32 %1005, ptr %PC, align 4
  %1006 = add i32 %1005, 2
  store i32 %1006, ptr %NEXT_PC, align 4
  %1007 = load i32, ptr %EAX, align 4
  %1008 = load i32, ptr %EAX, align 4
  %1009 = load ptr, ptr %MEMORY, align 4
  %1010 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1011 = load i8, ptr %1010, align 1
  %1012 = zext i8 %1011 to i32
  %1013 = sub i32 %1007, %1008
  %1014 = sub i32 %1013, %1012
  store i32 %1014, ptr %EAX, align 4
  %1015 = icmp ult i32 %1007, %1008
  %1016 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1015, i32 noundef %1007, i32 noundef %1008, i32 noundef %1013) #3
  br i1 %1016, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %1017

1017:                                             ; preds = %1004
  %1018 = icmp ult i32 %1013, %1012
  %1019 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1018, i32 noundef %1013, i32 noundef range(i32 0, 256) %1012, i32 noundef %1014) #3
  %1020 = zext i1 %1019 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %1017, %1004
  %1021 = phi i8 [ 1, %1004 ], [ %1020, %1017 ]
  store i8 %1021, ptr %1010, align 1
  %1022 = trunc i32 %1014 to i8
  %1023 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1022)
  %1024 = and i8 %1023, 1
  %1025 = xor i8 %1024, 1
  %1026 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1025, ptr %1026, align 1
  %1027 = xor i32 %1014, %1007
  %1028 = xor i32 %1027, %1008
  %1029 = trunc i32 %1028 to i8
  %1030 = lshr i8 %1029, 4
  %1031 = and i8 %1030, 1
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1031, ptr %1032, align 1
  %1033 = icmp eq i32 %1013, %1012
  %1034 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1033, i32 noundef %1007, i32 noundef %1008, i32 noundef %1014) #3
  %1035 = zext i1 %1034 to i8
  %1036 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1035, ptr %1036, align 1
  %1037 = icmp slt i32 %1014, 0
  %1038 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1037, i32 noundef %1007, i32 noundef %1008, i32 noundef %1014) #3
  %1039 = zext i1 %1038 to i8
  %1040 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1039, ptr %1040, align 1
  %1041 = xor i32 %1008, %1007
  %1042 = lshr i32 %1041, 31
  %1043 = lshr i32 %1027, 31
  %1044 = add nuw nsw i32 %1043, %1042
  %1045 = icmp eq i32 %1044, 2
  %1046 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1045, i32 noundef %1007, i32 noundef %1008, i32 noundef %1014) #3
  %1047 = zext i1 %1046 to i8
  %1048 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1047, ptr %1048, align 1
  store ptr %1009, ptr %MEMORY, align 4
  br label %1334

1049:                                             ; preds = %989
  %1050 = load i32, ptr %NEXT_PC, align 4
  store i32 %1050, ptr %PC, align 4
  %1051 = add i32 %1050, 2
  store i32 %1051, ptr %NEXT_PC, align 4
  %1052 = load i8, ptr %DL, align 1
  %1053 = zext i8 %1052 to i32
  %1054 = load i8, ptr %DL, align 1
  %1055 = zext i8 %1054 to i32
  %1056 = load ptr, ptr %MEMORY, align 4
  %1057 = and i32 %1055, %1053
  %1058 = trunc i32 %1057 to i8
  %1059 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1059, align 1
  %1060 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1058)
  %1061 = and i8 %1060, 1
  %1062 = xor i8 %1061, 1
  %1063 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1062, ptr %1063, align 1
  %1064 = and i32 %1057, 255
  %1065 = icmp eq i8 %1058, 0
  %1066 = and i32 %1053, 255
  %1067 = and i32 %1055, 255
  %1068 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1065, i32 noundef %1066, i32 noundef %1067, i32 noundef %1064) #3
  %1069 = zext i1 %1068 to i8
  %1070 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1069, ptr %1070, align 1
  %1071 = icmp slt i8 %1058, 0
  %1072 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1071, i32 noundef %1066, i32 noundef %1067, i32 noundef %1064) #3
  %1073 = zext i1 %1072 to i8
  %1074 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1073, ptr %1074, align 1
  %1075 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1075, align 1
  %1076 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1076, align 1
  %1077 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1077, ptr %1076, align 1
  store ptr %1056, ptr %MEMORY, align 4
  br label %1078

1078:                                             ; preds = %1049
  %1079 = load i32, ptr %NEXT_PC, align 4
  store i32 %1079, ptr %PC, align 4
  %1080 = add i32 %1079, 2
  store i32 %1080, ptr %NEXT_PC, align 4
  %1081 = load i32, ptr %NEXT_PC, align 4
  %1082 = add i32 %1081, 18
  %1083 = load i32, ptr %NEXT_PC, align 4
  %1084 = load ptr, ptr %MEMORY, align 4
  %1085 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1086 = load i8, ptr %1085, align 1
  %1087 = icmp ne i8 %1086, 0
  %1088 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1087) #4
  %1089 = zext i1 %1088 to i8
  store i8 %1089, ptr %BRANCH_TAKEN, align 1
  %1090 = select i1 %1088, i32 %1082, i32 %1083
  store i32 %1090, ptr %NEXT_PC, align 4
  store ptr %1084, ptr %MEMORY, align 4
  %1091 = load i8, ptr %BRANCH_TAKEN, align 1
  %1092 = icmp eq i8 %1091, 1
  br i1 %1092, label %1093, label %1117

1093:                                             ; preds = %1288, %1078
  %1094 = load i32, ptr %NEXT_PC, align 4
  store i32 %1094, ptr %PC, align 4
  %1095 = add i32 %1094, 2
  store i32 %1095, ptr %NEXT_PC, align 4
  %1096 = load i32, ptr %EAX, align 4
  %1097 = load i32, ptr %EAX, align 4
  %1098 = load ptr, ptr %MEMORY, align 4
  %1099 = xor i32 %1097, %1096
  store i32 %1099, ptr %EAX, align 4
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1100, align 1
  %1101 = trunc i32 %1099 to i8
  %1102 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1101)
  %1103 = and i8 %1102, 1
  %1104 = xor i8 %1103, 1
  %1105 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1104, ptr %1105, align 1
  %1106 = icmp eq i32 %1096, %1097
  %1107 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1106, i32 noundef %1096, i32 noundef %1097, i32 noundef %1099) #3
  %1108 = zext i1 %1107 to i8
  %1109 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1108, ptr %1109, align 1
  %1110 = icmp slt i32 %1099, 0
  %1111 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1110, i32 noundef %1096, i32 noundef %1097, i32 noundef %1099) #3
  %1112 = zext i1 %1111 to i8
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1112, ptr %1113, align 1
  %1114 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1114, align 1
  %1115 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1115, align 1
  %1116 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1116, ptr %1115, align 1
  store ptr %1098, ptr %MEMORY, align 4
  br label %1303

1117:                                             ; preds = %1078
  %1118 = load i32, ptr %NEXT_PC, align 4
  store i32 %1118, ptr %PC, align 4
  %1119 = add i32 %1118, 3
  store i32 %1119, ptr %NEXT_PC, align 4
  %1120 = load i32, ptr %EAX, align 4
  %1121 = load i32, ptr %DSBASE, align 4
  %1122 = add i32 %1120, 1
  %1123 = add i32 %1122, %1121
  %1124 = load ptr, ptr %MEMORY, align 4
  %1125 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1124, i32 noundef %1123) #3
  store i8 %1125, ptr %DL, align 1
  store ptr %1124, ptr %MEMORY, align 4
  br label %1126

1126:                                             ; preds = %1117
  %1127 = load i32, ptr %NEXT_PC, align 4
  store i32 %1127, ptr %PC, align 4
  %1128 = add i32 %1127, 3
  store i32 %1128, ptr %NEXT_PC, align 4
  %1129 = load i8, ptr %DL, align 1
  %1130 = zext i8 %1129 to i32
  %1131 = load i32, ptr %ECX, align 4
  %1132 = load i32, ptr %DSBASE, align 4
  %1133 = add i32 %1131, 1
  %1134 = add i32 %1133, %1132
  %1135 = load ptr, ptr %MEMORY, align 4
  %1136 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1135, i32 noundef %1134) #3
  %1137 = sub i8 %1129, %1136
  %1138 = and i32 %1130, 255
  %1139 = zext i8 %1136 to i32
  %1140 = icmp ugt i8 %1136, %1129
  %1141 = zext i8 %1137 to i32
  %1142 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1140, i32 noundef %1138, i32 noundef %1139, i32 noundef %1141) #3
  %1143 = zext i1 %1142 to i8
  %1144 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1143, ptr %1144, align 1
  %1145 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1137)
  %1146 = and i8 %1145, 1
  %1147 = xor i8 %1146, 1
  %1148 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1147, ptr %1148, align 1
  %1149 = xor i8 %1137, %1129
  %1150 = xor i8 %1149, %1136
  %1151 = lshr i8 %1150, 4
  %1152 = and i8 %1151, 1
  %1153 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1152, ptr %1153, align 1
  %1154 = icmp eq i8 %1136, %1129
  %1155 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1154, i32 noundef %1138, i32 noundef %1139, i32 noundef %1141) #3
  %1156 = zext i1 %1155 to i8
  %1157 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1156, ptr %1157, align 1
  %1158 = icmp slt i8 %1137, 0
  %1159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1158, i32 noundef %1138, i32 noundef %1139, i32 noundef %1141) #3
  %1160 = zext i1 %1159 to i8
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1160, ptr %1161, align 1
  %1162 = xor i8 %1136, %1129
  %1163 = lshr i8 %1162, 7
  %1164 = lshr i8 %1149, 7
  %1165 = add nuw nsw i8 %1164, %1163
  %1166 = icmp eq i8 %1165, 2
  %1167 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1166, i32 noundef %1138, i32 noundef %1139, i32 noundef %1141) #3
  %1168 = zext i1 %1167 to i8
  %1169 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1168, ptr %1169, align 1
  store ptr %1135, ptr %MEMORY, align 4
  br label %1170

1170:                                             ; preds = %1126
  %1171 = load i32, ptr %NEXT_PC, align 4
  store i32 %1171, ptr %PC, align 4
  %1172 = add i32 %1171, 2
  store i32 %1172, ptr %NEXT_PC, align 4
  %1173 = load i32, ptr %NEXT_PC, align 4
  %1174 = add i32 %1173, 14
  %1175 = load i32, ptr %NEXT_PC, align 4
  %1176 = load ptr, ptr %MEMORY, align 4
  %1177 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1178 = load i8, ptr %1177, align 1
  %1179 = icmp eq i8 %1178, 0
  %1180 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1179) #4
  %1181 = zext i1 %1180 to i8
  store i8 %1181, ptr %BRANCH_TAKEN, align 1
  %1182 = select i1 %1180, i32 %1174, i32 %1175
  store i32 %1182, ptr %NEXT_PC, align 4
  store ptr %1176, ptr %MEMORY, align 4
  %1183 = load i8, ptr %BRANCH_TAKEN, align 1
  %1184 = icmp eq i8 %1183, 1
  br i1 %1184, label %1004, label %1185

1185:                                             ; preds = %1170
  %1186 = load i32, ptr %NEXT_PC, align 4
  store i32 %1186, ptr %PC, align 4
  %1187 = add i32 %1186, 3
  store i32 %1187, ptr %NEXT_PC, align 4
  %1188 = load i32, ptr %EAX, align 4
  %1189 = load ptr, ptr %MEMORY, align 4
  %1190 = add i32 2, %1188
  store i32 %1190, ptr %EAX, align 4
  %1191 = icmp ult i32 %1190, %1188
  %1192 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1191, i32 noundef %1188, i32 noundef 2, i32 noundef %1190) #3
  %1193 = zext i1 %1192 to i8
  %1194 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1193, ptr %1194, align 1
  %1195 = trunc i32 %1190 to i8
  %1196 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1195)
  %1197 = and i8 %1196, 1
  %1198 = xor i8 %1197, 1
  %1199 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1198, ptr %1199, align 1
  %1200 = xor i32 %1190, %1188
  %1201 = xor i32 %1200, 2
  %1202 = trunc i32 %1201 to i8
  %1203 = lshr i8 %1202, 4
  %1204 = and i8 %1203, 1
  %1205 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1204, ptr %1205, align 1
  %1206 = icmp eq i32 %1190, 0
  %1207 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1206, i32 noundef %1188, i32 noundef 2, i32 noundef %1190) #3
  %1208 = zext i1 %1207 to i8
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1208, ptr %1209, align 1
  %1210 = icmp slt i32 %1190, 0
  %1211 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1210, i32 noundef %1188, i32 noundef 2, i32 noundef %1190) #3
  %1212 = zext i1 %1211 to i8
  %1213 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1212, ptr %1213, align 1
  %1214 = lshr i32 %1200, 31
  %1215 = xor i32 %1190, 2
  %1216 = lshr i32 %1215, 31
  %1217 = add nuw nsw i32 %1214, %1216
  %1218 = icmp eq i32 %1217, 2
  %1219 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1218, i32 noundef %1188, i32 noundef 2, i32 noundef %1190) #3
  %1220 = zext i1 %1219 to i8
  %1221 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1220, ptr %1221, align 1
  store ptr %1189, ptr %MEMORY, align 4
  br label %1222

1222:                                             ; preds = %1185
  %1223 = load i32, ptr %NEXT_PC, align 4
  store i32 %1223, ptr %PC, align 4
  %1224 = add i32 %1223, 3
  store i32 %1224, ptr %NEXT_PC, align 4
  %1225 = load i32, ptr %ECX, align 4
  %1226 = load ptr, ptr %MEMORY, align 4
  %1227 = add i32 2, %1225
  store i32 %1227, ptr %ECX, align 4
  %1228 = icmp ult i32 %1227, %1225
  %1229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1228, i32 noundef %1225, i32 noundef 2, i32 noundef %1227) #3
  %1230 = zext i1 %1229 to i8
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1230, ptr %1231, align 1
  %1232 = trunc i32 %1227 to i8
  %1233 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1232)
  %1234 = and i8 %1233, 1
  %1235 = xor i8 %1234, 1
  %1236 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1235, ptr %1236, align 1
  %1237 = xor i32 %1227, %1225
  %1238 = xor i32 %1237, 2
  %1239 = trunc i32 %1238 to i8
  %1240 = lshr i8 %1239, 4
  %1241 = and i8 %1240, 1
  %1242 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1241, ptr %1242, align 1
  %1243 = icmp eq i32 %1227, 0
  %1244 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1243, i32 noundef %1225, i32 noundef 2, i32 noundef %1227) #3
  %1245 = zext i1 %1244 to i8
  %1246 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1245, ptr %1246, align 1
  %1247 = icmp slt i32 %1227, 0
  %1248 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1247, i32 noundef %1225, i32 noundef 2, i32 noundef %1227) #3
  %1249 = zext i1 %1248 to i8
  %1250 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1249, ptr %1250, align 1
  %1251 = lshr i32 %1237, 31
  %1252 = xor i32 %1227, 2
  %1253 = lshr i32 %1252, 31
  %1254 = add nuw nsw i32 %1251, %1253
  %1255 = icmp eq i32 %1254, 2
  %1256 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1255, i32 noundef %1225, i32 noundef 2, i32 noundef %1227) #3
  %1257 = zext i1 %1256 to i8
  %1258 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1257, ptr %1258, align 1
  store ptr %1226, ptr %MEMORY, align 4
  br label %1259

1259:                                             ; preds = %1222
  %1260 = load i32, ptr %NEXT_PC, align 4
  store i32 %1260, ptr %PC, align 4
  %1261 = add i32 %1260, 2
  store i32 %1261, ptr %NEXT_PC, align 4
  %1262 = load i8, ptr %DL, align 1
  %1263 = zext i8 %1262 to i32
  %1264 = load i8, ptr %DL, align 1
  %1265 = zext i8 %1264 to i32
  %1266 = load ptr, ptr %MEMORY, align 4
  %1267 = and i32 %1265, %1263
  %1268 = trunc i32 %1267 to i8
  %1269 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1269, align 1
  %1270 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1268)
  %1271 = and i8 %1270, 1
  %1272 = xor i8 %1271, 1
  %1273 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1272, ptr %1273, align 1
  %1274 = and i32 %1267, 255
  %1275 = icmp eq i8 %1268, 0
  %1276 = and i32 %1263, 255
  %1277 = and i32 %1265, 255
  %1278 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1275, i32 noundef %1276, i32 noundef %1277, i32 noundef %1274) #3
  %1279 = zext i1 %1278 to i8
  %1280 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1279, ptr %1280, align 1
  %1281 = icmp slt i8 %1268, 0
  %1282 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1281, i32 noundef %1276, i32 noundef %1277, i32 noundef %1274) #3
  %1283 = zext i1 %1282 to i8
  %1284 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1283, ptr %1284, align 1
  %1285 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1285, align 1
  %1286 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1286, align 1
  %1287 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1287, ptr %1286, align 1
  store ptr %1266, ptr %MEMORY, align 4
  br label %1288

1288:                                             ; preds = %1259
  %1289 = load i32, ptr %NEXT_PC, align 4
  store i32 %1289, ptr %PC, align 4
  %1290 = add i32 %1289, 2
  store i32 %1290, ptr %NEXT_PC, align 4
  %1291 = load i32, ptr %NEXT_PC, align 4
  %1292 = sub i32 %1291, 28
  %1293 = load i32, ptr %NEXT_PC, align 4
  %1294 = load ptr, ptr %MEMORY, align 4
  %1295 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1296 = load i8, ptr %1295, align 1
  %1297 = icmp eq i8 %1296, 0
  %1298 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1297) #4
  %1299 = zext i1 %1298 to i8
  store i8 %1299, ptr %BRANCH_TAKEN, align 1
  %1300 = select i1 %1298, i32 %1292, i32 %1293
  store i32 %1300, ptr %NEXT_PC, align 4
  store ptr %1294, ptr %MEMORY, align 4
  %1301 = load i8, ptr %BRANCH_TAKEN, align 1
  %1302 = icmp eq i8 %1301, 1
  br i1 %1302, label %938, label %1093

1303:                                             ; preds = %1093
  %1304 = load i32, ptr %NEXT_PC, align 4
  store i32 %1304, ptr %PC, align 4
  %1305 = add i32 %1304, 2
  store i32 %1305, ptr %NEXT_PC, align 4
  %1306 = load i32, ptr %NEXT_PC, align 4
  %1307 = add i32 %1306, 5
  %1308 = load ptr, ptr %MEMORY, align 4
  %1309 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1307, ptr %1309, align 8
  store i32 %1307, ptr %NEXT_PC, align 4
  store ptr %1308, ptr %MEMORY, align 4
  br label %1310

1310:                                             ; preds = %1334, %1303
  %1311 = load i32, ptr %NEXT_PC, align 4
  store i32 %1311, ptr %PC, align 4
  %1312 = add i32 %1311, 2
  store i32 %1312, ptr %NEXT_PC, align 4
  %1313 = load i32, ptr %EAX, align 4
  %1314 = load i32, ptr %EAX, align 4
  %1315 = load ptr, ptr %MEMORY, align 4
  %1316 = and i32 %1314, %1313
  %1317 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1317, align 1
  %1318 = trunc i32 %1316 to i8
  %1319 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1318)
  %1320 = and i8 %1319, 1
  %1321 = xor i8 %1320, 1
  %1322 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1321, ptr %1322, align 1
  %1323 = icmp eq i32 %1316, 0
  %1324 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1323, i32 noundef %1313, i32 noundef %1314, i32 noundef %1316) #3
  %1325 = zext i1 %1324 to i8
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1325, ptr %1326, align 1
  %1327 = icmp slt i32 %1316, 0
  %1328 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1327, i32 noundef %1313, i32 noundef %1314, i32 noundef %1316) #3
  %1329 = zext i1 %1328 to i8
  %1330 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1329, ptr %1330, align 1
  %1331 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1331, align 1
  %1332 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1332, align 1
  %1333 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1333, ptr %1332, align 1
  store ptr %1315, ptr %MEMORY, align 4
  br label %1356

1334:                                             ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %1335 = load i32, ptr %NEXT_PC, align 4
  store i32 %1335, ptr %PC, align 4
  %1336 = add i32 %1335, 3
  store i32 %1336, ptr %NEXT_PC, align 4
  %1337 = load i32, ptr %EAX, align 4
  %1338 = load ptr, ptr %MEMORY, align 4
  %1339 = or i32 1, %1337
  store i32 %1339, ptr %EAX, align 4
  %1340 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1340, align 1
  %1341 = trunc i32 %1339 to i8
  %1342 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1341)
  %1343 = and i8 %1342, 1
  %1344 = xor i8 %1343, 1
  %1345 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1344, ptr %1345, align 1
  %1346 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %1337, i32 noundef 1, i32 noundef %1339) #3
  %1347 = zext i1 %1346 to i8
  %1348 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1347, ptr %1348, align 1
  %1349 = icmp slt i32 %1339, 0
  %1350 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1349, i32 noundef %1337, i32 noundef 1, i32 noundef %1339) #3
  %1351 = zext i1 %1350 to i8
  %1352 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1351, ptr %1352, align 1
  %1353 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1353, align 1
  %1354 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1354, align 1
  %1355 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1355, ptr %1354, align 1
  store ptr %1338, ptr %MEMORY, align 4
  br label %1310

1356:                                             ; preds = %1310
  %1357 = load i32, ptr %NEXT_PC, align 4
  store i32 %1357, ptr %PC, align 4
  %1358 = add i32 %1357, 2
  store i32 %1358, ptr %NEXT_PC, align 4
  %1359 = load i32, ptr %NEXT_PC, align 4
  %1360 = add i32 %1359, 8
  %1361 = load i32, ptr %NEXT_PC, align 4
  %1362 = load ptr, ptr %MEMORY, align 4
  %1363 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1364 = load i8, ptr %1363, align 1
  %1365 = icmp eq i8 %1364, 0
  %1366 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1365) #4
  %1367 = zext i1 %1366 to i8
  store i8 %1367, ptr %BRANCH_TAKEN, align 1
  %1368 = select i1 %1366, i32 %1360, i32 %1361
  store i32 %1368, ptr %NEXT_PC, align 4
  store ptr %1362, ptr %MEMORY, align 4
  %1369 = load i8, ptr %BRANCH_TAKEN, align 1
  %1370 = icmp eq i8 %1369, 1
  br i1 %1370, label %1371, label %1411

1371:                                             ; preds = %1356
  %1372 = load i32, ptr %NEXT_PC, align 4
  store i32 %1372, ptr %PC, align 4
  %1373 = add i32 %1372, 3
  store i32 %1373, ptr %NEXT_PC, align 4
  %1374 = load i32, ptr %EDI, align 4
  %1375 = load i32, ptr %DSBASE, align 4
  %1376 = add i32 %1374, %1375
  %1377 = load ptr, ptr %MEMORY, align 4
  %1378 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1377, i32 noundef %1376) #3
  %1379 = sub i8 %1378, 42
  %1380 = zext i8 %1378 to i32
  %1381 = icmp ult i8 %1378, 42
  %1382 = zext i8 %1379 to i32
  %1383 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1381, i32 noundef %1380, i32 noundef 42, i32 noundef %1382) #3
  %1384 = zext i1 %1383 to i8
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1384, ptr %1385, align 1
  %1386 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1379)
  %1387 = and i8 %1386, 1
  %1388 = xor i8 %1387, 1
  %1389 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1388, ptr %1389, align 1
  %1390 = xor i8 %1379, %1378
  %1391 = xor i8 %1390, 42
  %1392 = lshr i8 %1391, 4
  %1393 = and i8 %1392, 1
  %1394 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1393, ptr %1394, align 1
  %1395 = icmp eq i8 %1378, 42
  %1396 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1395, i32 noundef %1380, i32 noundef 42, i32 noundef %1382) #3
  %1397 = zext i1 %1396 to i8
  %1398 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1397, ptr %1398, align 1
  %1399 = icmp slt i8 %1379, 0
  %1400 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1399, i32 noundef %1380, i32 noundef 42, i32 noundef %1382) #3
  %1401 = zext i1 %1400 to i8
  %1402 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1401, ptr %1402, align 1
  %1403 = xor i8 %1378, 42
  %1404 = lshr i8 %1403, 7
  %1405 = lshr i8 %1390, 7
  %1406 = add nuw nsw i8 %1405, %1404
  %1407 = icmp eq i8 %1406, 2
  %1408 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1407, i32 noundef %1380, i32 noundef 42, i32 noundef %1382) #3
  %1409 = zext i1 %1408 to i8
  %1410 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1409, ptr %1410, align 1
  store ptr %1377, ptr %MEMORY, align 4
  br label %1437

1411:                                             ; preds = %1356
  %1412 = load i32, ptr %NEXT_PC, align 4
  store i32 %1412, ptr %PC, align 4
  %1413 = add i32 %1412, 6
  store i32 %1413, ptr %NEXT_PC, align 4
  %1414 = load i32, ptr %ESI, align 4
  %1415 = load i32, ptr %DSBASE, align 4
  %1416 = add i32 %1414, 268
  %1417 = add i32 %1416, %1415
  %1418 = load i32, ptr %EBX, align 4
  %1419 = load ptr, ptr %MEMORY, align 4
  %1420 = call noundef ptr @__remill_write_memory_32(ptr noundef %1419, i32 noundef %1417, i32 noundef %1418) #3
  store ptr %1420, ptr %MEMORY, align 4
  br label %1421

1421:                                             ; preds = %1411
  %1422 = load i32, ptr %NEXT_PC, align 4
  store i32 %1422, ptr %PC, align 4
  %1423 = add i32 %1422, 2
  store i32 %1423, ptr %NEXT_PC, align 4
  %1424 = load i32, ptr %NEXT_PC, align 4
  %1425 = add i32 %1424, 25
  %1426 = load ptr, ptr %MEMORY, align 4
  %1427 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1425, ptr %1427, align 8
  store i32 %1425, ptr %NEXT_PC, align 4
  store ptr %1426, ptr %MEMORY, align 4
  br label %1428

1428:                                             ; preds = %1492, %1437, %1421
  %1429 = load i32, ptr %NEXT_PC, align 4
  store i32 %1429, ptr %PC, align 4
  %1430 = add i32 %1429, 3
  store i32 %1430, ptr %NEXT_PC, align 4
  %1431 = load i32, ptr %EBP, align 4
  %1432 = load i32, ptr %SSBASE, align 4
  %1433 = add i32 %1431, 12
  %1434 = add i32 %1433, %1432
  %1435 = load ptr, ptr %MEMORY, align 4
  %1436 = call noundef i32 @__remill_read_memory_32(ptr noundef %1435, i32 noundef %1434) #3
  store i32 %1436, ptr %ECX, align 4
  store ptr %1435, ptr %MEMORY, align 4
  br label %1523

1437:                                             ; preds = %1371
  %1438 = load i32, ptr %NEXT_PC, align 4
  store i32 %1438, ptr %PC, align 4
  %1439 = add i32 %1438, 2
  store i32 %1439, ptr %NEXT_PC, align 4
  %1440 = load i32, ptr %NEXT_PC, align 4
  %1441 = add i32 %1440, 20
  %1442 = load i32, ptr %NEXT_PC, align 4
  %1443 = load ptr, ptr %MEMORY, align 4
  %1444 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1445 = load i8, ptr %1444, align 1
  %1446 = icmp eq i8 %1445, 0
  %1447 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1446) #4
  %1448 = zext i1 %1447 to i8
  store i8 %1448, ptr %BRANCH_TAKEN, align 1
  %1449 = select i1 %1447, i32 %1441, i32 %1442
  store i32 %1449, ptr %NEXT_PC, align 4
  store ptr %1443, ptr %MEMORY, align 4
  %1450 = load i8, ptr %BRANCH_TAKEN, align 1
  %1451 = icmp eq i8 %1450, 1
  br i1 %1451, label %1428, label %1452

1452:                                             ; preds = %1437
  %1453 = load i32, ptr %NEXT_PC, align 4
  store i32 %1453, ptr %PC, align 4
  %1454 = add i32 %1453, 3
  store i32 %1454, ptr %NEXT_PC, align 4
  %1455 = load i32, ptr %EBP, align 4
  %1456 = load i32, ptr %SSBASE, align 4
  %1457 = add i32 %1455, 8
  %1458 = add i32 %1457, %1456
  %1459 = load ptr, ptr %MEMORY, align 4
  %1460 = call noundef i32 @__remill_read_memory_32(ptr noundef %1459, i32 noundef %1458) #3
  store i32 %1460, ptr %EAX, align 4
  store ptr %1459, ptr %MEMORY, align 4
  br label %1461

1461:                                             ; preds = %1452
  %1462 = load i32, ptr %NEXT_PC, align 4
  store i32 %1462, ptr %PC, align 4
  %1463 = add i32 %1462, 7
  store i32 %1463, ptr %NEXT_PC, align 4
  %1464 = load i32, ptr %EAX, align 4
  %1465 = load i32, ptr %DSBASE, align 4
  %1466 = add i32 %1464, 140
  %1467 = add i32 %1466, %1465
  %1468 = load i32, ptr %EAX, align 4
  %1469 = load i32, ptr %DSBASE, align 4
  %1470 = add i32 %1468, 140
  %1471 = add i32 %1470, %1469
  %1472 = load ptr, ptr %MEMORY, align 4
  %1473 = call noundef i32 @__remill_read_memory_32(ptr noundef %1472, i32 noundef %1471) #3
  %1474 = or i32 %1473, 5
  %1475 = call noundef ptr @__remill_write_memory_32(ptr noundef %1472, i32 noundef %1467, i32 noundef %1474) #3
  %1476 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1476, align 1
  %1477 = trunc i32 %1474 to i8
  %1478 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1477)
  %1479 = and i8 %1478, 1
  %1480 = xor i8 %1479, 1
  %1481 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1480, ptr %1481, align 1
  %1482 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %1473, i32 noundef 5, i32 noundef %1474) #3
  %1483 = zext i1 %1482 to i8
  %1484 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1483, ptr %1484, align 1
  %1485 = icmp slt i32 %1474, 0
  %1486 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1485, i32 noundef %1473, i32 noundef 5, i32 noundef %1474) #3
  %1487 = zext i1 %1486 to i8
  %1488 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1487, ptr %1488, align 1
  %1489 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1489, align 1
  %1490 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1490, align 1
  %1491 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1491, ptr %1490, align 1
  store ptr %1475, ptr %MEMORY, align 4
  br label %1492

1492:                                             ; preds = %1461
  %1493 = load i32, ptr %NEXT_PC, align 4
  store i32 %1493, ptr %PC, align 4
  %1494 = add i32 %1493, 10
  store i32 %1494, ptr %NEXT_PC, align 4
  %1495 = load i32, ptr %ESI, align 4
  %1496 = load i32, ptr %DSBASE, align 4
  %1497 = add i32 %1495, 272
  %1498 = add i32 %1497, %1496
  %1499 = load i32, ptr %ESI, align 4
  %1500 = load i32, ptr %DSBASE, align 4
  %1501 = add i32 %1499, 272
  %1502 = add i32 %1501, %1500
  %1503 = load ptr, ptr %MEMORY, align 4
  %1504 = call noundef i32 @__remill_read_memory_32(ptr noundef %1503, i32 noundef %1502) #3
  %1505 = or i32 %1504, 1024
  %1506 = call noundef ptr @__remill_write_memory_32(ptr noundef %1503, i32 noundef %1498, i32 noundef %1505) #3
  %1507 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1507, align 1
  %1508 = trunc i32 %1505 to i8
  %1509 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1508)
  %1510 = and i8 %1509, 1
  %1511 = xor i8 %1510, 1
  %1512 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1511, ptr %1512, align 1
  %1513 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %1504, i32 noundef 1024, i32 noundef %1505) #3
  %1514 = zext i1 %1513 to i8
  %1515 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1514, ptr %1515, align 1
  %1516 = icmp slt i32 %1505, 0
  %1517 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1516, i32 noundef %1504, i32 noundef 1024, i32 noundef %1505) #3
  %1518 = zext i1 %1517 to i8
  %1519 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1518, ptr %1519, align 1
  %1520 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1520, align 1
  %1521 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1521, align 1
  %1522 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1522, ptr %1521, align 1
  store ptr %1506, ptr %MEMORY, align 4
  br label %1428

1523:                                             ; preds = %1428
  %1524 = load i32, ptr %NEXT_PC, align 4
  store i32 %1524, ptr %PC, align 4
  %1525 = add i32 %1524, 1
  store i32 %1525, ptr %NEXT_PC, align 4
  %1526 = load i32, ptr %EBX, align 4
  %1527 = load ptr, ptr %MEMORY, align 4
  %1528 = add i32 %1526, 1
  store i32 %1528, ptr %EBX, align 4
  %1529 = trunc i32 %1528 to i8
  %1530 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1529)
  %1531 = and i8 %1530, 1
  %1532 = xor i8 %1531, 1
  %1533 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1532, ptr %1533, align 1
  %1534 = xor i32 %1528, %1526
  %1535 = trunc i32 %1534 to i8
  %1536 = lshr i8 %1535, 4
  %1537 = and i8 %1536, 1
  %1538 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1537, ptr %1538, align 1
  %1539 = icmp eq i32 %1528, 0
  %1540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1539, i32 noundef %1526, i32 noundef 1, i32 noundef %1528) #3
  %1541 = zext i1 %1540 to i8
  %1542 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1541, ptr %1542, align 1
  %1543 = icmp slt i32 %1528, 0
  %1544 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1543, i32 noundef %1526, i32 noundef 1, i32 noundef %1528) #3
  %1545 = zext i1 %1544 to i8
  %1546 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1545, ptr %1546, align 1
  %1547 = lshr i32 %1534, 31
  %1548 = lshr i32 %1528, 31
  %1549 = add nuw nsw i32 %1547, %1548
  %1550 = icmp eq i32 %1549, 2
  %1551 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1550, i32 noundef %1526, i32 noundef 1, i32 noundef %1528) #3
  %1552 = zext i1 %1551 to i8
  %1553 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1552, ptr %1553, align 1
  store ptr %1527, ptr %MEMORY, align 4
  br label %1554

1554:                                             ; preds = %1523
  %1555 = load i32, ptr %NEXT_PC, align 4
  store i32 %1555, ptr %PC, align 4
  %1556 = add i32 %1555, 6
  store i32 %1556, ptr %NEXT_PC, align 4
  %1557 = load i32, ptr %ECX, align 4
  %1558 = load ptr, ptr %MEMORY, align 4
  %1559 = add i32 160, %1557
  store i32 %1559, ptr %ECX, align 4
  %1560 = icmp ult i32 %1559, %1557
  %1561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1560, i32 noundef %1557, i32 noundef 160, i32 noundef %1559) #3
  %1562 = zext i1 %1561 to i8
  %1563 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1562, ptr %1563, align 1
  %1564 = trunc i32 %1559 to i8
  %1565 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1564)
  %1566 = and i8 %1565, 1
  %1567 = xor i8 %1566, 1
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1567, ptr %1568, align 1
  %1569 = xor i32 %1559, %1557
  %1570 = xor i32 %1569, 160
  %1571 = trunc i32 %1570 to i8
  %1572 = lshr i8 %1571, 4
  %1573 = and i8 %1572, 1
  %1574 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1573, ptr %1574, align 1
  %1575 = icmp eq i32 %1559, 0
  %1576 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1575, i32 noundef %1557, i32 noundef 160, i32 noundef %1559) #3
  %1577 = zext i1 %1576 to i8
  %1578 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1577, ptr %1578, align 1
  %1579 = icmp slt i32 %1559, 0
  %1580 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1579, i32 noundef %1557, i32 noundef 160, i32 noundef %1559) #3
  %1581 = zext i1 %1580 to i8
  %1582 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1581, ptr %1582, align 1
  %1583 = lshr i32 %1569, 31
  %1584 = xor i32 %1559, 160
  %1585 = lshr i32 %1584, 31
  %1586 = add nuw nsw i32 %1583, %1585
  %1587 = icmp eq i32 %1586, 2
  %1588 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1587, i32 noundef %1557, i32 noundef 160, i32 noundef %1559) #3
  %1589 = zext i1 %1588 to i8
  %1590 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1589, ptr %1590, align 1
  store ptr %1558, ptr %MEMORY, align 4
  br label %1591

1591:                                             ; preds = %1554
  %1592 = load i32, ptr %NEXT_PC, align 4
  store i32 %1592, ptr %PC, align 4
  %1593 = add i32 %1592, 3
  store i32 %1593, ptr %NEXT_PC, align 4
  %1594 = load i32, ptr %EBP, align 4
  %1595 = load i32, ptr %SSBASE, align 4
  %1596 = add i32 %1594, 12
  %1597 = add i32 %1596, %1595
  %1598 = load i32, ptr %ECX, align 4
  %1599 = load ptr, ptr %MEMORY, align 4
  %1600 = call noundef ptr @__remill_write_memory_32(ptr noundef %1599, i32 noundef %1597, i32 noundef %1598) #3
  store ptr %1600, ptr %MEMORY, align 4
  br label %1601

1601:                                             ; preds = %1591
  %1602 = load i32, ptr %NEXT_PC, align 4
  store i32 %1602, ptr %PC, align 4
  %1603 = add i32 %1602, 6
  store i32 %1603, ptr %NEXT_PC, align 4
  %1604 = load i32, ptr %EBX, align 4
  %1605 = load i32, ptr %ESI, align 4
  %1606 = load i32, ptr %DSBASE, align 4
  %1607 = add i32 %1605, 128
  %1608 = add i32 %1607, %1606
  %1609 = load ptr, ptr %MEMORY, align 4
  %1610 = call noundef i32 @__remill_read_memory_32(ptr noundef %1609, i32 noundef %1608) #3
  %1611 = sub i32 %1604, %1610
  %1612 = icmp ult i32 %1604, %1610
  %1613 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1612, i32 noundef %1604, i32 noundef %1610, i32 noundef %1611) #3
  %1614 = zext i1 %1613 to i8
  %1615 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1614, ptr %1615, align 1
  %1616 = trunc i32 %1611 to i8
  %1617 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1616)
  %1618 = and i8 %1617, 1
  %1619 = xor i8 %1618, 1
  %1620 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1619, ptr %1620, align 1
  %1621 = xor i32 %1611, %1604
  %1622 = xor i32 %1621, %1610
  %1623 = trunc i32 %1622 to i8
  %1624 = lshr i8 %1623, 4
  %1625 = and i8 %1624, 1
  %1626 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1625, ptr %1626, align 1
  %1627 = icmp eq i32 %1604, %1610
  %1628 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1627, i32 noundef %1604, i32 noundef %1610, i32 noundef %1611) #3
  %1629 = zext i1 %1628 to i8
  %1630 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1629, ptr %1630, align 1
  %1631 = icmp slt i32 %1611, 0
  %1632 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1631, i32 noundef %1604, i32 noundef %1610, i32 noundef %1611) #3
  %1633 = zext i1 %1632 to i8
  %1634 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1633, ptr %1634, align 1
  %1635 = xor i32 %1610, %1604
  %1636 = lshr i32 %1635, 31
  %1637 = lshr i32 %1621, 31
  %1638 = add nuw nsw i32 %1637, %1636
  %1639 = icmp eq i32 %1638, 2
  %1640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1639, i32 noundef %1604, i32 noundef %1610, i32 noundef %1611) #3
  %1641 = zext i1 %1640 to i8
  %1642 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1641, ptr %1642, align 1
  store ptr %1609, ptr %MEMORY, align 4
  br label %1643

1643:                                             ; preds = %1601
  %1644 = load i32, ptr %NEXT_PC, align 4
  store i32 %1644, ptr %PC, align 4
  %1645 = add i32 %1644, 6
  store i32 %1645, ptr %NEXT_PC, align 4
  %1646 = load i32, ptr %NEXT_PC, align 4
  %1647 = sub i32 %1646, 143
  %1648 = load i32, ptr %NEXT_PC, align 4
  %1649 = load ptr, ptr %MEMORY, align 4
  %1650 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1651 = load i8, ptr %1650, align 1
  %1652 = icmp ne i8 %1651, 0
  %1653 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1652) #4
  %1654 = zext i1 %1653 to i8
  store i8 %1654, ptr %BRANCH_TAKEN, align 1
  %1655 = select i1 %1653, i32 %1647, i32 %1648
  store i32 %1655, ptr %NEXT_PC, align 4
  store ptr %1649, ptr %MEMORY, align 4
  %1656 = load i8, ptr %BRANCH_TAKEN, align 1
  %1657 = icmp eq i8 %1656, 1
  br i1 %1657, label %703, label %660

1658:                                             ; preds = %660
  %1659 = load i32, ptr %NEXT_PC, align 4
  store i32 %1659, ptr %PC, align 4
  %1660 = add i32 %1659, 2
  store i32 %1660, ptr %NEXT_PC, align 4
  %1661 = load i32, ptr %EDX, align 4
  %1662 = load i32, ptr %EDX, align 4
  %1663 = load ptr, ptr %MEMORY, align 4
  %1664 = and i32 %1662, %1661
  %1665 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1665, align 1
  %1666 = trunc i32 %1664 to i8
  %1667 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1666)
  %1668 = and i8 %1667, 1
  %1669 = xor i8 %1668, 1
  %1670 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1669, ptr %1670, align 1
  %1671 = icmp eq i32 %1664, 0
  %1672 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1671, i32 noundef %1661, i32 noundef %1662, i32 noundef %1664) #3
  %1673 = zext i1 %1672 to i8
  %1674 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1673, ptr %1674, align 1
  %1675 = icmp slt i32 %1664, 0
  %1676 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1675, i32 noundef %1661, i32 noundef %1662, i32 noundef %1664) #3
  %1677 = zext i1 %1676 to i8
  %1678 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1677, ptr %1678, align 1
  %1679 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1679, align 1
  %1680 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1680, align 1
  %1681 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1681, ptr %1680, align 1
  store ptr %1663, ptr %MEMORY, align 4
  br label %1682

1682:                                             ; preds = %1658
  %1683 = load i32, ptr %NEXT_PC, align 4
  store i32 %1683, ptr %PC, align 4
  %1684 = add i32 %1683, 2
  store i32 %1684, ptr %NEXT_PC, align 4
  %1685 = load i32, ptr %NEXT_PC, align 4
  %1686 = add i32 %1685, 39
  %1687 = load i32, ptr %NEXT_PC, align 4
  %1688 = load ptr, ptr %MEMORY, align 4
  %1689 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1690 = load i8, ptr %1689, align 1
  %1691 = icmp ne i8 %1690, 0
  %1692 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1691) #4
  %1693 = zext i1 %1692 to i8
  store i8 %1693, ptr %BRANCH_TAKEN, align 1
  %1694 = select i1 %1692, i32 %1686, i32 %1687
  store i32 %1694, ptr %NEXT_PC, align 4
  store ptr %1688, ptr %MEMORY, align 4
  %1695 = load i8, ptr %BRANCH_TAKEN, align 1
  %1696 = icmp eq i8 %1695, 1
  br i1 %1696, label %1697, label %1708

1697:                                             ; preds = %1946, %1682
  %1698 = load i32, ptr %NEXT_PC, align 4
  store i32 %1698, ptr %PC, align 4
  %1699 = add i32 %1698, 1
  store i32 %1699, ptr %NEXT_PC, align 4
  %1700 = load ptr, ptr %MEMORY, align 4
  %1701 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1702 = load i32, ptr %1701, align 8
  %1703 = add i32 %1702, 4
  store i32 %1703, ptr %1701, align 8
  %1704 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1705 = load i32, ptr %1704, align 8
  %1706 = add i32 %1705, %1702
  %1707 = call noundef i32 @__remill_read_memory_32(ptr noundef %1700, i32 noundef %1706) #3
  store i32 %1707, ptr %EDI, align 4
  store ptr %1700, ptr %MEMORY, align 4
  br label %1961

1708:                                             ; preds = %1682
  %1709 = load i32, ptr %NEXT_PC, align 4
  store i32 %1709, ptr %PC, align 4
  %1710 = add i32 %1709, 6
  store i32 %1710, ptr %NEXT_PC, align 4
  %1711 = load i32, ptr %ESI, align 4
  %1712 = load i32, ptr %DSBASE, align 4
  %1713 = add i32 %1711, 132
  %1714 = add i32 %1713, %1712
  %1715 = load ptr, ptr %MEMORY, align 4
  %1716 = call noundef i32 @__remill_read_memory_32(ptr noundef %1715, i32 noundef %1714) #3
  store i32 %1716, ptr %EAX, align 4
  store ptr %1715, ptr %MEMORY, align 4
  br label %1717

1717:                                             ; preds = %1946, %1708
  %1718 = load i32, ptr %NEXT_PC, align 4
  store i32 %1718, ptr %PC, align 4
  %1719 = add i32 %1718, 4
  store i32 %1719, ptr %NEXT_PC, align 4
  %1720 = load i32, ptr %EAX, align 4
  %1721 = load i32, ptr %DSBASE, align 4
  %1722 = add i32 %1720, 20
  %1723 = add i32 %1722, %1721
  %1724 = load ptr, ptr %MEMORY, align 4
  %1725 = call noundef i32 @__remill_read_memory_32(ptr noundef %1724, i32 noundef %1723) #3
  %1726 = sub i32 %1725, 16
  %1727 = icmp ult i32 %1725, 16
  %1728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1727, i32 noundef %1725, i32 noundef 16, i32 noundef %1726) #3
  %1729 = zext i1 %1728 to i8
  %1730 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1729, ptr %1730, align 1
  %1731 = trunc i32 %1726 to i8
  %1732 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1731)
  %1733 = and i8 %1732, 1
  %1734 = xor i8 %1733, 1
  %1735 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1734, ptr %1735, align 1
  %1736 = xor i32 %1726, %1725
  %1737 = xor i32 %1736, 16
  %1738 = trunc i32 %1737 to i8
  %1739 = lshr i8 %1738, 4
  %1740 = and i8 %1739, 1
  %1741 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1740, ptr %1741, align 1
  %1742 = icmp eq i32 %1725, 16
  %1743 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1742, i32 noundef %1725, i32 noundef 16, i32 noundef %1726) #3
  %1744 = zext i1 %1743 to i8
  %1745 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1744, ptr %1745, align 1
  %1746 = icmp slt i32 %1726, 0
  %1747 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1746, i32 noundef %1725, i32 noundef 16, i32 noundef %1726) #3
  %1748 = zext i1 %1747 to i8
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1748, ptr %1749, align 1
  %1750 = xor i32 %1725, 16
  %1751 = lshr i32 %1750, 31
  %1752 = lshr i32 %1736, 31
  %1753 = add nuw nsw i32 %1752, %1751
  %1754 = icmp eq i32 %1753, 2
  %1755 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1754, i32 noundef %1725, i32 noundef 16, i32 noundef %1726) #3
  %1756 = zext i1 %1755 to i8
  %1757 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1756, ptr %1757, align 1
  store ptr %1724, ptr %MEMORY, align 4
  br label %1758

1758:                                             ; preds = %1717
  %1759 = load i32, ptr %NEXT_PC, align 4
  store i32 %1759, ptr %PC, align 4
  %1760 = add i32 %1759, 2
  store i32 %1760, ptr %NEXT_PC, align 4
  %1761 = load i32, ptr %EAX, align 4
  %1762 = load ptr, ptr %MEMORY, align 4
  store i32 %1761, ptr %ECX, align 4
  store ptr %1762, ptr %MEMORY, align 4
  br label %1763

1763:                                             ; preds = %1758
  %1764 = load i32, ptr %NEXT_PC, align 4
  store i32 %1764, ptr %PC, align 4
  %1765 = add i32 %1764, 2
  store i32 %1765, ptr %NEXT_PC, align 4
  %1766 = load i32, ptr %NEXT_PC, align 4
  %1767 = add i32 %1766, 2
  %1768 = load i32, ptr %NEXT_PC, align 4
  %1769 = load ptr, ptr %MEMORY, align 4
  %1770 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1771 = load i8, ptr %1770, align 1
  %1772 = icmp ne i8 %1771, 0
  %1773 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1772) #4
  %1774 = zext i1 %1773 to i8
  store i8 %1774, ptr %BRANCH_TAKEN, align 1
  %1775 = select i1 %1773, i32 %1767, i32 %1768
  store i32 %1775, ptr %NEXT_PC, align 4
  store ptr %1769, ptr %MEMORY, align 4
  %1776 = load i8, ptr %BRANCH_TAKEN, align 1
  %1777 = icmp eq i8 %1776, 1
  br i1 %1777, label %1778, label %1818

1778:                                             ; preds = %1818, %1763
  %1779 = load i32, ptr %NEXT_PC, align 4
  store i32 %1779, ptr %PC, align 4
  %1780 = add i32 %1779, 3
  store i32 %1780, ptr %NEXT_PC, align 4
  %1781 = load i32, ptr %ECX, align 4
  %1782 = load i32, ptr %DSBASE, align 4
  %1783 = add i32 %1781, %1782
  %1784 = load ptr, ptr %MEMORY, align 4
  %1785 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1784, i32 noundef %1783) #3
  %1786 = sub i8 %1785, 42
  %1787 = zext i8 %1785 to i32
  %1788 = icmp ult i8 %1785, 42
  %1789 = zext i8 %1786 to i32
  %1790 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1788, i32 noundef %1787, i32 noundef 42, i32 noundef %1789) #3
  %1791 = zext i1 %1790 to i8
  %1792 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1791, ptr %1792, align 1
  %1793 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1786)
  %1794 = and i8 %1793, 1
  %1795 = xor i8 %1794, 1
  %1796 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1795, ptr %1796, align 1
  %1797 = xor i8 %1786, %1785
  %1798 = xor i8 %1797, 42
  %1799 = lshr i8 %1798, 4
  %1800 = and i8 %1799, 1
  %1801 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1800, ptr %1801, align 1
  %1802 = icmp eq i8 %1785, 42
  %1803 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1802, i32 noundef %1787, i32 noundef 42, i32 noundef %1789) #3
  %1804 = zext i1 %1803 to i8
  %1805 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1804, ptr %1805, align 1
  %1806 = icmp slt i8 %1786, 0
  %1807 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1806, i32 noundef %1787, i32 noundef 42, i32 noundef %1789) #3
  %1808 = zext i1 %1807 to i8
  %1809 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1808, ptr %1809, align 1
  %1810 = xor i8 %1785, 42
  %1811 = lshr i8 %1810, 7
  %1812 = lshr i8 %1797, 7
  %1813 = add nuw nsw i8 %1812, %1811
  %1814 = icmp eq i8 %1813, 2
  %1815 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1814, i32 noundef %1787, i32 noundef 42, i32 noundef %1789) #3
  %1816 = zext i1 %1815 to i8
  %1817 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1816, ptr %1817, align 1
  store ptr %1784, ptr %MEMORY, align 4
  br label %1826

1818:                                             ; preds = %1763
  %1819 = load i32, ptr %NEXT_PC, align 4
  store i32 %1819, ptr %PC, align 4
  %1820 = add i32 %1819, 2
  store i32 %1820, ptr %NEXT_PC, align 4
  %1821 = load i32, ptr %EAX, align 4
  %1822 = load i32, ptr %DSBASE, align 4
  %1823 = add i32 %1821, %1822
  %1824 = load ptr, ptr %MEMORY, align 4
  %1825 = call noundef i32 @__remill_read_memory_32(ptr noundef %1824, i32 noundef %1823) #3
  store i32 %1825, ptr %ECX, align 4
  store ptr %1824, ptr %MEMORY, align 4
  br label %1778

1826:                                             ; preds = %1778
  %1827 = load i32, ptr %NEXT_PC, align 4
  store i32 %1827, ptr %PC, align 4
  %1828 = add i32 %1827, 2
  store i32 %1828, ptr %NEXT_PC, align 4
  %1829 = load i32, ptr %NEXT_PC, align 4
  %1830 = add i32 %1829, 10
  %1831 = load i32, ptr %NEXT_PC, align 4
  %1832 = load ptr, ptr %MEMORY, align 4
  %1833 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1834 = load i8, ptr %1833, align 1
  %1835 = icmp eq i8 %1834, 0
  %1836 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1835) #4
  %1837 = zext i1 %1836 to i8
  store i8 %1837, ptr %BRANCH_TAKEN, align 1
  %1838 = select i1 %1836, i32 %1830, i32 %1831
  store i32 %1838, ptr %NEXT_PC, align 4
  store ptr %1832, ptr %MEMORY, align 4
  %1839 = load i8, ptr %BRANCH_TAKEN, align 1
  %1840 = icmp eq i8 %1839, 1
  br i1 %1840, label %1841, label %1878

1841:                                             ; preds = %1878, %1826
  %1842 = load i32, ptr %NEXT_PC, align 4
  store i32 %1842, ptr %PC, align 4
  %1843 = add i32 %1842, 3
  store i32 %1843, ptr %NEXT_PC, align 4
  %1844 = load i32, ptr %EAX, align 4
  %1845 = load ptr, ptr %MEMORY, align 4
  %1846 = add i32 24, %1844
  store i32 %1846, ptr %EAX, align 4
  %1847 = icmp ult i32 %1846, %1844
  %1848 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1847, i32 noundef %1844, i32 noundef 24, i32 noundef %1846) #3
  %1849 = zext i1 %1848 to i8
  %1850 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1849, ptr %1850, align 1
  %1851 = trunc i32 %1846 to i8
  %1852 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1851)
  %1853 = and i8 %1852, 1
  %1854 = xor i8 %1853, 1
  %1855 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1854, ptr %1855, align 1
  %1856 = xor i32 %1846, %1844
  %1857 = xor i32 %1856, 24
  %1858 = trunc i32 %1857 to i8
  %1859 = lshr i8 %1858, 4
  %1860 = and i8 %1859, 1
  %1861 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1860, ptr %1861, align 1
  %1862 = icmp eq i32 %1846, 0
  %1863 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1862, i32 noundef %1844, i32 noundef 24, i32 noundef %1846) #3
  %1864 = zext i1 %1863 to i8
  %1865 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1864, ptr %1865, align 1
  %1866 = icmp slt i32 %1846, 0
  %1867 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1866, i32 noundef %1844, i32 noundef 24, i32 noundef %1846) #3
  %1868 = zext i1 %1867 to i8
  %1869 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1868, ptr %1869, align 1
  %1870 = lshr i32 %1856, 31
  %1871 = xor i32 %1846, 24
  %1872 = lshr i32 %1871, 31
  %1873 = add nuw nsw i32 %1870, %1872
  %1874 = icmp eq i32 %1873, 2
  %1875 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1874, i32 noundef %1844, i32 noundef 24, i32 noundef %1846) #3
  %1876 = zext i1 %1875 to i8
  %1877 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1876, ptr %1877, align 1
  store ptr %1845, ptr %MEMORY, align 4
  br label %1909

1878:                                             ; preds = %1826
  %1879 = load i32, ptr %NEXT_PC, align 4
  store i32 %1879, ptr %PC, align 4
  %1880 = add i32 %1879, 10
  store i32 %1880, ptr %NEXT_PC, align 4
  %1881 = load i32, ptr %ESI, align 4
  %1882 = load i32, ptr %DSBASE, align 4
  %1883 = add i32 %1881, 272
  %1884 = add i32 %1883, %1882
  %1885 = load i32, ptr %ESI, align 4
  %1886 = load i32, ptr %DSBASE, align 4
  %1887 = add i32 %1885, 272
  %1888 = add i32 %1887, %1886
  %1889 = load ptr, ptr %MEMORY, align 4
  %1890 = call noundef i32 @__remill_read_memory_32(ptr noundef %1889, i32 noundef %1888) #3
  %1891 = or i32 %1890, 2048
  %1892 = call noundef ptr @__remill_write_memory_32(ptr noundef %1889, i32 noundef %1884, i32 noundef %1891) #3
  %1893 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1893, align 1
  %1894 = trunc i32 %1891 to i8
  %1895 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1894)
  %1896 = and i8 %1895, 1
  %1897 = xor i8 %1896, 1
  %1898 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1897, ptr %1898, align 1
  %1899 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %1890, i32 noundef 2048, i32 noundef %1891) #3
  %1900 = zext i1 %1899 to i8
  %1901 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1900, ptr %1901, align 1
  %1902 = icmp slt i32 %1891, 0
  %1903 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1902, i32 noundef %1890, i32 noundef 2048, i32 noundef %1891) #3
  %1904 = zext i1 %1903 to i8
  %1905 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1904, ptr %1905, align 1
  %1906 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1906, align 1
  %1907 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1907, align 1
  %1908 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1908, ptr %1907, align 1
  store ptr %1892, ptr %MEMORY, align 4
  br label %1841

1909:                                             ; preds = %1841
  %1910 = load i32, ptr %NEXT_PC, align 4
  store i32 %1910, ptr %PC, align 4
  %1911 = add i32 %1910, 3
  store i32 %1911, ptr %NEXT_PC, align 4
  %1912 = load i32, ptr %EDX, align 4
  %1913 = load ptr, ptr %MEMORY, align 4
  %1914 = sub i32 %1912, 1
  store i32 %1914, ptr %EDX, align 4
  %1915 = icmp ult i32 %1912, 1
  %1916 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1915, i32 noundef %1912, i32 noundef 1, i32 noundef %1914) #3
  %1917 = zext i1 %1916 to i8
  %1918 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1917, ptr %1918, align 1
  %1919 = trunc i32 %1914 to i8
  %1920 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1919)
  %1921 = and i8 %1920, 1
  %1922 = xor i8 %1921, 1
  %1923 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1922, ptr %1923, align 1
  %1924 = xor i32 %1914, %1912
  %1925 = xor i32 %1924, 1
  %1926 = trunc i32 %1925 to i8
  %1927 = lshr i8 %1926, 4
  %1928 = and i8 %1927, 1
  %1929 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1928, ptr %1929, align 1
  %1930 = icmp eq i32 %1912, 1
  %1931 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1930, i32 noundef %1912, i32 noundef 1, i32 noundef %1914) #3
  %1932 = zext i1 %1931 to i8
  %1933 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1932, ptr %1933, align 1
  %1934 = icmp slt i32 %1914, 0
  %1935 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1934, i32 noundef %1912, i32 noundef 1, i32 noundef %1914) #3
  %1936 = zext i1 %1935 to i8
  %1937 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1936, ptr %1937, align 1
  %1938 = xor i32 1, %1912
  %1939 = lshr i32 %1938, 31
  %1940 = lshr i32 %1924, 31
  %1941 = add nuw nsw i32 %1940, %1939
  %1942 = icmp eq i32 %1941, 2
  %1943 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1942, i32 noundef %1912, i32 noundef 1, i32 noundef %1914) #3
  %1944 = zext i1 %1943 to i8
  %1945 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1944, ptr %1945, align 1
  store ptr %1913, ptr %MEMORY, align 4
  br label %1946

1946:                                             ; preds = %1909
  %1947 = load i32, ptr %NEXT_PC, align 4
  store i32 %1947, ptr %PC, align 4
  %1948 = add i32 %1947, 2
  store i32 %1948, ptr %NEXT_PC, align 4
  %1949 = load i32, ptr %NEXT_PC, align 4
  %1950 = sub i32 %1949, 33
  %1951 = load i32, ptr %NEXT_PC, align 4
  %1952 = load ptr, ptr %MEMORY, align 4
  %1953 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1954 = load i8, ptr %1953, align 1
  %1955 = icmp eq i8 %1954, 0
  %1956 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1955) #4
  %1957 = zext i1 %1956 to i8
  store i8 %1957, ptr %BRANCH_TAKEN, align 1
  %1958 = select i1 %1956, i32 %1950, i32 %1951
  store i32 %1958, ptr %NEXT_PC, align 4
  store ptr %1952, ptr %MEMORY, align 4
  %1959 = load i8, ptr %BRANCH_TAKEN, align 1
  %1960 = icmp eq i8 %1959, 1
  br i1 %1960, label %1717, label %1697

1961:                                             ; preds = %1697
  %1962 = load i32, ptr %NEXT_PC, align 4
  store i32 %1962, ptr %PC, align 4
  %1963 = add i32 %1962, 1
  store i32 %1963, ptr %NEXT_PC, align 4
  %1964 = load ptr, ptr %MEMORY, align 4
  %1965 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1966 = load i32, ptr %1965, align 8
  %1967 = add i32 %1966, 4
  store i32 %1967, ptr %1965, align 8
  %1968 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1969 = load i32, ptr %1968, align 8
  %1970 = add i32 %1969, %1966
  %1971 = call noundef i32 @__remill_read_memory_32(ptr noundef %1964, i32 noundef %1970) #3
  store i32 %1971, ptr %ESI, align 4
  store ptr %1964, ptr %MEMORY, align 4
  br label %1972

1972:                                             ; preds = %1961
  %1973 = load i32, ptr %NEXT_PC, align 4
  store i32 %1973, ptr %PC, align 4
  %1974 = add i32 %1973, 1
  store i32 %1974, ptr %NEXT_PC, align 4
  %1975 = load ptr, ptr %MEMORY, align 4
  %1976 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1977 = load i32, ptr %1976, align 8
  %1978 = add i32 %1977, 4
  store i32 %1978, ptr %1976, align 8
  %1979 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1980 = load i32, ptr %1979, align 8
  %1981 = add i32 %1980, %1977
  %1982 = call noundef i32 @__remill_read_memory_32(ptr noundef %1975, i32 noundef %1981) #3
  store i32 %1982, ptr %EBX, align 4
  store ptr %1975, ptr %MEMORY, align 4
  br label %1983

1983:                                             ; preds = %1972
  %1984 = load i32, ptr %NEXT_PC, align 4
  store i32 %1984, ptr %PC, align 4
  %1985 = add i32 %1984, 1
  store i32 %1985, ptr %NEXT_PC, align 4
  %1986 = load ptr, ptr %MEMORY, align 4
  %1987 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1988 = load i32, ptr %1987, align 8
  %1989 = add i32 %1988, 4
  store i32 %1989, ptr %1987, align 8
  %1990 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1991 = load i32, ptr %1990, align 8
  %1992 = add i32 %1991, %1988
  %1993 = call noundef i32 @__remill_read_memory_32(ptr noundef %1986, i32 noundef %1992) #3
  store i32 %1993, ptr %ECX, align 4
  store ptr %1986, ptr %MEMORY, align 4
  br label %1994

1994:                                             ; preds = %1983
  %1995 = load i32, ptr %NEXT_PC, align 4
  store i32 %1995, ptr %PC, align 4
  %1996 = add i32 %1995, 1
  store i32 %1996, ptr %NEXT_PC, align 4
  %1997 = load ptr, ptr %MEMORY, align 4
  %1998 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1999 = load i32, ptr %1998, align 8
  %2000 = add i32 %1999, 4
  store i32 %2000, ptr %1998, align 8
  %2001 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2002 = load i32, ptr %2001, align 8
  %2003 = add i32 %2002, %1999
  %2004 = call noundef i32 @__remill_read_memory_32(ptr noundef %1997, i32 noundef %2003) #3
  store i32 %2004, ptr %EBP, align 4
  store ptr %1997, ptr %MEMORY, align 4
  br label %2005

2005:                                             ; preds = %1994
  %2006 = load i32, ptr %NEXT_PC, align 4
  store i32 %2006, ptr %PC, align 4
  %2007 = add i32 %2006, 3
  store i32 %2007, ptr %NEXT_PC, align 4
  %2008 = load ptr, ptr %MEMORY, align 4
  %2009 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2010 = load i32, ptr %2009, align 8
  %2011 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2012 = load i32, ptr %2011, align 8
  %2013 = add i32 %2012, %2010
  %2014 = call noundef i32 @__remill_read_memory_32(ptr noundef %2008, i32 noundef %2013) #3
  %2015 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2014, ptr %2015, align 8
  store i32 %2014, ptr %NEXT_PC, align 4
  %2016 = load i32, ptr %2009, align 8
  %2017 = add i32 12, %2016
  store i32 %2017, ptr %2009, align 8
  store ptr %2008, ptr %MEMORY, align 4
  %2018 = load i32, ptr %NEXT_PC, align 4
  store i32 %2018, ptr %PC, align 4
  %2019 = load ptr, ptr %MEMORY, align 4
  %2020 = load i32, ptr %PC, align 4
  %2021 = tail call ptr @__remill_function_return(ptr %state, i32 %2020, ptr %2019)
  ret ptr %2021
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
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_40f430(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_40e1d0(ptr noalias, i32, ptr noalias)

declare ptr @sub_40ed30(ptr noalias, i32, ptr noalias)

declare ptr @sub_40f290(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare ptr @sub_40d2c0(ptr noalias, i32, ptr noalias)

declare ptr @sub_409ae0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
