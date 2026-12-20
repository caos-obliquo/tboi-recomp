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

define ptr @sub_70a590(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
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
  %20 = add i32 %19, 5
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %DSBASE, align 4
  %22 = add i32 13218196, %21
  %23 = load ptr, ptr %MEMORY, align 4
  %24 = call noundef i32 @__remill_read_memory_32(ptr noundef %23, i32 noundef %22) #3
  store i32 %24, ptr %EAX, align 4
  store ptr %23, ptr %MEMORY, align 4
  br label %25

25:                                               ; preds = %18
  %26 = load i32, ptr %NEXT_PC, align 4
  store i32 %26, ptr %PC, align 4
  %27 = add i32 %26, 3
  store i32 %27, ptr %NEXT_PC, align 4
  %28 = load i32, ptr %ESP, align 4
  %29 = load ptr, ptr %MEMORY, align 4
  %30 = sub i32 %28, 8
  store i32 %30, ptr %ESP, align 4
  %31 = icmp ult i32 %28, 8
  %32 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %31, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %33 = zext i1 %32 to i8
  %34 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %33, ptr %34, align 1
  %35 = trunc i32 %30 to i8
  %36 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %35)
  %37 = and i8 %36, 1
  %38 = xor i8 %37, 1
  %39 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %38, ptr %39, align 1
  %40 = xor i32 %30, %28
  %41 = xor i32 %40, 8
  %42 = trunc i32 %41 to i8
  %43 = lshr i8 %42, 4
  %44 = and i8 %43, 1
  %45 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %44, ptr %45, align 1
  %46 = icmp eq i32 %28, 8
  %47 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %46, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %48 = zext i1 %47 to i8
  %49 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %48, ptr %49, align 1
  %50 = icmp slt i32 %30, 0
  %51 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %50, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %52 = zext i1 %51 to i8
  %53 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %52, ptr %53, align 1
  %54 = xor i32 8, %28
  %55 = lshr i32 %54, 31
  %56 = lshr i32 %40, 31
  %57 = add nuw nsw i32 %56, %55
  %58 = icmp eq i32 %57, 2
  %59 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %58, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %60 = zext i1 %59 to i8
  %61 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %60, ptr %61, align 1
  store ptr %29, ptr %MEMORY, align 4
  br label %62

62:                                               ; preds = %25
  %63 = load i32, ptr %NEXT_PC, align 4
  store i32 %63, ptr %PC, align 4
  %64 = add i32 %63, 3
  store i32 %64, ptr %NEXT_PC, align 4
  %65 = load i32, ptr %EBP, align 4
  %66 = load i32, ptr %SSBASE, align 4
  %67 = add i32 %65, 8
  %68 = add i32 %67, %66
  %69 = load ptr, ptr %MEMORY, align 4
  %70 = call noundef i32 @__remill_read_memory_32(ptr noundef %69, i32 noundef %68) #3
  store i32 %70, ptr %EDX, align 4
  store ptr %69, ptr %MEMORY, align 4
  br label %71

71:                                               ; preds = %62
  %72 = load i32, ptr %NEXT_PC, align 4
  store i32 %72, ptr %PC, align 4
  %73 = add i32 %72, 1
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %EBX, align 4
  %75 = load ptr, ptr %MEMORY, align 4
  %76 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %77 = load i32, ptr %76, align 8
  %78 = add i32 %77, -4
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %80 = load i32, ptr %79, align 8
  %81 = add i32 %78, %80
  %82 = call noundef ptr @__remill_write_memory_32(ptr noundef %75, i32 noundef %81, i32 noundef %74) #3
  store i32 %78, ptr %76, align 8
  store ptr %82, ptr %MEMORY, align 4
  br label %83

83:                                               ; preds = %71
  %84 = load i32, ptr %NEXT_PC, align 4
  store i32 %84, ptr %PC, align 4
  %85 = add i32 %84, 1
  store i32 %85, ptr %NEXT_PC, align 4
  %86 = load i32, ptr %ESI, align 4
  %87 = load ptr, ptr %MEMORY, align 4
  %88 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %89 = load i32, ptr %88, align 8
  %90 = add i32 %89, -4
  %91 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %92 = load i32, ptr %91, align 8
  %93 = add i32 %90, %92
  %94 = call noundef ptr @__remill_write_memory_32(ptr noundef %87, i32 noundef %93, i32 noundef %86) #3
  store i32 %90, ptr %88, align 8
  store ptr %94, ptr %MEMORY, align 4
  br label %95

95:                                               ; preds = %83
  %96 = load i32, ptr %NEXT_PC, align 4
  store i32 %96, ptr %PC, align 4
  %97 = add i32 %96, 2
  store i32 %97, ptr %NEXT_PC, align 4
  %98 = load i32, ptr %ECX, align 4
  %99 = load ptr, ptr %MEMORY, align 4
  store i32 %98, ptr %ESI, align 4
  store ptr %99, ptr %MEMORY, align 4
  br label %100

100:                                              ; preds = %95
  %101 = load i32, ptr %NEXT_PC, align 4
  store i32 %101, ptr %PC, align 4
  %102 = add i32 %101, 1
  store i32 %102, ptr %NEXT_PC, align 4
  %103 = load i32, ptr %EDI, align 4
  %104 = load ptr, ptr %MEMORY, align 4
  %105 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %106 = load i32, ptr %105, align 8
  %107 = add i32 %106, -4
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %109 = load i32, ptr %108, align 8
  %110 = add i32 %107, %109
  %111 = call noundef ptr @__remill_write_memory_32(ptr noundef %104, i32 noundef %110, i32 noundef %103) #3
  store i32 %107, ptr %105, align 8
  store ptr %111, ptr %MEMORY, align 4
  br label %112

112:                                              ; preds = %100
  %113 = load i32, ptr %NEXT_PC, align 4
  store i32 %113, ptr %PC, align 4
  %114 = add i32 %113, 6
  store i32 %114, ptr %NEXT_PC, align 4
  %115 = load i32, ptr %ESI, align 4
  %116 = load i32, ptr %DSBASE, align 4
  %117 = add i32 %115, 156952
  %118 = add i32 %117, %116
  %119 = load i32, ptr %EDX, align 4
  %120 = load ptr, ptr %MEMORY, align 4
  %121 = call noundef ptr @__remill_write_memory_32(ptr noundef %120, i32 noundef %118, i32 noundef %119) #3
  store ptr %121, ptr %MEMORY, align 4
  br label %122

122:                                              ; preds = %112
  %123 = load i32, ptr %NEXT_PC, align 4
  store i32 %123, ptr %PC, align 4
  %124 = add i32 %123, 7
  store i32 %124, ptr %NEXT_PC, align 4
  %125 = load i32, ptr %EAX, align 4
  %126 = load i32, ptr %DSBASE, align 4
  %127 = add i32 %125, 173662
  %128 = add i32 %127, %126
  %129 = load ptr, ptr %MEMORY, align 4
  %130 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %129, i32 noundef %128) #3
  %131 = zext i8 %130 to i32
  %132 = zext i8 %130 to i32
  %133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %134 = zext i1 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %134, ptr %135, align 1
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %130)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %140, align 1
  %141 = icmp eq i8 %130, 0
  %142 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %141, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %143 = zext i1 %142 to i8
  %144 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %143, ptr %144, align 1
  %145 = icmp slt i8 %130, 0
  %146 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %145, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %147 = zext i1 %146 to i8
  %148 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %147, ptr %148, align 1
  %149 = lshr i8 %130, 7
  %150 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %151 = zext i1 %150 to i8
  %152 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %151, ptr %152, align 1
  store ptr %129, ptr %MEMORY, align 4
  br label %153

153:                                              ; preds = %122
  %154 = load i32, ptr %NEXT_PC, align 4
  store i32 %154, ptr %PC, align 4
  %155 = add i32 %154, 6
  store i32 %155, ptr %NEXT_PC, align 4
  %156 = load i32, ptr %NEXT_PC, align 4
  %157 = add i32 %156, 196
  %158 = load i32, ptr %NEXT_PC, align 4
  %159 = load ptr, ptr %MEMORY, align 4
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %161 = load i8, ptr %160, align 1
  %162 = icmp ne i8 %161, 0
  %163 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %162) #4
  %164 = zext i1 %163 to i8
  store i8 %164, ptr %BRANCH_TAKEN, align 1
  %165 = select i1 %163, i32 %157, i32 %158
  store i32 %165, ptr %NEXT_PC, align 4
  store ptr %159, ptr %MEMORY, align 4
  %166 = load i8, ptr %BRANCH_TAKEN, align 1
  %167 = icmp eq i8 %166, 1
  br i1 %167, label %168, label %179

168:                                              ; preds = %1054, %315, %153
  %169 = load i32, ptr %NEXT_PC, align 4
  store i32 %169, ptr %PC, align 4
  %170 = add i32 %169, 1
  store i32 %170, ptr %NEXT_PC, align 4
  %171 = load ptr, ptr %MEMORY, align 4
  %172 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %173 = load i32, ptr %172, align 8
  %174 = add i32 %173, 4
  store i32 %174, ptr %172, align 8
  %175 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %176 = load i32, ptr %175, align 8
  %177 = add i32 %176, %173
  %178 = call noundef i32 @__remill_read_memory_32(ptr noundef %171, i32 noundef %177) #3
  store i32 %178, ptr %EDI, align 4
  store ptr %171, ptr %MEMORY, align 4
  br label %1069

179:                                              ; preds = %153
  %180 = load i32, ptr %NEXT_PC, align 4
  store i32 %180, ptr %PC, align 4
  %181 = add i32 %180, 6
  store i32 %181, ptr %NEXT_PC, align 4
  %182 = load i32, ptr %ESI, align 4
  %183 = load i32, ptr %DSBASE, align 4
  %184 = add i32 %182, 113324
  %185 = add i32 %184, %183
  %186 = load ptr, ptr %MEMORY, align 4
  %187 = call noundef i32 @__remill_read_memory_32(ptr noundef %186, i32 noundef %185) #3
  store i32 %187, ptr %ECX, align 4
  store ptr %186, ptr %MEMORY, align 4
  br label %188

188:                                              ; preds = %179
  %189 = load i32, ptr %NEXT_PC, align 4
  store i32 %189, ptr %PC, align 4
  %190 = add i32 %189, 2
  store i32 %190, ptr %NEXT_PC, align 4
  %191 = load i32, ptr %EDI, align 4
  %192 = load i32, ptr %EDI, align 4
  %193 = load ptr, ptr %MEMORY, align 4
  %194 = xor i32 %192, %191
  store i32 %194, ptr %EDI, align 4
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %195, align 1
  %196 = trunc i32 %194 to i8
  %197 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %196)
  %198 = and i8 %197, 1
  %199 = xor i8 %198, 1
  %200 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %199, ptr %200, align 1
  %201 = icmp eq i32 %191, %192
  %202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %201, i32 noundef %191, i32 noundef %192, i32 noundef %194) #3
  %203 = zext i1 %202 to i8
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %203, ptr %204, align 1
  %205 = icmp slt i32 %194, 0
  %206 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %205, i32 noundef %191, i32 noundef %192, i32 noundef %194) #3
  %207 = zext i1 %206 to i8
  %208 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %207, ptr %208, align 1
  %209 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %209, align 1
  %210 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %210, align 1
  %211 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %211, ptr %210, align 1
  store ptr %193, ptr %MEMORY, align 4
  br label %212

212:                                              ; preds = %188
  %213 = load i32, ptr %NEXT_PC, align 4
  store i32 %213, ptr %PC, align 4
  %214 = add i32 %213, 6
  store i32 %214, ptr %NEXT_PC, align 4
  %215 = load i32, ptr %ESI, align 4
  %216 = load i32, ptr %DSBASE, align 4
  %217 = add i32 %215, 113320
  %218 = add i32 %217, %216
  %219 = load ptr, ptr %MEMORY, align 4
  %220 = call noundef i32 @__remill_read_memory_32(ptr noundef %219, i32 noundef %218) #3
  store i32 %220, ptr %EBX, align 4
  store ptr %219, ptr %MEMORY, align 4
  br label %221

221:                                              ; preds = %212
  %222 = load i32, ptr %NEXT_PC, align 4
  store i32 %222, ptr %PC, align 4
  %223 = add i32 %222, 2
  store i32 %223, ptr %NEXT_PC, align 4
  %224 = load i32, ptr %ECX, align 4
  %225 = load ptr, ptr %MEMORY, align 4
  store i32 %224, ptr %EAX, align 4
  store ptr %225, ptr %MEMORY, align 4
  br label %226

226:                                              ; preds = %221
  %227 = load i32, ptr %NEXT_PC, align 4
  store i32 %227, ptr %PC, align 4
  %228 = add i32 %227, 2
  store i32 %228, ptr %NEXT_PC, align 4
  %229 = load i32, ptr %EAX, align 4
  %230 = load i32, ptr %EBX, align 4
  %231 = load ptr, ptr %MEMORY, align 4
  %232 = sub i32 %229, %230
  store i32 %232, ptr %EAX, align 4
  %233 = icmp ult i32 %229, %230
  %234 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %233, i32 noundef %229, i32 noundef %230, i32 noundef %232) #3
  %235 = zext i1 %234 to i8
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %235, ptr %236, align 1
  %237 = trunc i32 %232 to i8
  %238 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %237)
  %239 = and i8 %238, 1
  %240 = xor i8 %239, 1
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %240, ptr %241, align 1
  %242 = xor i32 %232, %229
  %243 = xor i32 %242, %230
  %244 = trunc i32 %243 to i8
  %245 = lshr i8 %244, 4
  %246 = and i8 %245, 1
  %247 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %246, ptr %247, align 1
  %248 = icmp eq i32 %229, %230
  %249 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %248, i32 noundef %229, i32 noundef %230, i32 noundef %232) #3
  %250 = zext i1 %249 to i8
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %250, ptr %251, align 1
  %252 = icmp slt i32 %232, 0
  %253 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %252, i32 noundef %229, i32 noundef %230, i32 noundef %232) #3
  %254 = zext i1 %253 to i8
  %255 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %254, ptr %255, align 1
  %256 = xor i32 %230, %229
  %257 = lshr i32 %256, 31
  %258 = lshr i32 %242, 31
  %259 = add nuw nsw i32 %258, %257
  %260 = icmp eq i32 %259, 2
  %261 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %260, i32 noundef %229, i32 noundef %230, i32 noundef %232) #3
  %262 = zext i1 %261 to i8
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %262, ptr %263, align 1
  store ptr %231, ptr %MEMORY, align 4
  br label %264

264:                                              ; preds = %226
  %265 = load i32, ptr %NEXT_PC, align 4
  store i32 %265, ptr %PC, align 4
  %266 = add i32 %265, 3
  store i32 %266, ptr %NEXT_PC, align 4
  %267 = load i32, ptr %EAX, align 4
  %268 = load ptr, ptr %MEMORY, align 4
  %269 = ashr i32 %267, 1
  %270 = call zeroext i8 @__remill_undefined_8() #4
  %271 = icmp ne i8 %270, 0
  %272 = zext i1 %271 to i8
  %273 = ashr i32 %269, 1
  store i32 %273, ptr %EAX, align 4
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %275 = trunc i32 %269 to i8
  %276 = and i8 %275, 1
  store i8 %276, ptr %274, align 1
  %277 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %278 = trunc i32 %273 to i8
  %279 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %278)
  %280 = and i8 %279, 1
  %281 = xor i8 %280, 1
  store i8 %281, ptr %277, align 1
  %282 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %283 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %283, ptr %282, align 1
  %284 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %285 = icmp eq i32 %273, 0
  %286 = zext i1 %285 to i8
  store i8 %286, ptr %284, align 1
  %287 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %288 = lshr i32 %273, 31
  %289 = trunc nuw nsw i32 %288 to i8
  store i8 %289, ptr %287, align 1
  %290 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %272, ptr %290, align 1
  store ptr %268, ptr %MEMORY, align 4
  br label %291

291:                                              ; preds = %264
  %292 = load i32, ptr %NEXT_PC, align 4
  store i32 %292, ptr %PC, align 4
  %293 = add i32 %292, 2
  store i32 %293, ptr %NEXT_PC, align 4
  %294 = load i32, ptr %EAX, align 4
  %295 = load i32, ptr %EAX, align 4
  %296 = load ptr, ptr %MEMORY, align 4
  %297 = and i32 %295, %294
  %298 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %298, align 1
  %299 = trunc i32 %297 to i8
  %300 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %299)
  %301 = and i8 %300, 1
  %302 = xor i8 %301, 1
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %302, ptr %303, align 1
  %304 = icmp eq i32 %297, 0
  %305 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %304, i32 noundef %294, i32 noundef %295, i32 noundef %297) #3
  %306 = zext i1 %305 to i8
  %307 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %306, ptr %307, align 1
  %308 = icmp slt i32 %297, 0
  %309 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %308, i32 noundef %294, i32 noundef %295, i32 noundef %297) #3
  %310 = zext i1 %309 to i8
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %310, ptr %311, align 1
  %312 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %312, align 1
  %313 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %313, align 1
  %314 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %314, ptr %313, align 1
  store ptr %296, ptr %MEMORY, align 4
  br label %315

315:                                              ; preds = %291
  %316 = load i32, ptr %NEXT_PC, align 4
  store i32 %316, ptr %PC, align 4
  %317 = add i32 %316, 6
  store i32 %317, ptr %NEXT_PC, align 4
  %318 = load i32, ptr %NEXT_PC, align 4
  %319 = add i32 %318, 167
  %320 = load i32, ptr %NEXT_PC, align 4
  %321 = load ptr, ptr %MEMORY, align 4
  %322 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %323 = load i8, ptr %322, align 1
  %324 = icmp ne i8 %323, 0
  %325 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %324) #4
  %326 = zext i1 %325 to i8
  store i8 %326, ptr %BRANCH_TAKEN, align 1
  %327 = select i1 %325, i32 %319, i32 %320
  store i32 %327, ptr %NEXT_PC, align 4
  store ptr %321, ptr %MEMORY, align 4
  %328 = load i8, ptr %BRANCH_TAKEN, align 1
  %329 = icmp eq i8 %328, 1
  br i1 %329, label %168, label %330

330:                                              ; preds = %315
  %331 = load i32, ptr %NEXT_PC, align 4
  store i32 %331, ptr %PC, align 4
  %332 = add i32 %331, 4
  store i32 %332, ptr %NEXT_PC, align 4
  %333 = load i32, ptr %EDX, align 4
  %334 = load ptr, ptr %MEMORY, align 4
  store i32 %333, ptr %XMM1, align 1
  %335 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 0, ptr %335, align 1
  %336 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 0, ptr %336, align 1
  %337 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 0, ptr %337, align 1
  store ptr %334, ptr %MEMORY, align 4
  br label %338

338:                                              ; preds = %330
  %339 = load i32, ptr %NEXT_PC, align 4
  store i32 %339, ptr %PC, align 4
  %340 = add i32 %339, 2
  store i32 %340, ptr %NEXT_PC, align 4
  %341 = load i32, ptr %EBX, align 4
  %342 = load ptr, ptr %MEMORY, align 4
  store i32 %341, ptr %EDX, align 4
  store ptr %342, ptr %MEMORY, align 4
  br label %343

343:                                              ; preds = %338
  %344 = load i32, ptr %NEXT_PC, align 4
  store i32 %344, ptr %PC, align 4
  %345 = add i32 %344, 3
  store i32 %345, ptr %NEXT_PC, align 4
  %346 = load ptr, ptr %MEMORY, align 4
  %347 = load i32, ptr %XMM1, align 1
  %348 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %349 = load i32, ptr %348, align 1
  %350 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %351 = load i32, ptr %350, align 1
  %352 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %353 = load i32, ptr %352, align 1
  %354 = sitofp i32 %347 to float
  %355 = sitofp i32 %349 to float
  %356 = sitofp i32 %351 to float
  %357 = sitofp i32 %353 to float
  store float %354, ptr %XMM1, align 1
  %358 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %355, ptr %358, align 1
  %359 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %356, ptr %359, align 1
  %360 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %357, ptr %360, align 1
  store ptr %346, ptr %MEMORY, align 4
  br label %361

361:                                              ; preds = %343
  %362 = load i32, ptr %NEXT_PC, align 4
  store i32 %362, ptr %PC, align 4
  %363 = add i32 %362, 8
  store i32 %363, ptr %NEXT_PC, align 4
  %364 = load i32, ptr %DSBASE, align 4
  %365 = add i32 12384964, %364
  %366 = load ptr, ptr %MEMORY, align 4
  %367 = load float, ptr %XMM1, align 1
  %368 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %369 = load float, ptr %368, align 1
  %370 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %371 = load float, ptr %370, align 1
  %372 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %373 = load float, ptr %372, align 1
  %374 = call float @__remill_read_memory_f32(ptr noundef %366, i32 noundef %365) #3
  %375 = add i32 %365, 4
  %376 = call float @__remill_read_memory_f32(ptr noundef %366, i32 noundef %375) #3
  %377 = add i32 %365, 8
  %378 = call float @__remill_read_memory_f32(ptr noundef %366, i32 noundef %377) #3
  %379 = add i32 %365, 12
  %380 = call float @__remill_read_memory_f32(ptr noundef %366, i32 noundef %379) #3
  %381 = fdiv float %367, %374
  store float %381, ptr %XMM1, align 1
  %382 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %369, ptr %382, align 1
  %383 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %371, ptr %383, align 1
  %384 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %373, ptr %384, align 1
  store ptr %366, ptr %MEMORY, align 4
  br label %385

385:                                              ; preds = %361
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 5
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %EBP, align 4
  %389 = load i32, ptr %SSBASE, align 4
  %390 = add i32 %388, 8
  %391 = add i32 %390, %389
  %392 = load ptr, ptr %MEMORY, align 4
  %393 = load float, ptr %XMM1, align 1
  %394 = call noundef ptr @__remill_write_memory_f32(ptr noundef %392, i32 noundef %391, float noundef %393) #3
  store ptr %394, ptr %MEMORY, align 4
  br label %395

395:                                              ; preds = %385
  %396 = load i32, ptr %NEXT_PC, align 4
  store i32 %396, ptr %PC, align 4
  %397 = add i32 %396, 7
  store i32 %397, ptr %NEXT_PC, align 4
  %398 = load i32, ptr %EAX, align 4
  %399 = load i32, ptr %DSBASE, align 4
  %400 = add i32 %398, %399
  %401 = load ptr, ptr %MEMORY, align 4
  store ptr %401, ptr %MEMORY, align 4
  br label %402

402:                                              ; preds = %1054, %395
  %403 = load i32, ptr %NEXT_PC, align 4
  store i32 %403, ptr %PC, align 4
  %404 = add i32 %403, 2
  store i32 %404, ptr %NEXT_PC, align 4
  %405 = load i32, ptr %ECX, align 4
  %406 = load ptr, ptr %MEMORY, align 4
  store i32 %405, ptr %EAX, align 4
  store ptr %406, ptr %MEMORY, align 4
  br label %407

407:                                              ; preds = %402
  %408 = load i32, ptr %NEXT_PC, align 4
  store i32 %408, ptr %PC, align 4
  %409 = add i32 %408, 2
  store i32 %409, ptr %NEXT_PC, align 4
  %410 = load i32, ptr %EAX, align 4
  %411 = load i32, ptr %EBX, align 4
  %412 = load ptr, ptr %MEMORY, align 4
  %413 = sub i32 %410, %411
  store i32 %413, ptr %EAX, align 4
  %414 = icmp ult i32 %410, %411
  %415 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %414, i32 noundef %410, i32 noundef %411, i32 noundef %413) #3
  %416 = zext i1 %415 to i8
  %417 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %416, ptr %417, align 1
  %418 = trunc i32 %413 to i8
  %419 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %418)
  %420 = and i8 %419, 1
  %421 = xor i8 %420, 1
  %422 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %421, ptr %422, align 1
  %423 = xor i32 %413, %410
  %424 = xor i32 %423, %411
  %425 = trunc i32 %424 to i8
  %426 = lshr i8 %425, 4
  %427 = and i8 %426, 1
  %428 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %427, ptr %428, align 1
  %429 = icmp eq i32 %410, %411
  %430 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %429, i32 noundef %410, i32 noundef %411, i32 noundef %413) #3
  %431 = zext i1 %430 to i8
  %432 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %431, ptr %432, align 1
  %433 = icmp slt i32 %413, 0
  %434 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %433, i32 noundef %410, i32 noundef %411, i32 noundef %413) #3
  %435 = zext i1 %434 to i8
  %436 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %435, ptr %436, align 1
  %437 = xor i32 %411, %410
  %438 = lshr i32 %437, 31
  %439 = lshr i32 %423, 31
  %440 = add nuw nsw i32 %439, %438
  %441 = icmp eq i32 %440, 2
  %442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %441, i32 noundef %410, i32 noundef %411, i32 noundef %413) #3
  %443 = zext i1 %442 to i8
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %443, ptr %444, align 1
  store ptr %412, ptr %MEMORY, align 4
  br label %445

445:                                              ; preds = %407
  %446 = load i32, ptr %NEXT_PC, align 4
  store i32 %446, ptr %PC, align 4
  %447 = add i32 %446, 3
  store i32 %447, ptr %NEXT_PC, align 4
  %448 = load i32, ptr %EAX, align 4
  %449 = load ptr, ptr %MEMORY, align 4
  %450 = ashr i32 %448, 1
  %451 = call zeroext i8 @__remill_undefined_8() #4
  %452 = icmp ne i8 %451, 0
  %453 = zext i1 %452 to i8
  %454 = ashr i32 %450, 1
  store i32 %454, ptr %EAX, align 4
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %456 = trunc i32 %450 to i8
  %457 = and i8 %456, 1
  store i8 %457, ptr %455, align 1
  %458 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %459 = trunc i32 %454 to i8
  %460 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %459)
  %461 = and i8 %460, 1
  %462 = xor i8 %461, 1
  store i8 %462, ptr %458, align 1
  %463 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %464 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %464, ptr %463, align 1
  %465 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %466 = icmp eq i32 %454, 0
  %467 = zext i1 %466 to i8
  store i8 %467, ptr %465, align 1
  %468 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %469 = lshr i32 %454, 31
  %470 = trunc nuw nsw i32 %469 to i8
  store i8 %470, ptr %468, align 1
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %453, ptr %471, align 1
  store ptr %449, ptr %MEMORY, align 4
  br label %472

472:                                              ; preds = %445
  %473 = load i32, ptr %NEXT_PC, align 4
  store i32 %473, ptr %PC, align 4
  %474 = add i32 %473, 2
  store i32 %474, ptr %NEXT_PC, align 4
  %475 = load i32, ptr %EAX, align 4
  %476 = load i32, ptr %EAX, align 4
  %477 = load ptr, ptr %MEMORY, align 4
  %478 = and i32 %476, %475
  %479 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %479, align 1
  %480 = trunc i32 %478 to i8
  %481 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %480)
  %482 = and i8 %481, 1
  %483 = xor i8 %482, 1
  %484 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %483, ptr %484, align 1
  %485 = icmp eq i32 %478, 0
  %486 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %485, i32 noundef %475, i32 noundef %476, i32 noundef %478) #3
  %487 = zext i1 %486 to i8
  %488 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %487, ptr %488, align 1
  %489 = icmp slt i32 %478, 0
  %490 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %489, i32 noundef %475, i32 noundef %476, i32 noundef %478) #3
  %491 = zext i1 %490 to i8
  %492 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %491, ptr %492, align 1
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %493, align 1
  %494 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %494, align 1
  %495 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %495, ptr %494, align 1
  store ptr %477, ptr %MEMORY, align 4
  br label %496

496:                                              ; preds = %472
  %497 = load i32, ptr %NEXT_PC, align 4
  store i32 %497, ptr %PC, align 4
  %498 = add i32 %497, 2
  store i32 %498, ptr %NEXT_PC, align 4
  %499 = load i32, ptr %NEXT_PC, align 4
  %500 = add i32 %499, 32
  %501 = load i32, ptr %NEXT_PC, align 4
  %502 = load ptr, ptr %MEMORY, align 4
  %503 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %504 = load i8, ptr %503, align 1
  %505 = icmp eq i8 %504, 0
  %506 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %505) #4
  %507 = zext i1 %506 to i8
  store i8 %507, ptr %BRANCH_TAKEN, align 1
  %508 = select i1 %506, i32 %500, i32 %501
  store i32 %508, ptr %NEXT_PC, align 4
  store ptr %502, ptr %MEMORY, align 4
  %509 = load i8, ptr %BRANCH_TAKEN, align 1
  %510 = icmp eq i8 %509, 1
  br i1 %510, label %511, label %549

511:                                              ; preds = %645, %496
  %512 = load i32, ptr %NEXT_PC, align 4
  store i32 %512, ptr %PC, align 4
  %513 = add i32 %512, 2
  store i32 %513, ptr %NEXT_PC, align 4
  %514 = load i32, ptr %ECX, align 4
  %515 = load i32, ptr %EDX, align 4
  %516 = load ptr, ptr %MEMORY, align 4
  %517 = sub i32 %514, %515
  store i32 %517, ptr %ECX, align 4
  %518 = icmp ult i32 %514, %515
  %519 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %518, i32 noundef %514, i32 noundef %515, i32 noundef %517) #3
  %520 = zext i1 %519 to i8
  %521 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %520, ptr %521, align 1
  %522 = trunc i32 %517 to i8
  %523 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %522)
  %524 = and i8 %523, 1
  %525 = xor i8 %524, 1
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %525, ptr %526, align 1
  %527 = xor i32 %517, %514
  %528 = xor i32 %527, %515
  %529 = trunc i32 %528 to i8
  %530 = lshr i8 %529, 4
  %531 = and i8 %530, 1
  %532 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %531, ptr %532, align 1
  %533 = icmp eq i32 %514, %515
  %534 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %533, i32 noundef %514, i32 noundef %515, i32 noundef %517) #3
  %535 = zext i1 %534 to i8
  %536 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %535, ptr %536, align 1
  %537 = icmp slt i32 %517, 0
  %538 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %537, i32 noundef %514, i32 noundef %515, i32 noundef %517) #3
  %539 = zext i1 %538 to i8
  %540 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %539, ptr %540, align 1
  %541 = xor i32 %515, %514
  %542 = lshr i32 %541, 31
  %543 = lshr i32 %527, 31
  %544 = add nuw nsw i32 %543, %542
  %545 = icmp eq i32 %544, 2
  %546 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %545, i32 noundef %514, i32 noundef %515, i32 noundef %517) #3
  %547 = zext i1 %546 to i8
  %548 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %547, ptr %548, align 1
  store ptr %516, ptr %MEMORY, align 4
  br label %657

549:                                              ; preds = %496
  %550 = load i32, ptr %NEXT_PC, align 4
  store i32 %550, ptr %PC, align 4
  %551 = add i32 %550, 5
  store i32 %551, ptr %NEXT_PC, align 4
  %552 = load ptr, ptr %MEMORY, align 4
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %554 = load i32, ptr %553, align 8
  %555 = add i32 %554, -4
  %556 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %557 = load i32, ptr %556, align 8
  %558 = add i32 %555, %557
  %559 = call noundef ptr @__remill_write_memory_32(ptr noundef %552, i32 noundef %558, i32 noundef 12202436) #3
  store i32 %555, ptr %553, align 8
  store ptr %559, ptr %MEMORY, align 4
  br label %560

560:                                              ; preds = %549
  %561 = load i32, ptr %NEXT_PC, align 4
  store i32 %561, ptr %PC, align 4
  %562 = add i32 %561, 2
  store i32 %562, ptr %NEXT_PC, align 4
  %563 = load ptr, ptr %MEMORY, align 4
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %565 = load i32, ptr %564, align 8
  %566 = add i32 %565, -4
  %567 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %568 = load i32, ptr %567, align 8
  %569 = add i32 %566, %568
  %570 = call noundef ptr @__remill_write_memory_32(ptr noundef %563, i32 noundef %569, i32 noundef 16) #3
  store i32 %566, ptr %564, align 8
  store ptr %570, ptr %MEMORY, align 4
  br label %571

571:                                              ; preds = %560
  %572 = load i32, ptr %NEXT_PC, align 4
  store i32 %572, ptr %PC, align 4
  %573 = add i32 %572, 5
  store i32 %573, ptr %NEXT_PC, align 4
  %574 = load i32, ptr %NEXT_PC, align 4
  %575 = add i32 %574, 3278361
  %576 = load i32, ptr %NEXT_PC, align 4
  %577 = load ptr, ptr %MEMORY, align 4
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %579 = load i32, ptr %578, align 8
  %580 = add i32 %579, -4
  %581 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %582 = load i32, ptr %581, align 8
  %583 = add i32 %580, %582
  %584 = call noundef ptr @__remill_write_memory_32(ptr noundef %577, i32 noundef %583, i32 noundef %576) #3
  store i32 %580, ptr %578, align 8
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %575, ptr %585, align 8
  store i32 %575, ptr %NEXT_PC, align 4
  store i32 %576, ptr %RETURN_PC, align 4
  store ptr %584, ptr %MEMORY, align 4
  %586 = load ptr, ptr %MEMORY, align 4
  %587 = load i32, ptr %PC, align 4
  %588 = call ptr @sub_a2ac20(ptr %state, i32 %587, ptr %586)
  %589 = load i32, ptr %RETURN_PC, align 4
  store i32 %589, ptr %NEXT_PC, align 4
  br label %590

590:                                              ; preds = %571
  %591 = load i32, ptr %NEXT_PC, align 4
  store i32 %591, ptr %PC, align 4
  %592 = add i32 %591, 6
  store i32 %592, ptr %NEXT_PC, align 4
  %593 = load i32, ptr %ESI, align 4
  %594 = load i32, ptr %DSBASE, align 4
  %595 = add i32 %593, 113324
  %596 = add i32 %595, %594
  %597 = load ptr, ptr %MEMORY, align 4
  %598 = call noundef i32 @__remill_read_memory_32(ptr noundef %597, i32 noundef %596) #3
  store i32 %598, ptr %ECX, align 4
  store ptr %597, ptr %MEMORY, align 4
  br label %599

599:                                              ; preds = %590
  %600 = load i32, ptr %NEXT_PC, align 4
  store i32 %600, ptr %PC, align 4
  %601 = add i32 %600, 3
  store i32 %601, ptr %NEXT_PC, align 4
  %602 = load i32, ptr %ESP, align 4
  %603 = load ptr, ptr %MEMORY, align 4
  %604 = add i32 8, %602
  store i32 %604, ptr %ESP, align 4
  %605 = icmp ult i32 %604, %602
  %606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %605, i32 noundef %602, i32 noundef 8, i32 noundef %604) #3
  %607 = zext i1 %606 to i8
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %607, ptr %608, align 1
  %609 = trunc i32 %604 to i8
  %610 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %609)
  %611 = and i8 %610, 1
  %612 = xor i8 %611, 1
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %612, ptr %613, align 1
  %614 = xor i32 %604, %602
  %615 = xor i32 %614, 8
  %616 = trunc i32 %615 to i8
  %617 = lshr i8 %616, 4
  %618 = and i8 %617, 1
  %619 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %618, ptr %619, align 1
  %620 = icmp eq i32 %604, 0
  %621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %620, i32 noundef %602, i32 noundef 8, i32 noundef %604) #3
  %622 = zext i1 %621 to i8
  %623 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %622, ptr %623, align 1
  %624 = icmp slt i32 %604, 0
  %625 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %624, i32 noundef %602, i32 noundef 8, i32 noundef %604) #3
  %626 = zext i1 %625 to i8
  %627 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %626, ptr %627, align 1
  %628 = lshr i32 %614, 31
  %629 = xor i32 %604, 8
  %630 = lshr i32 %629, 31
  %631 = add nuw nsw i32 %628, %630
  %632 = icmp eq i32 %631, 2
  %633 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %632, i32 noundef %602, i32 noundef 8, i32 noundef %604) #3
  %634 = zext i1 %633 to i8
  %635 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %634, ptr %635, align 1
  store ptr %603, ptr %MEMORY, align 4
  br label %636

636:                                              ; preds = %599
  %637 = load i32, ptr %NEXT_PC, align 4
  store i32 %637, ptr %PC, align 4
  %638 = add i32 %637, 6
  store i32 %638, ptr %NEXT_PC, align 4
  %639 = load i32, ptr %ESI, align 4
  %640 = load i32, ptr %DSBASE, align 4
  %641 = add i32 %639, 113320
  %642 = add i32 %641, %640
  %643 = load ptr, ptr %MEMORY, align 4
  %644 = call noundef i32 @__remill_read_memory_32(ptr noundef %643, i32 noundef %642) #3
  store i32 %644, ptr %EDX, align 4
  store ptr %643, ptr %MEMORY, align 4
  br label %645

645:                                              ; preds = %636
  %646 = load i32, ptr %NEXT_PC, align 4
  store i32 %646, ptr %PC, align 4
  %647 = add i32 %646, 5
  store i32 %647, ptr %NEXT_PC, align 4
  %648 = load i32, ptr %EBP, align 4
  %649 = load i32, ptr %SSBASE, align 4
  %650 = add i32 %648, 8
  %651 = add i32 %650, %649
  %652 = load ptr, ptr %MEMORY, align 4
  %653 = call float @__remill_read_memory_f32(ptr noundef %652, i32 noundef %651) #3
  store float %653, ptr %XMM1, align 1
  %654 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %654, align 1
  %655 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %655, align 1
  %656 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %656, align 1
  store ptr %652, ptr %MEMORY, align 4
  br label %511

657:                                              ; preds = %511
  %658 = load i32, ptr %NEXT_PC, align 4
  store i32 %658, ptr %PC, align 4
  %659 = add i32 %658, 3
  store i32 %659, ptr %NEXT_PC, align 4
  %660 = load i32, ptr %ECX, align 4
  %661 = load ptr, ptr %MEMORY, align 4
  %662 = ashr i32 %660, 1
  %663 = call zeroext i8 @__remill_undefined_8() #4
  %664 = icmp ne i8 %663, 0
  %665 = zext i1 %664 to i8
  %666 = ashr i32 %662, 1
  store i32 %666, ptr %ECX, align 4
  %667 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %668 = trunc i32 %662 to i8
  %669 = and i8 %668, 1
  store i8 %669, ptr %667, align 1
  %670 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %671 = trunc i32 %666 to i8
  %672 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %671)
  %673 = and i8 %672, 1
  %674 = xor i8 %673, 1
  store i8 %674, ptr %670, align 1
  %675 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %676 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %676, ptr %675, align 1
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %678 = icmp eq i32 %666, 0
  %679 = zext i1 %678 to i8
  store i8 %679, ptr %677, align 1
  %680 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %681 = lshr i32 %666, 31
  %682 = trunc nuw nsw i32 %681 to i8
  store i8 %682, ptr %680, align 1
  %683 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %665, ptr %683, align 1
  store ptr %661, ptr %MEMORY, align 4
  br label %684

684:                                              ; preds = %657
  %685 = load i32, ptr %NEXT_PC, align 4
  store i32 %685, ptr %PC, align 4
  %686 = add i32 %685, 2
  store i32 %686, ptr %NEXT_PC, align 4
  %687 = load i32, ptr %EDI, align 4
  %688 = load i32, ptr %ECX, align 4
  %689 = load ptr, ptr %MEMORY, align 4
  %690 = sub i32 %687, %688
  %691 = icmp ult i32 %687, %688
  %692 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %691, i32 noundef %687, i32 noundef %688, i32 noundef %690) #3
  %693 = zext i1 %692 to i8
  %694 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %693, ptr %694, align 1
  %695 = trunc i32 %690 to i8
  %696 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %695)
  %697 = and i8 %696, 1
  %698 = xor i8 %697, 1
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %698, ptr %699, align 1
  %700 = xor i32 %690, %687
  %701 = xor i32 %700, %688
  %702 = trunc i32 %701 to i8
  %703 = lshr i8 %702, 4
  %704 = and i8 %703, 1
  %705 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %704, ptr %705, align 1
  %706 = icmp eq i32 %687, %688
  %707 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %706, i32 noundef %687, i32 noundef %688, i32 noundef %690) #3
  %708 = zext i1 %707 to i8
  %709 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %708, ptr %709, align 1
  %710 = icmp slt i32 %690, 0
  %711 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %710, i32 noundef %687, i32 noundef %688, i32 noundef %690) #3
  %712 = zext i1 %711 to i8
  %713 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %712, ptr %713, align 1
  %714 = xor i32 %688, %687
  %715 = lshr i32 %714, 31
  %716 = lshr i32 %700, 31
  %717 = add nuw nsw i32 %716, %715
  %718 = icmp eq i32 %717, 2
  %719 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %718, i32 noundef %687, i32 noundef %688, i32 noundef %690) #3
  %720 = zext i1 %719 to i8
  %721 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %720, ptr %721, align 1
  store ptr %689, ptr %MEMORY, align 4
  br label %722

722:                                              ; preds = %684
  %723 = load i32, ptr %NEXT_PC, align 4
  store i32 %723, ptr %PC, align 4
  %724 = add i32 %723, 2
  store i32 %724, ptr %NEXT_PC, align 4
  %725 = load i32, ptr %NEXT_PC, align 4
  %726 = add i32 %725, 3
  %727 = load i32, ptr %NEXT_PC, align 4
  %728 = load ptr, ptr %MEMORY, align 4
  %729 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %730 = load i8, ptr %729, align 1
  %731 = icmp eq i8 %730, 0
  %732 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %731) #4
  %733 = zext i1 %732 to i8
  store i8 %733, ptr %BRANCH_TAKEN, align 1
  %734 = select i1 %732, i32 %726, i32 %727
  store i32 %734, ptr %NEXT_PC, align 4
  store ptr %728, ptr %MEMORY, align 4
  %735 = load i8, ptr %BRANCH_TAKEN, align 1
  %736 = icmp eq i8 %735, 1
  br i1 %736, label %737, label %745

737:                                              ; preds = %745, %722
  %738 = load i32, ptr %NEXT_PC, align 4
  store i32 %738, ptr %PC, align 4
  %739 = add i32 %738, 2
  store i32 %739, ptr %NEXT_PC, align 4
  %740 = load i32, ptr %EDX, align 4
  %741 = load i32, ptr %DSBASE, align 4
  %742 = add i32 %740, %741
  %743 = load ptr, ptr %MEMORY, align 4
  %744 = call noundef i32 @__remill_read_memory_32(ptr noundef %743, i32 noundef %742) #3
  store i32 %744, ptr %EAX, align 4
  store ptr %743, ptr %MEMORY, align 4
  br label %753

745:                                              ; preds = %722
  %746 = load i32, ptr %NEXT_PC, align 4
  store i32 %746, ptr %PC, align 4
  %747 = add i32 %746, 3
  store i32 %747, ptr %NEXT_PC, align 4
  %748 = load i32, ptr %EDX, align 4
  %749 = load i32, ptr %EDI, align 4
  %750 = mul i32 %749, 4
  %751 = add i32 %748, %750
  %752 = load ptr, ptr %MEMORY, align 4
  store i32 %751, ptr %EDX, align 4
  store ptr %752, ptr %MEMORY, align 4
  br label %737

753:                                              ; preds = %737
  %754 = load i32, ptr %NEXT_PC, align 4
  store i32 %754, ptr %PC, align 4
  %755 = add i32 %754, 3
  store i32 %755, ptr %NEXT_PC, align 4
  %756 = load i32, ptr %EBP, align 4
  %757 = sub i32 %756, 4
  %758 = load ptr, ptr %MEMORY, align 4
  store i32 %757, ptr %ECX, align 4
  store ptr %758, ptr %MEMORY, align 4
  br label %759

759:                                              ; preds = %753
  %760 = load i32, ptr %NEXT_PC, align 4
  store i32 %760, ptr %PC, align 4
  %761 = add i32 %760, 2
  store i32 %761, ptr %NEXT_PC, align 4
  %762 = load ptr, ptr %MEMORY, align 4
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %764 = load i32, ptr %763, align 8
  %765 = add i32 %764, -4
  %766 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %767 = load i32, ptr %766, align 8
  %768 = add i32 %765, %767
  %769 = call noundef ptr @__remill_write_memory_32(ptr noundef %762, i32 noundef %768, i32 noundef 0) #3
  store i32 %765, ptr %763, align 8
  store ptr %769, ptr %MEMORY, align 4
  br label %770

770:                                              ; preds = %759
  %771 = load i32, ptr %NEXT_PC, align 4
  store i32 %771, ptr %PC, align 4
  %772 = add i32 %771, 1
  store i32 %772, ptr %NEXT_PC, align 4
  %773 = load i32, ptr %ECX, align 4
  %774 = load ptr, ptr %MEMORY, align 4
  %775 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %776 = load i32, ptr %775, align 8
  %777 = add i32 %776, -4
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %779 = load i32, ptr %778, align 8
  %780 = add i32 %777, %779
  %781 = call noundef ptr @__remill_write_memory_32(ptr noundef %774, i32 noundef %780, i32 noundef %773) #3
  store i32 %777, ptr %775, align 8
  store ptr %781, ptr %MEMORY, align 4
  br label %782

782:                                              ; preds = %770
  %783 = load i32, ptr %NEXT_PC, align 4
  store i32 %783, ptr %PC, align 4
  %784 = add i32 %783, 3
  store i32 %784, ptr %NEXT_PC, align 4
  %785 = load i32, ptr %EBP, align 4
  %786 = sub i32 %785, 8
  %787 = load ptr, ptr %MEMORY, align 4
  store i32 %786, ptr %ECX, align 4
  store ptr %787, ptr %MEMORY, align 4
  br label %788

788:                                              ; preds = %782
  %789 = load i32, ptr %NEXT_PC, align 4
  store i32 %789, ptr %PC, align 4
  %790 = add i32 %789, 5
  store i32 %790, ptr %NEXT_PC, align 4
  %791 = load i32, ptr %EBP, align 4
  %792 = load i32, ptr %SSBASE, align 4
  %793 = sub i32 %791, 8
  %794 = add i32 %793, %792
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = load float, ptr %XMM1, align 1
  %797 = call noundef ptr @__remill_write_memory_f32(ptr noundef %795, i32 noundef %794, float noundef %796) #3
  store ptr %797, ptr %MEMORY, align 4
  br label %798

798:                                              ; preds = %788
  %799 = load i32, ptr %NEXT_PC, align 4
  store i32 %799, ptr %PC, align 4
  %800 = add i32 %799, 1
  store i32 %800, ptr %NEXT_PC, align 4
  %801 = load i32, ptr %ECX, align 4
  %802 = load ptr, ptr %MEMORY, align 4
  %803 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %804 = load i32, ptr %803, align 8
  %805 = add i32 %804, -4
  %806 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %807 = load i32, ptr %806, align 8
  %808 = add i32 %805, %807
  %809 = call noundef ptr @__remill_write_memory_32(ptr noundef %802, i32 noundef %808, i32 noundef %801) #3
  store i32 %805, ptr %803, align 8
  store ptr %809, ptr %MEMORY, align 4
  br label %810

810:                                              ; preds = %798
  %811 = load i32, ptr %NEXT_PC, align 4
  store i32 %811, ptr %PC, align 4
  %812 = add i32 %811, 5
  store i32 %812, ptr %NEXT_PC, align 4
  %813 = load ptr, ptr %MEMORY, align 4
  %814 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %815 = load i32, ptr %814, align 8
  %816 = add i32 %815, -4
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %818 = load i32, ptr %817, align 8
  %819 = add i32 %816, %818
  %820 = call noundef ptr @__remill_write_memory_32(ptr noundef %813, i32 noundef %819, i32 noundef 10726720) #3
  store i32 %816, ptr %814, align 8
  store ptr %820, ptr %MEMORY, align 4
  br label %821

821:                                              ; preds = %810
  %822 = load i32, ptr %NEXT_PC, align 4
  store i32 %822, ptr %PC, align 4
  %823 = add i32 %822, 6
  store i32 %823, ptr %NEXT_PC, align 4
  %824 = load i32, ptr %EAX, align 4
  %825 = load i32, ptr %DSBASE, align 4
  %826 = add i32 %824, 5660
  %827 = add i32 %826, %825
  %828 = load ptr, ptr %MEMORY, align 4
  %829 = call noundef i32 @__remill_read_memory_32(ptr noundef %828, i32 noundef %827) #3
  %830 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %831 = load i32, ptr %830, align 8
  %832 = add i32 %831, -4
  %833 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %834 = load i32, ptr %833, align 8
  %835 = add i32 %832, %834
  %836 = call noundef ptr @__remill_write_memory_32(ptr noundef %828, i32 noundef %835, i32 noundef %829) #3
  store i32 %832, ptr %830, align 8
  store ptr %836, ptr %MEMORY, align 4
  br label %837

837:                                              ; preds = %821
  %838 = load i32, ptr %NEXT_PC, align 4
  store i32 %838, ptr %PC, align 4
  %839 = add i32 %838, 5
  store i32 %839, ptr %NEXT_PC, align 4
  %840 = load i32, ptr %DSBASE, align 4
  %841 = add i32 13107304, %840
  %842 = load ptr, ptr %MEMORY, align 4
  %843 = call noundef i32 @__remill_read_memory_32(ptr noundef %842, i32 noundef %841) #3
  store i32 %843, ptr %EAX, align 4
  store ptr %842, ptr %MEMORY, align 4
  br label %844

844:                                              ; preds = %837
  %845 = load i32, ptr %NEXT_PC, align 4
  store i32 %845, ptr %PC, align 4
  %846 = add i32 %845, 5
  store i32 %846, ptr %NEXT_PC, align 4
  %847 = load ptr, ptr %MEMORY, align 4
  store i32 13107304, ptr %ECX, align 4
  store ptr %847, ptr %MEMORY, align 4
  br label %848

848:                                              ; preds = %844
  %849 = load i32, ptr %NEXT_PC, align 4
  store i32 %849, ptr %PC, align 4
  %850 = add i32 %849, 7
  store i32 %850, ptr %NEXT_PC, align 4
  %851 = load i32, ptr %EBP, align 4
  %852 = load i32, ptr %SSBASE, align 4
  %853 = sub i32 %851, 4
  %854 = add i32 %853, %852
  %855 = load ptr, ptr %MEMORY, align 4
  %856 = call noundef ptr @__remill_write_memory_32(ptr noundef %855, i32 noundef %854, i32 noundef 1056964608) #3
  store ptr %856, ptr %MEMORY, align 4
  br label %857

857:                                              ; preds = %848
  %858 = load i32, ptr %NEXT_PC, align 4
  store i32 %858, ptr %PC, align 4
  %859 = add i32 %858, 3
  store i32 %859, ptr %NEXT_PC, align 4
  %860 = load i32, ptr %EAX, align 4
  %861 = load i32, ptr %DSBASE, align 4
  %862 = add i32 %860, 116
  %863 = add i32 %862, %861
  %864 = load i32, ptr %NEXT_PC, align 4
  %865 = load ptr, ptr %MEMORY, align 4
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %867 = load i32, ptr %866, align 8
  %868 = add i32 %867, -4
  %869 = call noundef i32 @__remill_read_memory_32(ptr noundef %865, i32 noundef %863) #3
  %870 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %871 = load i32, ptr %870, align 8
  %872 = add i32 %871, %868
  %873 = call noundef ptr @__remill_write_memory_32(ptr noundef %865, i32 noundef %872, i32 noundef %864) #3
  store i32 %868, ptr %866, align 8
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %869, ptr %874, align 8
  store i32 %869, ptr %NEXT_PC, align 4
  store i32 %864, ptr %RETURN_PC, align 4
  store ptr %873, ptr %MEMORY, align 4
  %875 = load ptr, ptr %MEMORY, align 4
  %876 = load i32, ptr %PC, align 4
  %877 = call ptr @__remill_function_call(ptr %state, i32 %876, ptr %875)
  br label %878

878:                                              ; preds = %857
  %879 = load i32, ptr %RETURN_PC, align 4
  store i32 %879, ptr %NEXT_PC, align 4
  br label %880

880:                                              ; preds = %878
  %881 = load i32, ptr %NEXT_PC, align 4
  store i32 %881, ptr %PC, align 4
  %882 = add i32 %881, 6
  store i32 %882, ptr %NEXT_PC, align 4
  %883 = load i32, ptr %ESI, align 4
  %884 = load i32, ptr %DSBASE, align 4
  %885 = add i32 %883, 113324
  %886 = add i32 %885, %884
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = call noundef i32 @__remill_read_memory_32(ptr noundef %887, i32 noundef %886) #3
  store i32 %888, ptr %ECX, align 4
  store ptr %887, ptr %MEMORY, align 4
  br label %889

889:                                              ; preds = %880
  %890 = load i32, ptr %NEXT_PC, align 4
  store i32 %890, ptr %PC, align 4
  %891 = add i32 %890, 1
  store i32 %891, ptr %NEXT_PC, align 4
  %892 = load i32, ptr %EDI, align 4
  %893 = load ptr, ptr %MEMORY, align 4
  %894 = add i32 %892, 1
  store i32 %894, ptr %EDI, align 4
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
  %922 = add i32 %921, 6
  store i32 %922, ptr %NEXT_PC, align 4
  %923 = load i32, ptr %ESI, align 4
  %924 = load i32, ptr %DSBASE, align 4
  %925 = add i32 %923, 113320
  %926 = add i32 %925, %924
  %927 = load ptr, ptr %MEMORY, align 4
  %928 = call noundef i32 @__remill_read_memory_32(ptr noundef %927, i32 noundef %926) #3
  store i32 %928, ptr %EBX, align 4
  store ptr %927, ptr %MEMORY, align 4
  br label %929

929:                                              ; preds = %920
  %930 = load i32, ptr %NEXT_PC, align 4
  store i32 %930, ptr %PC, align 4
  %931 = add i32 %930, 2
  store i32 %931, ptr %NEXT_PC, align 4
  %932 = load i32, ptr %ECX, align 4
  %933 = load ptr, ptr %MEMORY, align 4
  store i32 %932, ptr %EAX, align 4
  store ptr %933, ptr %MEMORY, align 4
  br label %934

934:                                              ; preds = %929
  %935 = load i32, ptr %NEXT_PC, align 4
  store i32 %935, ptr %PC, align 4
  %936 = add i32 %935, 5
  store i32 %936, ptr %NEXT_PC, align 4
  %937 = load i32, ptr %EBP, align 4
  %938 = load i32, ptr %SSBASE, align 4
  %939 = add i32 %937, 8
  %940 = add i32 %939, %938
  %941 = load ptr, ptr %MEMORY, align 4
  %942 = call float @__remill_read_memory_f32(ptr noundef %941, i32 noundef %940) #3
  store float %942, ptr %XMM1, align 1
  %943 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %943, align 1
  %944 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %944, align 1
  %945 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %945, align 1
  store ptr %941, ptr %MEMORY, align 4
  br label %946

946:                                              ; preds = %934
  %947 = load i32, ptr %NEXT_PC, align 4
  store i32 %947, ptr %PC, align 4
  %948 = add i32 %947, 2
  store i32 %948, ptr %NEXT_PC, align 4
  %949 = load i32, ptr %EAX, align 4
  %950 = load i32, ptr %EBX, align 4
  %951 = load ptr, ptr %MEMORY, align 4
  %952 = sub i32 %949, %950
  store i32 %952, ptr %EAX, align 4
  %953 = icmp ult i32 %949, %950
  %954 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %953, i32 noundef %949, i32 noundef %950, i32 noundef %952) #3
  %955 = zext i1 %954 to i8
  %956 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %955, ptr %956, align 1
  %957 = trunc i32 %952 to i8
  %958 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %957)
  %959 = and i8 %958, 1
  %960 = xor i8 %959, 1
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %960, ptr %961, align 1
  %962 = xor i32 %952, %949
  %963 = xor i32 %962, %950
  %964 = trunc i32 %963 to i8
  %965 = lshr i8 %964, 4
  %966 = and i8 %965, 1
  %967 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %966, ptr %967, align 1
  %968 = icmp eq i32 %949, %950
  %969 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %968, i32 noundef %949, i32 noundef %950, i32 noundef %952) #3
  %970 = zext i1 %969 to i8
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %970, ptr %971, align 1
  %972 = icmp slt i32 %952, 0
  %973 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %972, i32 noundef %949, i32 noundef %950, i32 noundef %952) #3
  %974 = zext i1 %973 to i8
  %975 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %974, ptr %975, align 1
  %976 = xor i32 %950, %949
  %977 = lshr i32 %976, 31
  %978 = lshr i32 %962, 31
  %979 = add nuw nsw i32 %978, %977
  %980 = icmp eq i32 %979, 2
  %981 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %980, i32 noundef %949, i32 noundef %950, i32 noundef %952) #3
  %982 = zext i1 %981 to i8
  %983 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %982, ptr %983, align 1
  store ptr %951, ptr %MEMORY, align 4
  br label %984

984:                                              ; preds = %946
  %985 = load i32, ptr %NEXT_PC, align 4
  store i32 %985, ptr %PC, align 4
  %986 = add i32 %985, 3
  store i32 %986, ptr %NEXT_PC, align 4
  %987 = load i32, ptr %EAX, align 4
  %988 = load ptr, ptr %MEMORY, align 4
  %989 = ashr i32 %987, 1
  %990 = call zeroext i8 @__remill_undefined_8() #4
  %991 = icmp ne i8 %990, 0
  %992 = zext i1 %991 to i8
  %993 = ashr i32 %989, 1
  store i32 %993, ptr %EAX, align 4
  %994 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %995 = trunc i32 %989 to i8
  %996 = and i8 %995, 1
  store i8 %996, ptr %994, align 1
  %997 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %998 = trunc i32 %993 to i8
  %999 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %998)
  %1000 = and i8 %999, 1
  %1001 = xor i8 %1000, 1
  store i8 %1001, ptr %997, align 1
  %1002 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1003 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1003, ptr %1002, align 1
  %1004 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1005 = icmp eq i32 %993, 0
  %1006 = zext i1 %1005 to i8
  store i8 %1006, ptr %1004, align 1
  %1007 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1008 = lshr i32 %993, 31
  %1009 = trunc nuw nsw i32 %1008 to i8
  store i8 %1009, ptr %1007, align 1
  %1010 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %992, ptr %1010, align 1
  store ptr %988, ptr %MEMORY, align 4
  br label %1011

1011:                                             ; preds = %984
  %1012 = load i32, ptr %NEXT_PC, align 4
  store i32 %1012, ptr %PC, align 4
  %1013 = add i32 %1012, 2
  store i32 %1013, ptr %NEXT_PC, align 4
  %1014 = load i32, ptr %EBX, align 4
  %1015 = load ptr, ptr %MEMORY, align 4
  store i32 %1014, ptr %EDX, align 4
  store ptr %1015, ptr %MEMORY, align 4
  br label %1016

1016:                                             ; preds = %1011
  %1017 = load i32, ptr %NEXT_PC, align 4
  store i32 %1017, ptr %PC, align 4
  %1018 = add i32 %1017, 2
  store i32 %1018, ptr %NEXT_PC, align 4
  %1019 = load i32, ptr %EDI, align 4
  %1020 = load i32, ptr %EAX, align 4
  %1021 = load ptr, ptr %MEMORY, align 4
  %1022 = sub i32 %1019, %1020
  %1023 = icmp ult i32 %1019, %1020
  %1024 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1023, i32 noundef %1019, i32 noundef %1020, i32 noundef %1022) #3
  %1025 = zext i1 %1024 to i8
  %1026 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1025, ptr %1026, align 1
  %1027 = trunc i32 %1022 to i8
  %1028 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1027)
  %1029 = and i8 %1028, 1
  %1030 = xor i8 %1029, 1
  %1031 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1030, ptr %1031, align 1
  %1032 = xor i32 %1022, %1019
  %1033 = xor i32 %1032, %1020
  %1034 = trunc i32 %1033 to i8
  %1035 = lshr i8 %1034, 4
  %1036 = and i8 %1035, 1
  %1037 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1036, ptr %1037, align 1
  %1038 = icmp eq i32 %1019, %1020
  %1039 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1038, i32 noundef %1019, i32 noundef %1020, i32 noundef %1022) #3
  %1040 = zext i1 %1039 to i8
  %1041 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1040, ptr %1041, align 1
  %1042 = icmp slt i32 %1022, 0
  %1043 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1042, i32 noundef %1019, i32 noundef %1020, i32 noundef %1022) #3
  %1044 = zext i1 %1043 to i8
  %1045 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1044, ptr %1045, align 1
  %1046 = xor i32 %1020, %1019
  %1047 = lshr i32 %1046, 31
  %1048 = lshr i32 %1032, 31
  %1049 = add nuw nsw i32 %1048, %1047
  %1050 = icmp eq i32 %1049, 2
  %1051 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1050, i32 noundef %1019, i32 noundef %1020, i32 noundef %1022) #3
  %1052 = zext i1 %1051 to i8
  %1053 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1052, ptr %1053, align 1
  store ptr %1021, ptr %MEMORY, align 4
  br label %1054

1054:                                             ; preds = %1016
  %1055 = load i32, ptr %NEXT_PC, align 4
  store i32 %1055, ptr %PC, align 4
  %1056 = add i32 %1055, 6
  store i32 %1056, ptr %NEXT_PC, align 4
  %1057 = load i32, ptr %NEXT_PC, align 4
  %1058 = sub i32 %1057, 138
  %1059 = load i32, ptr %NEXT_PC, align 4
  %1060 = load ptr, ptr %MEMORY, align 4
  %1061 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1062 = load i8, ptr %1061, align 1
  %1063 = icmp ne i8 %1062, 0
  %1064 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1063) #4
  %1065 = zext i1 %1064 to i8
  store i8 %1065, ptr %BRANCH_TAKEN, align 1
  %1066 = select i1 %1064, i32 %1058, i32 %1059
  store i32 %1066, ptr %NEXT_PC, align 4
  store ptr %1060, ptr %MEMORY, align 4
  %1067 = load i8, ptr %BRANCH_TAKEN, align 1
  %1068 = icmp eq i8 %1067, 1
  br i1 %1068, label %402, label %168

1069:                                             ; preds = %168
  %1070 = load i32, ptr %NEXT_PC, align 4
  store i32 %1070, ptr %PC, align 4
  %1071 = add i32 %1070, 1
  store i32 %1071, ptr %NEXT_PC, align 4
  %1072 = load ptr, ptr %MEMORY, align 4
  %1073 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1074 = load i32, ptr %1073, align 8
  %1075 = add i32 %1074, 4
  store i32 %1075, ptr %1073, align 8
  %1076 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1077 = load i32, ptr %1076, align 8
  %1078 = add i32 %1077, %1074
  %1079 = call noundef i32 @__remill_read_memory_32(ptr noundef %1072, i32 noundef %1078) #3
  store i32 %1079, ptr %ESI, align 4
  store ptr %1072, ptr %MEMORY, align 4
  br label %1080

1080:                                             ; preds = %1069
  %1081 = load i32, ptr %NEXT_PC, align 4
  store i32 %1081, ptr %PC, align 4
  %1082 = add i32 %1081, 1
  store i32 %1082, ptr %NEXT_PC, align 4
  %1083 = load ptr, ptr %MEMORY, align 4
  %1084 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1085 = load i32, ptr %1084, align 8
  %1086 = add i32 %1085, 4
  store i32 %1086, ptr %1084, align 8
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1088 = load i32, ptr %1087, align 8
  %1089 = add i32 %1088, %1085
  %1090 = call noundef i32 @__remill_read_memory_32(ptr noundef %1083, i32 noundef %1089) #3
  store i32 %1090, ptr %EBX, align 4
  store ptr %1083, ptr %MEMORY, align 4
  br label %1091

1091:                                             ; preds = %1080
  %1092 = load i32, ptr %NEXT_PC, align 4
  store i32 %1092, ptr %PC, align 4
  %1093 = add i32 %1092, 2
  store i32 %1093, ptr %NEXT_PC, align 4
  %1094 = load i32, ptr %EBP, align 4
  %1095 = load ptr, ptr %MEMORY, align 4
  store i32 %1094, ptr %ESP, align 4
  store ptr %1095, ptr %MEMORY, align 4
  br label %1096

1096:                                             ; preds = %1091
  %1097 = load i32, ptr %NEXT_PC, align 4
  store i32 %1097, ptr %PC, align 4
  %1098 = add i32 %1097, 1
  store i32 %1098, ptr %NEXT_PC, align 4
  %1099 = load ptr, ptr %MEMORY, align 4
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1101 = load i32, ptr %1100, align 8
  %1102 = add i32 %1101, 4
  store i32 %1102, ptr %1100, align 8
  %1103 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1104 = load i32, ptr %1103, align 8
  %1105 = add i32 %1104, %1101
  %1106 = call noundef i32 @__remill_read_memory_32(ptr noundef %1099, i32 noundef %1105) #3
  store i32 %1106, ptr %EBP, align 4
  store ptr %1099, ptr %MEMORY, align 4
  br label %1107

1107:                                             ; preds = %1096
  %1108 = load i32, ptr %NEXT_PC, align 4
  store i32 %1108, ptr %PC, align 4
  %1109 = add i32 %1108, 3
  store i32 %1109, ptr %NEXT_PC, align 4
  %1110 = load ptr, ptr %MEMORY, align 4
  %1111 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1112 = load i32, ptr %1111, align 8
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1114 = load i32, ptr %1113, align 8
  %1115 = add i32 %1114, %1112
  %1116 = call noundef i32 @__remill_read_memory_32(ptr noundef %1110, i32 noundef %1115) #3
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1116, ptr %1117, align 8
  store i32 %1116, ptr %NEXT_PC, align 4
  %1118 = load i32, ptr %1111, align 8
  %1119 = add i32 8, %1118
  store i32 %1119, ptr %1111, align 8
  store ptr %1110, ptr %MEMORY, align 4
  %1120 = load i32, ptr %NEXT_PC, align 4
  store i32 %1120, ptr %PC, align 4
  %1121 = load ptr, ptr %MEMORY, align 4
  %1122 = load i32, ptr %PC, align 4
  %1123 = tail call ptr @__remill_function_return(ptr %state, i32 %1122, ptr %1121)
  ret ptr %1123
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
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
