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

define ptr @sub_4431a0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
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
  %4 = load i32, ptr %ESI, align 4
  %5 = load ptr, ptr %MEMORY, align 4
  %6 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %7 = load i32, ptr %6, align 8
  %8 = add i32 %7, -4
  %9 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %10 = load i32, ptr %9, align 8
  %11 = add i32 %8, %10
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #1
  store i32 %8, ptr %6, align 8
  store ptr %12, ptr %MEMORY, align 4
  br label %13

13:                                               ; preds = %1
  %14 = load i32, ptr %NEXT_PC, align 4
  store i32 %14, ptr %PC, align 4
  %15 = add i32 %14, 2
  store i32 %15, ptr %NEXT_PC, align 4
  %16 = load i32, ptr %ECX, align 4
  %17 = load ptr, ptr %MEMORY, align 4
  store i32 %16, ptr %ESI, align 4
  store ptr %17, ptr %MEMORY, align 4
  br label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %NEXT_PC, align 4
  store i32 %19, ptr %PC, align 4
  %20 = add i32 %19, 3
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ESI, align 4
  %22 = load i32, ptr %DSBASE, align 4
  %23 = add i32 %21, %22
  %24 = load ptr, ptr %MEMORY, align 4
  %25 = call noundef ptr @__remill_write_memory_8(ptr noundef %24, i32 noundef %23, i8 noundef zeroext 1) #1
  store ptr %25, ptr %MEMORY, align 4
  br label %26

26:                                               ; preds = %18
  %27 = load i32, ptr %NEXT_PC, align 4
  store i32 %27, ptr %PC, align 4
  %28 = add i32 %27, 7
  store i32 %28, ptr %NEXT_PC, align 4
  %29 = load i32, ptr %ESI, align 4
  %30 = load i32, ptr %DSBASE, align 4
  %31 = add i32 %29, 4
  %32 = add i32 %31, %30
  %33 = load ptr, ptr %MEMORY, align 4
  %34 = call noundef ptr @__remill_write_memory_32(ptr noundef %33, i32 noundef %32, i32 noundef 0) #1
  store ptr %34, ptr %MEMORY, align 4
  br label %35

35:                                               ; preds = %26
  %36 = load i32, ptr %NEXT_PC, align 4
  store i32 %36, ptr %PC, align 4
  %37 = add i32 %36, 7
  store i32 %37, ptr %NEXT_PC, align 4
  %38 = load i32, ptr %ESI, align 4
  %39 = load i32, ptr %DSBASE, align 4
  %40 = add i32 %38, 8
  %41 = add i32 %40, %39
  %42 = load ptr, ptr %MEMORY, align 4
  %43 = call noundef ptr @__remill_write_memory_32(ptr noundef %42, i32 noundef %41, i32 noundef 0) #1
  store ptr %43, ptr %MEMORY, align 4
  br label %44

44:                                               ; preds = %35
  %45 = load i32, ptr %NEXT_PC, align 4
  store i32 %45, ptr %PC, align 4
  %46 = add i32 %45, 7
  store i32 %46, ptr %NEXT_PC, align 4
  %47 = load i32, ptr %ESI, align 4
  %48 = load i32, ptr %DSBASE, align 4
  %49 = add i32 %47, 12
  %50 = add i32 %49, %48
  %51 = load ptr, ptr %MEMORY, align 4
  %52 = call noundef ptr @__remill_write_memory_32(ptr noundef %51, i32 noundef %50, i32 noundef 0) #1
  store ptr %52, ptr %MEMORY, align 4
  br label %53

53:                                               ; preds = %44
  %54 = load i32, ptr %NEXT_PC, align 4
  store i32 %54, ptr %PC, align 4
  %55 = add i32 %54, 7
  store i32 %55, ptr %NEXT_PC, align 4
  %56 = load i32, ptr %ESI, align 4
  %57 = load i32, ptr %DSBASE, align 4
  %58 = add i32 %56, 16
  %59 = add i32 %58, %57
  %60 = load ptr, ptr %MEMORY, align 4
  %61 = call noundef ptr @__remill_write_memory_32(ptr noundef %60, i32 noundef %59, i32 noundef 1065353216) #1
  store ptr %61, ptr %MEMORY, align 4
  br label %62

62:                                               ; preds = %53
  %63 = load i32, ptr %NEXT_PC, align 4
  store i32 %63, ptr %PC, align 4
  %64 = add i32 %63, 7
  store i32 %64, ptr %NEXT_PC, align 4
  %65 = load i32, ptr %ESI, align 4
  %66 = load i32, ptr %DSBASE, align 4
  %67 = add i32 %65, 20
  %68 = add i32 %67, %66
  %69 = load ptr, ptr %MEMORY, align 4
  %70 = call noundef ptr @__remill_write_memory_32(ptr noundef %69, i32 noundef %68, i32 noundef 1065353216) #1
  store ptr %70, ptr %MEMORY, align 4
  br label %71

71:                                               ; preds = %62
  %72 = load i32, ptr %NEXT_PC, align 4
  store i32 %72, ptr %PC, align 4
  %73 = add i32 %72, 5
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %NEXT_PC, align 4
  %75 = add i32 %74, 2828098
  %76 = load i32, ptr %NEXT_PC, align 4
  %77 = load ptr, ptr %MEMORY, align 4
  %78 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %79 = load i32, ptr %78, align 8
  %80 = add i32 %79, -4
  %81 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %82 = load i32, ptr %81, align 8
  %83 = add i32 %80, %82
  %84 = call noundef ptr @__remill_write_memory_32(ptr noundef %77, i32 noundef %83, i32 noundef %76) #1
  store i32 %80, ptr %78, align 8
  %85 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %75, ptr %85, align 8
  store i32 %75, ptr %NEXT_PC, align 4
  store i32 %76, ptr %RETURN_PC, align 4
  store ptr %84, ptr %MEMORY, align 4
  %86 = load ptr, ptr %MEMORY, align 4
  %87 = load i32, ptr %PC, align 4
  %88 = call ptr @sub_6f5910(ptr %state, i32 %87, ptr %86)
  %89 = load i32, ptr %RETURN_PC, align 4
  store i32 %89, ptr %NEXT_PC, align 4
  br label %90

90:                                               ; preds = %71
  %91 = load i32, ptr %NEXT_PC, align 4
  store i32 %91, ptr %PC, align 4
  %92 = add i32 %91, 7
  store i32 %92, ptr %NEXT_PC, align 4
  %93 = load i32, ptr %ESI, align 4
  %94 = load i32, ptr %DSBASE, align 4
  %95 = add i32 %93, 28
  %96 = add i32 %95, %94
  %97 = load ptr, ptr %MEMORY, align 4
  %98 = call noundef ptr @__remill_write_memory_32(ptr noundef %97, i32 noundef %96, i32 noundef 1065353216) #1
  store ptr %98, ptr %MEMORY, align 4
  br label %99

99:                                               ; preds = %90
  %100 = load i32, ptr %NEXT_PC, align 4
  store i32 %100, ptr %PC, align 4
  %101 = add i32 %100, 7
  store i32 %101, ptr %NEXT_PC, align 4
  %102 = load i32, ptr %ESI, align 4
  %103 = load i32, ptr %DSBASE, align 4
  %104 = add i32 %102, 32
  %105 = add i32 %104, %103
  %106 = load ptr, ptr %MEMORY, align 4
  %107 = call noundef ptr @__remill_write_memory_32(ptr noundef %106, i32 noundef %105, i32 noundef 1000593162) #1
  store ptr %107, ptr %MEMORY, align 4
  br label %108

108:                                              ; preds = %99
  %109 = load i32, ptr %NEXT_PC, align 4
  store i32 %109, ptr %PC, align 4
  %110 = add i32 %109, 7
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %ESI, align 4
  %112 = load i32, ptr %DSBASE, align 4
  %113 = add i32 %111, 36
  %114 = add i32 %113, %112
  %115 = load ptr, ptr %MEMORY, align 4
  %116 = call noundef ptr @__remill_write_memory_32(ptr noundef %115, i32 noundef %114, i32 noundef 1065437102) #1
  store ptr %116, ptr %MEMORY, align 4
  br label %117

117:                                              ; preds = %108
  %118 = load i32, ptr %NEXT_PC, align 4
  store i32 %118, ptr %PC, align 4
  %119 = add i32 %118, 4
  store i32 %119, ptr %NEXT_PC, align 4
  %120 = load i32, ptr %EAX, align 4
  %121 = load ptr, ptr %MEMORY, align 4
  store i32 %120, ptr %XMM0, align 1
  %122 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %122, align 1
  %123 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %123, align 1
  %124 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %124, align 1
  store ptr %121, ptr %MEMORY, align 4
  br label %125

125:                                              ; preds = %117
  %126 = load i32, ptr %NEXT_PC, align 4
  store i32 %126, ptr %PC, align 4
  %127 = add i32 %126, 4
  store i32 %127, ptr %NEXT_PC, align 4
  %128 = load ptr, ptr %MEMORY, align 4
  %129 = load i32, ptr %XMM0, align 1
  %130 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %131 = load i32, ptr %130, align 1
  %132 = sitofp i32 %129 to double
  %133 = sitofp i32 %131 to double
  store double %132, ptr %XMM0, align 1
  %134 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %133, ptr %134, align 1
  store ptr %128, ptr %MEMORY, align 4
  br label %135

135:                                              ; preds = %125
  %136 = load i32, ptr %NEXT_PC, align 4
  store i32 %136, ptr %PC, align 4
  %137 = add i32 %136, 3
  store i32 %137, ptr %NEXT_PC, align 4
  %138 = load i32, ptr %EAX, align 4
  %139 = load ptr, ptr %MEMORY, align 4
  %140 = lshr i32 %138, 30
  %141 = call zeroext i8 @__remill_undefined_8() #2
  %142 = icmp ne i8 %141, 0
  %143 = lshr i32 %140, 1
  store i32 %143, ptr %EAX, align 4
  %144 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %145 = trunc i32 %140 to i8
  %146 = and i8 %145, 1
  store i8 %146, ptr %144, align 1
  %147 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %148 = trunc i32 %143 to i8
  %149 = and i8 %148, 1
  %150 = xor i8 %149, 1
  store i8 %150, ptr %147, align 1
  %151 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %152 = call zeroext i8 @__remill_undefined_8() #2
  store i8 %152, ptr %151, align 1
  %153 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %154 = icmp eq i32 %143, 0
  %155 = zext i1 %154 to i8
  store i8 %155, ptr %153, align 1
  %156 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %156, align 1
  %157 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %158 = zext i1 %142 to i8
  store i8 %158, ptr %157, align 1
  store ptr %139, ptr %MEMORY, align 4
  br label %159

159:                                              ; preds = %135
  %160 = load i32, ptr %NEXT_PC, align 4
  store i32 %160, ptr %PC, align 4
  %161 = add i32 %160, 7
  store i32 %161, ptr %NEXT_PC, align 4
  %162 = load i32, ptr %ESI, align 4
  %163 = load i32, ptr %DSBASE, align 4
  %164 = add i32 %162, 40
  %165 = add i32 %164, %163
  %166 = load ptr, ptr %MEMORY, align 4
  %167 = call noundef ptr @__remill_write_memory_32(ptr noundef %166, i32 noundef %165, i32 noundef 1065353216) #1
  store ptr %167, ptr %MEMORY, align 4
  br label %168

168:                                              ; preds = %159
  %169 = load i32, ptr %NEXT_PC, align 4
  store i32 %169, ptr %PC, align 4
  %170 = add i32 %169, 9
  store i32 %170, ptr %NEXT_PC, align 4
  %171 = load i32, ptr %EAX, align 4
  %172 = load i32, ptr %DSBASE, align 4
  %173 = mul i32 %171, 8
  %174 = add i32 0, %173
  %175 = add i32 %174, 12393920
  %176 = add i32 %175, %172
  %177 = load ptr, ptr %MEMORY, align 4
  %178 = load double, ptr %XMM0, align 1
  %179 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %180 = load double, ptr %179, align 1
  %181 = call double @__remill_read_memory_f64(ptr noundef %177, i32 noundef %176) #1
  %182 = fadd double %178, %181
  store double %182, ptr %XMM0, align 1
  %183 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store double %180, ptr %183, align 1
  store ptr %177, ptr %MEMORY, align 4
  br label %184

184:                                              ; preds = %168
  %185 = load i32, ptr %NEXT_PC, align 4
  store i32 %185, ptr %PC, align 4
  %186 = add i32 %185, 2
  store i32 %186, ptr %NEXT_PC, align 4
  %187 = load i32, ptr %ESI, align 4
  %188 = load ptr, ptr %MEMORY, align 4
  store i32 %187, ptr %EAX, align 4
  store ptr %188, ptr %MEMORY, align 4
  br label %189

189:                                              ; preds = %184
  %190 = load i32, ptr %NEXT_PC, align 4
  store i32 %190, ptr %PC, align 4
  %191 = add i32 %190, 4
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load ptr, ptr %MEMORY, align 4
  %193 = load double, ptr %XMM0, align 1
  %194 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %195 = load double, ptr %194, align 1
  %196 = fptrunc double %193 to float
  %197 = fptrunc double %195 to float
  store float %196, ptr %XMM0, align 1
  %198 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %197, ptr %198, align 1
  %199 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %199, align 1
  %200 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %200, align 1
  store ptr %192, ptr %MEMORY, align 4
  br label %201

201:                                              ; preds = %189
  %202 = load i32, ptr %NEXT_PC, align 4
  store i32 %202, ptr %PC, align 4
  %203 = add i32 %202, 8
  store i32 %203, ptr %NEXT_PC, align 4
  %204 = load i32, ptr %DSBASE, align 4
  %205 = add i32 12382684, %204
  %206 = load ptr, ptr %MEMORY, align 4
  %207 = load float, ptr %XMM0, align 1
  %208 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %209 = load float, ptr %208, align 1
  %210 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %211 = load float, ptr %210, align 1
  %212 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %213 = load float, ptr %212, align 1
  %214 = call float @__remill_read_memory_f32(ptr noundef %206, i32 noundef %205) #1
  %215 = add i32 %205, 4
  %216 = call float @__remill_read_memory_f32(ptr noundef %206, i32 noundef %215) #1
  %217 = add i32 %205, 8
  %218 = call float @__remill_read_memory_f32(ptr noundef %206, i32 noundef %217) #1
  %219 = add i32 %205, 12
  %220 = call float @__remill_read_memory_f32(ptr noundef %206, i32 noundef %219) #1
  %221 = fmul float %207, %214
  store float %221, ptr %XMM0, align 1
  %222 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %209, ptr %222, align 1
  %223 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %211, ptr %223, align 1
  %224 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %213, ptr %224, align 1
  store ptr %206, ptr %MEMORY, align 4
  br label %225

225:                                              ; preds = %201
  %226 = load i32, ptr %NEXT_PC, align 4
  store i32 %226, ptr %PC, align 4
  %227 = add i32 %226, 8
  store i32 %227, ptr %NEXT_PC, align 4
  %228 = load i32, ptr %DSBASE, align 4
  %229 = add i32 12384504, %228
  %230 = load ptr, ptr %MEMORY, align 4
  %231 = load float, ptr %XMM0, align 1
  %232 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %233 = load float, ptr %232, align 1
  %234 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %235 = load float, ptr %234, align 1
  %236 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %237 = load float, ptr %236, align 1
  %238 = call float @__remill_read_memory_f32(ptr noundef %230, i32 noundef %229) #1
  %239 = add i32 %229, 4
  %240 = call float @__remill_read_memory_f32(ptr noundef %230, i32 noundef %239) #1
  %241 = add i32 %229, 8
  %242 = call float @__remill_read_memory_f32(ptr noundef %230, i32 noundef %241) #1
  %243 = add i32 %229, 12
  %244 = call float @__remill_read_memory_f32(ptr noundef %230, i32 noundef %243) #1
  %245 = fmul float %231, %238
  store float %245, ptr %XMM0, align 1
  %246 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %233, ptr %246, align 1
  %247 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %235, ptr %247, align 1
  %248 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %237, ptr %248, align 1
  store ptr %230, ptr %MEMORY, align 4
  br label %249

249:                                              ; preds = %225
  %250 = load i32, ptr %NEXT_PC, align 4
  store i32 %250, ptr %PC, align 4
  %251 = add i32 %250, 5
  store i32 %251, ptr %NEXT_PC, align 4
  %252 = load i32, ptr %ESI, align 4
  %253 = load i32, ptr %DSBASE, align 4
  %254 = add i32 %252, 24
  %255 = add i32 %254, %253
  %256 = load ptr, ptr %MEMORY, align 4
  %257 = load float, ptr %XMM0, align 1
  %258 = call noundef ptr @__remill_write_memory_f32(ptr noundef %256, i32 noundef %255, float noundef %257) #1
  store ptr %258, ptr %MEMORY, align 4
  br label %259

259:                                              ; preds = %249
  %260 = load i32, ptr %NEXT_PC, align 4
  store i32 %260, ptr %PC, align 4
  %261 = add i32 %260, 7
  store i32 %261, ptr %NEXT_PC, align 4
  %262 = load i32, ptr %ESI, align 4
  %263 = load i32, ptr %DSBASE, align 4
  %264 = add i32 %262, 44
  %265 = add i32 %264, %263
  %266 = load ptr, ptr %MEMORY, align 4
  %267 = call noundef ptr @__remill_write_memory_32(ptr noundef %266, i32 noundef %265, i32 noundef 1065353216) #1
  store ptr %267, ptr %MEMORY, align 4
  br label %268

268:                                              ; preds = %259
  %269 = load i32, ptr %NEXT_PC, align 4
  store i32 %269, ptr %PC, align 4
  %270 = add i32 %269, 7
  store i32 %270, ptr %NEXT_PC, align 4
  %271 = load i32, ptr %ESI, align 4
  %272 = load i32, ptr %DSBASE, align 4
  %273 = add i32 %271, 48
  %274 = add i32 %273, %272
  %275 = load ptr, ptr %MEMORY, align 4
  %276 = call noundef ptr @__remill_write_memory_32(ptr noundef %275, i32 noundef %274, i32 noundef 1065353216) #1
  store ptr %276, ptr %MEMORY, align 4
  br label %277

277:                                              ; preds = %268
  %278 = load i32, ptr %NEXT_PC, align 4
  store i32 %278, ptr %PC, align 4
  %279 = add i32 %278, 7
  store i32 %279, ptr %NEXT_PC, align 4
  %280 = load i32, ptr %ESI, align 4
  %281 = load i32, ptr %DSBASE, align 4
  %282 = add i32 %280, 52
  %283 = add i32 %282, %281
  %284 = load ptr, ptr %MEMORY, align 4
  %285 = call noundef ptr @__remill_write_memory_32(ptr noundef %284, i32 noundef %283, i32 noundef 1065353216) #1
  store ptr %285, ptr %MEMORY, align 4
  br label %286

286:                                              ; preds = %277
  %287 = load i32, ptr %NEXT_PC, align 4
  store i32 %287, ptr %PC, align 4
  %288 = add i32 %287, 7
  store i32 %288, ptr %NEXT_PC, align 4
  %289 = load i32, ptr %ESI, align 4
  %290 = load i32, ptr %DSBASE, align 4
  %291 = add i32 %289, 56
  %292 = add i32 %291, %290
  %293 = load ptr, ptr %MEMORY, align 4
  %294 = call noundef ptr @__remill_write_memory_32(ptr noundef %293, i32 noundef %292, i32 noundef 1065353216) #1
  store ptr %294, ptr %MEMORY, align 4
  br label %295

295:                                              ; preds = %286
  %296 = load i32, ptr %NEXT_PC, align 4
  store i32 %296, ptr %PC, align 4
  %297 = add i32 %296, 7
  store i32 %297, ptr %NEXT_PC, align 4
  %298 = load i32, ptr %ESI, align 4
  %299 = load i32, ptr %DSBASE, align 4
  %300 = add i32 %298, 60
  %301 = add i32 %300, %299
  %302 = load ptr, ptr %MEMORY, align 4
  %303 = call noundef ptr @__remill_write_memory_32(ptr noundef %302, i32 noundef %301, i32 noundef 0) #1
  store ptr %303, ptr %MEMORY, align 4
  br label %304

304:                                              ; preds = %295
  %305 = load i32, ptr %NEXT_PC, align 4
  store i32 %305, ptr %PC, align 4
  %306 = add i32 %305, 7
  store i32 %306, ptr %NEXT_PC, align 4
  %307 = load i32, ptr %ESI, align 4
  %308 = load i32, ptr %DSBASE, align 4
  %309 = add i32 %307, 64
  %310 = add i32 %309, %308
  %311 = load ptr, ptr %MEMORY, align 4
  %312 = call noundef ptr @__remill_write_memory_32(ptr noundef %311, i32 noundef %310, i32 noundef 0) #1
  store ptr %312, ptr %MEMORY, align 4
  br label %313

313:                                              ; preds = %304
  %314 = load i32, ptr %NEXT_PC, align 4
  store i32 %314, ptr %PC, align 4
  %315 = add i32 %314, 7
  store i32 %315, ptr %NEXT_PC, align 4
  %316 = load i32, ptr %ESI, align 4
  %317 = load i32, ptr %DSBASE, align 4
  %318 = add i32 %316, 68
  %319 = add i32 %318, %317
  %320 = load ptr, ptr %MEMORY, align 4
  %321 = call noundef ptr @__remill_write_memory_32(ptr noundef %320, i32 noundef %319, i32 noundef 0) #1
  store ptr %321, ptr %MEMORY, align 4
  br label %322

322:                                              ; preds = %313
  %323 = load i32, ptr %NEXT_PC, align 4
  store i32 %323, ptr %PC, align 4
  %324 = add i32 %323, 7
  store i32 %324, ptr %NEXT_PC, align 4
  %325 = load i32, ptr %ESI, align 4
  %326 = load i32, ptr %DSBASE, align 4
  %327 = add i32 %325, 72
  %328 = add i32 %327, %326
  %329 = load ptr, ptr %MEMORY, align 4
  %330 = call noundef ptr @__remill_write_memory_32(ptr noundef %329, i32 noundef %328, i32 noundef 0) #1
  store ptr %330, ptr %MEMORY, align 4
  br label %331

331:                                              ; preds = %322
  %332 = load i32, ptr %NEXT_PC, align 4
  store i32 %332, ptr %PC, align 4
  %333 = add i32 %332, 7
  store i32 %333, ptr %NEXT_PC, align 4
  %334 = load i32, ptr %ESI, align 4
  %335 = load i32, ptr %DSBASE, align 4
  %336 = add i32 %334, 76
  %337 = add i32 %336, %335
  %338 = load ptr, ptr %MEMORY, align 4
  %339 = call noundef ptr @__remill_write_memory_32(ptr noundef %338, i32 noundef %337, i32 noundef 0) #1
  store ptr %339, ptr %MEMORY, align 4
  br label %340

340:                                              ; preds = %331
  %341 = load i32, ptr %NEXT_PC, align 4
  store i32 %341, ptr %PC, align 4
  %342 = add i32 %341, 7
  store i32 %342, ptr %NEXT_PC, align 4
  %343 = load i32, ptr %ESI, align 4
  %344 = load i32, ptr %DSBASE, align 4
  %345 = add i32 %343, 80
  %346 = add i32 %345, %344
  %347 = load ptr, ptr %MEMORY, align 4
  %348 = call noundef ptr @__remill_write_memory_32(ptr noundef %347, i32 noundef %346, i32 noundef 0) #1
  store ptr %348, ptr %MEMORY, align 4
  br label %349

349:                                              ; preds = %340
  %350 = load i32, ptr %NEXT_PC, align 4
  store i32 %350, ptr %PC, align 4
  %351 = add i32 %350, 7
  store i32 %351, ptr %NEXT_PC, align 4
  %352 = load i32, ptr %ESI, align 4
  %353 = load i32, ptr %DSBASE, align 4
  %354 = add i32 %352, 84
  %355 = add i32 %354, %353
  %356 = load ptr, ptr %MEMORY, align 4
  %357 = call noundef ptr @__remill_write_memory_32(ptr noundef %356, i32 noundef %355, i32 noundef 0) #1
  store ptr %357, ptr %MEMORY, align 4
  br label %358

358:                                              ; preds = %349
  %359 = load i32, ptr %NEXT_PC, align 4
  store i32 %359, ptr %PC, align 4
  %360 = add i32 %359, 7
  store i32 %360, ptr %NEXT_PC, align 4
  %361 = load i32, ptr %ESI, align 4
  %362 = load i32, ptr %DSBASE, align 4
  %363 = add i32 %361, 88
  %364 = add i32 %363, %362
  %365 = load ptr, ptr %MEMORY, align 4
  %366 = call noundef ptr @__remill_write_memory_32(ptr noundef %365, i32 noundef %364, i32 noundef 0) #1
  store ptr %366, ptr %MEMORY, align 4
  br label %367

367:                                              ; preds = %358
  %368 = load i32, ptr %NEXT_PC, align 4
  store i32 %368, ptr %PC, align 4
  %369 = add i32 %368, 7
  store i32 %369, ptr %NEXT_PC, align 4
  %370 = load i32, ptr %ESI, align 4
  %371 = load i32, ptr %DSBASE, align 4
  %372 = add i32 %370, 92
  %373 = add i32 %372, %371
  %374 = load ptr, ptr %MEMORY, align 4
  %375 = call noundef ptr @__remill_write_memory_32(ptr noundef %374, i32 noundef %373, i32 noundef 0) #1
  store ptr %375, ptr %MEMORY, align 4
  br label %376

376:                                              ; preds = %367
  %377 = load i32, ptr %NEXT_PC, align 4
  store i32 %377, ptr %PC, align 4
  %378 = add i32 %377, 8
  store i32 %378, ptr %NEXT_PC, align 4
  %379 = load i32, ptr %DSBASE, align 4
  %380 = add i32 13244152, %379
  %381 = load ptr, ptr %MEMORY, align 4
  %382 = call float @__remill_read_memory_f32(ptr noundef %381, i32 noundef %380) #1
  store float %382, ptr %XMM0, align 1
  %383 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %383, align 1
  %384 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %384, align 1
  %385 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %385, align 1
  store ptr %381, ptr %MEMORY, align 4
  br label %386

386:                                              ; preds = %376
  %387 = load i32, ptr %NEXT_PC, align 4
  store i32 %387, ptr %PC, align 4
  %388 = add i32 %387, 5
  store i32 %388, ptr %NEXT_PC, align 4
  %389 = load i32, ptr %ESI, align 4
  %390 = load i32, ptr %DSBASE, align 4
  %391 = add i32 %389, 96
  %392 = add i32 %391, %390
  %393 = load ptr, ptr %MEMORY, align 4
  %394 = load float, ptr %XMM0, align 1
  %395 = call noundef ptr @__remill_write_memory_f32(ptr noundef %393, i32 noundef %392, float noundef %394) #1
  store ptr %395, ptr %MEMORY, align 4
  br label %396

396:                                              ; preds = %386
  %397 = load i32, ptr %NEXT_PC, align 4
  store i32 %397, ptr %PC, align 4
  %398 = add i32 %397, 8
  store i32 %398, ptr %NEXT_PC, align 4
  %399 = load i32, ptr %DSBASE, align 4
  %400 = add i32 13244156, %399
  %401 = load ptr, ptr %MEMORY, align 4
  %402 = call float @__remill_read_memory_f32(ptr noundef %401, i32 noundef %400) #1
  store float %402, ptr %XMM0, align 1
  %403 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %403, align 1
  %404 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %404, align 1
  %405 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %405, align 1
  store ptr %401, ptr %MEMORY, align 4
  br label %406

406:                                              ; preds = %396
  %407 = load i32, ptr %NEXT_PC, align 4
  store i32 %407, ptr %PC, align 4
  %408 = add i32 %407, 5
  store i32 %408, ptr %NEXT_PC, align 4
  %409 = load i32, ptr %ESI, align 4
  %410 = load i32, ptr %DSBASE, align 4
  %411 = add i32 %409, 100
  %412 = add i32 %411, %410
  %413 = load ptr, ptr %MEMORY, align 4
  %414 = load float, ptr %XMM0, align 1
  %415 = call noundef ptr @__remill_write_memory_f32(ptr noundef %413, i32 noundef %412, float noundef %414) #1
  store ptr %415, ptr %MEMORY, align 4
  br label %416

416:                                              ; preds = %406
  %417 = load i32, ptr %NEXT_PC, align 4
  store i32 %417, ptr %PC, align 4
  %418 = add i32 %417, 8
  store i32 %418, ptr %NEXT_PC, align 4
  %419 = load i32, ptr %DSBASE, align 4
  %420 = add i32 13244152, %419
  %421 = load ptr, ptr %MEMORY, align 4
  %422 = call float @__remill_read_memory_f32(ptr noundef %421, i32 noundef %420) #1
  store float %422, ptr %XMM0, align 1
  %423 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %423, align 1
  %424 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %424, align 1
  %425 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %425, align 1
  store ptr %421, ptr %MEMORY, align 4
  br label %426

426:                                              ; preds = %416
  %427 = load i32, ptr %NEXT_PC, align 4
  store i32 %427, ptr %PC, align 4
  %428 = add i32 %427, 5
  store i32 %428, ptr %NEXT_PC, align 4
  %429 = load i32, ptr %ESI, align 4
  %430 = load i32, ptr %DSBASE, align 4
  %431 = add i32 %429, 104
  %432 = add i32 %431, %430
  %433 = load ptr, ptr %MEMORY, align 4
  %434 = load float, ptr %XMM0, align 1
  %435 = call noundef ptr @__remill_write_memory_f32(ptr noundef %433, i32 noundef %432, float noundef %434) #1
  store ptr %435, ptr %MEMORY, align 4
  br label %436

436:                                              ; preds = %426
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 8
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %DSBASE, align 4
  %440 = add i32 13244156, %439
  %441 = load ptr, ptr %MEMORY, align 4
  %442 = call float @__remill_read_memory_f32(ptr noundef %441, i32 noundef %440) #1
  store float %442, ptr %XMM0, align 1
  %443 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %443, align 1
  %444 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %444, align 1
  %445 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %445, align 1
  store ptr %441, ptr %MEMORY, align 4
  br label %446

446:                                              ; preds = %436
  %447 = load i32, ptr %NEXT_PC, align 4
  store i32 %447, ptr %PC, align 4
  %448 = add i32 %447, 5
  store i32 %448, ptr %NEXT_PC, align 4
  %449 = load i32, ptr %ESI, align 4
  %450 = load i32, ptr %DSBASE, align 4
  %451 = add i32 %449, 108
  %452 = add i32 %451, %450
  %453 = load ptr, ptr %MEMORY, align 4
  %454 = load float, ptr %XMM0, align 1
  %455 = call noundef ptr @__remill_write_memory_f32(ptr noundef %453, i32 noundef %452, float noundef %454) #1
  store ptr %455, ptr %MEMORY, align 4
  br label %456

456:                                              ; preds = %446
  %457 = load i32, ptr %NEXT_PC, align 4
  store i32 %457, ptr %PC, align 4
  %458 = add i32 %457, 8
  store i32 %458, ptr %NEXT_PC, align 4
  %459 = load i32, ptr %DSBASE, align 4
  %460 = add i32 13244152, %459
  %461 = load ptr, ptr %MEMORY, align 4
  %462 = call float @__remill_read_memory_f32(ptr noundef %461, i32 noundef %460) #1
  store float %462, ptr %XMM0, align 1
  %463 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %463, align 1
  %464 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %464, align 1
  %465 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %465, align 1
  store ptr %461, ptr %MEMORY, align 4
  br label %466

466:                                              ; preds = %456
  %467 = load i32, ptr %NEXT_PC, align 4
  store i32 %467, ptr %PC, align 4
  %468 = add i32 %467, 5
  store i32 %468, ptr %NEXT_PC, align 4
  %469 = load i32, ptr %ESI, align 4
  %470 = load i32, ptr %DSBASE, align 4
  %471 = add i32 %469, 112
  %472 = add i32 %471, %470
  %473 = load ptr, ptr %MEMORY, align 4
  %474 = load float, ptr %XMM0, align 1
  %475 = call noundef ptr @__remill_write_memory_f32(ptr noundef %473, i32 noundef %472, float noundef %474) #1
  store ptr %475, ptr %MEMORY, align 4
  br label %476

476:                                              ; preds = %466
  %477 = load i32, ptr %NEXT_PC, align 4
  store i32 %477, ptr %PC, align 4
  %478 = add i32 %477, 8
  store i32 %478, ptr %NEXT_PC, align 4
  %479 = load i32, ptr %DSBASE, align 4
  %480 = add i32 13244156, %479
  %481 = load ptr, ptr %MEMORY, align 4
  %482 = call float @__remill_read_memory_f32(ptr noundef %481, i32 noundef %480) #1
  store float %482, ptr %XMM0, align 1
  %483 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %483, align 1
  %484 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %484, align 1
  %485 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %485, align 1
  store ptr %481, ptr %MEMORY, align 4
  br label %486

486:                                              ; preds = %476
  %487 = load i32, ptr %NEXT_PC, align 4
  store i32 %487, ptr %PC, align 4
  %488 = add i32 %487, 5
  store i32 %488, ptr %NEXT_PC, align 4
  %489 = load i32, ptr %ESI, align 4
  %490 = load i32, ptr %DSBASE, align 4
  %491 = add i32 %489, 116
  %492 = add i32 %491, %490
  %493 = load ptr, ptr %MEMORY, align 4
  %494 = load float, ptr %XMM0, align 1
  %495 = call noundef ptr @__remill_write_memory_f32(ptr noundef %493, i32 noundef %492, float noundef %494) #1
  store ptr %495, ptr %MEMORY, align 4
  br label %496

496:                                              ; preds = %486
  %497 = load i32, ptr %NEXT_PC, align 4
  store i32 %497, ptr %PC, align 4
  %498 = add i32 %497, 7
  store i32 %498, ptr %NEXT_PC, align 4
  %499 = load i32, ptr %ESI, align 4
  %500 = load i32, ptr %DSBASE, align 4
  %501 = add i32 %499, 120
  %502 = add i32 %501, %500
  %503 = load ptr, ptr %MEMORY, align 4
  %504 = call noundef ptr @__remill_write_memory_32(ptr noundef %503, i32 noundef %502, i32 noundef -998637568) #1
  store ptr %504, ptr %MEMORY, align 4
  br label %505

505:                                              ; preds = %496
  %506 = load i32, ptr %NEXT_PC, align 4
  store i32 %506, ptr %PC, align 4
  %507 = add i32 %506, 7
  store i32 %507, ptr %NEXT_PC, align 4
  %508 = load i32, ptr %ESI, align 4
  %509 = load i32, ptr %DSBASE, align 4
  %510 = add i32 %508, 124
  %511 = add i32 %510, %509
  %512 = load ptr, ptr %MEMORY, align 4
  %513 = call noundef ptr @__remill_write_memory_32(ptr noundef %512, i32 noundef %511, i32 noundef 0) #1
  store ptr %513, ptr %MEMORY, align 4
  br label %514

514:                                              ; preds = %505
  %515 = load i32, ptr %NEXT_PC, align 4
  store i32 %515, ptr %PC, align 4
  %516 = add i32 %515, 10
  store i32 %516, ptr %NEXT_PC, align 4
  %517 = load i32, ptr %ESI, align 4
  %518 = load i32, ptr %DSBASE, align 4
  %519 = add i32 %517, 128
  %520 = add i32 %519, %518
  %521 = load ptr, ptr %MEMORY, align 4
  %522 = call noundef ptr @__remill_write_memory_32(ptr noundef %521, i32 noundef %520, i32 noundef 0) #1
  store ptr %522, ptr %MEMORY, align 4
  br label %523

523:                                              ; preds = %514
  %524 = load i32, ptr %NEXT_PC, align 4
  store i32 %524, ptr %PC, align 4
  %525 = add i32 %524, 10
  store i32 %525, ptr %NEXT_PC, align 4
  %526 = load i32, ptr %ESI, align 4
  %527 = load i32, ptr %DSBASE, align 4
  %528 = add i32 %526, 132
  %529 = add i32 %528, %527
  %530 = load ptr, ptr %MEMORY, align 4
  %531 = call noundef ptr @__remill_write_memory_32(ptr noundef %530, i32 noundef %529, i32 noundef 0) #1
  store ptr %531, ptr %MEMORY, align 4
  br label %532

532:                                              ; preds = %523
  %533 = load i32, ptr %NEXT_PC, align 4
  store i32 %533, ptr %PC, align 4
  %534 = add i32 %533, 10
  store i32 %534, ptr %NEXT_PC, align 4
  %535 = load i32, ptr %ESI, align 4
  %536 = load i32, ptr %DSBASE, align 4
  %537 = add i32 %535, 136
  %538 = add i32 %537, %536
  %539 = load ptr, ptr %MEMORY, align 4
  %540 = call noundef ptr @__remill_write_memory_32(ptr noundef %539, i32 noundef %538, i32 noundef 0) #1
  store ptr %540, ptr %MEMORY, align 4
  br label %541

541:                                              ; preds = %532
  %542 = load i32, ptr %NEXT_PC, align 4
  store i32 %542, ptr %PC, align 4
  %543 = add i32 %542, 10
  store i32 %543, ptr %NEXT_PC, align 4
  %544 = load i32, ptr %ESI, align 4
  %545 = load i32, ptr %DSBASE, align 4
  %546 = add i32 %544, 140
  %547 = add i32 %546, %545
  %548 = load ptr, ptr %MEMORY, align 4
  %549 = call noundef ptr @__remill_write_memory_32(ptr noundef %548, i32 noundef %547, i32 noundef 30) #1
  store ptr %549, ptr %MEMORY, align 4
  br label %550

550:                                              ; preds = %541
  %551 = load i32, ptr %NEXT_PC, align 4
  store i32 %551, ptr %PC, align 4
  %552 = add i32 %551, 10
  store i32 %552, ptr %NEXT_PC, align 4
  %553 = load i32, ptr %ESI, align 4
  %554 = load i32, ptr %DSBASE, align 4
  %555 = add i32 %553, 144
  %556 = add i32 %555, %554
  %557 = load ptr, ptr %MEMORY, align 4
  %558 = call noundef ptr @__remill_write_memory_32(ptr noundef %557, i32 noundef %556, i32 noundef 0) #1
  store ptr %558, ptr %MEMORY, align 4
  br label %559

559:                                              ; preds = %550
  %560 = load i32, ptr %NEXT_PC, align 4
  store i32 %560, ptr %PC, align 4
  %561 = add i32 %560, 10
  store i32 %561, ptr %NEXT_PC, align 4
  %562 = load i32, ptr %ESI, align 4
  %563 = load i32, ptr %DSBASE, align 4
  %564 = add i32 %562, 148
  %565 = add i32 %564, %563
  %566 = load ptr, ptr %MEMORY, align 4
  %567 = call noundef ptr @__remill_write_memory_32(ptr noundef %566, i32 noundef %565, i32 noundef 0) #1
  store ptr %567, ptr %MEMORY, align 4
  br label %568

568:                                              ; preds = %559
  %569 = load i32, ptr %NEXT_PC, align 4
  store i32 %569, ptr %PC, align 4
  %570 = add i32 %569, 7
  store i32 %570, ptr %NEXT_PC, align 4
  %571 = load i32, ptr %ESI, align 4
  %572 = load i32, ptr %DSBASE, align 4
  %573 = add i32 %571, 152
  %574 = add i32 %573, %572
  %575 = load ptr, ptr %MEMORY, align 4
  %576 = call noundef ptr @__remill_write_memory_8(ptr noundef %575, i32 noundef %574, i8 noundef zeroext 0) #1
  store ptr %576, ptr %MEMORY, align 4
  br label %577

577:                                              ; preds = %568
  %578 = load i32, ptr %NEXT_PC, align 4
  store i32 %578, ptr %PC, align 4
  %579 = add i32 %578, 10
  store i32 %579, ptr %NEXT_PC, align 4
  %580 = load i32, ptr %ESI, align 4
  %581 = load i32, ptr %DSBASE, align 4
  %582 = add i32 %580, 156
  %583 = add i32 %582, %581
  %584 = load ptr, ptr %MEMORY, align 4
  %585 = call noundef ptr @__remill_write_memory_32(ptr noundef %584, i32 noundef %583, i32 noundef -1082130432) #1
  store ptr %585, ptr %MEMORY, align 4
  br label %586

586:                                              ; preds = %577
  %587 = load i32, ptr %NEXT_PC, align 4
  store i32 %587, ptr %PC, align 4
  %588 = add i32 %587, 10
  store i32 %588, ptr %NEXT_PC, align 4
  %589 = load i32, ptr %ESI, align 4
  %590 = load i32, ptr %DSBASE, align 4
  %591 = add i32 %589, 160
  %592 = add i32 %591, %590
  %593 = load ptr, ptr %MEMORY, align 4
  %594 = call noundef ptr @__remill_write_memory_32(ptr noundef %593, i32 noundef %592, i32 noundef 0) #1
  store ptr %594, ptr %MEMORY, align 4
  br label %595

595:                                              ; preds = %586
  %596 = load i32, ptr %NEXT_PC, align 4
  store i32 %596, ptr %PC, align 4
  %597 = add i32 %596, 7
  store i32 %597, ptr %NEXT_PC, align 4
  %598 = load i32, ptr %ESI, align 4
  %599 = load i32, ptr %DSBASE, align 4
  %600 = add i32 %598, 164
  %601 = add i32 %600, %599
  %602 = load ptr, ptr %MEMORY, align 4
  %603 = call noundef ptr @__remill_write_memory_8(ptr noundef %602, i32 noundef %601, i8 noundef zeroext 0) #1
  store ptr %603, ptr %MEMORY, align 4
  br label %604

604:                                              ; preds = %595
  %605 = load i32, ptr %NEXT_PC, align 4
  store i32 %605, ptr %PC, align 4
  %606 = add i32 %605, 1
  store i32 %606, ptr %NEXT_PC, align 4
  %607 = load ptr, ptr %MEMORY, align 4
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %609 = load i32, ptr %608, align 8
  %610 = add i32 %609, 4
  store i32 %610, ptr %608, align 8
  %611 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %612 = load i32, ptr %611, align 8
  %613 = add i32 %612, %609
  %614 = call noundef i32 @__remill_read_memory_32(ptr noundef %607, i32 noundef %613) #1
  store i32 %614, ptr %ESI, align 4
  store ptr %607, ptr %MEMORY, align 4
  br label %615

615:                                              ; preds = %604
  %616 = load i32, ptr %NEXT_PC, align 4
  store i32 %616, ptr %PC, align 4
  %617 = add i32 %616, 1
  store i32 %617, ptr %NEXT_PC, align 4
  %618 = load ptr, ptr %MEMORY, align 4
  %619 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %620 = load i32, ptr %619, align 8
  %621 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %622 = load i32, ptr %621, align 8
  %623 = add i32 %622, %620
  %624 = call noundef i32 @__remill_read_memory_32(ptr noundef %618, i32 noundef %623) #1
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %624, ptr %625, align 8
  store i32 %624, ptr %NEXT_PC, align 4
  %626 = load i32, ptr %619, align 8
  %627 = add i32 %626, 4
  store i32 %627, ptr %619, align 8
  store ptr %618, ptr %MEMORY, align 4
  %628 = load i32, ptr %NEXT_PC, align 4
  store i32 %628, ptr %PC, align 4
  %629 = load ptr, ptr %MEMORY, align 4
  %630 = load i32, ptr %PC, align 4
  %631 = tail call ptr @__remill_function_return(ptr %state, i32 %630, ptr %629)
  ret ptr %631
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

declare ptr @sub_6f5910(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local double @__remill_read_memory_f64(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nobuiltin nounwind "no-builtins" }
attributes #2 = { alwaysinline nobuiltin nounwind "no-builtins" }
