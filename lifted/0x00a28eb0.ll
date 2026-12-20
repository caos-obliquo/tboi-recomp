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

define ptr @sub_a28eb0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %DL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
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
  %21 = load i32, ptr %EBP, align 4
  %22 = load i32, ptr %SSBASE, align 4
  %23 = add i32 %21, 8
  %24 = add i32 %23, %22
  %25 = load ptr, ptr %MEMORY, align 4
  %26 = call noundef i32 @__remill_read_memory_32(ptr noundef %25, i32 noundef %24) #2
  store i32 %26, ptr %EDX, align 4
  store ptr %25, ptr %MEMORY, align 4
  br label %27

27:                                               ; preds = %18
  %28 = load i32, ptr %NEXT_PC, align 4
  store i32 %28, ptr %PC, align 4
  %29 = add i32 %28, 2
  store i32 %29, ptr %NEXT_PC, align 4
  %30 = load i32, ptr %EDX, align 4
  %31 = load ptr, ptr %MEMORY, align 4
  store i32 %30, ptr %EAX, align 4
  store ptr %31, ptr %MEMORY, align 4
  br label %32

32:                                               ; preds = %27
  %33 = load i32, ptr %NEXT_PC, align 4
  store i32 %33, ptr %PC, align 4
  %34 = add i32 %33, 3
  store i32 %34, ptr %NEXT_PC, align 4
  %35 = load i32, ptr %EAX, align 4
  %36 = load ptr, ptr %MEMORY, align 4
  %37 = lshr i32 %35, 15
  %38 = call zeroext i8 @__remill_undefined_8() #3
  %39 = icmp ne i8 %38, 0
  %40 = lshr i32 %37, 1
  store i32 %40, ptr %EAX, align 4
  %41 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %42 = trunc i32 %37 to i8
  %43 = and i8 %42, 1
  store i8 %43, ptr %41, align 1
  %44 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %45 = trunc i32 %40 to i8
  %46 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %45)
  %47 = and i8 %46, 1
  %48 = xor i8 %47, 1
  store i8 %48, ptr %44, align 1
  %49 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %50 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %50, ptr %49, align 1
  %51 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %52 = icmp eq i32 %40, 0
  %53 = zext i1 %52 to i8
  store i8 %53, ptr %51, align 1
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %54, align 1
  %55 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %56 = zext i1 %39 to i8
  store i8 %56, ptr %55, align 1
  store ptr %36, ptr %MEMORY, align 4
  br label %57

57:                                               ; preds = %32
  %58 = load i32, ptr %NEXT_PC, align 4
  store i32 %58, ptr %PC, align 4
  %59 = add i32 %58, 3
  store i32 %59, ptr %NEXT_PC, align 4
  %60 = load i8, ptr %AL, align 1
  %61 = zext i8 %60 to i32
  %62 = load ptr, ptr %MEMORY, align 4
  %63 = and i32 %61, 255
  store i32 %63, ptr %EAX, align 4
  store ptr %62, ptr %MEMORY, align 4
  br label %64

64:                                               ; preds = %57
  %65 = load i32, ptr %NEXT_PC, align 4
  store i32 %65, ptr %PC, align 4
  %66 = add i32 %65, 8
  store i32 %66, ptr %NEXT_PC, align 4
  %67 = load i32, ptr %DSBASE, align 4
  %68 = add i32 12385504, %67
  %69 = load ptr, ptr %MEMORY, align 4
  %70 = call float @__remill_read_memory_f32(ptr noundef %69, i32 noundef %68) #2
  store float %70, ptr %XMM1, align 1
  %71 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %71, align 1
  %72 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %72, align 1
  %73 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %73, align 1
  store ptr %69, ptr %MEMORY, align 4
  br label %74

74:                                               ; preds = %64
  %75 = load i32, ptr %NEXT_PC, align 4
  store i32 %75, ptr %PC, align 4
  %76 = add i32 %75, 7
  store i32 %76, ptr %NEXT_PC, align 4
  %77 = load i32, ptr %ECX, align 4
  %78 = load i32, ptr %DSBASE, align 4
  %79 = add i32 %77, 16
  %80 = add i32 %79, %78
  %81 = load ptr, ptr %MEMORY, align 4
  %82 = call noundef ptr @__remill_write_memory_32(ptr noundef %81, i32 noundef %80, i32 noundef 0) #2
  store ptr %82, ptr %MEMORY, align 4
  br label %83

83:                                               ; preds = %74
  %84 = load i32, ptr %NEXT_PC, align 4
  store i32 %84, ptr %PC, align 4
  %85 = add i32 %84, 4
  store i32 %85, ptr %NEXT_PC, align 4
  %86 = load i32, ptr %EAX, align 4
  %87 = load ptr, ptr %MEMORY, align 4
  store i32 %86, ptr %XMM0, align 1
  %88 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %88, align 1
  %89 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %89, align 1
  %90 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %90, align 1
  store ptr %87, ptr %MEMORY, align 4
  br label %91

91:                                               ; preds = %83
  %92 = load i32, ptr %NEXT_PC, align 4
  store i32 %92, ptr %PC, align 4
  %93 = add i32 %92, 4
  store i32 %93, ptr %NEXT_PC, align 4
  %94 = load ptr, ptr %MEMORY, align 4
  %95 = load i32, ptr %XMM0, align 1
  %96 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %97 = load i32, ptr %96, align 1
  %98 = sitofp i32 %95 to double
  %99 = sitofp i32 %97 to double
  store double %98, ptr %XMM0, align 1
  %100 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %99, ptr %100, align 1
  store ptr %94, ptr %MEMORY, align 4
  br label %101

101:                                              ; preds = %91
  %102 = load i32, ptr %NEXT_PC, align 4
  store i32 %102, ptr %PC, align 4
  %103 = add i32 %102, 3
  store i32 %103, ptr %NEXT_PC, align 4
  %104 = load i32, ptr %EAX, align 4
  %105 = load ptr, ptr %MEMORY, align 4
  %106 = lshr i32 %104, 30
  %107 = call zeroext i8 @__remill_undefined_8() #3
  %108 = icmp ne i8 %107, 0
  %109 = lshr i32 %106, 1
  store i32 %109, ptr %EAX, align 4
  %110 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %111 = trunc i32 %106 to i8
  %112 = and i8 %111, 1
  store i8 %112, ptr %110, align 1
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %114 = trunc i32 %109 to i8
  %115 = and i8 %114, 1
  %116 = xor i8 %115, 1
  store i8 %116, ptr %113, align 1
  %117 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %118 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %118, ptr %117, align 1
  %119 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %120 = icmp eq i32 %109, 0
  %121 = zext i1 %120 to i8
  store i8 %121, ptr %119, align 1
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %122, align 1
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %124 = zext i1 %108 to i8
  store i8 %124, ptr %123, align 1
  store ptr %105, ptr %MEMORY, align 4
  br label %125

125:                                              ; preds = %101
  %126 = load i32, ptr %NEXT_PC, align 4
  store i32 %126, ptr %PC, align 4
  %127 = add i32 %126, 9
  store i32 %127, ptr %NEXT_PC, align 4
  %128 = load i32, ptr %EAX, align 4
  %129 = load i32, ptr %DSBASE, align 4
  %130 = mul i32 %128, 8
  %131 = add i32 0, %130
  %132 = add i32 %131, 12393920
  %133 = add i32 %132, %129
  %134 = load ptr, ptr %MEMORY, align 4
  %135 = load double, ptr %XMM0, align 1
  %136 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %137 = load double, ptr %136, align 1
  %138 = call double @__remill_read_memory_f64(ptr noundef %134, i32 noundef %133) #2
  %139 = fadd double %135, %138
  store double %139, ptr %XMM0, align 1
  %140 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %137, ptr %140, align 1
  store ptr %134, ptr %MEMORY, align 4
  br label %141

141:                                              ; preds = %125
  %142 = load i32, ptr %NEXT_PC, align 4
  store i32 %142, ptr %PC, align 4
  %143 = add i32 %142, 2
  store i32 %143, ptr %NEXT_PC, align 4
  %144 = load i32, ptr %EDX, align 4
  %145 = load ptr, ptr %MEMORY, align 4
  store i32 %144, ptr %EAX, align 4
  store ptr %145, ptr %MEMORY, align 4
  br label %146

146:                                              ; preds = %141
  %147 = load i32, ptr %NEXT_PC, align 4
  store i32 %147, ptr %PC, align 4
  %148 = add i32 %147, 3
  store i32 %148, ptr %NEXT_PC, align 4
  %149 = load i32, ptr %EAX, align 4
  %150 = load ptr, ptr %MEMORY, align 4
  %151 = lshr i32 %149, 7
  %152 = call zeroext i8 @__remill_undefined_8() #3
  %153 = icmp ne i8 %152, 0
  %154 = lshr i32 %151, 1
  store i32 %154, ptr %EAX, align 4
  %155 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %156 = trunc i32 %151 to i8
  %157 = and i8 %156, 1
  store i8 %157, ptr %155, align 1
  %158 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %159 = trunc i32 %154 to i8
  %160 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %159)
  %161 = and i8 %160, 1
  %162 = xor i8 %161, 1
  store i8 %162, ptr %158, align 1
  %163 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %164 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %164, ptr %163, align 1
  %165 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %166 = icmp eq i32 %154, 0
  %167 = zext i1 %166 to i8
  store i8 %167, ptr %165, align 1
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %168, align 1
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %170 = zext i1 %153 to i8
  store i8 %170, ptr %169, align 1
  store ptr %150, ptr %MEMORY, align 4
  br label %171

171:                                              ; preds = %146
  %172 = load i32, ptr %NEXT_PC, align 4
  store i32 %172, ptr %PC, align 4
  %173 = add i32 %172, 3
  store i32 %173, ptr %NEXT_PC, align 4
  %174 = load i8, ptr %AL, align 1
  %175 = zext i8 %174 to i32
  %176 = load ptr, ptr %MEMORY, align 4
  %177 = and i32 %175, 255
  store i32 %177, ptr %EAX, align 4
  store ptr %176, ptr %MEMORY, align 4
  br label %178

178:                                              ; preds = %171
  %179 = load i32, ptr %NEXT_PC, align 4
  store i32 %179, ptr %PC, align 4
  %180 = add i32 %179, 4
  store i32 %180, ptr %NEXT_PC, align 4
  %181 = load ptr, ptr %MEMORY, align 4
  %182 = load double, ptr %XMM0, align 1
  %183 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %184 = load double, ptr %183, align 1
  %185 = fptrunc double %182 to float
  %186 = fptrunc double %184 to float
  store float %185, ptr %XMM0, align 1
  %187 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %186, ptr %187, align 1
  %188 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %188, align 1
  %189 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %189, align 1
  store ptr %181, ptr %MEMORY, align 4
  br label %190

190:                                              ; preds = %178
  %191 = load i32, ptr %NEXT_PC, align 4
  store i32 %191, ptr %PC, align 4
  %192 = add i32 %191, 4
  store i32 %192, ptr %NEXT_PC, align 4
  %193 = load ptr, ptr %MEMORY, align 4
  %194 = load float, ptr %XMM0, align 1
  %195 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %196 = load float, ptr %195, align 1
  %197 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %198 = load float, ptr %197, align 1
  %199 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %200 = load float, ptr %199, align 1
  %201 = load float, ptr %XMM1, align 1
  %202 = fdiv float %194, %201
  store float %202, ptr %XMM0, align 1
  %203 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %196, ptr %203, align 1
  %204 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %198, ptr %204, align 1
  %205 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %200, ptr %205, align 1
  store ptr %193, ptr %MEMORY, align 4
  br label %206

206:                                              ; preds = %190
  %207 = load i32, ptr %NEXT_PC, align 4
  store i32 %207, ptr %PC, align 4
  %208 = add i32 %207, 4
  store i32 %208, ptr %NEXT_PC, align 4
  %209 = load i32, ptr %ECX, align 4
  %210 = load i32, ptr %DSBASE, align 4
  %211 = add i32 %209, %210
  %212 = load ptr, ptr %MEMORY, align 4
  %213 = load float, ptr %XMM0, align 1
  %214 = call noundef ptr @__remill_write_memory_f32(ptr noundef %212, i32 noundef %211, float noundef %213) #2
  store ptr %214, ptr %MEMORY, align 4
  br label %215

215:                                              ; preds = %206
  %216 = load i32, ptr %NEXT_PC, align 4
  store i32 %216, ptr %PC, align 4
  %217 = add i32 %216, 4
  store i32 %217, ptr %NEXT_PC, align 4
  %218 = load i32, ptr %EAX, align 4
  %219 = load ptr, ptr %MEMORY, align 4
  store i32 %218, ptr %XMM0, align 1
  %220 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %220, align 1
  %221 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %221, align 1
  %222 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %222, align 1
  store ptr %219, ptr %MEMORY, align 4
  br label %223

223:                                              ; preds = %215
  %224 = load i32, ptr %NEXT_PC, align 4
  store i32 %224, ptr %PC, align 4
  %225 = add i32 %224, 4
  store i32 %225, ptr %NEXT_PC, align 4
  %226 = load ptr, ptr %MEMORY, align 4
  %227 = load i32, ptr %XMM0, align 1
  %228 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %229 = load i32, ptr %228, align 1
  %230 = sitofp i32 %227 to double
  %231 = sitofp i32 %229 to double
  store double %230, ptr %XMM0, align 1
  %232 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %231, ptr %232, align 1
  store ptr %226, ptr %MEMORY, align 4
  br label %233

233:                                              ; preds = %223
  %234 = load i32, ptr %NEXT_PC, align 4
  store i32 %234, ptr %PC, align 4
  %235 = add i32 %234, 3
  store i32 %235, ptr %NEXT_PC, align 4
  %236 = load i32, ptr %EAX, align 4
  %237 = load ptr, ptr %MEMORY, align 4
  %238 = lshr i32 %236, 30
  %239 = call zeroext i8 @__remill_undefined_8() #3
  %240 = icmp ne i8 %239, 0
  %241 = lshr i32 %238, 1
  store i32 %241, ptr %EAX, align 4
  %242 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %243 = trunc i32 %238 to i8
  %244 = and i8 %243, 1
  store i8 %244, ptr %242, align 1
  %245 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %246 = trunc i32 %241 to i8
  %247 = and i8 %246, 1
  %248 = xor i8 %247, 1
  store i8 %248, ptr %245, align 1
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %250 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %250, ptr %249, align 1
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %252 = icmp eq i32 %241, 0
  %253 = zext i1 %252 to i8
  store i8 %253, ptr %251, align 1
  %254 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %254, align 1
  %255 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %256 = zext i1 %240 to i8
  store i8 %256, ptr %255, align 1
  store ptr %237, ptr %MEMORY, align 4
  br label %257

257:                                              ; preds = %233
  %258 = load i32, ptr %NEXT_PC, align 4
  store i32 %258, ptr %PC, align 4
  %259 = add i32 %258, 9
  store i32 %259, ptr %NEXT_PC, align 4
  %260 = load i32, ptr %EAX, align 4
  %261 = load i32, ptr %DSBASE, align 4
  %262 = mul i32 %260, 8
  %263 = add i32 0, %262
  %264 = add i32 %263, 12393920
  %265 = add i32 %264, %261
  %266 = load ptr, ptr %MEMORY, align 4
  %267 = load double, ptr %XMM0, align 1
  %268 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %269 = load double, ptr %268, align 1
  %270 = call double @__remill_read_memory_f64(ptr noundef %266, i32 noundef %265) #2
  %271 = fadd double %267, %270
  store double %271, ptr %XMM0, align 1
  %272 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %269, ptr %272, align 1
  store ptr %266, ptr %MEMORY, align 4
  br label %273

273:                                              ; preds = %257
  %274 = load i32, ptr %NEXT_PC, align 4
  store i32 %274, ptr %PC, align 4
  %275 = add i32 %274, 3
  store i32 %275, ptr %NEXT_PC, align 4
  %276 = load i8, ptr %DL, align 1
  %277 = zext i8 %276 to i32
  %278 = load ptr, ptr %MEMORY, align 4
  %279 = and i32 %277, 255
  store i32 %279, ptr %EAX, align 4
  store ptr %278, ptr %MEMORY, align 4
  br label %280

280:                                              ; preds = %273
  %281 = load i32, ptr %NEXT_PC, align 4
  store i32 %281, ptr %PC, align 4
  %282 = add i32 %281, 3
  store i32 %282, ptr %NEXT_PC, align 4
  %283 = load i32, ptr %EDX, align 4
  %284 = load ptr, ptr %MEMORY, align 4
  %285 = lshr i32 %283, 23
  %286 = call zeroext i8 @__remill_undefined_8() #3
  %287 = icmp ne i8 %286, 0
  %288 = lshr i32 %285, 1
  store i32 %288, ptr %EDX, align 4
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %290 = trunc i32 %285 to i8
  %291 = and i8 %290, 1
  store i8 %291, ptr %289, align 1
  %292 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %293 = trunc i32 %288 to i8
  %294 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %293)
  %295 = and i8 %294, 1
  %296 = xor i8 %295, 1
  store i8 %296, ptr %292, align 1
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %298 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %298, ptr %297, align 1
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %300 = icmp eq i32 %288, 0
  %301 = zext i1 %300 to i8
  store i8 %301, ptr %299, align 1
  %302 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %302, align 1
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %304 = zext i1 %287 to i8
  store i8 %304, ptr %303, align 1
  store ptr %284, ptr %MEMORY, align 4
  br label %305

305:                                              ; preds = %280
  %306 = load i32, ptr %NEXT_PC, align 4
  store i32 %306, ptr %PC, align 4
  %307 = add i32 %306, 4
  store i32 %307, ptr %NEXT_PC, align 4
  %308 = load ptr, ptr %MEMORY, align 4
  %309 = load double, ptr %XMM0, align 1
  %310 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %311 = load double, ptr %310, align 1
  %312 = fptrunc double %309 to float
  %313 = fptrunc double %311 to float
  store float %312, ptr %XMM0, align 1
  %314 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %313, ptr %314, align 1
  %315 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %315, align 1
  %316 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %316, align 1
  store ptr %308, ptr %MEMORY, align 4
  br label %317

317:                                              ; preds = %305
  %318 = load i32, ptr %NEXT_PC, align 4
  store i32 %318, ptr %PC, align 4
  %319 = add i32 %318, 4
  store i32 %319, ptr %NEXT_PC, align 4
  %320 = load ptr, ptr %MEMORY, align 4
  %321 = load float, ptr %XMM0, align 1
  %322 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %323 = load float, ptr %322, align 1
  %324 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %325 = load float, ptr %324, align 1
  %326 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %327 = load float, ptr %326, align 1
  %328 = load float, ptr %XMM1, align 1
  %329 = fdiv float %321, %328
  store float %329, ptr %XMM0, align 1
  %330 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %323, ptr %330, align 1
  %331 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %325, ptr %331, align 1
  %332 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %327, ptr %332, align 1
  store ptr %320, ptr %MEMORY, align 4
  br label %333

333:                                              ; preds = %317
  %334 = load i32, ptr %NEXT_PC, align 4
  store i32 %334, ptr %PC, align 4
  %335 = add i32 %334, 5
  store i32 %335, ptr %NEXT_PC, align 4
  %336 = load i32, ptr %ECX, align 4
  %337 = load i32, ptr %DSBASE, align 4
  %338 = add i32 %336, 4
  %339 = add i32 %338, %337
  %340 = load ptr, ptr %MEMORY, align 4
  %341 = load float, ptr %XMM0, align 1
  %342 = call noundef ptr @__remill_write_memory_f32(ptr noundef %340, i32 noundef %339, float noundef %341) #2
  store ptr %342, ptr %MEMORY, align 4
  br label %343

343:                                              ; preds = %333
  %344 = load i32, ptr %NEXT_PC, align 4
  store i32 %344, ptr %PC, align 4
  %345 = add i32 %344, 4
  store i32 %345, ptr %NEXT_PC, align 4
  %346 = load i32, ptr %EAX, align 4
  %347 = load ptr, ptr %MEMORY, align 4
  store i32 %346, ptr %XMM0, align 1
  %348 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %348, align 1
  %349 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %349, align 1
  %350 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %350, align 1
  store ptr %347, ptr %MEMORY, align 4
  br label %351

351:                                              ; preds = %343
  %352 = load i32, ptr %NEXT_PC, align 4
  store i32 %352, ptr %PC, align 4
  %353 = add i32 %352, 4
  store i32 %353, ptr %NEXT_PC, align 4
  %354 = load ptr, ptr %MEMORY, align 4
  %355 = load i32, ptr %XMM0, align 1
  %356 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %357 = load i32, ptr %356, align 1
  %358 = sitofp i32 %355 to double
  %359 = sitofp i32 %357 to double
  store double %358, ptr %XMM0, align 1
  %360 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %359, ptr %360, align 1
  store ptr %354, ptr %MEMORY, align 4
  br label %361

361:                                              ; preds = %351
  %362 = load i32, ptr %NEXT_PC, align 4
  store i32 %362, ptr %PC, align 4
  %363 = add i32 %362, 3
  store i32 %363, ptr %NEXT_PC, align 4
  %364 = load i32, ptr %EAX, align 4
  %365 = load ptr, ptr %MEMORY, align 4
  %366 = lshr i32 %364, 30
  %367 = call zeroext i8 @__remill_undefined_8() #3
  %368 = icmp ne i8 %367, 0
  %369 = lshr i32 %366, 1
  store i32 %369, ptr %EAX, align 4
  %370 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %371 = trunc i32 %366 to i8
  %372 = and i8 %371, 1
  store i8 %372, ptr %370, align 1
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %374 = trunc i32 %369 to i8
  %375 = and i8 %374, 1
  %376 = xor i8 %375, 1
  store i8 %376, ptr %373, align 1
  %377 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %378 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %378, ptr %377, align 1
  %379 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %380 = icmp eq i32 %369, 0
  %381 = zext i1 %380 to i8
  store i8 %381, ptr %379, align 1
  %382 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %382, align 1
  %383 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %384 = zext i1 %368 to i8
  store i8 %384, ptr %383, align 1
  store ptr %365, ptr %MEMORY, align 4
  br label %385

385:                                              ; preds = %361
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 9
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %EAX, align 4
  %389 = load i32, ptr %DSBASE, align 4
  %390 = mul i32 %388, 8
  %391 = add i32 0, %390
  %392 = add i32 %391, 12393920
  %393 = add i32 %392, %389
  %394 = load ptr, ptr %MEMORY, align 4
  %395 = load double, ptr %XMM0, align 1
  %396 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %397 = load double, ptr %396, align 1
  %398 = call double @__remill_read_memory_f64(ptr noundef %394, i32 noundef %393) #2
  %399 = fadd double %395, %398
  store double %399, ptr %XMM0, align 1
  %400 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %397, ptr %400, align 1
  store ptr %394, ptr %MEMORY, align 4
  br label %401

401:                                              ; preds = %385
  %402 = load i32, ptr %NEXT_PC, align 4
  store i32 %402, ptr %PC, align 4
  %403 = add i32 %402, 2
  store i32 %403, ptr %NEXT_PC, align 4
  %404 = load i32, ptr %ECX, align 4
  %405 = load ptr, ptr %MEMORY, align 4
  store i32 %404, ptr %EAX, align 4
  store ptr %405, ptr %MEMORY, align 4
  br label %406

406:                                              ; preds = %401
  %407 = load i32, ptr %NEXT_PC, align 4
  store i32 %407, ptr %PC, align 4
  %408 = add i32 %407, 4
  store i32 %408, ptr %NEXT_PC, align 4
  %409 = load ptr, ptr %MEMORY, align 4
  %410 = load double, ptr %XMM0, align 1
  %411 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %412 = load double, ptr %411, align 1
  %413 = fptrunc double %410 to float
  %414 = fptrunc double %412 to float
  store float %413, ptr %XMM0, align 1
  %415 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %414, ptr %415, align 1
  %416 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %416, align 1
  %417 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %417, align 1
  store ptr %409, ptr %MEMORY, align 4
  br label %418

418:                                              ; preds = %406
  %419 = load i32, ptr %NEXT_PC, align 4
  store i32 %419, ptr %PC, align 4
  %420 = add i32 %419, 4
  store i32 %420, ptr %NEXT_PC, align 4
  %421 = load ptr, ptr %MEMORY, align 4
  %422 = load float, ptr %XMM0, align 1
  %423 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %424 = load float, ptr %423, align 1
  %425 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %426 = load float, ptr %425, align 1
  %427 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %428 = load float, ptr %427, align 1
  %429 = load float, ptr %XMM1, align 1
  %430 = fdiv float %422, %429
  store float %430, ptr %XMM0, align 1
  %431 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %424, ptr %431, align 1
  %432 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %426, ptr %432, align 1
  %433 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %428, ptr %433, align 1
  store ptr %421, ptr %MEMORY, align 4
  br label %434

434:                                              ; preds = %418
  %435 = load i32, ptr %NEXT_PC, align 4
  store i32 %435, ptr %PC, align 4
  %436 = add i32 %435, 5
  store i32 %436, ptr %NEXT_PC, align 4
  %437 = load i32, ptr %ECX, align 4
  %438 = load i32, ptr %DSBASE, align 4
  %439 = add i32 %437, 8
  %440 = add i32 %439, %438
  %441 = load ptr, ptr %MEMORY, align 4
  %442 = load float, ptr %XMM0, align 1
  %443 = call noundef ptr @__remill_write_memory_f32(ptr noundef %441, i32 noundef %440, float noundef %442) #2
  store ptr %443, ptr %MEMORY, align 4
  br label %444

444:                                              ; preds = %434
  %445 = load i32, ptr %NEXT_PC, align 4
  store i32 %445, ptr %PC, align 4
  %446 = add i32 %445, 4
  store i32 %446, ptr %NEXT_PC, align 4
  %447 = load i32, ptr %EDX, align 4
  %448 = load ptr, ptr %MEMORY, align 4
  store i32 %447, ptr %XMM0, align 1
  %449 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %449, align 1
  %450 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %450, align 1
  %451 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %451, align 1
  store ptr %448, ptr %MEMORY, align 4
  br label %452

452:                                              ; preds = %444
  %453 = load i32, ptr %NEXT_PC, align 4
  store i32 %453, ptr %PC, align 4
  %454 = add i32 %453, 4
  store i32 %454, ptr %NEXT_PC, align 4
  %455 = load ptr, ptr %MEMORY, align 4
  %456 = load i32, ptr %XMM0, align 1
  %457 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %458 = load i32, ptr %457, align 1
  %459 = sitofp i32 %456 to double
  %460 = sitofp i32 %458 to double
  store double %459, ptr %XMM0, align 1
  %461 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %460, ptr %461, align 1
  store ptr %455, ptr %MEMORY, align 4
  br label %462

462:                                              ; preds = %452
  %463 = load i32, ptr %NEXT_PC, align 4
  store i32 %463, ptr %PC, align 4
  %464 = add i32 %463, 3
  store i32 %464, ptr %NEXT_PC, align 4
  %465 = load i32, ptr %EDX, align 4
  %466 = load ptr, ptr %MEMORY, align 4
  %467 = lshr i32 %465, 30
  %468 = call zeroext i8 @__remill_undefined_8() #3
  %469 = icmp ne i8 %468, 0
  %470 = lshr i32 %467, 1
  store i32 %470, ptr %EDX, align 4
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %472 = trunc i32 %467 to i8
  %473 = and i8 %472, 1
  store i8 %473, ptr %471, align 1
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %475 = trunc i32 %470 to i8
  %476 = and i8 %475, 1
  %477 = xor i8 %476, 1
  store i8 %477, ptr %474, align 1
  %478 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %479 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %479, ptr %478, align 1
  %480 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %481 = icmp eq i32 %470, 0
  %482 = zext i1 %481 to i8
  store i8 %482, ptr %480, align 1
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %483, align 1
  %484 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %485 = zext i1 %469 to i8
  store i8 %485, ptr %484, align 1
  store ptr %466, ptr %MEMORY, align 4
  br label %486

486:                                              ; preds = %462
  %487 = load i32, ptr %NEXT_PC, align 4
  store i32 %487, ptr %PC, align 4
  %488 = add i32 %487, 9
  store i32 %488, ptr %NEXT_PC, align 4
  %489 = load i32, ptr %EDX, align 4
  %490 = load i32, ptr %DSBASE, align 4
  %491 = mul i32 %489, 8
  %492 = add i32 0, %491
  %493 = add i32 %492, 12393920
  %494 = add i32 %493, %490
  %495 = load ptr, ptr %MEMORY, align 4
  %496 = load double, ptr %XMM0, align 1
  %497 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %498 = load double, ptr %497, align 1
  %499 = call double @__remill_read_memory_f64(ptr noundef %495, i32 noundef %494) #2
  %500 = fadd double %496, %499
  store double %500, ptr %XMM0, align 1
  %501 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %498, ptr %501, align 1
  store ptr %495, ptr %MEMORY, align 4
  br label %502

502:                                              ; preds = %486
  %503 = load i32, ptr %NEXT_PC, align 4
  store i32 %503, ptr %PC, align 4
  %504 = add i32 %503, 4
  store i32 %504, ptr %NEXT_PC, align 4
  %505 = load ptr, ptr %MEMORY, align 4
  %506 = load double, ptr %XMM0, align 1
  %507 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %508 = load double, ptr %507, align 1
  %509 = fptrunc double %506 to float
  %510 = fptrunc double %508 to float
  store float %509, ptr %XMM0, align 1
  %511 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %510, ptr %511, align 1
  %512 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %512, align 1
  %513 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %513, align 1
  store ptr %505, ptr %MEMORY, align 4
  br label %514

514:                                              ; preds = %502
  %515 = load i32, ptr %NEXT_PC, align 4
  store i32 %515, ptr %PC, align 4
  %516 = add i32 %515, 4
  store i32 %516, ptr %NEXT_PC, align 4
  %517 = load ptr, ptr %MEMORY, align 4
  %518 = load float, ptr %XMM0, align 1
  %519 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %520 = load float, ptr %519, align 1
  %521 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %522 = load float, ptr %521, align 1
  %523 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %524 = load float, ptr %523, align 1
  %525 = load float, ptr %XMM1, align 1
  %526 = fdiv float %518, %525
  store float %526, ptr %XMM0, align 1
  %527 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %520, ptr %527, align 1
  %528 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %522, ptr %528, align 1
  %529 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %524, ptr %529, align 1
  store ptr %517, ptr %MEMORY, align 4
  br label %530

530:                                              ; preds = %514
  %531 = load i32, ptr %NEXT_PC, align 4
  store i32 %531, ptr %PC, align 4
  %532 = add i32 %531, 5
  store i32 %532, ptr %NEXT_PC, align 4
  %533 = load i32, ptr %ECX, align 4
  %534 = load i32, ptr %DSBASE, align 4
  %535 = add i32 %533, 12
  %536 = add i32 %535, %534
  %537 = load ptr, ptr %MEMORY, align 4
  %538 = load float, ptr %XMM0, align 1
  %539 = call noundef ptr @__remill_write_memory_f32(ptr noundef %537, i32 noundef %536, float noundef %538) #2
  store ptr %539, ptr %MEMORY, align 4
  br label %540

540:                                              ; preds = %530
  %541 = load i32, ptr %NEXT_PC, align 4
  store i32 %541, ptr %PC, align 4
  %542 = add i32 %541, 1
  store i32 %542, ptr %NEXT_PC, align 4
  %543 = load ptr, ptr %MEMORY, align 4
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %545 = load i32, ptr %544, align 8
  %546 = add i32 %545, 4
  store i32 %546, ptr %544, align 8
  %547 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %548 = load i32, ptr %547, align 8
  %549 = add i32 %548, %545
  %550 = call noundef i32 @__remill_read_memory_32(ptr noundef %543, i32 noundef %549) #2
  store i32 %550, ptr %EBP, align 4
  store ptr %543, ptr %MEMORY, align 4
  br label %551

551:                                              ; preds = %540
  %552 = load i32, ptr %NEXT_PC, align 4
  store i32 %552, ptr %PC, align 4
  %553 = add i32 %552, 3
  store i32 %553, ptr %NEXT_PC, align 4
  %554 = load ptr, ptr %MEMORY, align 4
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %556 = load i32, ptr %555, align 8
  %557 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %558 = load i32, ptr %557, align 8
  %559 = add i32 %558, %556
  %560 = call noundef i32 @__remill_read_memory_32(ptr noundef %554, i32 noundef %559) #2
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %560, ptr %561, align 8
  store i32 %560, ptr %NEXT_PC, align 4
  %562 = load i32, ptr %555, align 8
  %563 = add i32 8, %562
  store i32 %563, ptr %555, align 8
  store ptr %554, ptr %MEMORY, align 4
  %564 = load i32, ptr %NEXT_PC, align 4
  store i32 %564, ptr %PC, align 4
  %565 = load ptr, ptr %MEMORY, align 4
  %566 = load i32, ptr %PC, align 4
  %567 = tail call ptr @__remill_function_return(ptr %state, i32 %566, ptr %565)
  ret ptr %567
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local double @__remill_read_memory_f64(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nobuiltin nounwind "no-builtins" }
attributes #3 = { alwaysinline nobuiltin nounwind "no-builtins" }
