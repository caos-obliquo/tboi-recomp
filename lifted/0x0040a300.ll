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

define ptr @sub_40a300(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %ST0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 7, i32 0, i32 0, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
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
  %23 = sub i32 %21, 16
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 16
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 16, i32 noundef %23) #4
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
  %34 = xor i32 %33, 16
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 16
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 16, i32 noundef %23) #4
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 16, i32 noundef %23) #4
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 16, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 16, i32 noundef %23) #4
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
  %69 = add i32 %68, 2
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %ECX, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  store i32 %70, ptr %ESI, align 4
  store ptr %71, ptr %MEMORY, align 4
  br label %72

72:                                               ; preds = %67
  %73 = load i32, ptr %NEXT_PC, align 4
  store i32 %73, ptr %PC, align 4
  %74 = add i32 %73, 1
  store i32 %74, ptr %NEXT_PC, align 4
  %75 = load i32, ptr %EDI, align 4
  %76 = load ptr, ptr %MEMORY, align 4
  %77 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %78 = load i32, ptr %77, align 8
  %79 = add i32 %78, -4
  %80 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %81 = load i32, ptr %80, align 8
  %82 = add i32 %79, %81
  %83 = call noundef ptr @__remill_write_memory_32(ptr noundef %76, i32 noundef %82, i32 noundef %75) #4
  store i32 %79, ptr %77, align 8
  store ptr %83, ptr %MEMORY, align 4
  br label %84

84:                                               ; preds = %72
  %85 = load i32, ptr %NEXT_PC, align 4
  store i32 %85, ptr %PC, align 4
  %86 = add i32 %85, 3
  store i32 %86, ptr %NEXT_PC, align 4
  %87 = load i32, ptr %ESI, align 4
  %88 = load i32, ptr %DSBASE, align 4
  %89 = add i32 %87, 4
  %90 = add i32 %89, %88
  %91 = load ptr, ptr %MEMORY, align 4
  %92 = call noundef i32 @__remill_read_memory_32(ptr noundef %91, i32 noundef %90) #4
  store i32 %92, ptr %EDI, align 4
  store ptr %91, ptr %MEMORY, align 4
  br label %93

93:                                               ; preds = %84
  %94 = load i32, ptr %NEXT_PC, align 4
  store i32 %94, ptr %PC, align 4
  %95 = add i32 %94, 2
  store i32 %95, ptr %NEXT_PC, align 4
  %96 = load i32, ptr %EDI, align 4
  %97 = load i32, ptr %EDI, align 4
  %98 = load ptr, ptr %MEMORY, align 4
  %99 = and i32 %97, %96
  %100 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %100, align 1
  %101 = trunc i32 %99 to i8
  %102 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %101)
  %103 = and i8 %102, 1
  %104 = xor i8 %103, 1
  %105 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %104, ptr %105, align 1
  %106 = icmp eq i32 %99, 0
  %107 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %106, i32 noundef %96, i32 noundef %97, i32 noundef %99) #4
  %108 = zext i1 %107 to i8
  %109 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %108, ptr %109, align 1
  %110 = icmp slt i32 %99, 0
  %111 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %110, i32 noundef %96, i32 noundef %97, i32 noundef %99) #4
  %112 = zext i1 %111 to i8
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %112, ptr %113, align 1
  %114 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %114, align 1
  %115 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %115, align 1
  %116 = call zeroext i8 @__remill_undefined_8() #5
  store i8 %116, ptr %115, align 1
  store ptr %98, ptr %MEMORY, align 4
  br label %117

117:                                              ; preds = %93
  %118 = load i32, ptr %NEXT_PC, align 4
  store i32 %118, ptr %PC, align 4
  %119 = add i32 %118, 6
  store i32 %119, ptr %NEXT_PC, align 4
  %120 = load i32, ptr %NEXT_PC, align 4
  %121 = add i32 %120, 166
  %122 = load i32, ptr %NEXT_PC, align 4
  %123 = load ptr, ptr %MEMORY, align 4
  %124 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %125 = load i8, ptr %124, align 1
  %126 = icmp ne i8 %125, 0
  %127 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %126) #5
  %128 = zext i1 %127 to i8
  store i8 %128, ptr %BRANCH_TAKEN, align 1
  %129 = select i1 %127, i32 %121, i32 %122
  store i32 %129, ptr %NEXT_PC, align 4
  store ptr %123, ptr %MEMORY, align 4
  %130 = load i8, ptr %BRANCH_TAKEN, align 1
  %131 = icmp eq i8 %130, 1
  br i1 %131, label %132, label %143

132:                                              ; preds = %1603, %174, %117
  %133 = load i32, ptr %NEXT_PC, align 4
  store i32 %133, ptr %PC, align 4
  %134 = add i32 %133, 1
  store i32 %134, ptr %NEXT_PC, align 4
  %135 = load ptr, ptr %MEMORY, align 4
  %136 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %137 = load i32, ptr %136, align 8
  %138 = add i32 %137, 4
  store i32 %138, ptr %136, align 8
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %140 = load i32, ptr %139, align 8
  %141 = add i32 %140, %137
  %142 = call noundef i32 @__remill_read_memory_32(ptr noundef %135, i32 noundef %141) #4
  store i32 %142, ptr %EDI, align 4
  store ptr %135, ptr %MEMORY, align 4
  br label %1613

143:                                              ; preds = %117
  %144 = load i32, ptr %NEXT_PC, align 4
  store i32 %144, ptr %PC, align 4
  %145 = add i32 %144, 4
  store i32 %145, ptr %NEXT_PC, align 4
  %146 = load i32, ptr %ESI, align 4
  %147 = load i32, ptr %DSBASE, align 4
  %148 = add i32 %146, 20
  %149 = add i32 %148, %147
  %150 = load ptr, ptr %MEMORY, align 4
  %151 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %150, i32 noundef %149) #4
  %152 = zext i8 %151 to i32
  %153 = zext i8 %151 to i32
  %154 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %152, i32 noundef 0, i32 noundef %153) #4
  %155 = zext i1 %154 to i8
  %156 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %155, ptr %156, align 1
  %157 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %151)
  %158 = and i8 %157, 1
  %159 = xor i8 %158, 1
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %159, ptr %160, align 1
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %161, align 1
  %162 = icmp eq i8 %151, 0
  %163 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %162, i32 noundef %152, i32 noundef 0, i32 noundef %153) #4
  %164 = zext i1 %163 to i8
  %165 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %164, ptr %165, align 1
  %166 = icmp slt i8 %151, 0
  %167 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %166, i32 noundef %152, i32 noundef 0, i32 noundef %153) #4
  %168 = zext i1 %167 to i8
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %168, ptr %169, align 1
  %170 = lshr i8 %151, 7
  %171 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %152, i32 noundef 0, i32 noundef %153) #4
  %172 = zext i1 %171 to i8
  %173 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %172, ptr %173, align 1
  store ptr %150, ptr %MEMORY, align 4
  br label %174

174:                                              ; preds = %143
  %175 = load i32, ptr %NEXT_PC, align 4
  store i32 %175, ptr %PC, align 4
  %176 = add i32 %175, 6
  store i32 %176, ptr %NEXT_PC, align 4
  %177 = load i32, ptr %NEXT_PC, align 4
  %178 = add i32 %177, 156
  %179 = load i32, ptr %NEXT_PC, align 4
  %180 = load ptr, ptr %MEMORY, align 4
  %181 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %182 = load i8, ptr %181, align 1
  %183 = icmp ne i8 %182, 0
  %184 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %183) #5
  %185 = zext i1 %184 to i8
  store i8 %185, ptr %BRANCH_TAKEN, align 1
  %186 = select i1 %184, i32 %178, i32 %179
  store i32 %186, ptr %NEXT_PC, align 4
  store ptr %180, ptr %MEMORY, align 4
  %187 = load i8, ptr %BRANCH_TAKEN, align 1
  %188 = icmp eq i8 %187, 1
  br i1 %188, label %132, label %189

189:                                              ; preds = %174
  %190 = load i32, ptr %NEXT_PC, align 4
  store i32 %190, ptr %PC, align 4
  %191 = add i32 %190, 2
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load i32, ptr %ESI, align 4
  %193 = load i32, ptr %DSBASE, align 4
  %194 = add i32 %192, %193
  %195 = load ptr, ptr %MEMORY, align 4
  %196 = call noundef i32 @__remill_read_memory_32(ptr noundef %195, i32 noundef %194) #4
  store i32 %196, ptr %EAX, align 4
  store ptr %195, ptr %MEMORY, align 4
  br label %197

197:                                              ; preds = %189
  %198 = load i32, ptr %NEXT_PC, align 4
  store i32 %198, ptr %PC, align 4
  %199 = add i32 %198, 3
  store i32 %199, ptr %NEXT_PC, align 4
  %200 = load i32, ptr %ESP, align 4
  %201 = load ptr, ptr %MEMORY, align 4
  %202 = sub i32 %200, 8
  store i32 %202, ptr %ESP, align 4
  %203 = icmp ult i32 %200, 8
  %204 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %203, i32 noundef %200, i32 noundef 8, i32 noundef %202) #4
  %205 = zext i1 %204 to i8
  %206 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %205, ptr %206, align 1
  %207 = trunc i32 %202 to i8
  %208 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %207)
  %209 = and i8 %208, 1
  %210 = xor i8 %209, 1
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %210, ptr %211, align 1
  %212 = xor i32 %202, %200
  %213 = xor i32 %212, 8
  %214 = trunc i32 %213 to i8
  %215 = lshr i8 %214, 4
  %216 = and i8 %215, 1
  %217 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %216, ptr %217, align 1
  %218 = icmp eq i32 %200, 8
  %219 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %218, i32 noundef %200, i32 noundef 8, i32 noundef %202) #4
  %220 = zext i1 %219 to i8
  %221 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %220, ptr %221, align 1
  %222 = icmp slt i32 %202, 0
  %223 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %222, i32 noundef %200, i32 noundef 8, i32 noundef %202) #4
  %224 = zext i1 %223 to i8
  %225 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %224, ptr %225, align 1
  %226 = xor i32 8, %200
  %227 = lshr i32 %226, 31
  %228 = lshr i32 %212, 31
  %229 = add nuw nsw i32 %228, %227
  %230 = icmp eq i32 %229, 2
  %231 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %230, i32 noundef %200, i32 noundef 8, i32 noundef %202) #4
  %232 = zext i1 %231 to i8
  %233 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %232, ptr %233, align 1
  store ptr %201, ptr %MEMORY, align 4
  br label %234

234:                                              ; preds = %197
  %235 = load i32, ptr %NEXT_PC, align 4
  store i32 %235, ptr %PC, align 4
  %236 = add i32 %235, 5
  store i32 %236, ptr %NEXT_PC, align 4
  %237 = load i32, ptr %ESI, align 4
  %238 = load i32, ptr %DSBASE, align 4
  %239 = add i32 %237, 16
  %240 = add i32 %239, %238
  %241 = load ptr, ptr %MEMORY, align 4
  %242 = call float @__remill_read_memory_f32(ptr noundef %241, i32 noundef %240) #4
  store float %242, ptr %XMM0, align 1
  %243 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %243, align 1
  %244 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %244, align 1
  %245 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %245, align 1
  store ptr %241, ptr %MEMORY, align 4
  br label %246

246:                                              ; preds = %234
  %247 = load i32, ptr %NEXT_PC, align 4
  store i32 %247, ptr %PC, align 4
  %248 = add i32 %247, 5
  store i32 %248, ptr %NEXT_PC, align 4
  %249 = load i32, ptr %EBP, align 4
  %250 = load i32, ptr %SSBASE, align 4
  %251 = sub i32 %249, 12
  %252 = add i32 %251, %250
  %253 = load ptr, ptr %MEMORY, align 4
  %254 = load float, ptr %XMM0, align 1
  %255 = call noundef ptr @__remill_write_memory_f32(ptr noundef %253, i32 noundef %252, float noundef %254) #4
  store ptr %255, ptr %MEMORY, align 4
  br label %256

256:                                              ; preds = %246
  %257 = load i32, ptr %NEXT_PC, align 4
  store i32 %257, ptr %PC, align 4
  %258 = add i32 %257, 8
  store i32 %258, ptr %NEXT_PC, align 4
  %259 = load i32, ptr %EAX, align 4
  %260 = load i32, ptr %DSBASE, align 4
  %261 = add i32 %259, 260
  %262 = add i32 %261, %260
  %263 = load ptr, ptr %MEMORY, align 4
  %264 = load float, ptr %XMM0, align 1
  %265 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %266 = load float, ptr %265, align 1
  %267 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %268 = load float, ptr %267, align 1
  %269 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %270 = load float, ptr %269, align 1
  %271 = call float @__remill_read_memory_f32(ptr noundef %263, i32 noundef %262) #4
  %272 = fadd float %264, %271
  store float %272, ptr %XMM0, align 1
  %273 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %266, ptr %273, align 1
  %274 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %268, ptr %274, align 1
  %275 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %270, ptr %275, align 1
  store ptr %263, ptr %MEMORY, align 4
  br label %276

276:                                              ; preds = %256
  %277 = load i32, ptr %NEXT_PC, align 4
  store i32 %277, ptr %PC, align 4
  %278 = add i32 %277, 5
  store i32 %278, ptr %NEXT_PC, align 4
  %279 = load i32, ptr %EBP, align 4
  %280 = load i32, ptr %SSBASE, align 4
  %281 = sub i32 %279, 4
  %282 = add i32 %281, %280
  %283 = load ptr, ptr %MEMORY, align 4
  %284 = load float, ptr %XMM0, align 1
  %285 = call noundef ptr @__remill_write_memory_f32(ptr noundef %283, i32 noundef %282, float noundef %284) #4
  store ptr %285, ptr %MEMORY, align 4
  br label %286

286:                                              ; preds = %276
  %287 = load i32, ptr %NEXT_PC, align 4
  store i32 %287, ptr %PC, align 4
  %288 = add i32 %287, 3
  store i32 %288, ptr %NEXT_PC, align 4
  %289 = load i32, ptr %EBP, align 4
  %290 = load i32, ptr %SSBASE, align 4
  %291 = sub i32 %289, 4
  %292 = add i32 %291, %290
  %293 = load i32, ptr %PC, align 4
  %294 = load ptr, ptr %MEMORY, align 4
  %295 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %292, ptr %295, align 16
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %297 = load i16, ptr %296, align 2
  %298 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %297, ptr %298, align 4
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 325, ptr %299, align 2
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %293, ptr %300, align 8
  %301 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %302 = load i16, ptr %301, align 2
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %302, ptr %303, align 4
  %304 = call noundef float @__remill_read_memory_f32(ptr noundef %294, i32 noundef %292) #4
  %305 = bitcast float %304 to i32
  %306 = and i32 %305, 2143289344
  %307 = icmp eq i32 %306, 2139095040
  %308 = and i32 %305, 4194303
  %309 = icmp ne i32 %308, 0
  %310 = and i1 %307, %309
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %312 = load i8, ptr %311, align 1
  %313 = zext i1 %310 to i8
  %314 = or i8 %312, %313
  store i8 %314, ptr %311, align 1
  %315 = fcmp ueq float %304, 0.000000e+00
  br i1 %315, label %322, label %316

316:                                              ; preds = %286
  %317 = call float @llvm.fabs.f32(float %304) #6
  %318 = fcmp oeq float %317, 0x7FF0000000000000
  br i1 %318, label %322, label %319

319:                                              ; preds = %316
  %320 = fcmp olt float %317, 0x3810000000000000
  %321 = zext i1 %320 to i8
  br label %322

322:                                              ; preds = %319, %316, %286
  %323 = phi i8 [ 0, %286 ], [ %321, %319 ], [ 0, %316 ]
  %324 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  %325 = load i8, ptr %324, align 1
  %326 = or i8 %325, %323
  store i8 %326, ptr %324, align 1
  %327 = fpext float %304 to x86_fp80
  br i1 %310, label %328, label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit3

328:                                              ; preds = %322
  %329 = bitcast x86_fp80 %327 to i80
  %330 = trunc i80 %329 to i64
  %331 = and i80 %329, -18446744073709551616
  %332 = or i64 %330, 4611686018427387904
  %333 = zext i64 %332 to i80
  %334 = or disjoint i80 %331, %333
  %335 = bitcast i80 %334 to x86_fp80
  br label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit3

_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit3: ; preds = %328, %322
  %336 = phi x86_fp80 [ %335, %328 ], [ %327, %322 ]
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %338, ptr noundef nonnull align 2 dereferenceable(10) %337, i32 10, i1 false)
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %337, ptr noundef nonnull align 2 dereferenceable(10) %339, i32 10, i1 false)
  %340 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %339, ptr noundef nonnull align 2 dereferenceable(10) %340, i32 10, i1 false)
  %341 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %340, ptr noundef nonnull align 2 dereferenceable(10) %341, i32 10, i1 false)
  %342 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %341, ptr noundef nonnull align 2 dereferenceable(10) %342, i32 10, i1 false)
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %342, ptr noundef nonnull align 2 dereferenceable(10) %343, i32 10, i1 false)
  %344 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %343, ptr noundef nonnull align 2 dereferenceable(10) %344, i32 10, i1 false)
  store x86_fp80 %336, ptr %344, align 2
  %345 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %346 = load i16, ptr %345, align 2
  %347 = add i16 %346, 14336
  %348 = and i16 %347, 14336
  %349 = and i16 %346, -14337
  %350 = or disjoint i16 %348, %349
  store i16 %350, ptr %345, align 2
  store ptr %294, ptr %MEMORY, align 4
  br label %351

351:                                              ; preds = %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit3
  %352 = load i32, ptr %NEXT_PC, align 4
  store i32 %352, ptr %PC, align 4
  %353 = add i32 %352, 3
  store i32 %353, ptr %NEXT_PC, align 4
  %354 = load i32, ptr %ESP, align 4
  %355 = load i32, ptr %SSBASE, align 4
  %356 = add i32 %354, %355
  %357 = load i32, ptr %PC, align 4
  %358 = load ptr, ptr %MEMORY, align 4
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %356, ptr %359, align 16
  %360 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %361 = load i16, ptr %360, align 2
  %362 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %361, ptr %362, align 4
  %363 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 284, ptr %363, align 2
  %364 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %357, ptr %364, align 8
  %365 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %366 = load i16, ptr %365, align 2
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %366, ptr %367, align 4
  %368 = load x86_fp80, ptr %ST0, align 1
  %369 = fcmp ueq x86_fp80 %368, 0xK00000000000000000000
  br i1 %369, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit5, label %370

370:                                              ; preds = %351
  %371 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %368) #6
  %372 = fcmp oeq x86_fp80 %371, 0xK7FFF8000000000000000
  br i1 %372, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit5, label %373

373:                                              ; preds = %370
  %374 = fcmp olt x86_fp80 %371, 0xK00018000000000000000
  %375 = zext i1 %374 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit5

_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit5: ; preds = %373, %370, %351
  %376 = phi i8 [ 0, %351 ], [ %375, %373 ], [ 0, %370 ]
  %377 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %376, ptr %377, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %378 = fptrunc x86_fp80 %368 to double
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %379 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %380 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %381 = load i8, ptr %380, align 1
  %382 = trunc i32 %379 to i8
  %383 = and i8 %382, 1
  %384 = or i8 %383, %381
  store i8 %384, ptr %380, align 1
  %385 = load i8, ptr %377, align 1
  %386 = lshr i8 %382, 1
  %387 = and i8 %386, 1
  %388 = or i8 %387, %385
  store i8 %388, ptr %377, align 1
  %389 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %390 = load i8, ptr %389, align 1
  %391 = lshr i8 %382, 2
  %392 = and i8 %391, 1
  %393 = or i8 %390, %392
  store i8 %393, ptr %389, align 1
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %395 = load i8, ptr %394, align 1
  %396 = lshr i8 %382, 3
  %397 = and i8 %396, 1
  %398 = or i8 %395, %397
  store i8 %398, ptr %394, align 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %400 = load i8, ptr %399, align 1
  %401 = lshr i8 %382, 4
  %402 = and i8 %401, 1
  %403 = or i8 %400, %402
  store i8 %403, ptr %399, align 1
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %405 = load i8, ptr %404, align 1
  %406 = lshr i8 %382, 5
  %407 = and i8 %406, 1
  %408 = or i8 %405, %407
  store i8 %408, ptr %404, align 1
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %410 = load i8, ptr %409, align 1
  %411 = lshr i8 %382, 6
  %412 = and i8 %411, 1
  %413 = or i8 %410, %412
  store i8 %413, ptr %409, align 1
  %414 = call noundef ptr @__remill_write_memory_f64(ptr noundef %358, i32 noundef %356, double noundef %378) #4
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %416 = load x86_fp80, ptr %415, align 2
  %417 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %415, ptr noundef nonnull align 2 dereferenceable(10) %417, i32 10, i1 false)
  %418 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %417, ptr noundef nonnull align 2 dereferenceable(10) %418, i32 10, i1 false)
  %419 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %418, ptr noundef nonnull align 2 dereferenceable(10) %419, i32 10, i1 false)
  %420 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %419, ptr noundef nonnull align 2 dereferenceable(10) %420, i32 10, i1 false)
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %420, ptr noundef nonnull align 2 dereferenceable(10) %421, i32 10, i1 false)
  %422 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %421, ptr noundef nonnull align 2 dereferenceable(10) %422, i32 10, i1 false)
  %423 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %422, ptr noundef nonnull align 2 dereferenceable(10) %423, i32 10, i1 false)
  store x86_fp80 %416, ptr %423, align 2
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %425 = load i16, ptr %424, align 2
  %426 = add i16 %425, 2048
  %427 = and i16 %426, 14336
  %428 = and i16 %425, -14337
  %429 = or disjoint i16 %427, %428
  store i16 %429, ptr %424, align 2
  store ptr %414, ptr %MEMORY, align 4
  br label %430

430:                                              ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit5
  %431 = load i32, ptr %NEXT_PC, align 4
  store i32 %431, ptr %PC, align 4
  %432 = add i32 %431, 5
  store i32 %432, ptr %NEXT_PC, align 4
  %433 = load i32, ptr %NEXT_PC, align 4
  %434 = add i32 %433, 7370033
  %435 = load i32, ptr %NEXT_PC, align 4
  %436 = load ptr, ptr %MEMORY, align 4
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %438 = load i32, ptr %437, align 8
  %439 = add i32 %438, -4
  %440 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %441 = load i32, ptr %440, align 8
  %442 = add i32 %439, %441
  %443 = call noundef ptr @__remill_write_memory_32(ptr noundef %436, i32 noundef %442, i32 noundef %435) #4
  store i32 %439, ptr %437, align 8
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %434, ptr %444, align 8
  store i32 %434, ptr %NEXT_PC, align 4
  store i32 %435, ptr %RETURN_PC, align 4
  store ptr %443, ptr %MEMORY, align 4
  %445 = load ptr, ptr %MEMORY, align 4
  %446 = load i32, ptr %PC, align 4
  %447 = call ptr @sub_b11877(ptr %state, i32 %446, ptr %445)
  %448 = load i32, ptr %RETURN_PC, align 4
  store i32 %448, ptr %NEXT_PC, align 4
  br label %449

449:                                              ; preds = %430
  %450 = load i32, ptr %NEXT_PC, align 4
  store i32 %450, ptr %PC, align 4
  %451 = add i32 %450, 3
  store i32 %451, ptr %NEXT_PC, align 4
  %452 = load i32, ptr %EDI, align 4
  %453 = load i32, ptr %DSBASE, align 4
  %454 = add i32 %452, 48
  %455 = add i32 %454, %453
  %456 = load ptr, ptr %MEMORY, align 4
  %457 = call noundef i32 @__remill_read_memory_32(ptr noundef %456, i32 noundef %455) #4
  store i32 %457, ptr %ECX, align 4
  store ptr %456, ptr %MEMORY, align 4
  br label %458

458:                                              ; preds = %449
  %459 = load i32, ptr %NEXT_PC, align 4
  store i32 %459, ptr %PC, align 4
  %460 = add i32 %459, 3
  store i32 %460, ptr %NEXT_PC, align 4
  %461 = load i32, ptr %ESP, align 4
  %462 = load ptr, ptr %MEMORY, align 4
  %463 = add i32 8, %461
  store i32 %463, ptr %ESP, align 4
  %464 = icmp ult i32 %463, %461
  %465 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %464, i32 noundef %461, i32 noundef 8, i32 noundef %463) #4
  %466 = zext i1 %465 to i8
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %466, ptr %467, align 1
  %468 = trunc i32 %463 to i8
  %469 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %468)
  %470 = and i8 %469, 1
  %471 = xor i8 %470, 1
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %471, ptr %472, align 1
  %473 = xor i32 %463, %461
  %474 = xor i32 %473, 8
  %475 = trunc i32 %474 to i8
  %476 = lshr i8 %475, 4
  %477 = and i8 %476, 1
  %478 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %477, ptr %478, align 1
  %479 = icmp eq i32 %463, 0
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %479, i32 noundef %461, i32 noundef 8, i32 noundef %463) #4
  %481 = zext i1 %480 to i8
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %481, ptr %482, align 1
  %483 = icmp slt i32 %463, 0
  %484 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %483, i32 noundef %461, i32 noundef 8, i32 noundef %463) #4
  %485 = zext i1 %484 to i8
  %486 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %485, ptr %486, align 1
  %487 = lshr i32 %473, 31
  %488 = xor i32 %463, 8
  %489 = lshr i32 %488, 31
  %490 = add nuw nsw i32 %487, %489
  %491 = icmp eq i32 %490, 2
  %492 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %491, i32 noundef %461, i32 noundef 8, i32 noundef %463) #4
  %493 = zext i1 %492 to i8
  %494 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %493, ptr %494, align 1
  store ptr %462, ptr %MEMORY, align 4
  br label %495

495:                                              ; preds = %458
  %496 = load i32, ptr %NEXT_PC, align 4
  store i32 %496, ptr %PC, align 4
  %497 = add i32 %496, 3
  store i32 %497, ptr %NEXT_PC, align 4
  %498 = load i32, ptr %EBP, align 4
  %499 = load i32, ptr %SSBASE, align 4
  %500 = sub i32 %498, 8
  %501 = add i32 %500, %499
  %502 = load i32, ptr %PC, align 4
  %503 = load ptr, ptr %MEMORY, align 4
  %504 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %501, ptr %504, align 16
  %505 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %506 = load i16, ptr %505, align 2
  %507 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %506, ptr %507, align 4
  %508 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %508, align 2
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %502, ptr %509, align 8
  %510 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %511 = load i16, ptr %510, align 2
  %512 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %511, ptr %512, align 4
  %513 = load x86_fp80, ptr %ST0, align 1
  %514 = fcmp ueq x86_fp80 %513, 0xK00000000000000000000
  br i1 %514, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit4, label %515

515:                                              ; preds = %495
  %516 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %513) #6
  %517 = fcmp oeq x86_fp80 %516, 0xK7FFF8000000000000000
  br i1 %517, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit4, label %518

518:                                              ; preds = %515
  %519 = fcmp olt x86_fp80 %516, 0xK00018000000000000000
  %520 = zext i1 %519 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit4

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit4: ; preds = %518, %515, %495
  %521 = phi i8 [ 0, %495 ], [ %520, %518 ], [ 0, %515 ]
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %521, ptr %522, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %523 = fptrunc x86_fp80 %513 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %524 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %525 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %526 = load i8, ptr %525, align 1
  %527 = trunc i32 %524 to i8
  %528 = and i8 %527, 1
  %529 = or i8 %528, %526
  store i8 %529, ptr %525, align 1
  %530 = load i8, ptr %522, align 1
  %531 = lshr i8 %527, 1
  %532 = and i8 %531, 1
  %533 = or i8 %532, %530
  store i8 %533, ptr %522, align 1
  %534 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %535 = load i8, ptr %534, align 1
  %536 = lshr i8 %527, 2
  %537 = and i8 %536, 1
  %538 = or i8 %535, %537
  store i8 %538, ptr %534, align 1
  %539 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %540 = load i8, ptr %539, align 1
  %541 = lshr i8 %527, 3
  %542 = and i8 %541, 1
  %543 = or i8 %540, %542
  store i8 %543, ptr %539, align 1
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %545 = load i8, ptr %544, align 1
  %546 = lshr i8 %527, 4
  %547 = and i8 %546, 1
  %548 = or i8 %545, %547
  store i8 %548, ptr %544, align 1
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %550 = load i8, ptr %549, align 1
  %551 = lshr i8 %527, 5
  %552 = and i8 %551, 1
  %553 = or i8 %550, %552
  store i8 %553, ptr %549, align 1
  %554 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %555 = load i8, ptr %554, align 1
  %556 = lshr i8 %527, 6
  %557 = and i8 %556, 1
  %558 = or i8 %555, %557
  store i8 %558, ptr %554, align 1
  %559 = call noundef ptr @__remill_write_memory_f32(ptr noundef %503, i32 noundef %501, float noundef %523) #4
  %560 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %561 = load x86_fp80, ptr %560, align 2
  %562 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %560, ptr noundef nonnull align 2 dereferenceable(10) %562, i32 10, i1 false)
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %562, ptr noundef nonnull align 2 dereferenceable(10) %563, i32 10, i1 false)
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %563, ptr noundef nonnull align 2 dereferenceable(10) %564, i32 10, i1 false)
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %564, ptr noundef nonnull align 2 dereferenceable(10) %565, i32 10, i1 false)
  %566 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %565, ptr noundef nonnull align 2 dereferenceable(10) %566, i32 10, i1 false)
  %567 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %566, ptr noundef nonnull align 2 dereferenceable(10) %567, i32 10, i1 false)
  %568 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %567, ptr noundef nonnull align 2 dereferenceable(10) %568, i32 10, i1 false)
  store x86_fp80 %561, ptr %568, align 2
  %569 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %570 = load i16, ptr %569, align 2
  %571 = add i16 %570, 2048
  %572 = and i16 %571, 14336
  %573 = and i16 %570, -14337
  %574 = or disjoint i16 %572, %573
  store i16 %574, ptr %569, align 2
  store ptr %559, ptr %MEMORY, align 4
  br label %575

575:                                              ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit4
  %576 = load i32, ptr %NEXT_PC, align 4
  store i32 %576, ptr %PC, align 4
  %577 = add i32 %576, 3
  store i32 %577, ptr %NEXT_PC, align 4
  %578 = load i32, ptr %EBP, align 4
  %579 = load i32, ptr %SSBASE, align 4
  %580 = sub i32 %578, 8
  %581 = add i32 %580, %579
  %582 = load i32, ptr %PC, align 4
  %583 = load ptr, ptr %MEMORY, align 4
  %584 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %581, ptr %584, align 16
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %586 = load i16, ptr %585, align 2
  %587 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %586, ptr %587, align 4
  %588 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 325, ptr %588, align 2
  %589 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %582, ptr %589, align 8
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %591 = load i16, ptr %590, align 2
  %592 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %591, ptr %592, align 4
  %593 = call noundef float @__remill_read_memory_f32(ptr noundef %583, i32 noundef %581) #4
  %594 = bitcast float %593 to i32
  %595 = and i32 %594, 2143289344
  %596 = icmp eq i32 %595, 2139095040
  %597 = and i32 %594, 4194303
  %598 = icmp ne i32 %597, 0
  %599 = and i1 %596, %598
  %600 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %601 = load i8, ptr %600, align 1
  %602 = zext i1 %599 to i8
  %603 = or i8 %601, %602
  store i8 %603, ptr %600, align 1
  %604 = fcmp ueq float %593, 0.000000e+00
  br i1 %604, label %611, label %605

605:                                              ; preds = %575
  %606 = call float @llvm.fabs.f32(float %593) #6
  %607 = fcmp oeq float %606, 0x7FF0000000000000
  br i1 %607, label %611, label %608

608:                                              ; preds = %605
  %609 = fcmp olt float %606, 0x3810000000000000
  %610 = zext i1 %609 to i8
  br label %611

611:                                              ; preds = %608, %605, %575
  %612 = phi i8 [ 0, %575 ], [ %610, %608 ], [ 0, %605 ]
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  %614 = load i8, ptr %613, align 1
  %615 = or i8 %614, %612
  store i8 %615, ptr %613, align 1
  %616 = fpext float %593 to x86_fp80
  br i1 %599, label %617, label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit2

617:                                              ; preds = %611
  %618 = bitcast x86_fp80 %616 to i80
  %619 = trunc i80 %618 to i64
  %620 = and i80 %618, -18446744073709551616
  %621 = or i64 %619, 4611686018427387904
  %622 = zext i64 %621 to i80
  %623 = or disjoint i80 %620, %622
  %624 = bitcast i80 %623 to x86_fp80
  br label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit2

_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit2: ; preds = %617, %611
  %625 = phi x86_fp80 [ %624, %617 ], [ %616, %611 ]
  %626 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  %627 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %627, ptr noundef nonnull align 2 dereferenceable(10) %626, i32 10, i1 false)
  %628 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %626, ptr noundef nonnull align 2 dereferenceable(10) %628, i32 10, i1 false)
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %628, ptr noundef nonnull align 2 dereferenceable(10) %629, i32 10, i1 false)
  %630 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %629, ptr noundef nonnull align 2 dereferenceable(10) %630, i32 10, i1 false)
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %630, ptr noundef nonnull align 2 dereferenceable(10) %631, i32 10, i1 false)
  %632 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %631, ptr noundef nonnull align 2 dereferenceable(10) %632, i32 10, i1 false)
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %632, ptr noundef nonnull align 2 dereferenceable(10) %633, i32 10, i1 false)
  store x86_fp80 %625, ptr %633, align 2
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %635 = load i16, ptr %634, align 2
  %636 = add i16 %635, 14336
  %637 = and i16 %636, 14336
  %638 = and i16 %635, -14337
  %639 = or disjoint i16 %637, %638
  store i16 %639, ptr %634, align 2
  store ptr %583, ptr %MEMORY, align 4
  br label %640

640:                                              ; preds = %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit2
  %641 = load i32, ptr %NEXT_PC, align 4
  store i32 %641, ptr %PC, align 4
  %642 = add i32 %641, 3
  store i32 %642, ptr %NEXT_PC, align 4
  %643 = load i32, ptr %EBP, align 4
  %644 = load i32, ptr %SSBASE, align 4
  %645 = sub i32 %643, 8
  %646 = add i32 %645, %644
  %647 = load i32, ptr %PC, align 4
  %648 = load ptr, ptr %MEMORY, align 4
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %646, ptr %649, align 16
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %651 = load i16, ptr %650, align 2
  %652 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %651, ptr %652, align 4
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %653, align 2
  %654 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %647, ptr %654, align 8
  %655 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %656 = load i16, ptr %655, align 2
  %657 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %656, ptr %657, align 4
  %658 = load x86_fp80, ptr %ST0, align 1
  %659 = fcmp ueq x86_fp80 %658, 0xK00000000000000000000
  br i1 %659, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %660

660:                                              ; preds = %640
  %661 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %658) #6
  %662 = fcmp oeq x86_fp80 %661, 0xK7FFF8000000000000000
  br i1 %662, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %663

663:                                              ; preds = %660
  %664 = fcmp olt x86_fp80 %661, 0xK00018000000000000000
  %665 = zext i1 %664 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit: ; preds = %663, %660, %640
  %666 = phi i8 [ 0, %640 ], [ %665, %663 ], [ 0, %660 ]
  %667 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %666, ptr %667, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %668 = fptrunc x86_fp80 %658 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %669 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %670 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %671 = load i8, ptr %670, align 1
  %672 = trunc i32 %669 to i8
  %673 = and i8 %672, 1
  %674 = or i8 %673, %671
  store i8 %674, ptr %670, align 1
  %675 = load i8, ptr %667, align 1
  %676 = lshr i8 %672, 1
  %677 = and i8 %676, 1
  %678 = or i8 %677, %675
  store i8 %678, ptr %667, align 1
  %679 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %680 = load i8, ptr %679, align 1
  %681 = lshr i8 %672, 2
  %682 = and i8 %681, 1
  %683 = or i8 %680, %682
  store i8 %683, ptr %679, align 1
  %684 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %685 = load i8, ptr %684, align 1
  %686 = lshr i8 %672, 3
  %687 = and i8 %686, 1
  %688 = or i8 %685, %687
  store i8 %688, ptr %684, align 1
  %689 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %690 = load i8, ptr %689, align 1
  %691 = lshr i8 %672, 4
  %692 = and i8 %691, 1
  %693 = or i8 %690, %692
  store i8 %693, ptr %689, align 1
  %694 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %695 = load i8, ptr %694, align 1
  %696 = lshr i8 %672, 5
  %697 = and i8 %696, 1
  %698 = or i8 %695, %697
  store i8 %698, ptr %694, align 1
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %700 = load i8, ptr %699, align 1
  %701 = lshr i8 %672, 6
  %702 = and i8 %701, 1
  %703 = or i8 %700, %702
  store i8 %703, ptr %699, align 1
  %704 = call noundef ptr @__remill_write_memory_f32(ptr noundef %648, i32 noundef %646, float noundef %668) #4
  %705 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %706 = load x86_fp80, ptr %705, align 2
  %707 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %705, ptr noundef nonnull align 2 dereferenceable(10) %707, i32 10, i1 false)
  %708 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %707, ptr noundef nonnull align 2 dereferenceable(10) %708, i32 10, i1 false)
  %709 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %708, ptr noundef nonnull align 2 dereferenceable(10) %709, i32 10, i1 false)
  %710 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %709, ptr noundef nonnull align 2 dereferenceable(10) %710, i32 10, i1 false)
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %710, ptr noundef nonnull align 2 dereferenceable(10) %711, i32 10, i1 false)
  %712 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %711, ptr noundef nonnull align 2 dereferenceable(10) %712, i32 10, i1 false)
  %713 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %712, ptr noundef nonnull align 2 dereferenceable(10) %713, i32 10, i1 false)
  store x86_fp80 %706, ptr %713, align 2
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %715 = load i16, ptr %714, align 2
  %716 = add i16 %715, 2048
  %717 = and i16 %716, 14336
  %718 = and i16 %715, -14337
  %719 = or disjoint i16 %717, %718
  store i16 %719, ptr %714, align 2
  store ptr %704, ptr %MEMORY, align 4
  br label %720

720:                                              ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 5
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load i32, ptr %EBP, align 4
  %724 = load i32, ptr %SSBASE, align 4
  %725 = sub i32 %723, 8
  %726 = add i32 %725, %724
  %727 = load ptr, ptr %MEMORY, align 4
  %728 = call float @__remill_read_memory_f32(ptr noundef %727, i32 noundef %726) #4
  %729 = call noundef float @llvm.trunc.f32(float %728)
  %730 = call noundef float @llvm.fabs.f32(float %729)
  %731 = fcmp ogt float %730, 0x41E0000000000000
  %732 = fptosi float %729 to i32
  %733 = select i1 %731, i32 -2147483648, i32 %732
  store i32 %733, ptr %EAX, align 4
  store ptr %727, ptr %MEMORY, align 4
  br label %734

734:                                              ; preds = %720
  %735 = load i32, ptr %NEXT_PC, align 4
  store i32 %735, ptr %PC, align 4
  %736 = add i32 %735, 2
  store i32 %736, ptr %NEXT_PC, align 4
  %737 = load i32, ptr %EAX, align 4
  %738 = load i32, ptr %ECX, align 4
  %739 = load ptr, ptr %MEMORY, align 4
  %740 = sub i32 %737, %738
  %741 = icmp ult i32 %737, %738
  %742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %741, i32 noundef %737, i32 noundef %738, i32 noundef %740) #4
  %743 = zext i1 %742 to i8
  %744 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %743, ptr %744, align 1
  %745 = trunc i32 %740 to i8
  %746 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %745)
  %747 = and i8 %746, 1
  %748 = xor i8 %747, 1
  %749 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %748, ptr %749, align 1
  %750 = xor i32 %740, %737
  %751 = xor i32 %750, %738
  %752 = trunc i32 %751 to i8
  %753 = lshr i8 %752, 4
  %754 = and i8 %753, 1
  %755 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %754, ptr %755, align 1
  %756 = icmp eq i32 %737, %738
  %757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %756, i32 noundef %737, i32 noundef %738, i32 noundef %740) #4
  %758 = zext i1 %757 to i8
  %759 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %758, ptr %759, align 1
  %760 = icmp slt i32 %740, 0
  %761 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %760, i32 noundef %737, i32 noundef %738, i32 noundef %740) #4
  %762 = zext i1 %761 to i8
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %762, ptr %763, align 1
  %764 = xor i32 %738, %737
  %765 = lshr i32 %764, 31
  %766 = lshr i32 %750, 31
  %767 = add nuw nsw i32 %766, %765
  %768 = icmp eq i32 %767, 2
  %769 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %768, i32 noundef %737, i32 noundef %738, i32 noundef %740) #4
  %770 = zext i1 %769 to i8
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %770, ptr %771, align 1
  store ptr %739, ptr %MEMORY, align 4
  br label %772

772:                                              ; preds = %734
  %773 = load i32, ptr %NEXT_PC, align 4
  store i32 %773, ptr %PC, align 4
  %774 = add i32 %773, 2
  store i32 %774, ptr %NEXT_PC, align 4
  %775 = load i32, ptr %NEXT_PC, align 4
  %776 = add i32 %775, 75
  %777 = load i32, ptr %NEXT_PC, align 4
  %778 = load ptr, ptr %MEMORY, align 4
  %779 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %780 = load i8, ptr %779, align 1
  %781 = icmp ne i8 %780, 0
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %783 = load i8, ptr %782, align 1
  %784 = icmp ne i8 %783, 0
  %785 = xor i1 %781, %784
  %786 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %785) #5
  %787 = zext i1 %786 to i8
  store i8 %787, ptr %BRANCH_TAKEN, align 1
  %788 = select i1 %786, i32 %776, i32 %777
  store i32 %788, ptr %NEXT_PC, align 4
  store ptr %778, ptr %MEMORY, align 4
  %789 = load i8, ptr %BRANCH_TAKEN, align 1
  %790 = icmp eq i8 %789, 1
  br i1 %790, label %791, label %803

791:                                              ; preds = %772
  %792 = load i32, ptr %NEXT_PC, align 4
  store i32 %792, ptr %PC, align 4
  %793 = add i32 %792, 1
  store i32 %793, ptr %NEXT_PC, align 4
  %794 = load i32, ptr %EAX, align 4
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %797 = load i32, ptr %796, align 8
  %798 = add i32 %797, -4
  %799 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %800 = load i32, ptr %799, align 8
  %801 = add i32 %798, %800
  %802 = call noundef ptr @__remill_write_memory_32(ptr noundef %795, i32 noundef %801, i32 noundef %794) #4
  store i32 %798, ptr %796, align 8
  store ptr %802, ptr %MEMORY, align 4
  br label %1567

803:                                              ; preds = %772
  %804 = load i32, ptr %NEXT_PC, align 4
  store i32 %804, ptr %PC, align 4
  %805 = add i32 %804, 4
  store i32 %805, ptr %NEXT_PC, align 4
  %806 = load i32, ptr %EDI, align 4
  %807 = load i32, ptr %DSBASE, align 4
  %808 = add i32 %806, 52
  %809 = add i32 %808, %807
  %810 = load ptr, ptr %MEMORY, align 4
  %811 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %810, i32 noundef %809) #4
  %812 = zext i8 %811 to i32
  %813 = zext i8 %811 to i32
  %814 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %812, i32 noundef 0, i32 noundef %813) #4
  %815 = zext i1 %814 to i8
  %816 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %815, ptr %816, align 1
  %817 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %811)
  %818 = and i8 %817, 1
  %819 = xor i8 %818, 1
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %819, ptr %820, align 1
  %821 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %821, align 1
  %822 = icmp eq i8 %811, 0
  %823 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %822, i32 noundef %812, i32 noundef 0, i32 noundef %813) #4
  %824 = zext i1 %823 to i8
  %825 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %824, ptr %825, align 1
  %826 = icmp slt i8 %811, 0
  %827 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %826, i32 noundef %812, i32 noundef 0, i32 noundef %813) #4
  %828 = zext i1 %827 to i8
  %829 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %828, ptr %829, align 1
  %830 = lshr i8 %811, 7
  %831 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %812, i32 noundef 0, i32 noundef %813) #4
  %832 = zext i1 %831 to i8
  %833 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %832, ptr %833, align 1
  store ptr %810, ptr %MEMORY, align 4
  br label %834

834:                                              ; preds = %803
  %835 = load i32, ptr %NEXT_PC, align 4
  store i32 %835, ptr %PC, align 4
  %836 = add i32 %835, 2
  store i32 %836, ptr %NEXT_PC, align 4
  %837 = load i32, ptr %NEXT_PC, align 4
  %838 = add i32 %837, 13
  %839 = load i32, ptr %NEXT_PC, align 4
  %840 = load ptr, ptr %MEMORY, align 4
  %841 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %842 = load i8, ptr %841, align 1
  %843 = icmp ne i8 %842, 0
  %844 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %843) #5
  %845 = zext i1 %844 to i8
  store i8 %845, ptr %BRANCH_TAKEN, align 1
  %846 = select i1 %844, i32 %838, i32 %839
  store i32 %846, ptr %NEXT_PC, align 4
  store ptr %840, ptr %MEMORY, align 4
  %847 = load i8, ptr %BRANCH_TAKEN, align 1
  %848 = icmp eq i8 %847, 1
  br i1 %848, label %849, label %914

849:                                              ; preds = %834
  %850 = load i32, ptr %NEXT_PC, align 4
  store i32 %850, ptr %PC, align 4
  %851 = add i32 %850, 3
  store i32 %851, ptr %NEXT_PC, align 4
  %852 = load i32, ptr %EBP, align 4
  %853 = load i32, ptr %SSBASE, align 4
  %854 = sub i32 %852, 12
  %855 = add i32 %854, %853
  %856 = load i32, ptr %PC, align 4
  %857 = load ptr, ptr %MEMORY, align 4
  %858 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %855, ptr %858, align 16
  %859 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %860 = load i16, ptr %859, align 2
  %861 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %860, ptr %861, align 4
  %862 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 325, ptr %862, align 2
  %863 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %856, ptr %863, align 8
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %865 = load i16, ptr %864, align 2
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %865, ptr %866, align 4
  %867 = call noundef float @__remill_read_memory_f32(ptr noundef %857, i32 noundef %855) #4
  %868 = bitcast float %867 to i32
  %869 = and i32 %868, 2143289344
  %870 = icmp eq i32 %869, 2139095040
  %871 = and i32 %868, 4194303
  %872 = icmp ne i32 %871, 0
  %873 = and i1 %870, %872
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %875 = load i8, ptr %874, align 1
  %876 = zext i1 %873 to i8
  %877 = or i8 %875, %876
  store i8 %877, ptr %874, align 1
  %878 = fcmp ueq float %867, 0.000000e+00
  br i1 %878, label %885, label %879

879:                                              ; preds = %849
  %880 = call float @llvm.fabs.f32(float %867) #6
  %881 = fcmp oeq float %880, 0x7FF0000000000000
  br i1 %881, label %885, label %882

882:                                              ; preds = %879
  %883 = fcmp olt float %880, 0x3810000000000000
  %884 = zext i1 %883 to i8
  br label %885

885:                                              ; preds = %882, %879, %849
  %886 = phi i8 [ 0, %849 ], [ %884, %882 ], [ 0, %879 ]
  %887 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  %888 = load i8, ptr %887, align 1
  %889 = or i8 %888, %886
  store i8 %889, ptr %887, align 1
  %890 = fpext float %867 to x86_fp80
  br i1 %873, label %891, label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit

891:                                              ; preds = %885
  %892 = bitcast x86_fp80 %890 to i80
  %893 = trunc i80 %892 to i64
  %894 = and i80 %892, -18446744073709551616
  %895 = or i64 %893, 4611686018427387904
  %896 = zext i64 %895 to i80
  %897 = or disjoint i80 %894, %896
  %898 = bitcast i80 %897 to x86_fp80
  br label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit

_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit: ; preds = %891, %885
  %899 = phi x86_fp80 [ %898, %891 ], [ %890, %885 ]
  %900 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  %901 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %901, ptr noundef nonnull align 2 dereferenceable(10) %900, i32 10, i1 false)
  %902 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %900, ptr noundef nonnull align 2 dereferenceable(10) %902, i32 10, i1 false)
  %903 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %902, ptr noundef nonnull align 2 dereferenceable(10) %903, i32 10, i1 false)
  %904 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %903, ptr noundef nonnull align 2 dereferenceable(10) %904, i32 10, i1 false)
  %905 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %904, ptr noundef nonnull align 2 dereferenceable(10) %905, i32 10, i1 false)
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %905, ptr noundef nonnull align 2 dereferenceable(10) %906, i32 10, i1 false)
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %906, ptr noundef nonnull align 2 dereferenceable(10) %907, i32 10, i1 false)
  store x86_fp80 %899, ptr %907, align 2
  %908 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %909 = load i16, ptr %908, align 2
  %910 = add i16 %909, 14336
  %911 = and i16 %910, 14336
  %912 = and i16 %909, -14337
  %913 = or disjoint i16 %911, %912
  store i16 %913, ptr %908, align 2
  store ptr %857, ptr %MEMORY, align 4
  br label %993

914:                                              ; preds = %834
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 2
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load i32, ptr %ESI, align 4
  %918 = load ptr, ptr %MEMORY, align 4
  store i32 %917, ptr %ECX, align 4
  store ptr %918, ptr %MEMORY, align 4
  br label %919

919:                                              ; preds = %914
  %920 = load i32, ptr %NEXT_PC, align 4
  store i32 %920, ptr %PC, align 4
  %921 = add i32 %920, 5
  store i32 %921, ptr %NEXT_PC, align 4
  %922 = load i32, ptr %NEXT_PC, align 4
  %923 = add i32 %922, 4357
  %924 = load i32, ptr %NEXT_PC, align 4
  %925 = load ptr, ptr %MEMORY, align 4
  %926 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %927 = load i32, ptr %926, align 8
  %928 = add i32 %927, -4
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %930 = load i32, ptr %929, align 8
  %931 = add i32 %928, %930
  %932 = call noundef ptr @__remill_write_memory_32(ptr noundef %925, i32 noundef %931, i32 noundef %924) #4
  store i32 %928, ptr %926, align 8
  %933 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %923, ptr %933, align 8
  store i32 %923, ptr %NEXT_PC, align 4
  store i32 %924, ptr %RETURN_PC, align 4
  store ptr %932, ptr %MEMORY, align 4
  %934 = load ptr, ptr %MEMORY, align 4
  %935 = load i32, ptr %PC, align 4
  %936 = call ptr @sub_40b470(ptr %state, i32 %935, ptr %934)
  %937 = load i32, ptr %RETURN_PC, align 4
  store i32 %937, ptr %NEXT_PC, align 4
  br label %938

938:                                              ; preds = %919
  %939 = load i32, ptr %NEXT_PC, align 4
  store i32 %939, ptr %PC, align 4
  %940 = add i32 %939, 1
  store i32 %940, ptr %NEXT_PC, align 4
  %941 = load ptr, ptr %MEMORY, align 4
  %942 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %943 = load i32, ptr %942, align 8
  %944 = add i32 %943, 4
  store i32 %944, ptr %942, align 8
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %946 = load i32, ptr %945, align 8
  %947 = add i32 %946, %943
  %948 = call noundef i32 @__remill_read_memory_32(ptr noundef %941, i32 noundef %947) #4
  store i32 %948, ptr %EDI, align 4
  store ptr %941, ptr %MEMORY, align 4
  br label %949

949:                                              ; preds = %938
  %950 = load i32, ptr %NEXT_PC, align 4
  store i32 %950, ptr %PC, align 4
  %951 = add i32 %950, 1
  store i32 %951, ptr %NEXT_PC, align 4
  %952 = load ptr, ptr %MEMORY, align 4
  %953 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %954 = load i32, ptr %953, align 8
  %955 = add i32 %954, 4
  store i32 %955, ptr %953, align 8
  %956 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %957 = load i32, ptr %956, align 8
  %958 = add i32 %957, %954
  %959 = call noundef i32 @__remill_read_memory_32(ptr noundef %952, i32 noundef %958) #4
  store i32 %959, ptr %ESI, align 4
  store ptr %952, ptr %MEMORY, align 4
  br label %960

960:                                              ; preds = %949
  %961 = load i32, ptr %NEXT_PC, align 4
  store i32 %961, ptr %PC, align 4
  %962 = add i32 %961, 2
  store i32 %962, ptr %NEXT_PC, align 4
  %963 = load i32, ptr %EBP, align 4
  %964 = load ptr, ptr %MEMORY, align 4
  store i32 %963, ptr %ESP, align 4
  store ptr %964, ptr %MEMORY, align 4
  br label %965

965:                                              ; preds = %960
  %966 = load i32, ptr %NEXT_PC, align 4
  store i32 %966, ptr %PC, align 4
  %967 = add i32 %966, 1
  store i32 %967, ptr %NEXT_PC, align 4
  %968 = load ptr, ptr %MEMORY, align 4
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %970 = load i32, ptr %969, align 8
  %971 = add i32 %970, 4
  store i32 %971, ptr %969, align 8
  %972 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %973 = load i32, ptr %972, align 8
  %974 = add i32 %973, %970
  %975 = call noundef i32 @__remill_read_memory_32(ptr noundef %968, i32 noundef %974) #4
  store i32 %975, ptr %EBP, align 4
  store ptr %968, ptr %MEMORY, align 4
  br label %976

976:                                              ; preds = %965
  %977 = load i32, ptr %NEXT_PC, align 4
  store i32 %977, ptr %PC, align 4
  %978 = add i32 %977, 1
  store i32 %978, ptr %NEXT_PC, align 4
  %979 = load ptr, ptr %MEMORY, align 4
  %980 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %981 = load i32, ptr %980, align 8
  %982 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %983 = load i32, ptr %982, align 8
  %984 = add i32 %983, %981
  %985 = call noundef i32 @__remill_read_memory_32(ptr noundef %979, i32 noundef %984) #4
  %986 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %985, ptr %986, align 8
  store i32 %985, ptr %NEXT_PC, align 4
  %987 = load i32, ptr %980, align 8
  %988 = add i32 %987, 4
  store i32 %988, ptr %980, align 8
  store ptr %979, ptr %MEMORY, align 4
  %989 = load i32, ptr %NEXT_PC, align 4
  store i32 %989, ptr %PC, align 4
  %990 = load ptr, ptr %MEMORY, align 4
  %991 = load i32, ptr %PC, align 4
  %992 = tail call ptr @__remill_function_return(ptr %state, i32 %991, ptr %990)
  ret ptr %992

993:                                              ; preds = %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit
  %994 = load i32, ptr %NEXT_PC, align 4
  store i32 %994, ptr %PC, align 4
  %995 = add i32 %994, 3
  store i32 %995, ptr %NEXT_PC, align 4
  %996 = load i32, ptr %ECX, align 4
  %997 = sub i32 %996, 1
  %998 = load ptr, ptr %MEMORY, align 4
  store i32 %997, ptr %EDI, align 4
  store ptr %998, ptr %MEMORY, align 4
  br label %999

999:                                              ; preds = %993
  %1000 = load i32, ptr %NEXT_PC, align 4
  store i32 %1000, ptr %PC, align 4
  %1001 = add i32 %1000, 3
  store i32 %1001, ptr %NEXT_PC, align 4
  %1002 = load i32, ptr %ESP, align 4
  %1003 = load ptr, ptr %MEMORY, align 4
  %1004 = sub i32 %1002, 8
  store i32 %1004, ptr %ESP, align 4
  %1005 = icmp ult i32 %1002, 8
  %1006 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1005, i32 noundef %1002, i32 noundef 8, i32 noundef %1004) #4
  %1007 = zext i1 %1006 to i8
  %1008 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1007, ptr %1008, align 1
  %1009 = trunc i32 %1004 to i8
  %1010 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1009)
  %1011 = and i8 %1010, 1
  %1012 = xor i8 %1011, 1
  %1013 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1012, ptr %1013, align 1
  %1014 = xor i32 %1004, %1002
  %1015 = xor i32 %1014, 8
  %1016 = trunc i32 %1015 to i8
  %1017 = lshr i8 %1016, 4
  %1018 = and i8 %1017, 1
  %1019 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1018, ptr %1019, align 1
  %1020 = icmp eq i32 %1002, 8
  %1021 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1020, i32 noundef %1002, i32 noundef 8, i32 noundef %1004) #4
  %1022 = zext i1 %1021 to i8
  %1023 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1022, ptr %1023, align 1
  %1024 = icmp slt i32 %1004, 0
  %1025 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1024, i32 noundef %1002, i32 noundef 8, i32 noundef %1004) #4
  %1026 = zext i1 %1025 to i8
  %1027 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1026, ptr %1027, align 1
  %1028 = xor i32 8, %1002
  %1029 = lshr i32 %1028, 31
  %1030 = lshr i32 %1014, 31
  %1031 = add nuw nsw i32 %1030, %1029
  %1032 = icmp eq i32 %1031, 2
  %1033 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1032, i32 noundef %1002, i32 noundef 8, i32 noundef %1004) #4
  %1034 = zext i1 %1033 to i8
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1034, ptr %1035, align 1
  store ptr %1003, ptr %MEMORY, align 4
  br label %1036

1036:                                             ; preds = %999
  %1037 = load i32, ptr %NEXT_PC, align 4
  store i32 %1037, ptr %PC, align 4
  %1038 = add i32 %1037, 3
  store i32 %1038, ptr %NEXT_PC, align 4
  %1039 = load i32, ptr %ESP, align 4
  %1040 = load i32, ptr %SSBASE, align 4
  %1041 = add i32 %1039, %1040
  %1042 = load i32, ptr %PC, align 4
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %1041, ptr %1044, align 16
  %1045 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %1046 = load i16, ptr %1045, align 2
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %1046, ptr %1047, align 4
  %1048 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 284, ptr %1048, align 2
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %1042, ptr %1049, align 8
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %1051 = load i16, ptr %1050, align 2
  %1052 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %1051, ptr %1052, align 4
  %1053 = load x86_fp80, ptr %ST0, align 1
  %1054 = fcmp ueq x86_fp80 %1053, 0xK00000000000000000000
  br i1 %1054, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %1055

1055:                                             ; preds = %1036
  %1056 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %1053) #6
  %1057 = fcmp oeq x86_fp80 %1056, 0xK7FFF8000000000000000
  br i1 %1057, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %1058

1058:                                             ; preds = %1055
  %1059 = fcmp olt x86_fp80 %1056, 0xK00018000000000000000
  %1060 = zext i1 %1059 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit

_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit: ; preds = %1058, %1055, %1036
  %1061 = phi i8 [ 0, %1036 ], [ %1060, %1058 ], [ 0, %1055 ]
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %1061, ptr %1062, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1063 = fptrunc x86_fp80 %1053 to double
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1064 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %1066 = load i8, ptr %1065, align 1
  %1067 = trunc i32 %1064 to i8
  %1068 = and i8 %1067, 1
  %1069 = or i8 %1068, %1066
  store i8 %1069, ptr %1065, align 1
  %1070 = load i8, ptr %1062, align 1
  %1071 = lshr i8 %1067, 1
  %1072 = and i8 %1071, 1
  %1073 = or i8 %1072, %1070
  store i8 %1073, ptr %1062, align 1
  %1074 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %1075 = load i8, ptr %1074, align 1
  %1076 = lshr i8 %1067, 2
  %1077 = and i8 %1076, 1
  %1078 = or i8 %1075, %1077
  store i8 %1078, ptr %1074, align 1
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %1080 = load i8, ptr %1079, align 1
  %1081 = lshr i8 %1067, 3
  %1082 = and i8 %1081, 1
  %1083 = or i8 %1080, %1082
  store i8 %1083, ptr %1079, align 1
  %1084 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %1085 = load i8, ptr %1084, align 1
  %1086 = lshr i8 %1067, 4
  %1087 = and i8 %1086, 1
  %1088 = or i8 %1085, %1087
  store i8 %1088, ptr %1084, align 1
  %1089 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %1090 = load i8, ptr %1089, align 1
  %1091 = lshr i8 %1067, 5
  %1092 = and i8 %1091, 1
  %1093 = or i8 %1090, %1092
  store i8 %1093, ptr %1089, align 1
  %1094 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %1095 = load i8, ptr %1094, align 1
  %1096 = lshr i8 %1067, 6
  %1097 = and i8 %1096, 1
  %1098 = or i8 %1095, %1097
  store i8 %1098, ptr %1094, align 1
  %1099 = call noundef ptr @__remill_write_memory_f64(ptr noundef %1043, i32 noundef %1041, double noundef %1063) #4
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %1101 = load x86_fp80, ptr %1100, align 2
  %1102 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1100, ptr noundef nonnull align 2 dereferenceable(10) %1102, i32 10, i1 false)
  %1103 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1102, ptr noundef nonnull align 2 dereferenceable(10) %1103, i32 10, i1 false)
  %1104 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1103, ptr noundef nonnull align 2 dereferenceable(10) %1104, i32 10, i1 false)
  %1105 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1104, ptr noundef nonnull align 2 dereferenceable(10) %1105, i32 10, i1 false)
  %1106 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1105, ptr noundef nonnull align 2 dereferenceable(10) %1106, i32 10, i1 false)
  %1107 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1106, ptr noundef nonnull align 2 dereferenceable(10) %1107, i32 10, i1 false)
  %1108 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1107, ptr noundef nonnull align 2 dereferenceable(10) %1108, i32 10, i1 false)
  store x86_fp80 %1101, ptr %1108, align 2
  %1109 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %1110 = load i16, ptr %1109, align 2
  %1111 = add i16 %1110, 2048
  %1112 = and i16 %1111, 14336
  %1113 = and i16 %1110, -14337
  %1114 = or disjoint i16 %1112, %1113
  store i16 %1114, ptr %1109, align 2
  store ptr %1099, ptr %MEMORY, align 4
  br label %1115

1115:                                             ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIdEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit
  %1116 = load i32, ptr %NEXT_PC, align 4
  store i32 %1116, ptr %PC, align 4
  %1117 = add i32 %1116, 5
  store i32 %1117, ptr %NEXT_PC, align 4
  %1118 = load i32, ptr %NEXT_PC, align 4
  %1119 = add i32 %1118, 7369973
  %1120 = load i32, ptr %NEXT_PC, align 4
  %1121 = load ptr, ptr %MEMORY, align 4
  %1122 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1123 = load i32, ptr %1122, align 8
  %1124 = add i32 %1123, -4
  %1125 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1126 = load i32, ptr %1125, align 8
  %1127 = add i32 %1124, %1126
  %1128 = call noundef ptr @__remill_write_memory_32(ptr noundef %1121, i32 noundef %1127, i32 noundef %1120) #4
  store i32 %1124, ptr %1122, align 8
  %1129 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1119, ptr %1129, align 8
  store i32 %1119, ptr %NEXT_PC, align 4
  store i32 %1120, ptr %RETURN_PC, align 4
  store ptr %1128, ptr %MEMORY, align 4
  %1130 = load ptr, ptr %MEMORY, align 4
  %1131 = load i32, ptr %PC, align 4
  %1132 = call ptr @sub_b11877(ptr %state, i32 %1131, ptr %1130)
  %1133 = load i32, ptr %RETURN_PC, align 4
  store i32 %1133, ptr %NEXT_PC, align 4
  br label %1134

1134:                                             ; preds = %1115
  %1135 = load i32, ptr %NEXT_PC, align 4
  store i32 %1135, ptr %PC, align 4
  %1136 = add i32 %1135, 3
  store i32 %1136, ptr %NEXT_PC, align 4
  %1137 = load i32, ptr %EBP, align 4
  %1138 = load i32, ptr %SSBASE, align 4
  %1139 = sub i32 %1137, 12
  %1140 = add i32 %1139, %1138
  %1141 = load i32, ptr %PC, align 4
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %1140, ptr %1143, align 16
  %1144 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %1145 = load i16, ptr %1144, align 2
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %1145, ptr %1146, align 4
  %1147 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %1147, align 2
  %1148 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %1141, ptr %1148, align 8
  %1149 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %1150 = load i16, ptr %1149, align 2
  %1151 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %1150, ptr %1151, align 4
  %1152 = load x86_fp80, ptr %ST0, align 1
  %1153 = fcmp ueq x86_fp80 %1152, 0xK00000000000000000000
  br i1 %1153, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit6, label %1154

1154:                                             ; preds = %1134
  %1155 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %1152) #6
  %1156 = fcmp oeq x86_fp80 %1155, 0xK7FFF8000000000000000
  br i1 %1156, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit6, label %1157

1157:                                             ; preds = %1154
  %1158 = fcmp olt x86_fp80 %1155, 0xK00018000000000000000
  %1159 = zext i1 %1158 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit6

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit6: ; preds = %1157, %1154, %1134
  %1160 = phi i8 [ 0, %1134 ], [ %1159, %1157 ], [ 0, %1154 ]
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %1160, ptr %1161, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1162 = fptrunc x86_fp80 %1152 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1163 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %1164 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %1165 = load i8, ptr %1164, align 1
  %1166 = trunc i32 %1163 to i8
  %1167 = and i8 %1166, 1
  %1168 = or i8 %1167, %1165
  store i8 %1168, ptr %1164, align 1
  %1169 = load i8, ptr %1161, align 1
  %1170 = lshr i8 %1166, 1
  %1171 = and i8 %1170, 1
  %1172 = or i8 %1171, %1169
  store i8 %1172, ptr %1161, align 1
  %1173 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %1174 = load i8, ptr %1173, align 1
  %1175 = lshr i8 %1166, 2
  %1176 = and i8 %1175, 1
  %1177 = or i8 %1174, %1176
  store i8 %1177, ptr %1173, align 1
  %1178 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %1179 = load i8, ptr %1178, align 1
  %1180 = lshr i8 %1166, 3
  %1181 = and i8 %1180, 1
  %1182 = or i8 %1179, %1181
  store i8 %1182, ptr %1178, align 1
  %1183 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %1184 = load i8, ptr %1183, align 1
  %1185 = lshr i8 %1166, 4
  %1186 = and i8 %1185, 1
  %1187 = or i8 %1184, %1186
  store i8 %1187, ptr %1183, align 1
  %1188 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %1189 = load i8, ptr %1188, align 1
  %1190 = lshr i8 %1166, 5
  %1191 = and i8 %1190, 1
  %1192 = or i8 %1189, %1191
  store i8 %1192, ptr %1188, align 1
  %1193 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %1194 = load i8, ptr %1193, align 1
  %1195 = lshr i8 %1166, 6
  %1196 = and i8 %1195, 1
  %1197 = or i8 %1194, %1196
  store i8 %1197, ptr %1193, align 1
  %1198 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1142, i32 noundef %1140, float noundef %1162) #4
  %1199 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %1200 = load x86_fp80, ptr %1199, align 2
  %1201 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1199, ptr noundef nonnull align 2 dereferenceable(10) %1201, i32 10, i1 false)
  %1202 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1201, ptr noundef nonnull align 2 dereferenceable(10) %1202, i32 10, i1 false)
  %1203 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1202, ptr noundef nonnull align 2 dereferenceable(10) %1203, i32 10, i1 false)
  %1204 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1203, ptr noundef nonnull align 2 dereferenceable(10) %1204, i32 10, i1 false)
  %1205 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1204, ptr noundef nonnull align 2 dereferenceable(10) %1205, i32 10, i1 false)
  %1206 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1205, ptr noundef nonnull align 2 dereferenceable(10) %1206, i32 10, i1 false)
  %1207 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1206, ptr noundef nonnull align 2 dereferenceable(10) %1207, i32 10, i1 false)
  store x86_fp80 %1200, ptr %1207, align 2
  %1208 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %1209 = load i16, ptr %1208, align 2
  %1210 = add i16 %1209, 2048
  %1211 = and i16 %1210, 14336
  %1212 = and i16 %1209, -14337
  %1213 = or disjoint i16 %1211, %1212
  store i16 %1213, ptr %1208, align 2
  store ptr %1198, ptr %MEMORY, align 4
  br label %1214

1214:                                             ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit6
  %1215 = load i32, ptr %NEXT_PC, align 4
  store i32 %1215, ptr %PC, align 4
  %1216 = add i32 %1215, 3
  store i32 %1216, ptr %NEXT_PC, align 4
  %1217 = load i32, ptr %EBP, align 4
  %1218 = load i32, ptr %SSBASE, align 4
  %1219 = sub i32 %1217, 12
  %1220 = add i32 %1219, %1218
  %1221 = load i32, ptr %PC, align 4
  %1222 = load ptr, ptr %MEMORY, align 4
  %1223 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %1220, ptr %1223, align 16
  %1224 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %1225 = load i16, ptr %1224, align 2
  %1226 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %1225, ptr %1226, align 4
  %1227 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 325, ptr %1227, align 2
  %1228 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %1221, ptr %1228, align 8
  %1229 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %1230 = load i16, ptr %1229, align 2
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %1230, ptr %1231, align 4
  %1232 = call noundef float @__remill_read_memory_f32(ptr noundef %1222, i32 noundef %1220) #4
  %1233 = bitcast float %1232 to i32
  %1234 = and i32 %1233, 2143289344
  %1235 = icmp eq i32 %1234, 2139095040
  %1236 = and i32 %1233, 4194303
  %1237 = icmp ne i32 %1236, 0
  %1238 = and i1 %1235, %1237
  %1239 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %1240 = load i8, ptr %1239, align 1
  %1241 = zext i1 %1238 to i8
  %1242 = or i8 %1240, %1241
  store i8 %1242, ptr %1239, align 1
  %1243 = fcmp ueq float %1232, 0.000000e+00
  br i1 %1243, label %1250, label %1244

1244:                                             ; preds = %1214
  %1245 = call float @llvm.fabs.f32(float %1232) #6
  %1246 = fcmp oeq float %1245, 0x7FF0000000000000
  br i1 %1246, label %1250, label %1247

1247:                                             ; preds = %1244
  %1248 = fcmp olt float %1245, 0x3810000000000000
  %1249 = zext i1 %1248 to i8
  br label %1250

1250:                                             ; preds = %1247, %1244, %1214
  %1251 = phi i8 [ 0, %1214 ], [ %1249, %1247 ], [ 0, %1244 ]
  %1252 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  %1253 = load i8, ptr %1252, align 1
  %1254 = or i8 %1253, %1251
  store i8 %1254, ptr %1252, align 1
  %1255 = fpext float %1232 to x86_fp80
  br i1 %1238, label %1256, label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit1

1256:                                             ; preds = %1250
  %1257 = bitcast x86_fp80 %1255 to i80
  %1258 = trunc i80 %1257 to i64
  %1259 = and i80 %1257, -18446744073709551616
  %1260 = or i64 %1258, 4611686018427387904
  %1261 = zext i64 %1260 to i80
  %1262 = or disjoint i80 %1259, %1261
  %1263 = bitcast i80 %1262 to x86_fp80
  br label %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit1

_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit1: ; preds = %1256, %1250
  %1264 = phi x86_fp80 [ %1263, %1256 ], [ %1255, %1250 ]
  %1265 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  %1266 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1266, ptr noundef nonnull align 2 dereferenceable(10) %1265, i32 10, i1 false)
  %1267 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1265, ptr noundef nonnull align 2 dereferenceable(10) %1267, i32 10, i1 false)
  %1268 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1267, ptr noundef nonnull align 2 dereferenceable(10) %1268, i32 10, i1 false)
  %1269 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1268, ptr noundef nonnull align 2 dereferenceable(10) %1269, i32 10, i1 false)
  %1270 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1269, ptr noundef nonnull align 2 dereferenceable(10) %1270, i32 10, i1 false)
  %1271 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1270, ptr noundef nonnull align 2 dereferenceable(10) %1271, i32 10, i1 false)
  %1272 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1271, ptr noundef nonnull align 2 dereferenceable(10) %1272, i32 10, i1 false)
  store x86_fp80 %1264, ptr %1272, align 2
  %1273 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %1274 = load i16, ptr %1273, align 2
  %1275 = add i16 %1274, 14336
  %1276 = and i16 %1275, 14336
  %1277 = and i16 %1274, -14337
  %1278 = or disjoint i16 %1276, %1277
  store i16 %1278, ptr %1273, align 2
  store ptr %1222, ptr %MEMORY, align 4
  br label %1279

1279:                                             ; preds = %_ZN12_GLOBAL__N_16FLDmemI2MnIfEEEP6MemoryS4_R5State3RnWI9float80_tET_2InIjESB_ItE.exit1
  %1280 = load i32, ptr %NEXT_PC, align 4
  store i32 %1280, ptr %PC, align 4
  %1281 = add i32 %1280, 3
  store i32 %1281, ptr %NEXT_PC, align 4
  %1282 = load i32, ptr %ESP, align 4
  %1283 = load ptr, ptr %MEMORY, align 4
  %1284 = add i32 8, %1282
  store i32 %1284, ptr %ESP, align 4
  %1285 = icmp ult i32 %1284, %1282
  %1286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1285, i32 noundef %1282, i32 noundef 8, i32 noundef %1284) #4
  %1287 = zext i1 %1286 to i8
  %1288 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1287, ptr %1288, align 1
  %1289 = trunc i32 %1284 to i8
  %1290 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1289)
  %1291 = and i8 %1290, 1
  %1292 = xor i8 %1291, 1
  %1293 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1292, ptr %1293, align 1
  %1294 = xor i32 %1284, %1282
  %1295 = xor i32 %1294, 8
  %1296 = trunc i32 %1295 to i8
  %1297 = lshr i8 %1296, 4
  %1298 = and i8 %1297, 1
  %1299 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1298, ptr %1299, align 1
  %1300 = icmp eq i32 %1284, 0
  %1301 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1300, i32 noundef %1282, i32 noundef 8, i32 noundef %1284) #4
  %1302 = zext i1 %1301 to i8
  %1303 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1302, ptr %1303, align 1
  %1304 = icmp slt i32 %1284, 0
  %1305 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1304, i32 noundef %1282, i32 noundef 8, i32 noundef %1284) #4
  %1306 = zext i1 %1305 to i8
  %1307 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1306, ptr %1307, align 1
  %1308 = lshr i32 %1294, 31
  %1309 = xor i32 %1284, 8
  %1310 = lshr i32 %1309, 31
  %1311 = add nuw nsw i32 %1308, %1310
  %1312 = icmp eq i32 %1311, 2
  %1313 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1312, i32 noundef %1282, i32 noundef 8, i32 noundef %1284) #4
  %1314 = zext i1 %1313 to i8
  %1315 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1314, ptr %1315, align 1
  store ptr %1283, ptr %MEMORY, align 4
  br label %1316

1316:                                             ; preds = %1279
  %1317 = load i32, ptr %NEXT_PC, align 4
  store i32 %1317, ptr %PC, align 4
  %1318 = add i32 %1317, 3
  store i32 %1318, ptr %NEXT_PC, align 4
  %1319 = load i32, ptr %EBP, align 4
  %1320 = load i32, ptr %SSBASE, align 4
  %1321 = sub i32 %1319, 12
  %1322 = add i32 %1321, %1320
  %1323 = load i32, ptr %PC, align 4
  %1324 = load ptr, ptr %MEMORY, align 4
  %1325 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %1322, ptr %1325, align 16
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %1327 = load i16, ptr %1326, align 2
  %1328 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %1327, ptr %1328, align 4
  %1329 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %1329, align 2
  %1330 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %1323, ptr %1330, align 8
  %1331 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %1332 = load i16, ptr %1331, align 2
  %1333 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %1332, ptr %1333, align 4
  %1334 = load x86_fp80, ptr %ST0, align 1
  %1335 = fcmp ueq x86_fp80 %1334, 0xK00000000000000000000
  br i1 %1335, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit7, label %1336

1336:                                             ; preds = %1316
  %1337 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %1334) #6
  %1338 = fcmp oeq x86_fp80 %1337, 0xK7FFF8000000000000000
  br i1 %1338, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit7, label %1339

1339:                                             ; preds = %1336
  %1340 = fcmp olt x86_fp80 %1337, 0xK00018000000000000000
  %1341 = zext i1 %1340 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit7

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit7: ; preds = %1339, %1336, %1316
  %1342 = phi i8 [ 0, %1316 ], [ %1341, %1339 ], [ 0, %1336 ]
  %1343 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %1342, ptr %1343, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1344 = fptrunc x86_fp80 %1334 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #7
  %1345 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %1346 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %1347 = load i8, ptr %1346, align 1
  %1348 = trunc i32 %1345 to i8
  %1349 = and i8 %1348, 1
  %1350 = or i8 %1349, %1347
  store i8 %1350, ptr %1346, align 1
  %1351 = load i8, ptr %1343, align 1
  %1352 = lshr i8 %1348, 1
  %1353 = and i8 %1352, 1
  %1354 = or i8 %1353, %1351
  store i8 %1354, ptr %1343, align 1
  %1355 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %1356 = load i8, ptr %1355, align 1
  %1357 = lshr i8 %1348, 2
  %1358 = and i8 %1357, 1
  %1359 = or i8 %1356, %1358
  store i8 %1359, ptr %1355, align 1
  %1360 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %1361 = load i8, ptr %1360, align 1
  %1362 = lshr i8 %1348, 3
  %1363 = and i8 %1362, 1
  %1364 = or i8 %1361, %1363
  store i8 %1364, ptr %1360, align 1
  %1365 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %1366 = load i8, ptr %1365, align 1
  %1367 = lshr i8 %1348, 4
  %1368 = and i8 %1367, 1
  %1369 = or i8 %1366, %1368
  store i8 %1369, ptr %1365, align 1
  %1370 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %1371 = load i8, ptr %1370, align 1
  %1372 = lshr i8 %1348, 5
  %1373 = and i8 %1372, 1
  %1374 = or i8 %1371, %1373
  store i8 %1374, ptr %1370, align 1
  %1375 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %1376 = load i8, ptr %1375, align 1
  %1377 = lshr i8 %1348, 6
  %1378 = and i8 %1377, 1
  %1379 = or i8 %1376, %1378
  store i8 %1379, ptr %1375, align 1
  %1380 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1324, i32 noundef %1322, float noundef %1344) #4
  %1381 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %1382 = load x86_fp80, ptr %1381, align 2
  %1383 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1381, ptr noundef nonnull align 2 dereferenceable(10) %1383, i32 10, i1 false)
  %1384 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1383, ptr noundef nonnull align 2 dereferenceable(10) %1384, i32 10, i1 false)
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1384, ptr noundef nonnull align 2 dereferenceable(10) %1385, i32 10, i1 false)
  %1386 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1385, ptr noundef nonnull align 2 dereferenceable(10) %1386, i32 10, i1 false)
  %1387 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1386, ptr noundef nonnull align 2 dereferenceable(10) %1387, i32 10, i1 false)
  %1388 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1387, ptr noundef nonnull align 2 dereferenceable(10) %1388, i32 10, i1 false)
  %1389 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %1388, ptr noundef nonnull align 2 dereferenceable(10) %1389, i32 10, i1 false)
  store x86_fp80 %1382, ptr %1389, align 2
  %1390 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %1391 = load i16, ptr %1390, align 2
  %1392 = add i16 %1391, 2048
  %1393 = and i16 %1392, 14336
  %1394 = and i16 %1391, -14337
  %1395 = or disjoint i16 %1393, %1394
  store i16 %1395, ptr %1390, align 2
  store ptr %1380, ptr %MEMORY, align 4
  br label %1396

1396:                                             ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit7
  %1397 = load i32, ptr %NEXT_PC, align 4
  store i32 %1397, ptr %PC, align 4
  %1398 = add i32 %1397, 5
  store i32 %1398, ptr %NEXT_PC, align 4
  %1399 = load i32, ptr %EBP, align 4
  %1400 = load i32, ptr %SSBASE, align 4
  %1401 = sub i32 %1399, 12
  %1402 = add i32 %1401, %1400
  %1403 = load ptr, ptr %MEMORY, align 4
  %1404 = call float @__remill_read_memory_f32(ptr noundef %1403, i32 noundef %1402) #4
  %1405 = call noundef float @llvm.trunc.f32(float %1404)
  %1406 = call noundef float @llvm.fabs.f32(float %1405)
  %1407 = fcmp ogt float %1406, 0x41E0000000000000
  %1408 = fptosi float %1405 to i32
  %1409 = select i1 %1407, i32 -2147483648, i32 %1408
  store i32 %1409, ptr %EAX, align 4
  store ptr %1403, ptr %MEMORY, align 4
  br label %1410

1410:                                             ; preds = %1396
  %1411 = load i32, ptr %NEXT_PC, align 4
  store i32 %1411, ptr %PC, align 4
  %1412 = add i32 %1411, 2
  store i32 %1412, ptr %NEXT_PC, align 4
  %1413 = load i32, ptr %EDI, align 4
  %1414 = load i32, ptr %EAX, align 4
  %1415 = load ptr, ptr %MEMORY, align 4
  %1416 = sub i32 %1413, %1414
  %1417 = icmp ult i32 %1413, %1414
  %1418 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1417, i32 noundef %1413, i32 noundef %1414, i32 noundef %1416) #4
  %1419 = zext i1 %1418 to i8
  %1420 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1419, ptr %1420, align 1
  %1421 = trunc i32 %1416 to i8
  %1422 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1421)
  %1423 = and i8 %1422, 1
  %1424 = xor i8 %1423, 1
  %1425 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1424, ptr %1425, align 1
  %1426 = xor i32 %1416, %1413
  %1427 = xor i32 %1426, %1414
  %1428 = trunc i32 %1427 to i8
  %1429 = lshr i8 %1428, 4
  %1430 = and i8 %1429, 1
  %1431 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1430, ptr %1431, align 1
  %1432 = icmp eq i32 %1413, %1414
  %1433 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1432, i32 noundef %1413, i32 noundef %1414, i32 noundef %1416) #4
  %1434 = zext i1 %1433 to i8
  %1435 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1434, ptr %1435, align 1
  %1436 = icmp slt i32 %1416, 0
  %1437 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1436, i32 noundef %1413, i32 noundef %1414, i32 noundef %1416) #4
  %1438 = zext i1 %1437 to i8
  %1439 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1438, ptr %1439, align 1
  %1440 = xor i32 %1414, %1413
  %1441 = lshr i32 %1440, 31
  %1442 = lshr i32 %1426, 31
  %1443 = add nuw nsw i32 %1442, %1441
  %1444 = icmp eq i32 %1443, 2
  %1445 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1444, i32 noundef %1413, i32 noundef %1414, i32 noundef %1416) #4
  %1446 = zext i1 %1445 to i8
  %1447 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1446, ptr %1447, align 1
  store ptr %1415, ptr %MEMORY, align 4
  br label %1448

1448:                                             ; preds = %1410
  %1449 = load i32, ptr %NEXT_PC, align 4
  store i32 %1449, ptr %PC, align 4
  %1450 = add i32 %1449, 2
  store i32 %1450, ptr %NEXT_PC, align 4
  %1451 = load i32, ptr %NEXT_PC, align 4
  %1452 = add i32 %1451, 8
  %1453 = load i32, ptr %NEXT_PC, align 4
  %1454 = load ptr, ptr %MEMORY, align 4
  %1455 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1456 = load i8, ptr %1455, align 1
  %1457 = icmp ne i8 %1456, 0
  %1458 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1459 = load i8, ptr %1458, align 1
  %1460 = icmp ne i8 %1459, 0
  %1461 = xor i1 %1457, %1460
  %1462 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %1461) #5
  %1463 = zext i1 %1462 to i8
  store i8 %1463, ptr %BRANCH_TAKEN, align 1
  %1464 = select i1 %1462, i32 %1452, i32 %1453
  store i32 %1464, ptr %NEXT_PC, align 4
  store ptr %1454, ptr %MEMORY, align 4
  %1465 = load i8, ptr %BRANCH_TAKEN, align 1
  %1466 = icmp eq i8 %1465, 1
  br i1 %1466, label %1467, label %1476

1467:                                             ; preds = %1493, %1448
  %1468 = load i32, ptr %NEXT_PC, align 4
  store i32 %1468, ptr %PC, align 4
  %1469 = add i32 %1468, 4
  store i32 %1469, ptr %NEXT_PC, align 4
  %1470 = load i32, ptr %ESI, align 4
  %1471 = load i32, ptr %DSBASE, align 4
  %1472 = add i32 %1470, 20
  %1473 = add i32 %1472, %1471
  %1474 = load ptr, ptr %MEMORY, align 4
  %1475 = call noundef ptr @__remill_write_memory_8(ptr noundef %1474, i32 noundef %1473, i8 noundef zeroext 0) #4
  store ptr %1475, ptr %MEMORY, align 4
  br label %1512

1476:                                             ; preds = %1448
  %1477 = load i32, ptr %NEXT_PC, align 4
  store i32 %1477, ptr %PC, align 4
  %1478 = add i32 %1477, 1
  store i32 %1478, ptr %NEXT_PC, align 4
  %1479 = load i32, ptr %EDI, align 4
  %1480 = load ptr, ptr %MEMORY, align 4
  %1481 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1482 = load i32, ptr %1481, align 8
  %1483 = add i32 %1482, -4
  %1484 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1485 = load i32, ptr %1484, align 8
  %1486 = add i32 %1483, %1485
  %1487 = call noundef ptr @__remill_write_memory_32(ptr noundef %1480, i32 noundef %1486, i32 noundef %1479) #4
  store i32 %1483, ptr %1481, align 8
  store ptr %1487, ptr %MEMORY, align 4
  br label %1488

1488:                                             ; preds = %1476
  %1489 = load i32, ptr %NEXT_PC, align 4
  store i32 %1489, ptr %PC, align 4
  %1490 = add i32 %1489, 2
  store i32 %1490, ptr %NEXT_PC, align 4
  %1491 = load i32, ptr %ESI, align 4
  %1492 = load ptr, ptr %MEMORY, align 4
  store i32 %1491, ptr %ECX, align 4
  store ptr %1492, ptr %MEMORY, align 4
  br label %1493

1493:                                             ; preds = %1488
  %1494 = load i32, ptr %NEXT_PC, align 4
  store i32 %1494, ptr %PC, align 4
  %1495 = add i32 %1494, 5
  store i32 %1495, ptr %NEXT_PC, align 4
  %1496 = load i32, ptr %NEXT_PC, align 4
  %1497 = sub i32 %1496, 975
  %1498 = load i32, ptr %NEXT_PC, align 4
  %1499 = load ptr, ptr %MEMORY, align 4
  %1500 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1501 = load i32, ptr %1500, align 8
  %1502 = add i32 %1501, -4
  %1503 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1504 = load i32, ptr %1503, align 8
  %1505 = add i32 %1502, %1504
  %1506 = call noundef ptr @__remill_write_memory_32(ptr noundef %1499, i32 noundef %1505, i32 noundef %1498) #4
  store i32 %1502, ptr %1500, align 8
  %1507 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1497, ptr %1507, align 8
  store i32 %1497, ptr %NEXT_PC, align 4
  store i32 %1498, ptr %RETURN_PC, align 4
  store ptr %1506, ptr %MEMORY, align 4
  %1508 = load ptr, ptr %MEMORY, align 4
  %1509 = load i32, ptr %PC, align 4
  %1510 = call ptr @sub_409fd0(ptr %state, i32 %1509, ptr %1508)
  %1511 = load i32, ptr %RETURN_PC, align 4
  store i32 %1511, ptr %NEXT_PC, align 4
  br label %1467

1512:                                             ; preds = %1467
  %1513 = load i32, ptr %NEXT_PC, align 4
  store i32 %1513, ptr %PC, align 4
  %1514 = add i32 %1513, 1
  store i32 %1514, ptr %NEXT_PC, align 4
  %1515 = load ptr, ptr %MEMORY, align 4
  %1516 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1517 = load i32, ptr %1516, align 8
  %1518 = add i32 %1517, 4
  store i32 %1518, ptr %1516, align 8
  %1519 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1520 = load i32, ptr %1519, align 8
  %1521 = add i32 %1520, %1517
  %1522 = call noundef i32 @__remill_read_memory_32(ptr noundef %1515, i32 noundef %1521) #4
  store i32 %1522, ptr %EDI, align 4
  store ptr %1515, ptr %MEMORY, align 4
  br label %1523

1523:                                             ; preds = %1512
  %1524 = load i32, ptr %NEXT_PC, align 4
  store i32 %1524, ptr %PC, align 4
  %1525 = add i32 %1524, 1
  store i32 %1525, ptr %NEXT_PC, align 4
  %1526 = load ptr, ptr %MEMORY, align 4
  %1527 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1528 = load i32, ptr %1527, align 8
  %1529 = add i32 %1528, 4
  store i32 %1529, ptr %1527, align 8
  %1530 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1531 = load i32, ptr %1530, align 8
  %1532 = add i32 %1531, %1528
  %1533 = call noundef i32 @__remill_read_memory_32(ptr noundef %1526, i32 noundef %1532) #4
  store i32 %1533, ptr %ESI, align 4
  store ptr %1526, ptr %MEMORY, align 4
  br label %1534

1534:                                             ; preds = %1523
  %1535 = load i32, ptr %NEXT_PC, align 4
  store i32 %1535, ptr %PC, align 4
  %1536 = add i32 %1535, 2
  store i32 %1536, ptr %NEXT_PC, align 4
  %1537 = load i32, ptr %EBP, align 4
  %1538 = load ptr, ptr %MEMORY, align 4
  store i32 %1537, ptr %ESP, align 4
  store ptr %1538, ptr %MEMORY, align 4
  br label %1539

1539:                                             ; preds = %1534
  %1540 = load i32, ptr %NEXT_PC, align 4
  store i32 %1540, ptr %PC, align 4
  %1541 = add i32 %1540, 1
  store i32 %1541, ptr %NEXT_PC, align 4
  %1542 = load ptr, ptr %MEMORY, align 4
  %1543 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1544 = load i32, ptr %1543, align 8
  %1545 = add i32 %1544, 4
  store i32 %1545, ptr %1543, align 8
  %1546 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1547 = load i32, ptr %1546, align 8
  %1548 = add i32 %1547, %1544
  %1549 = call noundef i32 @__remill_read_memory_32(ptr noundef %1542, i32 noundef %1548) #4
  store i32 %1549, ptr %EBP, align 4
  store ptr %1542, ptr %MEMORY, align 4
  br label %1550

1550:                                             ; preds = %1539
  %1551 = load i32, ptr %NEXT_PC, align 4
  store i32 %1551, ptr %PC, align 4
  %1552 = add i32 %1551, 1
  store i32 %1552, ptr %NEXT_PC, align 4
  %1553 = load ptr, ptr %MEMORY, align 4
  %1554 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1555 = load i32, ptr %1554, align 8
  %1556 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1557 = load i32, ptr %1556, align 8
  %1558 = add i32 %1557, %1555
  %1559 = call noundef i32 @__remill_read_memory_32(ptr noundef %1553, i32 noundef %1558) #4
  %1560 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1559, ptr %1560, align 8
  store i32 %1559, ptr %NEXT_PC, align 4
  %1561 = load i32, ptr %1554, align 8
  %1562 = add i32 %1561, 4
  store i32 %1562, ptr %1554, align 8
  store ptr %1553, ptr %MEMORY, align 4
  %1563 = load i32, ptr %NEXT_PC, align 4
  store i32 %1563, ptr %PC, align 4
  %1564 = load ptr, ptr %MEMORY, align 4
  %1565 = load i32, ptr %PC, align 4
  %1566 = tail call ptr @__remill_function_return(ptr %state, i32 %1565, ptr %1564)
  ret ptr %1566

1567:                                             ; preds = %791
  %1568 = load i32, ptr %NEXT_PC, align 4
  store i32 %1568, ptr %PC, align 4
  %1569 = add i32 %1568, 2
  store i32 %1569, ptr %NEXT_PC, align 4
  %1570 = load i32, ptr %ESI, align 4
  %1571 = load ptr, ptr %MEMORY, align 4
  store i32 %1570, ptr %ECX, align 4
  store ptr %1571, ptr %MEMORY, align 4
  br label %1572

1572:                                             ; preds = %1567
  %1573 = load i32, ptr %NEXT_PC, align 4
  store i32 %1573, ptr %PC, align 4
  %1574 = add i32 %1573, 5
  store i32 %1574, ptr %NEXT_PC, align 4
  %1575 = load i32, ptr %NEXT_PC, align 4
  %1576 = sub i32 %1575, 993
  %1577 = load i32, ptr %NEXT_PC, align 4
  %1578 = load ptr, ptr %MEMORY, align 4
  %1579 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1580 = load i32, ptr %1579, align 8
  %1581 = add i32 %1580, -4
  %1582 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1583 = load i32, ptr %1582, align 8
  %1584 = add i32 %1581, %1583
  %1585 = call noundef ptr @__remill_write_memory_32(ptr noundef %1578, i32 noundef %1584, i32 noundef %1577) #4
  store i32 %1581, ptr %1579, align 8
  %1586 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1576, ptr %1586, align 8
  store i32 %1576, ptr %NEXT_PC, align 4
  store i32 %1577, ptr %RETURN_PC, align 4
  store ptr %1585, ptr %MEMORY, align 4
  %1587 = load ptr, ptr %MEMORY, align 4
  %1588 = load i32, ptr %PC, align 4
  %1589 = call ptr @sub_409fd0(ptr %state, i32 %1588, ptr %1587)
  %1590 = load i32, ptr %RETURN_PC, align 4
  store i32 %1590, ptr %NEXT_PC, align 4
  br label %1591

1591:                                             ; preds = %1572
  %1592 = load i32, ptr %NEXT_PC, align 4
  store i32 %1592, ptr %PC, align 4
  %1593 = add i32 %1592, 5
  store i32 %1593, ptr %NEXT_PC, align 4
  %1594 = load i32, ptr %EBP, align 4
  %1595 = load i32, ptr %SSBASE, align 4
  %1596 = sub i32 %1594, 4
  %1597 = add i32 %1596, %1595
  %1598 = load ptr, ptr %MEMORY, align 4
  %1599 = call float @__remill_read_memory_f32(ptr noundef %1598, i32 noundef %1597) #4
  store float %1599, ptr %XMM0, align 1
  %1600 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %1600, align 1
  %1601 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %1601, align 1
  %1602 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %1602, align 1
  store ptr %1598, ptr %MEMORY, align 4
  br label %1603

1603:                                             ; preds = %1591
  %1604 = load i32, ptr %NEXT_PC, align 4
  store i32 %1604, ptr %PC, align 4
  %1605 = add i32 %1604, 5
  store i32 %1605, ptr %NEXT_PC, align 4
  %1606 = load i32, ptr %ESI, align 4
  %1607 = load i32, ptr %DSBASE, align 4
  %1608 = add i32 %1606, 16
  %1609 = add i32 %1608, %1607
  %1610 = load ptr, ptr %MEMORY, align 4
  %1611 = load float, ptr %XMM0, align 1
  %1612 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1610, i32 noundef %1609, float noundef %1611) #4
  store ptr %1612, ptr %MEMORY, align 4
  br label %132

1613:                                             ; preds = %132
  %1614 = load i32, ptr %NEXT_PC, align 4
  store i32 %1614, ptr %PC, align 4
  %1615 = add i32 %1614, 1
  store i32 %1615, ptr %NEXT_PC, align 4
  %1616 = load ptr, ptr %MEMORY, align 4
  %1617 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1618 = load i32, ptr %1617, align 8
  %1619 = add i32 %1618, 4
  store i32 %1619, ptr %1617, align 8
  %1620 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1621 = load i32, ptr %1620, align 8
  %1622 = add i32 %1621, %1618
  %1623 = call noundef i32 @__remill_read_memory_32(ptr noundef %1616, i32 noundef %1622) #4
  store i32 %1623, ptr %ESI, align 4
  store ptr %1616, ptr %MEMORY, align 4
  br label %1624

1624:                                             ; preds = %1613
  %1625 = load i32, ptr %NEXT_PC, align 4
  store i32 %1625, ptr %PC, align 4
  %1626 = add i32 %1625, 2
  store i32 %1626, ptr %NEXT_PC, align 4
  %1627 = load i32, ptr %EBP, align 4
  %1628 = load ptr, ptr %MEMORY, align 4
  store i32 %1627, ptr %ESP, align 4
  store ptr %1628, ptr %MEMORY, align 4
  br label %1629

1629:                                             ; preds = %1624
  %1630 = load i32, ptr %NEXT_PC, align 4
  store i32 %1630, ptr %PC, align 4
  %1631 = add i32 %1630, 1
  store i32 %1631, ptr %NEXT_PC, align 4
  %1632 = load ptr, ptr %MEMORY, align 4
  %1633 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1634 = load i32, ptr %1633, align 8
  %1635 = add i32 %1634, 4
  store i32 %1635, ptr %1633, align 8
  %1636 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1637 = load i32, ptr %1636, align 8
  %1638 = add i32 %1637, %1634
  %1639 = call noundef i32 @__remill_read_memory_32(ptr noundef %1632, i32 noundef %1638) #4
  store i32 %1639, ptr %EBP, align 4
  store ptr %1632, ptr %MEMORY, align 4
  br label %1640

1640:                                             ; preds = %1629
  %1641 = load i32, ptr %NEXT_PC, align 4
  store i32 %1641, ptr %PC, align 4
  %1642 = add i32 %1641, 1
  store i32 %1642, ptr %NEXT_PC, align 4
  %1643 = load ptr, ptr %MEMORY, align 4
  %1644 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1645 = load i32, ptr %1644, align 8
  %1646 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1647 = load i32, ptr %1646, align 8
  %1648 = add i32 %1647, %1645
  %1649 = call noundef i32 @__remill_read_memory_32(ptr noundef %1643, i32 noundef %1648) #4
  %1650 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1649, ptr %1650, align 8
  store i32 %1649, ptr %NEXT_PC, align 4
  %1651 = load i32, ptr %1644, align 8
  %1652 = add i32 %1651, 4
  store i32 %1652, ptr %1644, align 8
  store ptr %1643, ptr %MEMORY, align 4
  %1653 = load i32, ptr %NEXT_PC, align 4
  store i32 %1653, ptr %PC, align 4
  %1654 = load ptr, ptr %MEMORY, align 4
  %1655 = load i32, ptr %PC, align 4
  %1656 = tail call ptr @__remill_function_return(ptr %state, i32 %1655, ptr %1654)
  ret ptr %1656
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
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i32(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i32, i1 immarg) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fabs.f80(x86_fp80) #1

declare dso_local void @__remill_fpu_exception_clear(i32 noundef) #3

declare dso_local i32 @__remill_fpu_exception_test(i32 noundef) #3

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f64(ptr noundef, i32 noundef, double noundef) #0

declare ptr @sub_b11877(ptr noalias, i32, ptr noalias)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.trunc.f32(float) #1

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #3

declare ptr @sub_40b470(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

declare ptr @sub_409fd0(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #4 = { nobuiltin nounwind "no-builtins" }
attributes #5 = { alwaysinline nobuiltin nounwind "no-builtins" }
attributes #6 = { memory(none) }
attributes #7 = { nounwind }
