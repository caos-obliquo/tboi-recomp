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

define ptr @sub_416840(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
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
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #2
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
  %23 = sub i32 %21, 20
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 20
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 20, i32 noundef %23) #2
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
  %34 = xor i32 %33, 20
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 20
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 20, i32 noundef %23) #2
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 20, i32 noundef %23) #2
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 20, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 20, i32 noundef %23) #2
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
  %66 = call noundef ptr @__remill_write_memory_32(ptr noundef %59, i32 noundef %65, i32 noundef %58) #2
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
  %74 = add i32 %73, 3
  store i32 %74, ptr %NEXT_PC, align 4
  %75 = load i32, ptr %ESI, align 4
  %76 = load i32, ptr %DSBASE, align 4
  %77 = add i32 %75, 24
  %78 = add i32 %77, %76
  %79 = load ptr, ptr %MEMORY, align 4
  %80 = call noundef i32 @__remill_read_memory_32(ptr noundef %79, i32 noundef %78) #2
  store i32 %80, ptr %EAX, align 4
  store ptr %79, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %72
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 2
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %EAX, align 4
  %85 = load i32, ptr %EAX, align 4
  %86 = load ptr, ptr %MEMORY, align 4
  %87 = and i32 %85, %84
  %88 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %88, align 1
  %89 = trunc i32 %87 to i8
  %90 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %89)
  %91 = and i8 %90, 1
  %92 = xor i8 %91, 1
  %93 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %92, ptr %93, align 1
  %94 = icmp eq i32 %87, 0
  %95 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %94, i32 noundef %84, i32 noundef %85, i32 noundef %87) #2
  %96 = zext i1 %95 to i8
  %97 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %96, ptr %97, align 1
  %98 = icmp slt i32 %87, 0
  %99 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %98, i32 noundef %84, i32 noundef %85, i32 noundef %87) #2
  %100 = zext i1 %99 to i8
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %100, ptr %101, align 1
  %102 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %102, align 1
  %103 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %103, align 1
  %104 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %104, ptr %103, align 1
  store ptr %86, ptr %MEMORY, align 4
  br label %105

105:                                              ; preds = %81
  %106 = load i32, ptr %NEXT_PC, align 4
  store i32 %106, ptr %PC, align 4
  %107 = add i32 %106, 2
  store i32 %107, ptr %NEXT_PC, align 4
  %108 = load i32, ptr %NEXT_PC, align 4
  %109 = add i32 %108, 14
  %110 = load i32, ptr %NEXT_PC, align 4
  %111 = load ptr, ptr %MEMORY, align 4
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %113 = load i8, ptr %112, align 1
  %114 = icmp ne i8 %113, 0
  %115 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %114) #3
  %116 = zext i1 %115 to i8
  store i8 %116, ptr %BRANCH_TAKEN, align 1
  %117 = select i1 %115, i32 %109, i32 %110
  store i32 %117, ptr %NEXT_PC, align 4
  store ptr %111, ptr %MEMORY, align 4
  %118 = load i8, ptr %BRANCH_TAKEN, align 1
  %119 = icmp eq i8 %118, 1
  br i1 %119, label %120, label %129

120:                                              ; preds = %171, %105
  %121 = load i32, ptr %NEXT_PC, align 4
  store i32 %121, ptr %PC, align 4
  %122 = add i32 %121, 3
  store i32 %122, ptr %NEXT_PC, align 4
  %123 = load i32, ptr %ESI, align 4
  %124 = load i32, ptr %DSBASE, align 4
  %125 = add i32 %123, 32
  %126 = add i32 %125, %124
  %127 = load ptr, ptr %MEMORY, align 4
  %128 = call noundef i32 @__remill_read_memory_32(ptr noundef %127, i32 noundef %126) #2
  store i32 %128, ptr %EAX, align 4
  store ptr %127, ptr %MEMORY, align 4
  br label %186

129:                                              ; preds = %171, %105
  %130 = load i32, ptr %NEXT_PC, align 4
  store i32 %130, ptr %PC, align 4
  %131 = add i32 %130, 7
  store i32 %131, ptr %NEXT_PC, align 4
  %132 = load i32, ptr %EAX, align 4
  %133 = load i32, ptr %DSBASE, align 4
  %134 = add i32 %132, 16
  %135 = add i32 %134, %133
  %136 = load ptr, ptr %MEMORY, align 4
  %137 = call noundef ptr @__remill_write_memory_32(ptr noundef %136, i32 noundef %135, i32 noundef 0) #2
  store ptr %137, ptr %MEMORY, align 4
  br label %138

138:                                              ; preds = %129
  %139 = load i32, ptr %NEXT_PC, align 4
  store i32 %139, ptr %PC, align 4
  %140 = add i32 %139, 3
  store i32 %140, ptr %NEXT_PC, align 4
  %141 = load i32, ptr %EAX, align 4
  %142 = load i32, ptr %DSBASE, align 4
  %143 = add i32 %141, 44
  %144 = add i32 %143, %142
  %145 = load ptr, ptr %MEMORY, align 4
  %146 = call noundef i32 @__remill_read_memory_32(ptr noundef %145, i32 noundef %144) #2
  store i32 %146, ptr %EAX, align 4
  store ptr %145, ptr %MEMORY, align 4
  br label %147

147:                                              ; preds = %138
  %148 = load i32, ptr %NEXT_PC, align 4
  store i32 %148, ptr %PC, align 4
  %149 = add i32 %148, 2
  store i32 %149, ptr %NEXT_PC, align 4
  %150 = load i32, ptr %EAX, align 4
  %151 = load i32, ptr %EAX, align 4
  %152 = load ptr, ptr %MEMORY, align 4
  %153 = and i32 %151, %150
  %154 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %154, align 1
  %155 = trunc i32 %153 to i8
  %156 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %155)
  %157 = and i8 %156, 1
  %158 = xor i8 %157, 1
  %159 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %158, ptr %159, align 1
  %160 = icmp eq i32 %153, 0
  %161 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %160, i32 noundef %150, i32 noundef %151, i32 noundef %153) #2
  %162 = zext i1 %161 to i8
  %163 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %162, ptr %163, align 1
  %164 = icmp slt i32 %153, 0
  %165 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %164, i32 noundef %150, i32 noundef %151, i32 noundef %153) #2
  %166 = zext i1 %165 to i8
  %167 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %166, ptr %167, align 1
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %168, align 1
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %169, align 1
  %170 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %170, ptr %169, align 1
  store ptr %152, ptr %MEMORY, align 4
  br label %171

171:                                              ; preds = %147
  %172 = load i32, ptr %NEXT_PC, align 4
  store i32 %172, ptr %PC, align 4
  %173 = add i32 %172, 2
  store i32 %173, ptr %NEXT_PC, align 4
  %174 = load i32, ptr %NEXT_PC, align 4
  %175 = sub i32 %174, 14
  %176 = load i32, ptr %NEXT_PC, align 4
  %177 = load ptr, ptr %MEMORY, align 4
  %178 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %179 = load i8, ptr %178, align 1
  %180 = icmp eq i8 %179, 0
  %181 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %180) #3
  %182 = zext i1 %181 to i8
  store i8 %182, ptr %BRANCH_TAKEN, align 1
  %183 = select i1 %181, i32 %175, i32 %176
  store i32 %183, ptr %NEXT_PC, align 4
  store ptr %177, ptr %MEMORY, align 4
  %184 = load i8, ptr %BRANCH_TAKEN, align 1
  %185 = icmp eq i8 %184, 1
  br i1 %185, label %129, label %120

186:                                              ; preds = %120
  %187 = load i32, ptr %NEXT_PC, align 4
  store i32 %187, ptr %PC, align 4
  %188 = add i32 %187, 7
  store i32 %188, ptr %NEXT_PC, align 4
  %189 = load i32, ptr %ESI, align 4
  %190 = load i32, ptr %DSBASE, align 4
  %191 = add i32 %189, 24
  %192 = add i32 %191, %190
  %193 = load ptr, ptr %MEMORY, align 4
  %194 = call noundef ptr @__remill_write_memory_32(ptr noundef %193, i32 noundef %192, i32 noundef 0) #2
  store ptr %194, ptr %MEMORY, align 4
  br label %195

195:                                              ; preds = %186
  %196 = load i32, ptr %NEXT_PC, align 4
  store i32 %196, ptr %PC, align 4
  %197 = add i32 %196, 2
  store i32 %197, ptr %NEXT_PC, align 4
  %198 = load i32, ptr %EAX, align 4
  %199 = load i32, ptr %EAX, align 4
  %200 = load ptr, ptr %MEMORY, align 4
  %201 = and i32 %199, %198
  %202 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %202, align 1
  %203 = trunc i32 %201 to i8
  %204 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %203)
  %205 = and i8 %204, 1
  %206 = xor i8 %205, 1
  %207 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %206, ptr %207, align 1
  %208 = icmp eq i32 %201, 0
  %209 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %208, i32 noundef %198, i32 noundef %199, i32 noundef %201) #2
  %210 = zext i1 %209 to i8
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %210, ptr %211, align 1
  %212 = icmp slt i32 %201, 0
  %213 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %212, i32 noundef %198, i32 noundef %199, i32 noundef %201) #2
  %214 = zext i1 %213 to i8
  %215 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %214, ptr %215, align 1
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %216, align 1
  %217 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %217, align 1
  %218 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %218, ptr %217, align 1
  store ptr %200, ptr %MEMORY, align 4
  br label %219

219:                                              ; preds = %195
  %220 = load i32, ptr %NEXT_PC, align 4
  store i32 %220, ptr %PC, align 4
  %221 = add i32 %220, 2
  store i32 %221, ptr %NEXT_PC, align 4
  %222 = load i32, ptr %NEXT_PC, align 4
  %223 = add i32 %222, 18
  %224 = load i32, ptr %NEXT_PC, align 4
  %225 = load ptr, ptr %MEMORY, align 4
  %226 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %227 = load i8, ptr %226, align 1
  %228 = icmp ne i8 %227, 0
  %229 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %228) #3
  %230 = zext i1 %229 to i8
  store i8 %230, ptr %BRANCH_TAKEN, align 1
  %231 = select i1 %229, i32 %223, i32 %224
  store i32 %231, ptr %NEXT_PC, align 4
  store ptr %225, ptr %MEMORY, align 4
  %232 = load i8, ptr %BRANCH_TAKEN, align 1
  %233 = icmp eq i8 %232, 1
  br i1 %233, label %234, label %243

234:                                              ; preds = %292, %219
  %235 = load i32, ptr %NEXT_PC, align 4
  store i32 %235, ptr %PC, align 4
  %236 = add i32 %235, 3
  store i32 %236, ptr %NEXT_PC, align 4
  %237 = load i32, ptr %EBP, align 4
  %238 = load i32, ptr %SSBASE, align 4
  %239 = add i32 %237, 8
  %240 = add i32 %239, %238
  %241 = load ptr, ptr %MEMORY, align 4
  %242 = call noundef i32 @__remill_read_memory_32(ptr noundef %241, i32 noundef %240) #2
  store i32 %242, ptr %EAX, align 4
  store ptr %241, ptr %MEMORY, align 4
  br label %307

243:                                              ; preds = %219
  %244 = load i32, ptr %NEXT_PC, align 4
  store i32 %244, ptr %PC, align 4
  %245 = add i32 %244, 4
  store i32 %245, ptr %NEXT_PC, align 4
  %246 = load i32, ptr %EAX, align 4
  %247 = load i32, ptr %DSBASE, align 4
  %248 = add i32 %246, %247
  %249 = load ptr, ptr %MEMORY, align 4
  store ptr %249, ptr %MEMORY, align 4
  br label %250

250:                                              ; preds = %292, %243
  %251 = load i32, ptr %NEXT_PC, align 4
  store i32 %251, ptr %PC, align 4
  %252 = add i32 %251, 7
  store i32 %252, ptr %NEXT_PC, align 4
  %253 = load i32, ptr %EAX, align 4
  %254 = load i32, ptr %DSBASE, align 4
  %255 = add i32 %253, 16
  %256 = add i32 %255, %254
  %257 = load ptr, ptr %MEMORY, align 4
  %258 = call noundef ptr @__remill_write_memory_32(ptr noundef %257, i32 noundef %256, i32 noundef 0) #2
  store ptr %258, ptr %MEMORY, align 4
  br label %259

259:                                              ; preds = %250
  %260 = load i32, ptr %NEXT_PC, align 4
  store i32 %260, ptr %PC, align 4
  %261 = add i32 %260, 3
  store i32 %261, ptr %NEXT_PC, align 4
  %262 = load i32, ptr %EAX, align 4
  %263 = load i32, ptr %DSBASE, align 4
  %264 = add i32 %262, 24
  %265 = add i32 %264, %263
  %266 = load ptr, ptr %MEMORY, align 4
  %267 = call noundef i32 @__remill_read_memory_32(ptr noundef %266, i32 noundef %265) #2
  store i32 %267, ptr %EAX, align 4
  store ptr %266, ptr %MEMORY, align 4
  br label %268

268:                                              ; preds = %259
  %269 = load i32, ptr %NEXT_PC, align 4
  store i32 %269, ptr %PC, align 4
  %270 = add i32 %269, 2
  store i32 %270, ptr %NEXT_PC, align 4
  %271 = load i32, ptr %EAX, align 4
  %272 = load i32, ptr %EAX, align 4
  %273 = load ptr, ptr %MEMORY, align 4
  %274 = and i32 %272, %271
  %275 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %275, align 1
  %276 = trunc i32 %274 to i8
  %277 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %276)
  %278 = and i8 %277, 1
  %279 = xor i8 %278, 1
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %279, ptr %280, align 1
  %281 = icmp eq i32 %274, 0
  %282 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %281, i32 noundef %271, i32 noundef %272, i32 noundef %274) #2
  %283 = zext i1 %282 to i8
  %284 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %283, ptr %284, align 1
  %285 = icmp slt i32 %274, 0
  %286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %285, i32 noundef %271, i32 noundef %272, i32 noundef %274) #2
  %287 = zext i1 %286 to i8
  %288 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %287, ptr %288, align 1
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %289, align 1
  %290 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %290, align 1
  %291 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %291, ptr %290, align 1
  store ptr %273, ptr %MEMORY, align 4
  br label %292

292:                                              ; preds = %268
  %293 = load i32, ptr %NEXT_PC, align 4
  store i32 %293, ptr %PC, align 4
  %294 = add i32 %293, 2
  store i32 %294, ptr %NEXT_PC, align 4
  %295 = load i32, ptr %NEXT_PC, align 4
  %296 = sub i32 %295, 14
  %297 = load i32, ptr %NEXT_PC, align 4
  %298 = load ptr, ptr %MEMORY, align 4
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %300 = load i8, ptr %299, align 1
  %301 = icmp eq i8 %300, 0
  %302 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %301) #3
  %303 = zext i1 %302 to i8
  store i8 %303, ptr %BRANCH_TAKEN, align 1
  %304 = select i1 %302, i32 %296, i32 %297
  store i32 %304, ptr %NEXT_PC, align 4
  store ptr %298, ptr %MEMORY, align 4
  %305 = load i8, ptr %BRANCH_TAKEN, align 1
  %306 = icmp eq i8 %305, 1
  br i1 %306, label %250, label %234

307:                                              ; preds = %234
  %308 = load i32, ptr %NEXT_PC, align 4
  store i32 %308, ptr %PC, align 4
  %309 = add i32 %308, 7
  store i32 %309, ptr %NEXT_PC, align 4
  %310 = load i32, ptr %ESI, align 4
  %311 = load i32, ptr %DSBASE, align 4
  %312 = add i32 %310, 32
  %313 = add i32 %312, %311
  %314 = load ptr, ptr %MEMORY, align 4
  %315 = call noundef ptr @__remill_write_memory_32(ptr noundef %314, i32 noundef %313, i32 noundef 0) #2
  store ptr %315, ptr %MEMORY, align 4
  br label %316

316:                                              ; preds = %307
  %317 = load i32, ptr %NEXT_PC, align 4
  store i32 %317, ptr %PC, align 4
  %318 = add i32 %317, 3
  store i32 %318, ptr %NEXT_PC, align 4
  %319 = load i32, ptr %EAX, align 4
  %320 = load i32, ptr %DSBASE, align 4
  %321 = add i32 %319, %320
  %322 = load ptr, ptr %MEMORY, align 4
  %323 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %322, i32 noundef %321) #2
  %324 = sub i8 %323, -17
  %325 = zext i8 %323 to i32
  %326 = icmp ult i8 %323, -17
  %327 = zext i8 %324 to i32
  %328 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %326, i32 noundef %325, i32 noundef 239, i32 noundef %327) #2
  %329 = zext i1 %328 to i8
  %330 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %329, ptr %330, align 1
  %331 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %324)
  %332 = and i8 %331, 1
  %333 = xor i8 %332, 1
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %333, ptr %334, align 1
  %335 = xor i8 %324, %323
  %336 = xor i8 %335, -17
  %337 = lshr i8 %336, 4
  %338 = and i8 %337, 1
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %338, ptr %339, align 1
  %340 = icmp eq i8 %323, -17
  %341 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %340, i32 noundef %325, i32 noundef 239, i32 noundef %327) #2
  %342 = zext i1 %341 to i8
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %342, ptr %343, align 1
  %344 = icmp slt i8 %324, 0
  %345 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %344, i32 noundef %325, i32 noundef 239, i32 noundef %327) #2
  %346 = zext i1 %345 to i8
  %347 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %346, ptr %347, align 1
  %348 = xor i8 %323, -17
  %349 = lshr i8 %348, 7
  %350 = lshr i8 %335, 7
  %351 = add nuw nsw i8 %350, %349
  %352 = icmp eq i8 %351, 2
  %353 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %352, i32 noundef %325, i32 noundef 239, i32 noundef %327) #2
  %354 = zext i1 %353 to i8
  %355 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %354, ptr %355, align 1
  store ptr %322, ptr %MEMORY, align 4
  br label %356

356:                                              ; preds = %316
  %357 = load i32, ptr %NEXT_PC, align 4
  store i32 %357, ptr %PC, align 4
  %358 = add i32 %357, 2
  store i32 %358, ptr %NEXT_PC, align 4
  %359 = load i32, ptr %NEXT_PC, align 4
  %360 = add i32 %359, 19
  %361 = load i32, ptr %NEXT_PC, align 4
  %362 = load ptr, ptr %MEMORY, align 4
  %363 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %364 = load i8, ptr %363, align 1
  %365 = icmp eq i8 %364, 0
  %366 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %365) #3
  %367 = zext i1 %366 to i8
  store i8 %367, ptr %BRANCH_TAKEN, align 1
  %368 = select i1 %366, i32 %360, i32 %361
  store i32 %368, ptr %NEXT_PC, align 4
  store ptr %362, ptr %MEMORY, align 4
  %369 = load i8, ptr %BRANCH_TAKEN, align 1
  %370 = icmp eq i8 %369, 1
  br i1 %370, label %371, label %380

371:                                              ; preds = %1111, %987, %539, %477, %421, %356
  %372 = load i32, ptr %NEXT_PC, align 4
  store i32 %372, ptr %PC, align 4
  %373 = add i32 %372, 3
  store i32 %373, ptr %NEXT_PC, align 4
  %374 = load i32, ptr %EAX, align 4
  %375 = load i32, ptr %DSBASE, align 4
  %376 = add i32 %374, %375
  %377 = load ptr, ptr %MEMORY, align 4
  %378 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %377, i32 noundef %376) #2
  %379 = zext i8 %378 to i32
  store i32 %379, ptr %ECX, align 4
  store ptr %377, ptr %MEMORY, align 4
  br label %543

380:                                              ; preds = %356
  %381 = load i32, ptr %NEXT_PC, align 4
  store i32 %381, ptr %PC, align 4
  %382 = add i32 %381, 4
  store i32 %382, ptr %NEXT_PC, align 4
  %383 = load i32, ptr %EAX, align 4
  %384 = load i32, ptr %DSBASE, align 4
  %385 = add i32 %383, 1
  %386 = add i32 %385, %384
  %387 = load ptr, ptr %MEMORY, align 4
  %388 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %387, i32 noundef %386) #2
  %389 = sub i8 %388, -69
  %390 = zext i8 %388 to i32
  %391 = icmp ult i8 %388, -69
  %392 = zext i8 %389 to i32
  %393 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %391, i32 noundef %390, i32 noundef 187, i32 noundef %392) #2
  %394 = zext i1 %393 to i8
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %394, ptr %395, align 1
  %396 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %389)
  %397 = and i8 %396, 1
  %398 = xor i8 %397, 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %398, ptr %399, align 1
  %400 = xor i8 %389, %388
  %401 = xor i8 %400, -69
  %402 = lshr i8 %401, 4
  %403 = and i8 %402, 1
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %403, ptr %404, align 1
  %405 = icmp eq i8 %388, -69
  %406 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %405, i32 noundef %390, i32 noundef 187, i32 noundef %392) #2
  %407 = zext i1 %406 to i8
  %408 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %407, ptr %408, align 1
  %409 = icmp slt i8 %389, 0
  %410 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %409, i32 noundef %390, i32 noundef 187, i32 noundef %392) #2
  %411 = zext i1 %410 to i8
  %412 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %411, ptr %412, align 1
  %413 = xor i8 %388, -69
  %414 = lshr i8 %413, 7
  %415 = lshr i8 %400, 7
  %416 = add nuw nsw i8 %415, %414
  %417 = icmp eq i8 %416, 2
  %418 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %417, i32 noundef %390, i32 noundef 187, i32 noundef %392) #2
  %419 = zext i1 %418 to i8
  %420 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %419, ptr %420, align 1
  store ptr %387, ptr %MEMORY, align 4
  br label %421

421:                                              ; preds = %380
  %422 = load i32, ptr %NEXT_PC, align 4
  store i32 %422, ptr %PC, align 4
  %423 = add i32 %422, 2
  store i32 %423, ptr %NEXT_PC, align 4
  %424 = load i32, ptr %NEXT_PC, align 4
  %425 = add i32 %424, 13
  %426 = load i32, ptr %NEXT_PC, align 4
  %427 = load ptr, ptr %MEMORY, align 4
  %428 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %429 = load i8, ptr %428, align 1
  %430 = icmp eq i8 %429, 0
  %431 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %430) #3
  %432 = zext i1 %431 to i8
  store i8 %432, ptr %BRANCH_TAKEN, align 1
  %433 = select i1 %431, i32 %425, i32 %426
  store i32 %433, ptr %NEXT_PC, align 4
  store ptr %427, ptr %MEMORY, align 4
  %434 = load i8, ptr %BRANCH_TAKEN, align 1
  %435 = icmp eq i8 %434, 1
  br i1 %435, label %371, label %436

436:                                              ; preds = %421
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 4
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %EAX, align 4
  %440 = load i32, ptr %DSBASE, align 4
  %441 = add i32 %439, 2
  %442 = add i32 %441, %440
  %443 = load ptr, ptr %MEMORY, align 4
  %444 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %443, i32 noundef %442) #2
  %445 = sub i8 %444, -65
  %446 = zext i8 %444 to i32
  %447 = icmp ult i8 %444, -65
  %448 = zext i8 %445 to i32
  %449 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %447, i32 noundef %446, i32 noundef 191, i32 noundef %448) #2
  %450 = zext i1 %449 to i8
  %451 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %450, ptr %451, align 1
  %452 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %445)
  %453 = and i8 %452, 1
  %454 = xor i8 %453, 1
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %454, ptr %455, align 1
  %456 = xor i8 %445, %444
  %457 = xor i8 %456, -65
  %458 = lshr i8 %457, 4
  %459 = and i8 %458, 1
  %460 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %459, ptr %460, align 1
  %461 = icmp eq i8 %444, -65
  %462 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %461, i32 noundef %446, i32 noundef 191, i32 noundef %448) #2
  %463 = zext i1 %462 to i8
  %464 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %463, ptr %464, align 1
  %465 = icmp slt i8 %445, 0
  %466 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %465, i32 noundef %446, i32 noundef 191, i32 noundef %448) #2
  %467 = zext i1 %466 to i8
  %468 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %467, ptr %468, align 1
  %469 = xor i8 %444, -65
  %470 = lshr i8 %469, 7
  %471 = lshr i8 %456, 7
  %472 = add nuw nsw i8 %471, %470
  %473 = icmp eq i8 %472, 2
  %474 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %473, i32 noundef %446, i32 noundef 191, i32 noundef %448) #2
  %475 = zext i1 %474 to i8
  %476 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %475, ptr %476, align 1
  store ptr %443, ptr %MEMORY, align 4
  br label %477

477:                                              ; preds = %436
  %478 = load i32, ptr %NEXT_PC, align 4
  store i32 %478, ptr %PC, align 4
  %479 = add i32 %478, 2
  store i32 %479, ptr %NEXT_PC, align 4
  %480 = load i32, ptr %NEXT_PC, align 4
  %481 = add i32 %480, 7
  %482 = load i32, ptr %NEXT_PC, align 4
  %483 = load ptr, ptr %MEMORY, align 4
  %484 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %485 = load i8, ptr %484, align 1
  %486 = icmp eq i8 %485, 0
  %487 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %486) #3
  %488 = zext i1 %487 to i8
  store i8 %488, ptr %BRANCH_TAKEN, align 1
  %489 = select i1 %487, i32 %481, i32 %482
  store i32 %489, ptr %NEXT_PC, align 4
  store ptr %483, ptr %MEMORY, align 4
  %490 = load i8, ptr %BRANCH_TAKEN, align 1
  %491 = icmp eq i8 %490, 1
  br i1 %491, label %371, label %492

492:                                              ; preds = %477
  %493 = load i32, ptr %NEXT_PC, align 4
  store i32 %493, ptr %PC, align 4
  %494 = add i32 %493, 3
  store i32 %494, ptr %NEXT_PC, align 4
  %495 = load i32, ptr %EAX, align 4
  %496 = load ptr, ptr %MEMORY, align 4
  %497 = add i32 3, %495
  store i32 %497, ptr %EAX, align 4
  %498 = icmp ult i32 %497, %495
  %499 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %498, i32 noundef %495, i32 noundef 3, i32 noundef %497) #2
  %500 = zext i1 %499 to i8
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %500, ptr %501, align 1
  %502 = trunc i32 %497 to i8
  %503 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %502)
  %504 = and i8 %503, 1
  %505 = xor i8 %504, 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %505, ptr %506, align 1
  %507 = xor i32 %497, %495
  %508 = xor i32 %507, 3
  %509 = trunc i32 %508 to i8
  %510 = lshr i8 %509, 4
  %511 = and i8 %510, 1
  %512 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %511, ptr %512, align 1
  %513 = icmp eq i32 %497, 0
  %514 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %513, i32 noundef %495, i32 noundef 3, i32 noundef %497) #2
  %515 = zext i1 %514 to i8
  %516 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %515, ptr %516, align 1
  %517 = icmp slt i32 %497, 0
  %518 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %517, i32 noundef %495, i32 noundef 3, i32 noundef %497) #2
  %519 = zext i1 %518 to i8
  %520 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %519, ptr %520, align 1
  %521 = lshr i32 %507, 31
  %522 = xor i32 %497, 3
  %523 = lshr i32 %522, 31
  %524 = add nuw nsw i32 %521, %523
  %525 = icmp eq i32 %524, 2
  %526 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %525, i32 noundef %495, i32 noundef 3, i32 noundef %497) #2
  %527 = zext i1 %526 to i8
  %528 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %527, ptr %528, align 1
  store ptr %496, ptr %MEMORY, align 4
  br label %529

529:                                              ; preds = %492
  %530 = load i32, ptr %NEXT_PC, align 4
  store i32 %530, ptr %PC, align 4
  %531 = add i32 %530, 3
  store i32 %531, ptr %NEXT_PC, align 4
  %532 = load i32, ptr %EBP, align 4
  %533 = load i32, ptr %SSBASE, align 4
  %534 = add i32 %532, 8
  %535 = add i32 %534, %533
  %536 = load i32, ptr %EAX, align 4
  %537 = load ptr, ptr %MEMORY, align 4
  %538 = call noundef ptr @__remill_write_memory_32(ptr noundef %537, i32 noundef %535, i32 noundef %536) #2
  store ptr %538, ptr %MEMORY, align 4
  br label %539

539:                                              ; preds = %529
  %540 = load i32, ptr %NEXT_PC, align 4
  store i32 %540, ptr %PC, align 4
  %541 = add i32 %540, 1
  store i32 %541, ptr %NEXT_PC, align 4
  %542 = load ptr, ptr %MEMORY, align 4
  store ptr %542, ptr %MEMORY, align 4
  br label %371

543:                                              ; preds = %371
  %544 = load i32, ptr %NEXT_PC, align 4
  store i32 %544, ptr %PC, align 4
  %545 = add i32 %544, 7
  store i32 %545, ptr %NEXT_PC, align 4
  %546 = load i32, ptr %ECX, align 4
  %547 = load i32, ptr %DSBASE, align 4
  %548 = add i32 %546, 11789920
  %549 = add i32 %548, %547
  %550 = load ptr, ptr %MEMORY, align 4
  %551 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %550, i32 noundef %549) #2
  %552 = zext i8 %551 to i32
  %553 = zext i8 %551 to i32
  %554 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %552, i32 noundef 0, i32 noundef %553) #2
  %555 = zext i1 %554 to i8
  %556 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %555, ptr %556, align 1
  %557 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %551)
  %558 = and i8 %557, 1
  %559 = xor i8 %558, 1
  %560 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %559, ptr %560, align 1
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %561, align 1
  %562 = icmp eq i8 %551, 0
  %563 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %562, i32 noundef %552, i32 noundef 0, i32 noundef %553) #2
  %564 = zext i1 %563 to i8
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %564, ptr %565, align 1
  %566 = icmp slt i8 %551, 0
  %567 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %566, i32 noundef %552, i32 noundef 0, i32 noundef %553) #2
  %568 = zext i1 %567 to i8
  %569 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %568, ptr %569, align 1
  %570 = lshr i8 %551, 7
  %571 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %552, i32 noundef 0, i32 noundef %553) #2
  %572 = zext i1 %571 to i8
  %573 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %572, ptr %573, align 1
  store ptr %550, ptr %MEMORY, align 4
  br label %574

574:                                              ; preds = %543
  %575 = load i32, ptr %NEXT_PC, align 4
  store i32 %575, ptr %PC, align 4
  %576 = add i32 %575, 2
  store i32 %576, ptr %NEXT_PC, align 4
  %577 = load i32, ptr %NEXT_PC, align 4
  %578 = add i32 %577, 18
  %579 = load i32, ptr %NEXT_PC, align 4
  %580 = load ptr, ptr %MEMORY, align 4
  %581 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %582 = load i8, ptr %581, align 1
  %583 = icmp ne i8 %582, 0
  %584 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %583) #3
  %585 = zext i1 %584 to i8
  store i8 %585, ptr %BRANCH_TAKEN, align 1
  %586 = select i1 %584, i32 %578, i32 %579
  store i32 %586, ptr %NEXT_PC, align 4
  store ptr %580, ptr %MEMORY, align 4
  %587 = load i8, ptr %BRANCH_TAKEN, align 1
  %588 = icmp eq i8 %587, 1
  br i1 %588, label %589, label %599

589:                                              ; preds = %678, %574
  %590 = load i32, ptr %NEXT_PC, align 4
  store i32 %590, ptr %PC, align 4
  %591 = add i32 %590, 3
  store i32 %591, ptr %NEXT_PC, align 4
  %592 = load i32, ptr %EBP, align 4
  %593 = load i32, ptr %SSBASE, align 4
  %594 = add i32 %592, 8
  %595 = add i32 %594, %593
  %596 = load i32, ptr %EAX, align 4
  %597 = load ptr, ptr %MEMORY, align 4
  %598 = call noundef ptr @__remill_write_memory_32(ptr noundef %597, i32 noundef %595, i32 noundef %596) #2
  store ptr %598, ptr %MEMORY, align 4
  br label %693

599:                                              ; preds = %574
  %600 = load i32, ptr %NEXT_PC, align 4
  store i32 %600, ptr %PC, align 4
  %601 = add i32 %600, 4
  store i32 %601, ptr %NEXT_PC, align 4
  %602 = load i32, ptr %EAX, align 4
  %603 = load i32, ptr %DSBASE, align 4
  %604 = add i32 %602, %603
  %605 = load ptr, ptr %MEMORY, align 4
  store ptr %605, ptr %MEMORY, align 4
  br label %606

606:                                              ; preds = %678, %599
  %607 = load i32, ptr %NEXT_PC, align 4
  store i32 %607, ptr %PC, align 4
  %608 = add i32 %607, 4
  store i32 %608, ptr %NEXT_PC, align 4
  %609 = load i32, ptr %EAX, align 4
  %610 = load i32, ptr %DSBASE, align 4
  %611 = add i32 %609, 1
  %612 = add i32 %611, %610
  %613 = load ptr, ptr %MEMORY, align 4
  %614 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %613, i32 noundef %612) #2
  %615 = zext i8 %614 to i32
  store i32 %615, ptr %ECX, align 4
  store ptr %613, ptr %MEMORY, align 4
  br label %616

616:                                              ; preds = %606
  %617 = load i32, ptr %NEXT_PC, align 4
  store i32 %617, ptr %PC, align 4
  %618 = add i32 %617, 1
  store i32 %618, ptr %NEXT_PC, align 4
  %619 = load i32, ptr %EAX, align 4
  %620 = load ptr, ptr %MEMORY, align 4
  %621 = add i32 %619, 1
  store i32 %621, ptr %EAX, align 4
  %622 = trunc i32 %621 to i8
  %623 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %622)
  %624 = and i8 %623, 1
  %625 = xor i8 %624, 1
  %626 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %625, ptr %626, align 1
  %627 = xor i32 %621, %619
  %628 = trunc i32 %627 to i8
  %629 = lshr i8 %628, 4
  %630 = and i8 %629, 1
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %630, ptr %631, align 1
  %632 = icmp eq i32 %621, 0
  %633 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %632, i32 noundef %619, i32 noundef 1, i32 noundef %621) #2
  %634 = zext i1 %633 to i8
  %635 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %634, ptr %635, align 1
  %636 = icmp slt i32 %621, 0
  %637 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %636, i32 noundef %619, i32 noundef 1, i32 noundef %621) #2
  %638 = zext i1 %637 to i8
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %638, ptr %639, align 1
  %640 = lshr i32 %627, 31
  %641 = lshr i32 %621, 31
  %642 = add nuw nsw i32 %640, %641
  %643 = icmp eq i32 %642, 2
  %644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %643, i32 noundef %619, i32 noundef 1, i32 noundef %621) #2
  %645 = zext i1 %644 to i8
  %646 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %645, ptr %646, align 1
  store ptr %620, ptr %MEMORY, align 4
  br label %647

647:                                              ; preds = %616
  %648 = load i32, ptr %NEXT_PC, align 4
  store i32 %648, ptr %PC, align 4
  %649 = add i32 %648, 7
  store i32 %649, ptr %NEXT_PC, align 4
  %650 = load i32, ptr %ECX, align 4
  %651 = load i32, ptr %DSBASE, align 4
  %652 = add i32 %650, 11789920
  %653 = add i32 %652, %651
  %654 = load ptr, ptr %MEMORY, align 4
  %655 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %654, i32 noundef %653) #2
  %656 = zext i8 %655 to i32
  %657 = zext i8 %655 to i32
  %658 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %656, i32 noundef 0, i32 noundef %657) #2
  %659 = zext i1 %658 to i8
  %660 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %659, ptr %660, align 1
  %661 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %655)
  %662 = and i8 %661, 1
  %663 = xor i8 %662, 1
  %664 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %663, ptr %664, align 1
  %665 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %665, align 1
  %666 = icmp eq i8 %655, 0
  %667 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %666, i32 noundef %656, i32 noundef 0, i32 noundef %657) #2
  %668 = zext i1 %667 to i8
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %668, ptr %669, align 1
  %670 = icmp slt i8 %655, 0
  %671 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %670, i32 noundef %656, i32 noundef 0, i32 noundef %657) #2
  %672 = zext i1 %671 to i8
  %673 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %672, ptr %673, align 1
  %674 = lshr i8 %655, 7
  %675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %656, i32 noundef 0, i32 noundef %657) #2
  %676 = zext i1 %675 to i8
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %676, ptr %677, align 1
  store ptr %654, ptr %MEMORY, align 4
  br label %678

678:                                              ; preds = %647
  %679 = load i32, ptr %NEXT_PC, align 4
  store i32 %679, ptr %PC, align 4
  %680 = add i32 %679, 2
  store i32 %680, ptr %NEXT_PC, align 4
  %681 = load i32, ptr %NEXT_PC, align 4
  %682 = sub i32 %681, 14
  %683 = load i32, ptr %NEXT_PC, align 4
  %684 = load ptr, ptr %MEMORY, align 4
  %685 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %686 = load i8, ptr %685, align 1
  %687 = icmp eq i8 %686, 0
  %688 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %687) #3
  %689 = zext i1 %688 to i8
  store i8 %689, ptr %BRANCH_TAKEN, align 1
  %690 = select i1 %688, i32 %682, i32 %683
  store i32 %690, ptr %NEXT_PC, align 4
  store ptr %684, ptr %MEMORY, align 4
  %691 = load i8, ptr %BRANCH_TAKEN, align 1
  %692 = icmp eq i8 %691, 1
  br i1 %692, label %606, label %589

693:                                              ; preds = %589
  %694 = load i32, ptr %NEXT_PC, align 4
  store i32 %694, ptr %PC, align 4
  %695 = add i32 %694, 2
  store i32 %695, ptr %NEXT_PC, align 4
  %696 = load i32, ptr %EAX, align 4
  %697 = load i32, ptr %DSBASE, align 4
  %698 = add i32 %696, %697
  %699 = load ptr, ptr %MEMORY, align 4
  %700 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %699, i32 noundef %698) #2
  store i8 %700, ptr %CL, align 1
  store ptr %699, ptr %MEMORY, align 4
  br label %701

701:                                              ; preds = %693
  %702 = load i32, ptr %NEXT_PC, align 4
  store i32 %702, ptr %PC, align 4
  %703 = add i32 %702, 2
  store i32 %703, ptr %NEXT_PC, align 4
  %704 = load i8, ptr %CL, align 1
  %705 = zext i8 %704 to i32
  %706 = load i8, ptr %CL, align 1
  %707 = zext i8 %706 to i32
  %708 = load ptr, ptr %MEMORY, align 4
  %709 = and i32 %707, %705
  %710 = trunc i32 %709 to i8
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %711, align 1
  %712 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %710)
  %713 = and i8 %712, 1
  %714 = xor i8 %713, 1
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %714, ptr %715, align 1
  %716 = and i32 %709, 255
  %717 = icmp eq i8 %710, 0
  %718 = and i32 %705, 255
  %719 = and i32 %707, 255
  %720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %717, i32 noundef %718, i32 noundef %719, i32 noundef %716) #2
  %721 = zext i1 %720 to i8
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %721, ptr %722, align 1
  %723 = icmp slt i8 %710, 0
  %724 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %723, i32 noundef %718, i32 noundef %719, i32 noundef %716) #2
  %725 = zext i1 %724 to i8
  %726 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %725, ptr %726, align 1
  %727 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %727, align 1
  %728 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %728, align 1
  %729 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %729, ptr %728, align 1
  store ptr %708, ptr %MEMORY, align 4
  br label %730

730:                                              ; preds = %701
  %731 = load i32, ptr %NEXT_PC, align 4
  store i32 %731, ptr %PC, align 4
  %732 = add i32 %731, 2
  store i32 %732, ptr %NEXT_PC, align 4
  %733 = load i32, ptr %NEXT_PC, align 4
  %734 = add i32 %733, 79
  %735 = load i32, ptr %NEXT_PC, align 4
  %736 = load ptr, ptr %MEMORY, align 4
  %737 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %738 = load i8, ptr %737, align 1
  %739 = icmp ne i8 %738, 0
  %740 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %739) #3
  %741 = zext i1 %740 to i8
  store i8 %741, ptr %BRANCH_TAKEN, align 1
  %742 = select i1 %740, i32 %734, i32 %735
  store i32 %742, ptr %NEXT_PC, align 4
  store ptr %736, ptr %MEMORY, align 4
  %743 = load i8, ptr %BRANCH_TAKEN, align 1
  %744 = icmp eq i8 %743, 1
  br i1 %744, label %745, label %756

745:                                              ; preds = %730
  %746 = load i32, ptr %NEXT_PC, align 4
  store i32 %746, ptr %PC, align 4
  %747 = add i32 %746, 1
  store i32 %747, ptr %NEXT_PC, align 4
  %748 = load ptr, ptr %MEMORY, align 4
  %749 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %750 = load i32, ptr %749, align 8
  %751 = add i32 %750, 4
  store i32 %751, ptr %749, align 8
  %752 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %753 = load i32, ptr %752, align 8
  %754 = add i32 %753, %750
  %755 = call noundef i32 @__remill_read_memory_32(ptr noundef %748, i32 noundef %754) #2
  store i32 %755, ptr %ESI, align 4
  store ptr %748, ptr %MEMORY, align 4
  br label %1118

756:                                              ; preds = %730
  %757 = load i32, ptr %NEXT_PC, align 4
  store i32 %757, ptr %PC, align 4
  %758 = add i32 %757, 3
  store i32 %758, ptr %NEXT_PC, align 4
  %759 = load i8, ptr %CL, align 1
  %760 = zext i8 %759 to i32
  %761 = load ptr, ptr %MEMORY, align 4
  %762 = sub i8 %759, 60
  %763 = and i32 %760, 255
  %764 = icmp ult i8 %759, 60
  %765 = zext i8 %762 to i32
  %766 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %764, i32 noundef %763, i32 noundef 60, i32 noundef %765) #2
  %767 = zext i1 %766 to i8
  %768 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %767, ptr %768, align 1
  %769 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %762)
  %770 = and i8 %769, 1
  %771 = xor i8 %770, 1
  %772 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %771, ptr %772, align 1
  %773 = xor i8 %762, %759
  %774 = xor i8 %773, 60
  %775 = lshr i8 %774, 4
  %776 = and i8 %775, 1
  %777 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %776, ptr %777, align 1
  %778 = icmp eq i8 %759, 60
  %779 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %778, i32 noundef %763, i32 noundef 60, i32 noundef %765) #2
  %780 = zext i1 %779 to i8
  %781 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %780, ptr %781, align 1
  %782 = icmp slt i8 %762, 0
  %783 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %782, i32 noundef %763, i32 noundef 60, i32 noundef %765) #2
  %784 = zext i1 %783 to i8
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %784, ptr %785, align 1
  %786 = xor i8 60, %759
  %787 = lshr i8 %786, 7
  %788 = lshr i8 %773, 7
  %789 = add nuw nsw i8 %788, %787
  %790 = icmp eq i8 %789, 2
  %791 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %790, i32 noundef %763, i32 noundef 60, i32 noundef %765) #2
  %792 = zext i1 %791 to i8
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %792, ptr %793, align 1
  store ptr %761, ptr %MEMORY, align 4
  br label %794

794:                                              ; preds = %756
  %795 = load i32, ptr %NEXT_PC, align 4
  store i32 %795, ptr %PC, align 4
  %796 = add i32 %795, 2
  store i32 %796, ptr %NEXT_PC, align 4
  %797 = load i32, ptr %NEXT_PC, align 4
  %798 = add i32 %797, 81
  %799 = load i32, ptr %NEXT_PC, align 4
  %800 = load ptr, ptr %MEMORY, align 4
  %801 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %802 = load i8, ptr %801, align 1
  %803 = icmp eq i8 %802, 0
  %804 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %803) #3
  %805 = zext i1 %804 to i8
  store i8 %805, ptr %BRANCH_TAKEN, align 1
  %806 = select i1 %804, i32 %798, i32 %799
  store i32 %806, ptr %NEXT_PC, align 4
  store ptr %800, ptr %MEMORY, align 4
  %807 = load i8, ptr %BRANCH_TAKEN, align 1
  %808 = icmp eq i8 %807, 1
  br i1 %808, label %809, label %821

809:                                              ; preds = %794
  %810 = load i32, ptr %NEXT_PC, align 4
  store i32 %810, ptr %PC, align 4
  %811 = add i32 %810, 1
  store i32 %811, ptr %NEXT_PC, align 4
  %812 = load i32, ptr %EAX, align 4
  %813 = load ptr, ptr %MEMORY, align 4
  %814 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %815 = load i32, ptr %814, align 8
  %816 = add i32 %815, -4
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %818 = load i32, ptr %817, align 8
  %819 = add i32 %816, %818
  %820 = call noundef ptr @__remill_write_memory_32(ptr noundef %813, i32 noundef %819, i32 noundef %812) #2
  store i32 %816, ptr %814, align 8
  store ptr %820, ptr %MEMORY, align 4
  br label %1151

821:                                              ; preds = %794
  %822 = load i32, ptr %NEXT_PC, align 4
  store i32 %822, ptr %PC, align 4
  %823 = add i32 %822, 1
  store i32 %823, ptr %NEXT_PC, align 4
  %824 = load i32, ptr %EAX, align 4
  %825 = load ptr, ptr %MEMORY, align 4
  %826 = add i32 %824, 1
  store i32 %826, ptr %EAX, align 4
  %827 = trunc i32 %826 to i8
  %828 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %827)
  %829 = and i8 %828, 1
  %830 = xor i8 %829, 1
  %831 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %830, ptr %831, align 1
  %832 = xor i32 %826, %824
  %833 = trunc i32 %832 to i8
  %834 = lshr i8 %833, 4
  %835 = and i8 %834, 1
  %836 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %835, ptr %836, align 1
  %837 = icmp eq i32 %826, 0
  %838 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %837, i32 noundef %824, i32 noundef 1, i32 noundef %826) #2
  %839 = zext i1 %838 to i8
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %839, ptr %840, align 1
  %841 = icmp slt i32 %826, 0
  %842 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %841, i32 noundef %824, i32 noundef 1, i32 noundef %826) #2
  %843 = zext i1 %842 to i8
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %843, ptr %844, align 1
  %845 = lshr i32 %832, 31
  %846 = lshr i32 %826, 31
  %847 = add nuw nsw i32 %845, %846
  %848 = icmp eq i32 %847, 2
  %849 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %848, i32 noundef %824, i32 noundef 1, i32 noundef %826) #2
  %850 = zext i1 %849 to i8
  %851 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %850, ptr %851, align 1
  store ptr %825, ptr %MEMORY, align 4
  br label %852

852:                                              ; preds = %821
  %853 = load i32, ptr %NEXT_PC, align 4
  store i32 %853, ptr %PC, align 4
  %854 = add i32 %853, 2
  store i32 %854, ptr %NEXT_PC, align 4
  %855 = load i32, ptr %ESI, align 4
  %856 = load ptr, ptr %MEMORY, align 4
  store i32 %855, ptr %ECX, align 4
  store ptr %856, ptr %MEMORY, align 4
  br label %857

857:                                              ; preds = %852
  %858 = load i32, ptr %NEXT_PC, align 4
  store i32 %858, ptr %PC, align 4
  %859 = add i32 %858, 3
  store i32 %859, ptr %NEXT_PC, align 4
  %860 = load i32, ptr %EBP, align 4
  %861 = load i32, ptr %SSBASE, align 4
  %862 = add i32 %860, 8
  %863 = add i32 %862, %861
  %864 = load i32, ptr %EAX, align 4
  %865 = load ptr, ptr %MEMORY, align 4
  %866 = call noundef ptr @__remill_write_memory_32(ptr noundef %865, i32 noundef %863, i32 noundef %864) #2
  store ptr %866, ptr %MEMORY, align 4
  br label %867

867:                                              ; preds = %857
  %868 = load i32, ptr %NEXT_PC, align 4
  store i32 %868, ptr %PC, align 4
  %869 = add i32 %868, 3
  store i32 %869, ptr %NEXT_PC, align 4
  %870 = load i32, ptr %EBP, align 4
  %871 = add i32 %870, 8
  %872 = load ptr, ptr %MEMORY, align 4
  store i32 %871, ptr %EAX, align 4
  store ptr %872, ptr %MEMORY, align 4
  br label %873

873:                                              ; preds = %867
  %874 = load i32, ptr %NEXT_PC, align 4
  store i32 %874, ptr %PC, align 4
  %875 = add i32 %874, 1
  store i32 %875, ptr %NEXT_PC, align 4
  %876 = load i32, ptr %EAX, align 4
  %877 = load ptr, ptr %MEMORY, align 4
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %879 = load i32, ptr %878, align 8
  %880 = add i32 %879, -4
  %881 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %882 = load i32, ptr %881, align 8
  %883 = add i32 %880, %882
  %884 = call noundef ptr @__remill_write_memory_32(ptr noundef %877, i32 noundef %883, i32 noundef %876) #2
  store i32 %880, ptr %878, align 8
  store ptr %884, ptr %MEMORY, align 4
  br label %885

885:                                              ; preds = %873
  %886 = load i32, ptr %NEXT_PC, align 4
  store i32 %886, ptr %PC, align 4
  %887 = add i32 %886, 5
  store i32 %887, ptr %NEXT_PC, align 4
  %888 = load i32, ptr %NEXT_PC, align 4
  %889 = add i32 %888, 2613
  %890 = load i32, ptr %NEXT_PC, align 4
  %891 = load ptr, ptr %MEMORY, align 4
  %892 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %893 = load i32, ptr %892, align 8
  %894 = add i32 %893, -4
  %895 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %896 = load i32, ptr %895, align 8
  %897 = add i32 %894, %896
  %898 = call noundef ptr @__remill_write_memory_32(ptr noundef %891, i32 noundef %897, i32 noundef %890) #2
  store i32 %894, ptr %892, align 8
  %899 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %889, ptr %899, align 8
  store i32 %889, ptr %NEXT_PC, align 4
  store i32 %890, ptr %RETURN_PC, align 4
  store ptr %898, ptr %MEMORY, align 4
  %900 = load ptr, ptr %MEMORY, align 4
  %901 = load i32, ptr %PC, align 4
  %902 = call ptr @sub_417310(ptr %state, i32 %901, ptr %900)
  %903 = load i32, ptr %RETURN_PC, align 4
  store i32 %903, ptr %NEXT_PC, align 4
  br label %904

904:                                              ; preds = %885
  %905 = load i32, ptr %NEXT_PC, align 4
  store i32 %905, ptr %PC, align 4
  %906 = add i32 %905, 2
  store i32 %906, ptr %NEXT_PC, align 4
  %907 = load i32, ptr %EAX, align 4
  %908 = load ptr, ptr %MEMORY, align 4
  store i32 %907, ptr %ECX, align 4
  store ptr %908, ptr %MEMORY, align 4
  br label %909

909:                                              ; preds = %904
  %910 = load i32, ptr %NEXT_PC, align 4
  store i32 %910, ptr %PC, align 4
  %911 = add i32 %910, 2
  store i32 %911, ptr %NEXT_PC, align 4
  %912 = load i32, ptr %ECX, align 4
  %913 = load i32, ptr %ECX, align 4
  %914 = load ptr, ptr %MEMORY, align 4
  %915 = and i32 %913, %912
  %916 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %916, align 1
  %917 = trunc i32 %915 to i8
  %918 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %917)
  %919 = and i8 %918, 1
  %920 = xor i8 %919, 1
  %921 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %920, ptr %921, align 1
  %922 = icmp eq i32 %915, 0
  %923 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %922, i32 noundef %912, i32 noundef %913, i32 noundef %915) #2
  %924 = zext i1 %923 to i8
  %925 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %924, ptr %925, align 1
  %926 = icmp slt i32 %915, 0
  %927 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %926, i32 noundef %912, i32 noundef %913, i32 noundef %915) #2
  %928 = zext i1 %927 to i8
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %928, ptr %929, align 1
  %930 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %930, align 1
  %931 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %931, align 1
  %932 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %932, ptr %931, align 1
  store ptr %914, ptr %MEMORY, align 4
  br label %933

933:                                              ; preds = %909
  %934 = load i32, ptr %NEXT_PC, align 4
  store i32 %934, ptr %PC, align 4
  %935 = add i32 %934, 2
  store i32 %935, ptr %NEXT_PC, align 4
  %936 = load i32, ptr %NEXT_PC, align 4
  %937 = add i32 %936, 5
  %938 = load i32, ptr %NEXT_PC, align 4
  %939 = load ptr, ptr %MEMORY, align 4
  %940 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %941 = load i8, ptr %940, align 1
  %942 = icmp eq i8 %941, 0
  %943 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %942) #3
  %944 = zext i1 %943 to i8
  store i8 %944, ptr %BRANCH_TAKEN, align 1
  %945 = select i1 %943, i32 %937, i32 %938
  store i32 %945, ptr %NEXT_PC, align 4
  store ptr %939, ptr %MEMORY, align 4
  %946 = load i8, ptr %BRANCH_TAKEN, align 1
  %947 = icmp eq i8 %946, 1
  br i1 %947, label %948, label %978

948:                                              ; preds = %933
  %949 = load i32, ptr %NEXT_PC, align 4
  store i32 %949, ptr %PC, align 4
  %950 = add i32 %949, 4
  store i32 %950, ptr %NEXT_PC, align 4
  %951 = load i32, ptr %ESI, align 4
  %952 = load i32, ptr %DSBASE, align 4
  %953 = add i32 %951, 24
  %954 = add i32 %953, %952
  %955 = load ptr, ptr %MEMORY, align 4
  %956 = call noundef i32 @__remill_read_memory_32(ptr noundef %955, i32 noundef %954) #2
  %957 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %956, i32 noundef 0, i32 noundef %956) #2
  %958 = zext i1 %957 to i8
  %959 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %958, ptr %959, align 1
  %960 = trunc i32 %956 to i8
  %961 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %960)
  %962 = and i8 %961, 1
  %963 = xor i8 %962, 1
  %964 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %963, ptr %964, align 1
  %965 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %965, align 1
  %966 = icmp eq i32 %956, 0
  %967 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %966, i32 noundef %956, i32 noundef 0, i32 noundef %956) #2
  %968 = zext i1 %967 to i8
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %968, ptr %969, align 1
  %970 = icmp slt i32 %956, 0
  %971 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %970, i32 noundef %956, i32 noundef 0, i32 noundef %956) #2
  %972 = zext i1 %971 to i8
  %973 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %972, ptr %973, align 1
  %974 = lshr i32 %956, 31
  %975 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %956, i32 noundef 0, i32 noundef %956) #2
  %976 = zext i1 %975 to i8
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %976, ptr %977, align 1
  store ptr %955, ptr %MEMORY, align 4
  br label %994

978:                                              ; preds = %933
  %979 = load i32, ptr %NEXT_PC, align 4
  store i32 %979, ptr %PC, align 4
  %980 = add i32 %979, 3
  store i32 %980, ptr %NEXT_PC, align 4
  %981 = load i32, ptr %EBP, align 4
  %982 = load i32, ptr %SSBASE, align 4
  %983 = add i32 %981, 8
  %984 = add i32 %983, %982
  %985 = load ptr, ptr %MEMORY, align 4
  %986 = call noundef i32 @__remill_read_memory_32(ptr noundef %985, i32 noundef %984) #2
  store i32 %986, ptr %EAX, align 4
  store ptr %985, ptr %MEMORY, align 4
  br label %987

987:                                              ; preds = %978
  %988 = load i32, ptr %NEXT_PC, align 4
  store i32 %988, ptr %PC, align 4
  %989 = add i32 %988, 2
  store i32 %989, ptr %NEXT_PC, align 4
  %990 = load i32, ptr %NEXT_PC, align 4
  %991 = sub i32 %990, 70
  %992 = load ptr, ptr %MEMORY, align 4
  %993 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %991, ptr %993, align 8
  store i32 %991, ptr %NEXT_PC, align 4
  store ptr %992, ptr %MEMORY, align 4
  br label %371

994:                                              ; preds = %948
  %995 = load i32, ptr %NEXT_PC, align 4
  store i32 %995, ptr %PC, align 4
  %996 = add i32 %995, 2
  store i32 %996, ptr %NEXT_PC, align 4
  %997 = load i32, ptr %NEXT_PC, align 4
  %998 = add i32 %997, 14
  %999 = load i32, ptr %NEXT_PC, align 4
  %1000 = load ptr, ptr %MEMORY, align 4
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1002 = load i8, ptr %1001, align 1
  %1003 = icmp ne i8 %1002, 0
  %1004 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1003) #3
  %1005 = zext i1 %1004 to i8
  store i8 %1005, ptr %BRANCH_TAKEN, align 1
  %1006 = select i1 %1004, i32 %998, i32 %999
  store i32 %1006, ptr %NEXT_PC, align 4
  store ptr %1000, ptr %MEMORY, align 4
  %1007 = load i8, ptr %BRANCH_TAKEN, align 1
  %1008 = icmp eq i8 %1007, 1
  br i1 %1008, label %1009, label %1018

1009:                                             ; preds = %994
  %1010 = load i32, ptr %NEXT_PC, align 4
  store i32 %1010, ptr %PC, align 4
  %1011 = add i32 %1010, 7
  store i32 %1011, ptr %NEXT_PC, align 4
  %1012 = load i32, ptr %ECX, align 4
  %1013 = load i32, ptr %DSBASE, align 4
  %1014 = add i32 %1012, 40
  %1015 = add i32 %1014, %1013
  %1016 = load ptr, ptr %MEMORY, align 4
  %1017 = call noundef ptr @__remill_write_memory_32(ptr noundef %1016, i32 noundef %1015, i32 noundef 0) #2
  store ptr %1017, ptr %MEMORY, align 4
  br label %1073

1018:                                             ; preds = %994
  %1019 = load i32, ptr %NEXT_PC, align 4
  store i32 %1019, ptr %PC, align 4
  %1020 = add i32 %1019, 3
  store i32 %1020, ptr %NEXT_PC, align 4
  %1021 = load i32, ptr %ESI, align 4
  %1022 = load i32, ptr %DSBASE, align 4
  %1023 = add i32 %1021, 28
  %1024 = add i32 %1023, %1022
  %1025 = load ptr, ptr %MEMORY, align 4
  %1026 = call noundef i32 @__remill_read_memory_32(ptr noundef %1025, i32 noundef %1024) #2
  store i32 %1026, ptr %EAX, align 4
  store ptr %1025, ptr %MEMORY, align 4
  br label %1027

1027:                                             ; preds = %1018
  %1028 = load i32, ptr %NEXT_PC, align 4
  store i32 %1028, ptr %PC, align 4
  %1029 = add i32 %1028, 3
  store i32 %1029, ptr %NEXT_PC, align 4
  %1030 = load i32, ptr %ECX, align 4
  %1031 = load i32, ptr %DSBASE, align 4
  %1032 = add i32 %1030, 40
  %1033 = add i32 %1032, %1031
  %1034 = load i32, ptr %EAX, align 4
  %1035 = load ptr, ptr %MEMORY, align 4
  %1036 = call noundef ptr @__remill_write_memory_32(ptr noundef %1035, i32 noundef %1033, i32 noundef %1034) #2
  store ptr %1036, ptr %MEMORY, align 4
  br label %1037

1037:                                             ; preds = %1027
  %1038 = load i32, ptr %NEXT_PC, align 4
  store i32 %1038, ptr %PC, align 4
  %1039 = add i32 %1038, 3
  store i32 %1039, ptr %NEXT_PC, align 4
  %1040 = load i32, ptr %ESI, align 4
  %1041 = load i32, ptr %DSBASE, align 4
  %1042 = add i32 %1040, 28
  %1043 = add i32 %1042, %1041
  %1044 = load ptr, ptr %MEMORY, align 4
  %1045 = call noundef i32 @__remill_read_memory_32(ptr noundef %1044, i32 noundef %1043) #2
  store i32 %1045, ptr %EAX, align 4
  store ptr %1044, ptr %MEMORY, align 4
  br label %1046

1046:                                             ; preds = %1037
  %1047 = load i32, ptr %NEXT_PC, align 4
  store i32 %1047, ptr %PC, align 4
  %1048 = add i32 %1047, 3
  store i32 %1048, ptr %NEXT_PC, align 4
  %1049 = load i32, ptr %EAX, align 4
  %1050 = load i32, ptr %DSBASE, align 4
  %1051 = add i32 %1049, 44
  %1052 = add i32 %1051, %1050
  %1053 = load i32, ptr %ECX, align 4
  %1054 = load ptr, ptr %MEMORY, align 4
  %1055 = call noundef ptr @__remill_write_memory_32(ptr noundef %1054, i32 noundef %1052, i32 noundef %1053) #2
  store ptr %1055, ptr %MEMORY, align 4
  br label %1056

1056:                                             ; preds = %1046
  %1057 = load i32, ptr %NEXT_PC, align 4
  store i32 %1057, ptr %PC, align 4
  %1058 = add i32 %1057, 2
  store i32 %1058, ptr %NEXT_PC, align 4
  %1059 = load i32, ptr %NEXT_PC, align 4
  %1060 = add i32 %1059, 10
  %1061 = load ptr, ptr %MEMORY, align 4
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1060, ptr %1062, align 8
  store i32 %1060, ptr %NEXT_PC, align 4
  store ptr %1061, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1073, %1056
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 3
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load i32, ptr %ESI, align 4
  %1067 = load i32, ptr %DSBASE, align 4
  %1068 = add i32 %1066, 28
  %1069 = add i32 %1068, %1067
  %1070 = load i32, ptr %ECX, align 4
  %1071 = load ptr, ptr %MEMORY, align 4
  %1072 = call noundef ptr @__remill_write_memory_32(ptr noundef %1071, i32 noundef %1069, i32 noundef %1070) #2
  store ptr %1072, ptr %MEMORY, align 4
  br label %1083

1073:                                             ; preds = %1009
  %1074 = load i32, ptr %NEXT_PC, align 4
  store i32 %1074, ptr %PC, align 4
  %1075 = add i32 %1074, 3
  store i32 %1075, ptr %NEXT_PC, align 4
  %1076 = load i32, ptr %ESI, align 4
  %1077 = load i32, ptr %DSBASE, align 4
  %1078 = add i32 %1076, 24
  %1079 = add i32 %1078, %1077
  %1080 = load i32, ptr %ECX, align 4
  %1081 = load ptr, ptr %MEMORY, align 4
  %1082 = call noundef ptr @__remill_write_memory_32(ptr noundef %1081, i32 noundef %1079, i32 noundef %1080) #2
  store ptr %1082, ptr %MEMORY, align 4
  br label %1063

1083:                                             ; preds = %1063
  %1084 = load i32, ptr %NEXT_PC, align 4
  store i32 %1084, ptr %PC, align 4
  %1085 = add i32 %1084, 3
  store i32 %1085, ptr %NEXT_PC, align 4
  %1086 = load i32, ptr %ECX, align 4
  %1087 = load i32, ptr %DSBASE, align 4
  %1088 = add i32 %1086, 16
  %1089 = add i32 %1088, %1087
  %1090 = load i32, ptr %ESI, align 4
  %1091 = load ptr, ptr %MEMORY, align 4
  %1092 = call noundef ptr @__remill_write_memory_32(ptr noundef %1091, i32 noundef %1089, i32 noundef %1090) #2
  store ptr %1092, ptr %MEMORY, align 4
  br label %1093

1093:                                             ; preds = %1083
  %1094 = load i32, ptr %NEXT_PC, align 4
  store i32 %1094, ptr %PC, align 4
  %1095 = add i32 %1094, 7
  store i32 %1095, ptr %NEXT_PC, align 4
  %1096 = load i32, ptr %ECX, align 4
  %1097 = load i32, ptr %DSBASE, align 4
  %1098 = add i32 %1096, 44
  %1099 = add i32 %1098, %1097
  %1100 = load ptr, ptr %MEMORY, align 4
  %1101 = call noundef ptr @__remill_write_memory_32(ptr noundef %1100, i32 noundef %1099, i32 noundef 0) #2
  store ptr %1101, ptr %MEMORY, align 4
  br label %1102

1102:                                             ; preds = %1093
  %1103 = load i32, ptr %NEXT_PC, align 4
  store i32 %1103, ptr %PC, align 4
  %1104 = add i32 %1103, 3
  store i32 %1104, ptr %NEXT_PC, align 4
  %1105 = load i32, ptr %EBP, align 4
  %1106 = load i32, ptr %SSBASE, align 4
  %1107 = add i32 %1105, 8
  %1108 = add i32 %1107, %1106
  %1109 = load ptr, ptr %MEMORY, align 4
  %1110 = call noundef i32 @__remill_read_memory_32(ptr noundef %1109, i32 noundef %1108) #2
  store i32 %1110, ptr %EAX, align 4
  store ptr %1109, ptr %MEMORY, align 4
  br label %1111

1111:                                             ; preds = %1102
  %1112 = load i32, ptr %NEXT_PC, align 4
  store i32 %1112, ptr %PC, align 4
  %1113 = add i32 %1112, 2
  store i32 %1113, ptr %NEXT_PC, align 4
  %1114 = load i32, ptr %NEXT_PC, align 4
  %1115 = sub i32 %1114, 118
  %1116 = load ptr, ptr %MEMORY, align 4
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1115, ptr %1117, align 8
  store i32 %1115, ptr %NEXT_PC, align 4
  store ptr %1116, ptr %MEMORY, align 4
  br label %371

1118:                                             ; preds = %745
  %1119 = load i32, ptr %NEXT_PC, align 4
  store i32 %1119, ptr %PC, align 4
  %1120 = add i32 %1119, 2
  store i32 %1120, ptr %NEXT_PC, align 4
  %1121 = load i32, ptr %EBP, align 4
  %1122 = load ptr, ptr %MEMORY, align 4
  store i32 %1121, ptr %ESP, align 4
  store ptr %1122, ptr %MEMORY, align 4
  br label %1123

1123:                                             ; preds = %1118
  %1124 = load i32, ptr %NEXT_PC, align 4
  store i32 %1124, ptr %PC, align 4
  %1125 = add i32 %1124, 1
  store i32 %1125, ptr %NEXT_PC, align 4
  %1126 = load ptr, ptr %MEMORY, align 4
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1128 = load i32, ptr %1127, align 8
  %1129 = add i32 %1128, 4
  store i32 %1129, ptr %1127, align 8
  %1130 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1131 = load i32, ptr %1130, align 8
  %1132 = add i32 %1131, %1128
  %1133 = call noundef i32 @__remill_read_memory_32(ptr noundef %1126, i32 noundef %1132) #2
  store i32 %1133, ptr %EBP, align 4
  store ptr %1126, ptr %MEMORY, align 4
  br label %1134

1134:                                             ; preds = %1123
  %1135 = load i32, ptr %NEXT_PC, align 4
  store i32 %1135, ptr %PC, align 4
  %1136 = add i32 %1135, 3
  store i32 %1136, ptr %NEXT_PC, align 4
  %1137 = load ptr, ptr %MEMORY, align 4
  %1138 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1139 = load i32, ptr %1138, align 8
  %1140 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1141 = load i32, ptr %1140, align 8
  %1142 = add i32 %1141, %1139
  %1143 = call noundef i32 @__remill_read_memory_32(ptr noundef %1137, i32 noundef %1142) #2
  %1144 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1143, ptr %1144, align 8
  store i32 %1143, ptr %NEXT_PC, align 4
  %1145 = load i32, ptr %1138, align 8
  %1146 = add i32 8, %1145
  store i32 %1146, ptr %1138, align 8
  store ptr %1137, ptr %MEMORY, align 4
  %1147 = load i32, ptr %NEXT_PC, align 4
  store i32 %1147, ptr %PC, align 4
  %1148 = load ptr, ptr %MEMORY, align 4
  %1149 = load i32, ptr %PC, align 4
  %1150 = tail call ptr @__remill_function_return(ptr %state, i32 %1149, ptr %1148)
  ret ptr %1150

1151:                                             ; preds = %809
  %1152 = load i32, ptr %NEXT_PC, align 4
  store i32 %1152, ptr %PC, align 4
  %1153 = add i32 %1152, 5
  store i32 %1153, ptr %NEXT_PC, align 4
  %1154 = load ptr, ptr %MEMORY, align 4
  %1155 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1156 = load i32, ptr %1155, align 8
  %1157 = add i32 %1156, -4
  %1158 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1159 = load i32, ptr %1158, align 8
  %1160 = add i32 %1157, %1159
  %1161 = call noundef ptr @__remill_write_memory_32(ptr noundef %1154, i32 noundef %1160, i32 noundef 11787444) #2
  store i32 %1157, ptr %1155, align 8
  store ptr %1161, ptr %MEMORY, align 4
  br label %1162

1162:                                             ; preds = %1151
  %1163 = load i32, ptr %NEXT_PC, align 4
  store i32 %1163, ptr %PC, align 4
  %1164 = add i32 %1163, 3
  store i32 %1164, ptr %NEXT_PC, align 4
  %1165 = load i32, ptr %EBP, align 4
  %1166 = sub i32 %1165, 20
  %1167 = load ptr, ptr %MEMORY, align 4
  store i32 %1166, ptr %ECX, align 4
  store ptr %1167, ptr %MEMORY, align 4
  br label %1168

1168:                                             ; preds = %1162
  %1169 = load i32, ptr %NEXT_PC, align 4
  store i32 %1169, ptr %PC, align 4
  %1170 = add i32 %1169, 5
  store i32 %1170, ptr %NEXT_PC, align 4
  %1171 = load i32, ptr %NEXT_PC, align 4
  %1172 = add i32 %1171, 7301
  %1173 = load i32, ptr %NEXT_PC, align 4
  %1174 = load ptr, ptr %MEMORY, align 4
  %1175 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1176 = load i32, ptr %1175, align 8
  %1177 = add i32 %1176, -4
  %1178 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1179 = load i32, ptr %1178, align 8
  %1180 = add i32 %1177, %1179
  %1181 = call noundef ptr @__remill_write_memory_32(ptr noundef %1174, i32 noundef %1180, i32 noundef %1173) #2
  store i32 %1177, ptr %1175, align 8
  %1182 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1172, ptr %1182, align 8
  store i32 %1172, ptr %NEXT_PC, align 4
  store i32 %1173, ptr %RETURN_PC, align 4
  store ptr %1181, ptr %MEMORY, align 4
  %1183 = load ptr, ptr %MEMORY, align 4
  %1184 = load i32, ptr %PC, align 4
  %1185 = call ptr @sub_4185b0(ptr %state, i32 %1184, ptr %1183)
  %1186 = load i32, ptr %RETURN_PC, align 4
  store i32 %1186, ptr %NEXT_PC, align 4
  br label %1187

1187:                                             ; preds = %1168
  %1188 = load i32, ptr %NEXT_PC, align 4
  store i32 %1188, ptr %PC, align 4
  %1189 = add i32 %1188, 5
  store i32 %1189, ptr %NEXT_PC, align 4
  %1190 = load ptr, ptr %MEMORY, align 4
  %1191 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1192 = load i32, ptr %1191, align 8
  %1193 = add i32 %1192, -4
  %1194 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1195 = load i32, ptr %1194, align 8
  %1196 = add i32 %1193, %1195
  %1197 = call noundef ptr @__remill_write_memory_32(ptr noundef %1190, i32 noundef %1196, i32 noundef 12572832) #2
  store i32 %1193, ptr %1191, align 8
  store ptr %1197, ptr %MEMORY, align 4
  br label %1198

1198:                                             ; preds = %1187
  %1199 = load i32, ptr %NEXT_PC, align 4
  store i32 %1199, ptr %PC, align 4
  %1200 = add i32 %1199, 2
  store i32 %1200, ptr %NEXT_PC, align 4
  %1201 = load i32, ptr %ECX, align 4
  %1202 = load ptr, ptr %MEMORY, align 4
  store i32 %1201, ptr %EAX, align 4
  store ptr %1202, ptr %MEMORY, align 4
  br label %1203

1203:                                             ; preds = %1198
  %1204 = load i32, ptr %NEXT_PC, align 4
  store i32 %1204, ptr %PC, align 4
  %1205 = add i32 %1204, 1
  store i32 %1205, ptr %NEXT_PC, align 4
  %1206 = load i32, ptr %EAX, align 4
  %1207 = load ptr, ptr %MEMORY, align 4
  %1208 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1209 = load i32, ptr %1208, align 8
  %1210 = add i32 %1209, -4
  %1211 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1212 = load i32, ptr %1211, align 8
  %1213 = add i32 %1210, %1212
  %1214 = call noundef ptr @__remill_write_memory_32(ptr noundef %1207, i32 noundef %1213, i32 noundef %1206) #2
  store i32 %1210, ptr %1208, align 8
  store ptr %1214, ptr %MEMORY, align 4
  br label %1215

1215:                                             ; preds = %1203
  %1216 = load i32, ptr %NEXT_PC, align 4
  store i32 %1216, ptr %PC, align 4
  %1217 = add i32 %1216, 5
  store i32 %1217, ptr %NEXT_PC, align 4
  %1218 = load i32, ptr %NEXT_PC, align 4
  %1219 = add i32 %1218, 7318435
  %1220 = load i32, ptr %NEXT_PC, align 4
  %1221 = load ptr, ptr %MEMORY, align 4
  %1222 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1223 = load i32, ptr %1222, align 8
  %1224 = add i32 %1223, -4
  %1225 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1226 = load i32, ptr %1225, align 8
  %1227 = add i32 %1224, %1226
  %1228 = call noundef ptr @__remill_write_memory_32(ptr noundef %1221, i32 noundef %1227, i32 noundef %1220) #2
  store i32 %1224, ptr %1222, align 8
  %1229 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1219, ptr %1229, align 8
  store i32 %1219, ptr %NEXT_PC, align 4
  store i32 %1220, ptr %RETURN_PC, align 4
  store ptr %1228, ptr %MEMORY, align 4
  %1230 = load ptr, ptr %MEMORY, align 4
  %1231 = load i32, ptr %PC, align 4
  %1232 = call ptr @sub_b114db(ptr %state, i32 %1231, ptr %1230)
  %1233 = load i32, ptr %RETURN_PC, align 4
  store i32 %1233, ptr %NEXT_PC, align 4
  br label %1234

1234:                                             ; preds = %1215
  %1235 = load i32, ptr %NEXT_PC, align 4
  store i32 %1235, ptr %PC, align 4
  %1236 = load ptr, ptr %MEMORY, align 4
  %1237 = load i32, ptr %PC, align 4
  %1238 = tail call ptr @__remill_missing_block(ptr %state, i32 %1237, ptr %1236)
  ret ptr %1238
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
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare ptr @sub_417310(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_4185b0(ptr noalias, i32, ptr noalias)

declare ptr @sub_b114db(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nobuiltin nounwind "no-builtins" }
attributes #3 = { alwaysinline nobuiltin nounwind "no-builtins" }
