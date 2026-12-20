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

define ptr @sub_943210(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %FSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 7, i32 0, i32 0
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
  %20 = add i32 %19, 2
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load ptr, ptr %MEMORY, align 4
  %22 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %23 = load i32, ptr %22, align 8
  %24 = add i32 %23, -4
  %25 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %26 = load i32, ptr %25, align 8
  %27 = add i32 %24, %26
  %28 = call noundef ptr @__remill_write_memory_32(ptr noundef %21, i32 noundef %27, i32 noundef -1) #3
  store i32 %24, ptr %22, align 8
  store ptr %28, ptr %MEMORY, align 4
  br label %29

29:                                               ; preds = %18
  %30 = load i32, ptr %NEXT_PC, align 4
  store i32 %30, ptr %PC, align 4
  %31 = add i32 %30, 5
  store i32 %31, ptr %NEXT_PC, align 4
  %32 = load ptr, ptr %MEMORY, align 4
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %34 = load i32, ptr %33, align 8
  %35 = add i32 %34, -4
  %36 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %37 = load i32, ptr %36, align 8
  %38 = add i32 %35, %37
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11718353) #3
  store i32 %35, ptr %33, align 8
  store ptr %39, ptr %MEMORY, align 4
  br label %40

40:                                               ; preds = %29
  %41 = load i32, ptr %NEXT_PC, align 4
  store i32 %41, ptr %PC, align 4
  %42 = add i32 %41, 6
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %FSBASE, align 4
  %44 = add i32 0, %43
  %45 = load ptr, ptr %MEMORY, align 4
  %46 = call noundef i32 @__remill_read_memory_32(ptr noundef %45, i32 noundef %44) #3
  store i32 %46, ptr %EAX, align 4
  store ptr %45, ptr %MEMORY, align 4
  br label %47

47:                                               ; preds = %40
  %48 = load i32, ptr %NEXT_PC, align 4
  store i32 %48, ptr %PC, align 4
  %49 = add i32 %48, 1
  store i32 %49, ptr %NEXT_PC, align 4
  %50 = load i32, ptr %EAX, align 4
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
  %62 = load i32, ptr %ECX, align 4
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
  %97 = add i32 %96, 1
  store i32 %97, ptr %NEXT_PC, align 4
  %98 = load i32, ptr %EDI, align 4
  %99 = load ptr, ptr %MEMORY, align 4
  %100 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %101 = load i32, ptr %100, align 8
  %102 = add i32 %101, -4
  %103 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %104 = load i32, ptr %103, align 8
  %105 = add i32 %102, %104
  %106 = call noundef ptr @__remill_write_memory_32(ptr noundef %99, i32 noundef %105, i32 noundef %98) #3
  store i32 %102, ptr %100, align 8
  store ptr %106, ptr %MEMORY, align 4
  br label %107

107:                                              ; preds = %95
  %108 = load i32, ptr %NEXT_PC, align 4
  store i32 %108, ptr %PC, align 4
  %109 = add i32 %108, 5
  store i32 %109, ptr %NEXT_PC, align 4
  %110 = load i32, ptr %DSBASE, align 4
  %111 = add i32 12719028, %110
  %112 = load ptr, ptr %MEMORY, align 4
  %113 = call noundef i32 @__remill_read_memory_32(ptr noundef %112, i32 noundef %111) #3
  store i32 %113, ptr %EAX, align 4
  store ptr %112, ptr %MEMORY, align 4
  br label %114

114:                                              ; preds = %107
  %115 = load i32, ptr %NEXT_PC, align 4
  store i32 %115, ptr %PC, align 4
  %116 = add i32 %115, 2
  store i32 %116, ptr %NEXT_PC, align 4
  %117 = load i32, ptr %EAX, align 4
  %118 = load i32, ptr %EBP, align 4
  %119 = load ptr, ptr %MEMORY, align 4
  %120 = xor i32 %118, %117
  store i32 %120, ptr %EAX, align 4
  %121 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %121, align 1
  %122 = trunc i32 %120 to i8
  %123 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %122)
  %124 = and i8 %123, 1
  %125 = xor i8 %124, 1
  %126 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %125, ptr %126, align 1
  %127 = icmp eq i32 %117, %118
  %128 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %127, i32 noundef %117, i32 noundef %118, i32 noundef %120) #3
  %129 = zext i1 %128 to i8
  %130 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %129, ptr %130, align 1
  %131 = icmp slt i32 %120, 0
  %132 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %131, i32 noundef %117, i32 noundef %118, i32 noundef %120) #3
  %133 = zext i1 %132 to i8
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %133, ptr %134, align 1
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %135, align 1
  %136 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %136, align 1
  %137 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %137, ptr %136, align 1
  store ptr %119, ptr %MEMORY, align 4
  br label %138

138:                                              ; preds = %114
  %139 = load i32, ptr %NEXT_PC, align 4
  store i32 %139, ptr %PC, align 4
  %140 = add i32 %139, 1
  store i32 %140, ptr %NEXT_PC, align 4
  %141 = load i32, ptr %EAX, align 4
  %142 = load ptr, ptr %MEMORY, align 4
  %143 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %144 = load i32, ptr %143, align 8
  %145 = add i32 %144, -4
  %146 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %147 = load i32, ptr %146, align 8
  %148 = add i32 %145, %147
  %149 = call noundef ptr @__remill_write_memory_32(ptr noundef %142, i32 noundef %148, i32 noundef %141) #3
  store i32 %145, ptr %143, align 8
  store ptr %149, ptr %MEMORY, align 4
  br label %150

150:                                              ; preds = %138
  %151 = load i32, ptr %NEXT_PC, align 4
  store i32 %151, ptr %PC, align 4
  %152 = add i32 %151, 3
  store i32 %152, ptr %NEXT_PC, align 4
  %153 = load i32, ptr %EBP, align 4
  %154 = sub i32 %153, 12
  %155 = load ptr, ptr %MEMORY, align 4
  store i32 %154, ptr %EAX, align 4
  store ptr %155, ptr %MEMORY, align 4
  br label %156

156:                                              ; preds = %150
  %157 = load i32, ptr %NEXT_PC, align 4
  store i32 %157, ptr %PC, align 4
  %158 = add i32 %157, 6
  store i32 %158, ptr %NEXT_PC, align 4
  %159 = load i32, ptr %FSBASE, align 4
  %160 = add i32 0, %159
  %161 = load i32, ptr %EAX, align 4
  %162 = load ptr, ptr %MEMORY, align 4
  %163 = call noundef ptr @__remill_write_memory_32(ptr noundef %162, i32 noundef %160, i32 noundef %161) #3
  store ptr %163, ptr %MEMORY, align 4
  br label %164

164:                                              ; preds = %156
  %165 = load i32, ptr %NEXT_PC, align 4
  store i32 %165, ptr %PC, align 4
  %166 = add i32 %165, 2
  store i32 %166, ptr %NEXT_PC, align 4
  %167 = load i32, ptr %ECX, align 4
  %168 = load ptr, ptr %MEMORY, align 4
  store i32 %167, ptr %EBX, align 4
  store ptr %168, ptr %MEMORY, align 4
  br label %169

169:                                              ; preds = %164
  %170 = load i32, ptr %NEXT_PC, align 4
  store i32 %170, ptr %PC, align 4
  %171 = add i32 %170, 6
  store i32 %171, ptr %NEXT_PC, align 4
  %172 = load i32, ptr %FSBASE, align 4
  %173 = add i32 44, %172
  %174 = load ptr, ptr %MEMORY, align 4
  %175 = call noundef i32 @__remill_read_memory_32(ptr noundef %174, i32 noundef %173) #3
  store i32 %175, ptr %EAX, align 4
  store ptr %174, ptr %MEMORY, align 4
  br label %176

176:                                              ; preds = %169
  %177 = load i32, ptr %NEXT_PC, align 4
  store i32 %177, ptr %PC, align 4
  %178 = add i32 %177, 2
  store i32 %178, ptr %NEXT_PC, align 4
  %179 = load i32, ptr %EAX, align 4
  %180 = load i32, ptr %DSBASE, align 4
  %181 = add i32 %179, %180
  %182 = load ptr, ptr %MEMORY, align 4
  %183 = call noundef i32 @__remill_read_memory_32(ptr noundef %182, i32 noundef %181) #3
  store i32 %183, ptr %EDX, align 4
  store ptr %182, ptr %MEMORY, align 4
  br label %184

184:                                              ; preds = %176
  %185 = load i32, ptr %NEXT_PC, align 4
  store i32 %185, ptr %PC, align 4
  %186 = add i32 %185, 5
  store i32 %186, ptr %NEXT_PC, align 4
  %187 = load i32, ptr %DSBASE, align 4
  %188 = add i32 13345088, %187
  %189 = load ptr, ptr %MEMORY, align 4
  %190 = call noundef i32 @__remill_read_memory_32(ptr noundef %189, i32 noundef %188) #3
  store i32 %190, ptr %EAX, align 4
  store ptr %189, ptr %MEMORY, align 4
  br label %191

191:                                              ; preds = %184
  %192 = load i32, ptr %NEXT_PC, align 4
  store i32 %192, ptr %PC, align 4
  %193 = add i32 %192, 6
  store i32 %193, ptr %NEXT_PC, align 4
  %194 = load i32, ptr %EAX, align 4
  %195 = load i32, ptr %EDX, align 4
  %196 = load i32, ptr %DSBASE, align 4
  %197 = add i32 %195, 12
  %198 = add i32 %197, %196
  %199 = load ptr, ptr %MEMORY, align 4
  %200 = call noundef i32 @__remill_read_memory_32(ptr noundef %199, i32 noundef %198) #3
  %201 = sub i32 %194, %200
  %202 = icmp ult i32 %194, %200
  %203 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %202, i32 noundef %194, i32 noundef %200, i32 noundef %201) #3
  %204 = zext i1 %203 to i8
  %205 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %204, ptr %205, align 1
  %206 = trunc i32 %201 to i8
  %207 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %206)
  %208 = and i8 %207, 1
  %209 = xor i8 %208, 1
  %210 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %209, ptr %210, align 1
  %211 = xor i32 %201, %194
  %212 = xor i32 %211, %200
  %213 = trunc i32 %212 to i8
  %214 = lshr i8 %213, 4
  %215 = and i8 %214, 1
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %215, ptr %216, align 1
  %217 = icmp eq i32 %194, %200
  %218 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %217, i32 noundef %194, i32 noundef %200, i32 noundef %201) #3
  %219 = zext i1 %218 to i8
  %220 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %219, ptr %220, align 1
  %221 = icmp slt i32 %201, 0
  %222 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %221, i32 noundef %194, i32 noundef %200, i32 noundef %201) #3
  %223 = zext i1 %222 to i8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %223, ptr %224, align 1
  %225 = xor i32 %200, %194
  %226 = lshr i32 %225, 31
  %227 = lshr i32 %211, 31
  %228 = add nuw nsw i32 %227, %226
  %229 = icmp eq i32 %228, 2
  %230 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %229, i32 noundef %194, i32 noundef %200, i32 noundef %201) #3
  %231 = zext i1 %230 to i8
  %232 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %231, ptr %232, align 1
  store ptr %199, ptr %MEMORY, align 4
  br label %233

233:                                              ; preds = %191
  %234 = load i32, ptr %NEXT_PC, align 4
  store i32 %234, ptr %PC, align 4
  %235 = add i32 %234, 6
  store i32 %235, ptr %NEXT_PC, align 4
  %236 = load i32, ptr %NEXT_PC, align 4
  %237 = add i32 %236, 506
  %238 = load i32, ptr %NEXT_PC, align 4
  %239 = load ptr, ptr %MEMORY, align 4
  %240 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %241 = load i8, ptr %240, align 1
  %242 = icmp eq i8 %241, 0
  %243 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %244 = load i8, ptr %243, align 1
  %245 = icmp ne i8 %244, 0
  %246 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %247 = load i8, ptr %246, align 1
  %248 = icmp eq i8 %247, 0
  %249 = xor i1 %245, %248
  %250 = and i1 %242, %249
  %251 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %250) #4
  %252 = zext i1 %251 to i8
  store i8 %252, ptr %BRANCH_TAKEN, align 1
  %253 = select i1 %251, i32 %237, i32 %238
  store i32 %253, ptr %NEXT_PC, align 4
  store ptr %239, ptr %MEMORY, align 4
  %254 = load i8, ptr %BRANCH_TAKEN, align 1
  %255 = icmp eq i8 %254, 1
  br i1 %255, label %256, label %267

256:                                              ; preds = %233
  %257 = load i32, ptr %NEXT_PC, align 4
  store i32 %257, ptr %PC, align 4
  %258 = add i32 %257, 5
  store i32 %258, ptr %NEXT_PC, align 4
  %259 = load ptr, ptr %MEMORY, align 4
  %260 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %261 = load i32, ptr %260, align 8
  %262 = add i32 %261, -4
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %264 = load i32, ptr %263, align 8
  %265 = add i32 %262, %264
  %266 = call noundef ptr @__remill_write_memory_32(ptr noundef %259, i32 noundef %265, i32 noundef 13345088) #3
  store i32 %262, ptr %260, align 8
  store ptr %266, ptr %MEMORY, align 4
  br label %2892

267:                                              ; preds = %3176, %2987, %233
  %268 = load i32, ptr %NEXT_PC, align 4
  store i32 %268, ptr %PC, align 4
  %269 = add i32 %268, 3
  store i32 %269, ptr %NEXT_PC, align 4
  %270 = load i32, ptr %EBP, align 4
  %271 = load i32, ptr %SSBASE, align 4
  %272 = add i32 %270, 8
  %273 = add i32 %272, %271
  %274 = load ptr, ptr %MEMORY, align 4
  %275 = call noundef i32 @__remill_read_memory_32(ptr noundef %274, i32 noundef %273) #3
  store i32 %275, ptr %EDI, align 4
  store ptr %274, ptr %MEMORY, align 4
  br label %276

276:                                              ; preds = %267
  %277 = load i32, ptr %NEXT_PC, align 4
  store i32 %277, ptr %PC, align 4
  %278 = add i32 %277, 2
  store i32 %278, ptr %NEXT_PC, align 4
  %279 = load i32, ptr %EDI, align 4
  %280 = load i32, ptr %EDI, align 4
  %281 = load ptr, ptr %MEMORY, align 4
  %282 = and i32 %280, %279
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %283, align 1
  %284 = trunc i32 %282 to i8
  %285 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %284)
  %286 = and i8 %285, 1
  %287 = xor i8 %286, 1
  %288 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %287, ptr %288, align 1
  %289 = icmp eq i32 %282, 0
  %290 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %289, i32 noundef %279, i32 noundef %280, i32 noundef %282) #3
  %291 = zext i1 %290 to i8
  %292 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %291, ptr %292, align 1
  %293 = icmp slt i32 %282, 0
  %294 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %293, i32 noundef %279, i32 noundef %280, i32 noundef %282) #3
  %295 = zext i1 %294 to i8
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %295, ptr %296, align 1
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %297, align 1
  %298 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %298, align 1
  %299 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %299, ptr %298, align 1
  store ptr %281, ptr %MEMORY, align 4
  br label %300

300:                                              ; preds = %276
  %301 = load i32, ptr %NEXT_PC, align 4
  store i32 %301, ptr %PC, align 4
  %302 = add i32 %301, 6
  store i32 %302, ptr %NEXT_PC, align 4
  %303 = load i32, ptr %NEXT_PC, align 4
  %304 = add i32 %303, 475
  %305 = load i32, ptr %NEXT_PC, align 4
  %306 = load ptr, ptr %MEMORY, align 4
  %307 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %308 = load i8, ptr %307, align 1
  store i8 %308, ptr %BRANCH_TAKEN, align 1
  %309 = icmp eq i8 %308, 0
  %310 = select i1 %309, i32 %305, i32 %304
  store i32 %310, ptr %NEXT_PC, align 4
  store ptr %306, ptr %MEMORY, align 4
  %311 = load i8, ptr %BRANCH_TAKEN, align 1
  %312 = icmp eq i8 %311, 1
  br i1 %312, label %313, label %322

313:                                              ; preds = %2788, %1188, %536, %300
  %314 = load i32, ptr %NEXT_PC, align 4
  store i32 %314, ptr %PC, align 4
  %315 = add i32 %314, 3
  store i32 %315, ptr %NEXT_PC, align 4
  %316 = load i32, ptr %EBP, align 4
  %317 = load i32, ptr %SSBASE, align 4
  %318 = sub i32 %316, 12
  %319 = add i32 %318, %317
  %320 = load ptr, ptr %MEMORY, align 4
  %321 = call noundef i32 @__remill_read_memory_32(ptr noundef %320, i32 noundef %319) #3
  store i32 %321, ptr %ECX, align 4
  store ptr %320, ptr %MEMORY, align 4
  br label %2807

322:                                              ; preds = %300
  %323 = load i32, ptr %NEXT_PC, align 4
  store i32 %323, ptr %PC, align 4
  %324 = add i32 %323, 3
  store i32 %324, ptr %NEXT_PC, align 4
  %325 = load i32, ptr %EBX, align 4
  %326 = load i32, ptr %DSBASE, align 4
  %327 = add i32 %325, 4
  %328 = add i32 %327, %326
  %329 = load ptr, ptr %MEMORY, align 4
  %330 = call noundef i32 @__remill_read_memory_32(ptr noundef %329, i32 noundef %328) #3
  store i32 %330, ptr %ECX, align 4
  store ptr %329, ptr %MEMORY, align 4
  br label %331

331:                                              ; preds = %322
  %332 = load i32, ptr %NEXT_PC, align 4
  store i32 %332, ptr %PC, align 4
  %333 = add i32 %332, 5
  store i32 %333, ptr %NEXT_PC, align 4
  %334 = load ptr, ptr %MEMORY, align 4
  store i32 156180629, ptr %EAX, align 4
  store ptr %334, ptr %MEMORY, align 4
  br label %335

335:                                              ; preds = %331
  %336 = load i32, ptr %NEXT_PC, align 4
  store i32 %336, ptr %PC, align 4
  %337 = add i32 %336, 2
  store i32 %337, ptr %NEXT_PC, align 4
  %338 = load i32, ptr %ECX, align 4
  %339 = load i32, ptr %EBX, align 4
  %340 = load i32, ptr %DSBASE, align 4
  %341 = add i32 %339, %340
  %342 = load ptr, ptr %MEMORY, align 4
  %343 = call noundef i32 @__remill_read_memory_32(ptr noundef %342, i32 noundef %341) #3
  %344 = sub i32 %338, %343
  store i32 %344, ptr %ECX, align 4
  %345 = icmp ult i32 %338, %343
  %346 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %345, i32 noundef %338, i32 noundef %343, i32 noundef %344) #3
  %347 = zext i1 %346 to i8
  %348 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %347, ptr %348, align 1
  %349 = trunc i32 %344 to i8
  %350 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %349)
  %351 = and i8 %350, 1
  %352 = xor i8 %351, 1
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %352, ptr %353, align 1
  %354 = xor i32 %344, %338
  %355 = xor i32 %354, %343
  %356 = trunc i32 %355 to i8
  %357 = lshr i8 %356, 4
  %358 = and i8 %357, 1
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %358, ptr %359, align 1
  %360 = icmp eq i32 %338, %343
  %361 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %360, i32 noundef %338, i32 noundef %343, i32 noundef %344) #3
  %362 = zext i1 %361 to i8
  %363 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %362, ptr %363, align 1
  %364 = icmp slt i32 %344, 0
  %365 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %364, i32 noundef %338, i32 noundef %343, i32 noundef %344) #3
  %366 = zext i1 %365 to i8
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %366, ptr %367, align 1
  %368 = xor i32 %343, %338
  %369 = lshr i32 %368, 31
  %370 = lshr i32 %354, 31
  %371 = add nuw nsw i32 %370, %369
  %372 = icmp eq i32 %371, 2
  %373 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %372, i32 noundef %338, i32 noundef %343, i32 noundef %344) #3
  %374 = zext i1 %373 to i8
  %375 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %374, ptr %375, align 1
  store ptr %342, ptr %MEMORY, align 4
  br label %376

376:                                              ; preds = %335
  %377 = load i32, ptr %NEXT_PC, align 4
  store i32 %377, ptr %PC, align 4
  %378 = add i32 %377, 2
  store i32 %378, ptr %NEXT_PC, align 4
  %379 = load i32, ptr %ECX, align 4
  %380 = load ptr, ptr %MEMORY, align 4
  %381 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %382 = load i32, ptr %381, align 8
  %383 = sext i32 %382 to i64
  %384 = sext i32 %379 to i64
  %385 = mul nsw i64 %383, %384
  %386 = trunc i64 %385 to i32
  store i32 %386, ptr %381, align 8
  %387 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %388 = lshr i64 %385, 32
  %389 = trunc nuw i64 %388 to i32
  store i32 %389, ptr %387, align 8
  %390 = add nsw i64 %385, -2147483648
  %391 = icmp ult i64 %390, -4294967296
  %392 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %391, i32 noundef %382, i32 noundef %379, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %385) #3
  %393 = zext i1 %392 to i8
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %393, ptr %394, align 1
  %395 = call zeroext i8 @__remill_undefined_8() #3
  %396 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %395, ptr %396, align 1
  %397 = call zeroext i8 @__remill_undefined_8() #3
  %398 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %397, ptr %398, align 1
  %399 = call zeroext i8 @__remill_undefined_8() #3
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %399, ptr %400, align 1
  %401 = call zeroext i8 @__remill_undefined_8() #3
  %402 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %401, ptr %402, align 1
  %403 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %393, ptr %403, align 1
  store ptr %380, ptr %MEMORY, align 4
  br label %404

404:                                              ; preds = %376
  %405 = load i32, ptr %NEXT_PC, align 4
  store i32 %405, ptr %PC, align 4
  %406 = add i32 %405, 3
  store i32 %406, ptr %NEXT_PC, align 4
  %407 = load i32, ptr %EDX, align 4
  %408 = load ptr, ptr %MEMORY, align 4
  %409 = ashr i32 %407, 3
  %410 = call zeroext i8 @__remill_undefined_8() #4
  %411 = icmp ne i8 %410, 0
  %412 = zext i1 %411 to i8
  %413 = ashr i32 %409, 1
  store i32 %413, ptr %EDX, align 4
  %414 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %415 = trunc i32 %409 to i8
  %416 = and i8 %415, 1
  store i8 %416, ptr %414, align 1
  %417 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %418 = trunc i32 %413 to i8
  %419 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %418)
  %420 = and i8 %419, 1
  %421 = xor i8 %420, 1
  store i8 %421, ptr %417, align 1
  %422 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %423 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %423, ptr %422, align 1
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %425 = icmp eq i32 %413, 0
  %426 = zext i1 %425 to i8
  store i8 %426, ptr %424, align 1
  %427 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %428 = lshr i32 %413, 31
  %429 = trunc nuw nsw i32 %428 to i8
  store i8 %429, ptr %427, align 1
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %412, ptr %430, align 1
  store ptr %408, ptr %MEMORY, align 4
  br label %431

431:                                              ; preds = %404
  %432 = load i32, ptr %NEXT_PC, align 4
  store i32 %432, ptr %PC, align 4
  %433 = add i32 %432, 2
  store i32 %433, ptr %NEXT_PC, align 4
  %434 = load i32, ptr %EDX, align 4
  %435 = load ptr, ptr %MEMORY, align 4
  store i32 %434, ptr %EAX, align 4
  store ptr %435, ptr %MEMORY, align 4
  br label %436

436:                                              ; preds = %431
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 3
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %EAX, align 4
  %440 = load ptr, ptr %MEMORY, align 4
  %441 = lshr i32 %439, 30
  %442 = call zeroext i8 @__remill_undefined_8() #4
  %443 = icmp ne i8 %442, 0
  %444 = lshr i32 %441, 1
  store i32 %444, ptr %EAX, align 4
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %446 = trunc i32 %441 to i8
  %447 = and i8 %446, 1
  store i8 %447, ptr %445, align 1
  %448 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %449 = trunc i32 %444 to i8
  %450 = and i8 %449, 1
  %451 = xor i8 %450, 1
  store i8 %451, ptr %448, align 1
  %452 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %453 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %453, ptr %452, align 1
  %454 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %455 = icmp eq i32 %444, 0
  %456 = zext i1 %455 to i8
  store i8 %456, ptr %454, align 1
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %457, align 1
  %458 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %459 = zext i1 %443 to i8
  store i8 %459, ptr %458, align 1
  store ptr %440, ptr %MEMORY, align 4
  br label %460

460:                                              ; preds = %436
  %461 = load i32, ptr %NEXT_PC, align 4
  store i32 %461, ptr %PC, align 4
  %462 = add i32 %461, 2
  store i32 %462, ptr %NEXT_PC, align 4
  %463 = load i32, ptr %EAX, align 4
  %464 = load i32, ptr %EDX, align 4
  %465 = load ptr, ptr %MEMORY, align 4
  %466 = add i32 %464, %463
  store i32 %466, ptr %EAX, align 4
  %467 = icmp ult i32 %466, %463
  %468 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %467, i32 noundef %463, i32 noundef %464, i32 noundef %466) #3
  %469 = zext i1 %468 to i8
  %470 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %469, ptr %470, align 1
  %471 = trunc i32 %466 to i8
  %472 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %471)
  %473 = and i8 %472, 1
  %474 = xor i8 %473, 1
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %474, ptr %475, align 1
  %476 = xor i32 %466, %463
  %477 = xor i32 %476, %464
  %478 = trunc i32 %477 to i8
  %479 = lshr i8 %478, 4
  %480 = and i8 %479, 1
  %481 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %480, ptr %481, align 1
  %482 = icmp eq i32 %466, 0
  %483 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %482, i32 noundef %463, i32 noundef %464, i32 noundef %466) #3
  %484 = zext i1 %483 to i8
  %485 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %484, ptr %485, align 1
  %486 = icmp slt i32 %466, 0
  %487 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %486, i32 noundef %463, i32 noundef %464, i32 noundef %466) #3
  %488 = zext i1 %487 to i8
  %489 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %488, ptr %489, align 1
  %490 = lshr i32 %476, 31
  %491 = xor i32 %466, %464
  %492 = lshr i32 %491, 31
  %493 = add nuw nsw i32 %490, %492
  %494 = icmp eq i32 %493, 2
  %495 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %494, i32 noundef %463, i32 noundef %464, i32 noundef %466) #3
  %496 = zext i1 %495 to i8
  %497 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %496, ptr %497, align 1
  store ptr %465, ptr %MEMORY, align 4
  br label %498

498:                                              ; preds = %460
  %499 = load i32, ptr %NEXT_PC, align 4
  store i32 %499, ptr %PC, align 4
  %500 = add i32 %499, 2
  store i32 %500, ptr %NEXT_PC, align 4
  %501 = load i32, ptr %EDI, align 4
  %502 = load i32, ptr %EAX, align 4
  %503 = load ptr, ptr %MEMORY, align 4
  %504 = sub i32 %501, %502
  %505 = icmp ult i32 %501, %502
  %506 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %505, i32 noundef %501, i32 noundef %502, i32 noundef %504) #3
  %507 = zext i1 %506 to i8
  %508 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %507, ptr %508, align 1
  %509 = trunc i32 %504 to i8
  %510 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %509)
  %511 = and i8 %510, 1
  %512 = xor i8 %511, 1
  %513 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %512, ptr %513, align 1
  %514 = xor i32 %504, %501
  %515 = xor i32 %514, %502
  %516 = trunc i32 %515 to i8
  %517 = lshr i8 %516, 4
  %518 = and i8 %517, 1
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %518, ptr %519, align 1
  %520 = icmp eq i32 %501, %502
  %521 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %520, i32 noundef %501, i32 noundef %502, i32 noundef %504) #3
  %522 = zext i1 %521 to i8
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %522, ptr %523, align 1
  %524 = icmp slt i32 %504, 0
  %525 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %524, i32 noundef %501, i32 noundef %502, i32 noundef %504) #3
  %526 = zext i1 %525 to i8
  %527 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %526, ptr %527, align 1
  %528 = xor i32 %502, %501
  %529 = lshr i32 %528, 31
  %530 = lshr i32 %514, 31
  %531 = add nuw nsw i32 %530, %529
  %532 = icmp eq i32 %531, 2
  %533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %532, i32 noundef %501, i32 noundef %502, i32 noundef %504) #3
  %534 = zext i1 %533 to i8
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %534, ptr %535, align 1
  store ptr %503, ptr %MEMORY, align 4
  br label %536

536:                                              ; preds = %498
  %537 = load i32, ptr %NEXT_PC, align 4
  store i32 %537, ptr %PC, align 4
  %538 = add i32 %537, 6
  store i32 %538, ptr %NEXT_PC, align 4
  %539 = load i32, ptr %NEXT_PC, align 4
  %540 = add i32 %539, 445
  %541 = load i32, ptr %NEXT_PC, align 4
  %542 = load ptr, ptr %MEMORY, align 4
  %543 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %544 = load i8, ptr %543, align 1
  %545 = icmp ne i8 %544, 0
  %546 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %547 = load i8, ptr %546, align 1
  %548 = icmp eq i8 %547, 0
  %549 = xor i1 %545, %548
  %550 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %549) #4
  %551 = zext i1 %550 to i8
  store i8 %551, ptr %BRANCH_TAKEN, align 1
  %552 = select i1 %550, i32 %540, i32 %541
  store i32 %552, ptr %NEXT_PC, align 4
  store ptr %542, ptr %MEMORY, align 4
  %553 = load i8, ptr %BRANCH_TAKEN, align 1
  %554 = icmp eq i8 %553, 1
  br i1 %554, label %313, label %555

555:                                              ; preds = %536
  %556 = load i32, ptr %NEXT_PC, align 4
  store i32 %556, ptr %PC, align 4
  %557 = add i32 %556, 6
  store i32 %557, ptr %NEXT_PC, align 4
  %558 = load i32, ptr %EDI, align 4
  %559 = load ptr, ptr %MEMORY, align 4
  %560 = sext i32 %558 to i64
  %561 = mul nsw i64 440, %560
  %562 = trunc i64 %561 to i32
  store i32 %562, ptr %ESI, align 4
  %563 = add nsw i64 %561, -2147483648
  %564 = icmp ult i64 %563, -4294967296
  %565 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %564, i32 noundef %558, i32 noundef 440, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %561) #3
  %566 = zext i1 %565 to i8
  %567 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %566, ptr %567, align 1
  %568 = call zeroext i8 @__remill_undefined_8() #3
  %569 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %568, ptr %569, align 1
  %570 = call zeroext i8 @__remill_undefined_8() #3
  %571 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %570, ptr %571, align 1
  %572 = call zeroext i8 @__remill_undefined_8() #3
  %573 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %572, ptr %573, align 1
  %574 = call zeroext i8 @__remill_undefined_8() #3
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %574, ptr %575, align 1
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %566, ptr %576, align 1
  store ptr %559, ptr %MEMORY, align 4
  br label %577

577:                                              ; preds = %555
  %578 = load i32, ptr %NEXT_PC, align 4
  store i32 %578, ptr %PC, align 4
  %579 = add i32 %578, 2
  store i32 %579, ptr %NEXT_PC, align 4
  %580 = load i32, ptr %ESI, align 4
  %581 = load i32, ptr %EBX, align 4
  %582 = load i32, ptr %DSBASE, align 4
  %583 = add i32 %581, %582
  %584 = load ptr, ptr %MEMORY, align 4
  %585 = call noundef i32 @__remill_read_memory_32(ptr noundef %584, i32 noundef %583) #3
  %586 = add i32 %585, %580
  store i32 %586, ptr %ESI, align 4
  %587 = icmp ult i32 %586, %580
  %588 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %587, i32 noundef %580, i32 noundef %585, i32 noundef %586) #3
  %589 = zext i1 %588 to i8
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %589, ptr %590, align 1
  %591 = trunc i32 %586 to i8
  %592 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %591)
  %593 = and i8 %592, 1
  %594 = xor i8 %593, 1
  %595 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %594, ptr %595, align 1
  %596 = xor i32 %586, %580
  %597 = xor i32 %596, %585
  %598 = trunc i32 %597 to i8
  %599 = lshr i8 %598, 4
  %600 = and i8 %599, 1
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %600, ptr %601, align 1
  %602 = icmp eq i32 %586, 0
  %603 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %602, i32 noundef %580, i32 noundef %585, i32 noundef %586) #3
  %604 = zext i1 %603 to i8
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %604, ptr %605, align 1
  %606 = icmp slt i32 %586, 0
  %607 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %606, i32 noundef %580, i32 noundef %585, i32 noundef %586) #3
  %608 = zext i1 %607 to i8
  %609 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %608, ptr %609, align 1
  %610 = lshr i32 %596, 31
  %611 = xor i32 %586, %585
  %612 = lshr i32 %611, 31
  %613 = add nuw nsw i32 %610, %612
  %614 = icmp eq i32 %613, 2
  %615 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %614, i32 noundef %580, i32 noundef %585, i32 noundef %586) #3
  %616 = zext i1 %615 to i8
  %617 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %616, ptr %617, align 1
  store ptr %584, ptr %MEMORY, align 4
  br label %618

618:                                              ; preds = %577
  %619 = load i32, ptr %NEXT_PC, align 4
  store i32 %619, ptr %PC, align 4
  %620 = add i32 %619, 7
  store i32 %620, ptr %NEXT_PC, align 4
  %621 = load i32, ptr %ESI, align 4
  %622 = load i32, ptr %DSBASE, align 4
  %623 = add i32 %621, 400
  %624 = add i32 %623, %622
  %625 = load ptr, ptr %MEMORY, align 4
  %626 = call noundef i32 @__remill_read_memory_32(ptr noundef %625, i32 noundef %624) #3
  %627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %626, i32 noundef 0, i32 noundef %626) #3
  %628 = zext i1 %627 to i8
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %628, ptr %629, align 1
  %630 = trunc i32 %626 to i8
  %631 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %630)
  %632 = and i8 %631, 1
  %633 = xor i8 %632, 1
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %633, ptr %634, align 1
  %635 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %635, align 1
  %636 = icmp eq i32 %626, 0
  %637 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %636, i32 noundef %626, i32 noundef 0, i32 noundef %626) #3
  %638 = zext i1 %637 to i8
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %638, ptr %639, align 1
  %640 = icmp slt i32 %626, 0
  %641 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %640, i32 noundef %626, i32 noundef 0, i32 noundef %626) #3
  %642 = zext i1 %641 to i8
  %643 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %642, ptr %643, align 1
  %644 = lshr i32 %626, 31
  %645 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %626, i32 noundef 0, i32 noundef %626) #3
  %646 = zext i1 %645 to i8
  %647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %646, ptr %647, align 1
  store ptr %625, ptr %MEMORY, align 4
  br label %648

648:                                              ; preds = %618
  %649 = load i32, ptr %NEXT_PC, align 4
  store i32 %649, ptr %PC, align 4
  %650 = add i32 %649, 2
  store i32 %650, ptr %NEXT_PC, align 4
  %651 = load i32, ptr %NEXT_PC, align 4
  %652 = add i32 %651, 36
  %653 = load i32, ptr %NEXT_PC, align 4
  %654 = load ptr, ptr %MEMORY, align 4
  %655 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %656 = load i8, ptr %655, align 1
  %657 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %658 = load i8, ptr %657, align 1
  %659 = or i8 %658, %656
  %660 = icmp eq i8 %659, 0
  %661 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %660) #4
  %662 = zext i1 %661 to i8
  store i8 %662, ptr %BRANCH_TAKEN, align 1
  %663 = select i1 %661, i32 %652, i32 %653
  store i32 %663, ptr %NEXT_PC, align 4
  store ptr %654, ptr %MEMORY, align 4
  %664 = load i8, ptr %BRANCH_TAKEN, align 1
  %665 = icmp eq i8 %664, 1
  br i1 %665, label %666, label %697

666:                                              ; preds = %648
  %667 = load i32, ptr %NEXT_PC, align 4
  store i32 %667, ptr %PC, align 4
  %668 = add i32 %667, 7
  store i32 %668, ptr %NEXT_PC, align 4
  %669 = load i32, ptr %ESI, align 4
  %670 = load i32, ptr %DSBASE, align 4
  %671 = add i32 %669, 408
  %672 = add i32 %671, %670
  %673 = load ptr, ptr %MEMORY, align 4
  %674 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %673, i32 noundef %672) #3
  %675 = zext i8 %674 to i32
  %676 = zext i8 %674 to i32
  %677 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %675, i32 noundef 0, i32 noundef %676) #3
  %678 = zext i1 %677 to i8
  %679 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %678, ptr %679, align 1
  %680 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %674)
  %681 = and i8 %680, 1
  %682 = xor i8 %681, 1
  %683 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %682, ptr %683, align 1
  %684 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %684, align 1
  %685 = icmp eq i8 %674, 0
  %686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %685, i32 noundef %675, i32 noundef 0, i32 noundef %676) #3
  %687 = zext i1 %686 to i8
  %688 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %687, ptr %688, align 1
  %689 = icmp slt i8 %674, 0
  %690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %689, i32 noundef %675, i32 noundef 0, i32 noundef %676) #3
  %691 = zext i1 %690 to i8
  %692 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %691, ptr %692, align 1
  %693 = lshr i8 %674, 7
  %694 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %675, i32 noundef 0, i32 noundef %676) #3
  %695 = zext i1 %694 to i8
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %695, ptr %696, align 1
  store ptr %673, ptr %MEMORY, align 4
  br label %881

697:                                              ; preds = %648
  %698 = load i32, ptr %NEXT_PC, align 4
  store i32 %698, ptr %PC, align 4
  %699 = add i32 %698, 1
  store i32 %699, ptr %NEXT_PC, align 4
  %700 = load i32, ptr %EDI, align 4
  %701 = load ptr, ptr %MEMORY, align 4
  %702 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %703 = load i32, ptr %702, align 8
  %704 = add i32 %703, -4
  %705 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %706 = load i32, ptr %705, align 8
  %707 = add i32 %704, %706
  %708 = call noundef ptr @__remill_write_memory_32(ptr noundef %701, i32 noundef %707, i32 noundef %700) #3
  store i32 %704, ptr %702, align 8
  store ptr %708, ptr %MEMORY, align 4
  br label %709

709:                                              ; preds = %697
  %710 = load i32, ptr %NEXT_PC, align 4
  store i32 %710, ptr %PC, align 4
  %711 = add i32 %710, 5
  store i32 %711, ptr %NEXT_PC, align 4
  %712 = load ptr, ptr %MEMORY, align 4
  %713 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %714 = load i32, ptr %713, align 8
  %715 = add i32 %714, -4
  %716 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %717 = load i32, ptr %716, align 8
  %718 = add i32 %715, %717
  %719 = call noundef ptr @__remill_write_memory_32(ptr noundef %712, i32 noundef %718, i32 noundef 12188212) #3
  store i32 %715, ptr %713, align 8
  store ptr %719, ptr %MEMORY, align 4
  br label %720

720:                                              ; preds = %709
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 2
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load ptr, ptr %MEMORY, align 4
  %724 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %725 = load i32, ptr %724, align 8
  %726 = add i32 %725, -4
  %727 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %728 = load i32, ptr %727, align 8
  %729 = add i32 %726, %728
  %730 = call noundef ptr @__remill_write_memory_32(ptr noundef %723, i32 noundef %729, i32 noundef 1) #3
  store i32 %726, ptr %724, align 8
  store ptr %730, ptr %MEMORY, align 4
  br label %731

731:                                              ; preds = %720
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 5
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %NEXT_PC, align 4
  %735 = add i32 %734, 948616
  %736 = load i32, ptr %NEXT_PC, align 4
  %737 = load ptr, ptr %MEMORY, align 4
  %738 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %739 = load i32, ptr %738, align 8
  %740 = add i32 %739, -4
  %741 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %742 = load i32, ptr %741, align 8
  %743 = add i32 %740, %742
  %744 = call noundef ptr @__remill_write_memory_32(ptr noundef %737, i32 noundef %743, i32 noundef %736) #3
  store i32 %740, ptr %738, align 8
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %735, ptr %745, align 8
  store i32 %735, ptr %NEXT_PC, align 4
  store i32 %736, ptr %RETURN_PC, align 4
  store ptr %744, ptr %MEMORY, align 4
  %746 = load ptr, ptr %MEMORY, align 4
  %747 = load i32, ptr %PC, align 4
  %748 = call ptr @sub_a2ac20(ptr %state, i32 %747, ptr %746)
  %749 = load i32, ptr %RETURN_PC, align 4
  store i32 %749, ptr %NEXT_PC, align 4
  br label %750

750:                                              ; preds = %731
  %751 = load i32, ptr %NEXT_PC, align 4
  store i32 %751, ptr %PC, align 4
  %752 = add i32 %751, 3
  store i32 %752, ptr %NEXT_PC, align 4
  %753 = load i32, ptr %ESP, align 4
  %754 = load ptr, ptr %MEMORY, align 4
  %755 = add i32 12, %753
  store i32 %755, ptr %ESP, align 4
  %756 = icmp ult i32 %755, %753
  %757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %756, i32 noundef %753, i32 noundef 12, i32 noundef %755) #3
  %758 = zext i1 %757 to i8
  %759 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %758, ptr %759, align 1
  %760 = trunc i32 %755 to i8
  %761 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %760)
  %762 = and i8 %761, 1
  %763 = xor i8 %762, 1
  %764 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %763, ptr %764, align 1
  %765 = xor i32 %755, %753
  %766 = xor i32 %765, 12
  %767 = trunc i32 %766 to i8
  %768 = lshr i8 %767, 4
  %769 = and i8 %768, 1
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %769, ptr %770, align 1
  %771 = icmp eq i32 %755, 0
  %772 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %771, i32 noundef %753, i32 noundef 12, i32 noundef %755) #3
  %773 = zext i1 %772 to i8
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %773, ptr %774, align 1
  %775 = icmp slt i32 %755, 0
  %776 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %775, i32 noundef %753, i32 noundef 12, i32 noundef %755) #3
  %777 = zext i1 %776 to i8
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %777, ptr %778, align 1
  %779 = lshr i32 %765, 31
  %780 = xor i32 %755, 12
  %781 = lshr i32 %780, 31
  %782 = add nuw nsw i32 %779, %781
  %783 = icmp eq i32 %782, 2
  %784 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %783, i32 noundef %753, i32 noundef 12, i32 noundef %755) #3
  %785 = zext i1 %784 to i8
  %786 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %785, ptr %786, align 1
  store ptr %754, ptr %MEMORY, align 4
  br label %787

787:                                              ; preds = %750
  %788 = load i32, ptr %NEXT_PC, align 4
  store i32 %788, ptr %PC, align 4
  %789 = add i32 %788, 3
  store i32 %789, ptr %NEXT_PC, align 4
  %790 = load i32, ptr %EBP, align 4
  %791 = load i32, ptr %SSBASE, align 4
  %792 = sub i32 %790, 12
  %793 = add i32 %792, %791
  %794 = load ptr, ptr %MEMORY, align 4
  %795 = call noundef i32 @__remill_read_memory_32(ptr noundef %794, i32 noundef %793) #3
  store i32 %795, ptr %ECX, align 4
  store ptr %794, ptr %MEMORY, align 4
  br label %796

796:                                              ; preds = %787
  %797 = load i32, ptr %NEXT_PC, align 4
  store i32 %797, ptr %PC, align 4
  %798 = add i32 %797, 7
  store i32 %798, ptr %NEXT_PC, align 4
  %799 = load i32, ptr %FSBASE, align 4
  %800 = add i32 0, %799
  %801 = load i32, ptr %ECX, align 4
  %802 = load ptr, ptr %MEMORY, align 4
  %803 = call noundef ptr @__remill_write_memory_32(ptr noundef %802, i32 noundef %800, i32 noundef %801) #3
  store ptr %803, ptr %MEMORY, align 4
  br label %804

804:                                              ; preds = %796
  %805 = load i32, ptr %NEXT_PC, align 4
  store i32 %805, ptr %PC, align 4
  %806 = add i32 %805, 1
  store i32 %806, ptr %NEXT_PC, align 4
  %807 = load ptr, ptr %MEMORY, align 4
  %808 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %809 = load i32, ptr %808, align 8
  %810 = add i32 %809, 4
  store i32 %810, ptr %808, align 8
  %811 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %812 = load i32, ptr %811, align 8
  %813 = add i32 %812, %809
  %814 = call noundef i32 @__remill_read_memory_32(ptr noundef %807, i32 noundef %813) #3
  store i32 %814, ptr %ECX, align 4
  store ptr %807, ptr %MEMORY, align 4
  br label %815

815:                                              ; preds = %804
  %816 = load i32, ptr %NEXT_PC, align 4
  store i32 %816, ptr %PC, align 4
  %817 = add i32 %816, 1
  store i32 %817, ptr %NEXT_PC, align 4
  %818 = load ptr, ptr %MEMORY, align 4
  %819 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %820 = load i32, ptr %819, align 8
  %821 = add i32 %820, 4
  store i32 %821, ptr %819, align 8
  %822 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %823 = load i32, ptr %822, align 8
  %824 = add i32 %823, %820
  %825 = call noundef i32 @__remill_read_memory_32(ptr noundef %818, i32 noundef %824) #3
  store i32 %825, ptr %EDI, align 4
  store ptr %818, ptr %MEMORY, align 4
  br label %826

826:                                              ; preds = %815
  %827 = load i32, ptr %NEXT_PC, align 4
  store i32 %827, ptr %PC, align 4
  %828 = add i32 %827, 1
  store i32 %828, ptr %NEXT_PC, align 4
  %829 = load ptr, ptr %MEMORY, align 4
  %830 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %831 = load i32, ptr %830, align 8
  %832 = add i32 %831, 4
  store i32 %832, ptr %830, align 8
  %833 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %834 = load i32, ptr %833, align 8
  %835 = add i32 %834, %831
  %836 = call noundef i32 @__remill_read_memory_32(ptr noundef %829, i32 noundef %835) #3
  store i32 %836, ptr %ESI, align 4
  store ptr %829, ptr %MEMORY, align 4
  br label %837

837:                                              ; preds = %826
  %838 = load i32, ptr %NEXT_PC, align 4
  store i32 %838, ptr %PC, align 4
  %839 = add i32 %838, 1
  store i32 %839, ptr %NEXT_PC, align 4
  %840 = load ptr, ptr %MEMORY, align 4
  %841 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %842 = load i32, ptr %841, align 8
  %843 = add i32 %842, 4
  store i32 %843, ptr %841, align 8
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %845 = load i32, ptr %844, align 8
  %846 = add i32 %845, %842
  %847 = call noundef i32 @__remill_read_memory_32(ptr noundef %840, i32 noundef %846) #3
  store i32 %847, ptr %EBX, align 4
  store ptr %840, ptr %MEMORY, align 4
  br label %848

848:                                              ; preds = %837
  %849 = load i32, ptr %NEXT_PC, align 4
  store i32 %849, ptr %PC, align 4
  %850 = add i32 %849, 2
  store i32 %850, ptr %NEXT_PC, align 4
  %851 = load i32, ptr %EBP, align 4
  %852 = load ptr, ptr %MEMORY, align 4
  store i32 %851, ptr %ESP, align 4
  store ptr %852, ptr %MEMORY, align 4
  br label %853

853:                                              ; preds = %848
  %854 = load i32, ptr %NEXT_PC, align 4
  store i32 %854, ptr %PC, align 4
  %855 = add i32 %854, 1
  store i32 %855, ptr %NEXT_PC, align 4
  %856 = load ptr, ptr %MEMORY, align 4
  %857 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %858 = load i32, ptr %857, align 8
  %859 = add i32 %858, 4
  store i32 %859, ptr %857, align 8
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %861 = load i32, ptr %860, align 8
  %862 = add i32 %861, %858
  %863 = call noundef i32 @__remill_read_memory_32(ptr noundef %856, i32 noundef %862) #3
  store i32 %863, ptr %EBP, align 4
  store ptr %856, ptr %MEMORY, align 4
  br label %864

864:                                              ; preds = %853
  %865 = load i32, ptr %NEXT_PC, align 4
  store i32 %865, ptr %PC, align 4
  %866 = add i32 %865, 3
  store i32 %866, ptr %NEXT_PC, align 4
  %867 = load ptr, ptr %MEMORY, align 4
  %868 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %869 = load i32, ptr %868, align 8
  %870 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %871 = load i32, ptr %870, align 8
  %872 = add i32 %871, %869
  %873 = call noundef i32 @__remill_read_memory_32(ptr noundef %867, i32 noundef %872) #3
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %873, ptr %874, align 8
  store i32 %873, ptr %NEXT_PC, align 4
  %875 = load i32, ptr %868, align 8
  %876 = add i32 28, %875
  store i32 %876, ptr %868, align 8
  store ptr %867, ptr %MEMORY, align 4
  %877 = load i32, ptr %NEXT_PC, align 4
  store i32 %877, ptr %PC, align 4
  %878 = load ptr, ptr %MEMORY, align 4
  %879 = load i32, ptr %PC, align 4
  %880 = tail call ptr @__remill_function_return(ptr %state, i32 %879, ptr %878)
  ret ptr %880

881:                                              ; preds = %666
  %882 = load i32, ptr %NEXT_PC, align 4
  store i32 %882, ptr %PC, align 4
  %883 = add i32 %882, 2
  store i32 %883, ptr %NEXT_PC, align 4
  %884 = load i32, ptr %NEXT_PC, align 4
  %885 = add i32 %884, 26
  %886 = load i32, ptr %NEXT_PC, align 4
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %889 = load i8, ptr %888, align 1
  %890 = icmp eq i8 %889, 0
  %891 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %890) #4
  %892 = zext i1 %891 to i8
  store i8 %892, ptr %BRANCH_TAKEN, align 1
  %893 = select i1 %891, i32 %885, i32 %886
  store i32 %893, ptr %NEXT_PC, align 4
  store ptr %887, ptr %MEMORY, align 4
  %894 = load i8, ptr %BRANCH_TAKEN, align 1
  %895 = icmp eq i8 %894, 1
  br i1 %895, label %896, label %903

896:                                              ; preds = %1017, %881
  %897 = load i32, ptr %NEXT_PC, align 4
  store i32 %897, ptr %PC, align 4
  %898 = add i32 %897, 5
  store i32 %898, ptr %NEXT_PC, align 4
  %899 = load i32, ptr %DSBASE, align 4
  %900 = add i32 13218196, %899
  %901 = load ptr, ptr %MEMORY, align 4
  %902 = call noundef i32 @__remill_read_memory_32(ptr noundef %901, i32 noundef %900) #3
  store i32 %902, ptr %EAX, align 4
  store ptr %901, ptr %MEMORY, align 4
  br label %1057

903:                                              ; preds = %881
  %904 = load i32, ptr %NEXT_PC, align 4
  store i32 %904, ptr %PC, align 4
  %905 = add i32 %904, 2
  store i32 %905, ptr %NEXT_PC, align 4
  %906 = load i32, ptr %ESI, align 4
  %907 = load ptr, ptr %MEMORY, align 4
  store i32 %906, ptr %ECX, align 4
  store ptr %907, ptr %MEMORY, align 4
  br label %908

908:                                              ; preds = %903
  %909 = load i32, ptr %NEXT_PC, align 4
  store i32 %909, ptr %PC, align 4
  %910 = add i32 %909, 5
  store i32 %910, ptr %NEXT_PC, align 4
  %911 = load i32, ptr %NEXT_PC, align 4
  %912 = sub i32 %911, 3647
  %913 = load i32, ptr %NEXT_PC, align 4
  %914 = load ptr, ptr %MEMORY, align 4
  %915 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %916 = load i32, ptr %915, align 8
  %917 = add i32 %916, -4
  %918 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %919 = load i32, ptr %918, align 8
  %920 = add i32 %917, %919
  %921 = call noundef ptr @__remill_write_memory_32(ptr noundef %914, i32 noundef %920, i32 noundef %913) #3
  store i32 %917, ptr %915, align 8
  %922 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %912, ptr %922, align 8
  store i32 %912, ptr %NEXT_PC, align 4
  store i32 %913, ptr %RETURN_PC, align 4
  store ptr %921, ptr %MEMORY, align 4
  %923 = load ptr, ptr %MEMORY, align 4
  %924 = load i32, ptr %PC, align 4
  %925 = call ptr @sub_942480(ptr %state, i32 %924, ptr %923)
  %926 = load i32, ptr %RETURN_PC, align 4
  store i32 %926, ptr %NEXT_PC, align 4
  br label %927

927:                                              ; preds = %908
  %928 = load i32, ptr %NEXT_PC, align 4
  store i32 %928, ptr %PC, align 4
  %929 = add i32 %928, 1
  store i32 %929, ptr %NEXT_PC, align 4
  %930 = load i32, ptr %EDI, align 4
  %931 = load ptr, ptr %MEMORY, align 4
  %932 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %933 = load i32, ptr %932, align 8
  %934 = add i32 %933, -4
  %935 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %936 = load i32, ptr %935, align 8
  %937 = add i32 %934, %936
  %938 = call noundef ptr @__remill_write_memory_32(ptr noundef %931, i32 noundef %937, i32 noundef %930) #3
  store i32 %934, ptr %932, align 8
  store ptr %938, ptr %MEMORY, align 4
  br label %939

939:                                              ; preds = %927
  %940 = load i32, ptr %NEXT_PC, align 4
  store i32 %940, ptr %PC, align 4
  %941 = add i32 %940, 5
  store i32 %941, ptr %NEXT_PC, align 4
  %942 = load ptr, ptr %MEMORY, align 4
  %943 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %944 = load i32, ptr %943, align 8
  %945 = add i32 %944, -4
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %947 = load i32, ptr %946, align 8
  %948 = add i32 %945, %947
  %949 = call noundef ptr @__remill_write_memory_32(ptr noundef %942, i32 noundef %948, i32 noundef 12188176) #3
  store i32 %945, ptr %943, align 8
  store ptr %949, ptr %MEMORY, align 4
  br label %950

950:                                              ; preds = %939
  %951 = load i32, ptr %NEXT_PC, align 4
  store i32 %951, ptr %PC, align 4
  %952 = add i32 %951, 2
  store i32 %952, ptr %NEXT_PC, align 4
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %955 = load i32, ptr %954, align 8
  %956 = add i32 %955, -4
  %957 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %958 = load i32, ptr %957, align 8
  %959 = add i32 %956, %958
  %960 = call noundef ptr @__remill_write_memory_32(ptr noundef %953, i32 noundef %959, i32 noundef 1) #3
  store i32 %956, ptr %954, align 8
  store ptr %960, ptr %MEMORY, align 4
  br label %961

961:                                              ; preds = %950
  %962 = load i32, ptr %NEXT_PC, align 4
  store i32 %962, ptr %PC, align 4
  %963 = add i32 %962, 5
  store i32 %963, ptr %NEXT_PC, align 4
  %964 = load i32, ptr %NEXT_PC, align 4
  %965 = add i32 %964, 948564
  %966 = load i32, ptr %NEXT_PC, align 4
  %967 = load ptr, ptr %MEMORY, align 4
  %968 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %969 = load i32, ptr %968, align 8
  %970 = add i32 %969, -4
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %972 = load i32, ptr %971, align 8
  %973 = add i32 %970, %972
  %974 = call noundef ptr @__remill_write_memory_32(ptr noundef %967, i32 noundef %973, i32 noundef %966) #3
  store i32 %970, ptr %968, align 8
  %975 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %965, ptr %975, align 8
  store i32 %965, ptr %NEXT_PC, align 4
  store i32 %966, ptr %RETURN_PC, align 4
  store ptr %974, ptr %MEMORY, align 4
  %976 = load ptr, ptr %MEMORY, align 4
  %977 = load i32, ptr %PC, align 4
  %978 = call ptr @sub_a2ac20(ptr %state, i32 %977, ptr %976)
  %979 = load i32, ptr %RETURN_PC, align 4
  store i32 %979, ptr %NEXT_PC, align 4
  br label %980

980:                                              ; preds = %961
  %981 = load i32, ptr %NEXT_PC, align 4
  store i32 %981, ptr %PC, align 4
  %982 = add i32 %981, 3
  store i32 %982, ptr %NEXT_PC, align 4
  %983 = load i32, ptr %ESP, align 4
  %984 = load ptr, ptr %MEMORY, align 4
  %985 = add i32 12, %983
  store i32 %985, ptr %ESP, align 4
  %986 = icmp ult i32 %985, %983
  %987 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %986, i32 noundef %983, i32 noundef 12, i32 noundef %985) #3
  %988 = zext i1 %987 to i8
  %989 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %988, ptr %989, align 1
  %990 = trunc i32 %985 to i8
  %991 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %990)
  %992 = and i8 %991, 1
  %993 = xor i8 %992, 1
  %994 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %993, ptr %994, align 1
  %995 = xor i32 %985, %983
  %996 = xor i32 %995, 12
  %997 = trunc i32 %996 to i8
  %998 = lshr i8 %997, 4
  %999 = and i8 %998, 1
  %1000 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %999, ptr %1000, align 1
  %1001 = icmp eq i32 %985, 0
  %1002 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1001, i32 noundef %983, i32 noundef 12, i32 noundef %985) #3
  %1003 = zext i1 %1002 to i8
  %1004 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1003, ptr %1004, align 1
  %1005 = icmp slt i32 %985, 0
  %1006 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1005, i32 noundef %983, i32 noundef 12, i32 noundef %985) #3
  %1007 = zext i1 %1006 to i8
  %1008 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1007, ptr %1008, align 1
  %1009 = lshr i32 %995, 31
  %1010 = xor i32 %985, 12
  %1011 = lshr i32 %1010, 31
  %1012 = add nuw nsw i32 %1009, %1011
  %1013 = icmp eq i32 %1012, 2
  %1014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1013, i32 noundef %983, i32 noundef 12, i32 noundef %985) #3
  %1015 = zext i1 %1014 to i8
  %1016 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1015, ptr %1016, align 1
  store ptr %984, ptr %MEMORY, align 4
  br label %1017

1017:                                             ; preds = %980
  %1018 = load i32, ptr %NEXT_PC, align 4
  store i32 %1018, ptr %PC, align 4
  %1019 = add i32 %1018, 3
  store i32 %1019, ptr %NEXT_PC, align 4
  %1020 = load i32, ptr %EBX, align 4
  %1021 = load i32, ptr %DSBASE, align 4
  %1022 = add i32 %1020, 12
  %1023 = add i32 %1022, %1021
  %1024 = load i32, ptr %EBX, align 4
  %1025 = load i32, ptr %DSBASE, align 4
  %1026 = add i32 %1024, 12
  %1027 = add i32 %1026, %1025
  %1028 = load ptr, ptr %MEMORY, align 4
  %1029 = call noundef i32 @__remill_read_memory_32(ptr noundef %1028, i32 noundef %1027) #3
  %1030 = add i32 %1029, 1
  %1031 = call noundef ptr @__remill_write_memory_32(ptr noundef %1028, i32 noundef %1023, i32 noundef %1030) #3
  %1032 = trunc i32 %1030 to i8
  %1033 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1032)
  %1034 = and i8 %1033, 1
  %1035 = xor i8 %1034, 1
  %1036 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1035, ptr %1036, align 1
  %1037 = xor i32 %1030, %1029
  %1038 = trunc i32 %1037 to i8
  %1039 = lshr i8 %1038, 4
  %1040 = and i8 %1039, 1
  %1041 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1040, ptr %1041, align 1
  %1042 = icmp eq i32 %1030, 0
  %1043 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1042, i32 noundef %1029, i32 noundef 1, i32 noundef %1030) #3
  %1044 = zext i1 %1043 to i8
  %1045 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1044, ptr %1045, align 1
  %1046 = icmp slt i32 %1030, 0
  %1047 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1046, i32 noundef %1029, i32 noundef 1, i32 noundef %1030) #3
  %1048 = zext i1 %1047 to i8
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1048, ptr %1049, align 1
  %1050 = lshr i32 %1037, 31
  %1051 = lshr i32 %1030, 31
  %1052 = add nuw nsw i32 %1050, %1051
  %1053 = icmp eq i32 %1052, 2
  %1054 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1053, i32 noundef %1029, i32 noundef 1, i32 noundef %1030) #3
  %1055 = zext i1 %1054 to i8
  %1056 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1055, ptr %1056, align 1
  store ptr %1031, ptr %MEMORY, align 4
  br label %896

1057:                                             ; preds = %896
  %1058 = load i32, ptr %NEXT_PC, align 4
  store i32 %1058, ptr %PC, align 4
  %1059 = add i32 %1058, 6
  store i32 %1059, ptr %NEXT_PC, align 4
  %1060 = load i32, ptr %EAX, align 4
  %1061 = load i32, ptr %DSBASE, align 4
  %1062 = add i32 %1060, 306828
  %1063 = add i32 %1062, %1061
  %1064 = load ptr, ptr %MEMORY, align 4
  %1065 = call noundef i32 @__remill_read_memory_32(ptr noundef %1064, i32 noundef %1063) #3
  store i32 %1065, ptr %ECX, align 4
  store ptr %1064, ptr %MEMORY, align 4
  br label %1066

1066:                                             ; preds = %1057
  %1067 = load i32, ptr %NEXT_PC, align 4
  store i32 %1067, ptr %PC, align 4
  %1068 = add i32 %1067, 3
  store i32 %1068, ptr %NEXT_PC, align 4
  %1069 = load i32, ptr %ESI, align 4
  %1070 = load i32, ptr %DSBASE, align 4
  %1071 = add i32 %1069, 4
  %1072 = add i32 %1071, %1070
  %1073 = load ptr, ptr %MEMORY, align 4
  %1074 = call noundef i32 @__remill_read_memory_32(ptr noundef %1073, i32 noundef %1072) #3
  store i32 %1074, ptr %EAX, align 4
  store ptr %1073, ptr %MEMORY, align 4
  br label %1075

1075:                                             ; preds = %1066
  %1076 = load i32, ptr %NEXT_PC, align 4
  store i32 %1076, ptr %PC, align 4
  %1077 = add i32 %1076, 2
  store i32 %1077, ptr %NEXT_PC, align 4
  %1078 = load i32, ptr %ECX, align 4
  %1079 = load ptr, ptr %MEMORY, align 4
  %1080 = ashr i32 %1078, 1
  store i32 %1080, ptr %ECX, align 4
  %1081 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1082 = trunc i32 %1078 to i8
  %1083 = and i8 %1082, 1
  store i8 %1083, ptr %1081, align 1
  %1084 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1085 = trunc i32 %1080 to i8
  %1086 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1085)
  %1087 = and i8 %1086, 1
  %1088 = xor i8 %1087, 1
  store i8 %1088, ptr %1084, align 1
  %1089 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1090 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1090, ptr %1089, align 1
  %1091 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1092 = icmp eq i32 %1080, 0
  %1093 = zext i1 %1092 to i8
  store i8 %1093, ptr %1091, align 1
  %1094 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1095 = lshr i32 %1080, 31
  %1096 = trunc nuw nsw i32 %1095 to i8
  store i8 %1096, ptr %1094, align 1
  %1097 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1097, align 1
  store ptr %1079, ptr %MEMORY, align 4
  br label %1098

1098:                                             ; preds = %1075
  %1099 = load i32, ptr %NEXT_PC, align 4
  store i32 %1099, ptr %PC, align 4
  %1100 = add i32 %1099, 2
  store i32 %1100, ptr %NEXT_PC, align 4
  %1101 = load i32, ptr %ECX, align 4
  %1102 = load i32, ptr %EAX, align 4
  %1103 = load ptr, ptr %MEMORY, align 4
  %1104 = sub i32 %1101, %1102
  %1105 = icmp ult i32 %1101, %1102
  %1106 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1105, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #3
  %1107 = zext i1 %1106 to i8
  %1108 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1107, ptr %1108, align 1
  %1109 = trunc i32 %1104 to i8
  %1110 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1109)
  %1111 = and i8 %1110, 1
  %1112 = xor i8 %1111, 1
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1112, ptr %1113, align 1
  %1114 = xor i32 %1104, %1101
  %1115 = xor i32 %1114, %1102
  %1116 = trunc i32 %1115 to i8
  %1117 = lshr i8 %1116, 4
  %1118 = and i8 %1117, 1
  %1119 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1118, ptr %1119, align 1
  %1120 = icmp eq i32 %1101, %1102
  %1121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1120, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #3
  %1122 = zext i1 %1121 to i8
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1122, ptr %1123, align 1
  %1124 = icmp slt i32 %1104, 0
  %1125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1124, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #3
  %1126 = zext i1 %1125 to i8
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1126, ptr %1127, align 1
  %1128 = xor i32 %1102, %1101
  %1129 = lshr i32 %1128, 31
  %1130 = lshr i32 %1114, 31
  %1131 = add nuw nsw i32 %1130, %1129
  %1132 = icmp eq i32 %1131, 2
  %1133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1132, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #3
  %1134 = zext i1 %1133 to i8
  %1135 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1134, ptr %1135, align 1
  store ptr %1103, ptr %MEMORY, align 4
  br label %1136

1136:                                             ; preds = %1098
  %1137 = load i32, ptr %NEXT_PC, align 4
  store i32 %1137, ptr %PC, align 4
  %1138 = add i32 %1137, 2
  store i32 %1138, ptr %NEXT_PC, align 4
  %1139 = load i32, ptr %NEXT_PC, align 4
  %1140 = add i32 %1139, 8
  %1141 = load i32, ptr %NEXT_PC, align 4
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1144 = load i8, ptr %1143, align 1
  %1145 = icmp ne i8 %1144, 0
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1147 = load i8, ptr %1146, align 1
  %1148 = icmp eq i8 %1147, 0
  %1149 = xor i1 %1145, %1148
  %1150 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %1149) #4
  %1151 = zext i1 %1150 to i8
  store i8 %1151, ptr %BRANCH_TAKEN, align 1
  %1152 = select i1 %1150, i32 %1140, i32 %1141
  store i32 %1152, ptr %NEXT_PC, align 4
  store ptr %1142, ptr %MEMORY, align 4
  %1153 = load i8, ptr %BRANCH_TAKEN, align 1
  %1154 = icmp eq i8 %1153, 1
  br i1 %1154, label %1155, label %1164

1155:                                             ; preds = %1188, %1136
  %1156 = load i32, ptr %NEXT_PC, align 4
  store i32 %1156, ptr %PC, align 4
  %1157 = add i32 %1156, 3
  store i32 %1157, ptr %NEXT_PC, align 4
  %1158 = load i32, ptr %EBP, align 4
  %1159 = load i32, ptr %SSBASE, align 4
  %1160 = add i32 %1158, 16
  %1161 = add i32 %1160, %1159
  %1162 = load ptr, ptr %MEMORY, align 4
  %1163 = call noundef i32 @__remill_read_memory_32(ptr noundef %1162, i32 noundef %1161) #3
  store i32 %1163, ptr %EAX, align 4
  store ptr %1162, ptr %MEMORY, align 4
  br label %1202

1164:                                             ; preds = %1136
  %1165 = load i32, ptr %NEXT_PC, align 4
  store i32 %1165, ptr %PC, align 4
  %1166 = add i32 %1165, 2
  store i32 %1166, ptr %NEXT_PC, align 4
  %1167 = load i32, ptr %EAX, align 4
  %1168 = load i32, ptr %EAX, align 4
  %1169 = load ptr, ptr %MEMORY, align 4
  %1170 = and i32 %1168, %1167
  %1171 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1171, align 1
  %1172 = trunc i32 %1170 to i8
  %1173 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1172)
  %1174 = and i8 %1173, 1
  %1175 = xor i8 %1174, 1
  %1176 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1175, ptr %1176, align 1
  %1177 = icmp eq i32 %1170, 0
  %1178 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1177, i32 noundef %1167, i32 noundef %1168, i32 noundef %1170) #3
  %1179 = zext i1 %1178 to i8
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1179, ptr %1180, align 1
  %1181 = icmp slt i32 %1170, 0
  %1182 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1181, i32 noundef %1167, i32 noundef %1168, i32 noundef %1170) #3
  %1183 = zext i1 %1182 to i8
  %1184 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1183, ptr %1184, align 1
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1185, align 1
  %1186 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1186, align 1
  %1187 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1187, ptr %1186, align 1
  store ptr %1169, ptr %MEMORY, align 4
  br label %1188

1188:                                             ; preds = %1164
  %1189 = load i32, ptr %NEXT_PC, align 4
  store i32 %1189, ptr %PC, align 4
  %1190 = add i32 %1189, 6
  store i32 %1190, ptr %NEXT_PC, align 4
  %1191 = load i32, ptr %NEXT_PC, align 4
  %1192 = add i32 %1191, 329
  %1193 = load i32, ptr %NEXT_PC, align 4
  %1194 = load ptr, ptr %MEMORY, align 4
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1196 = load i8, ptr %1195, align 1
  %1197 = icmp eq i8 %1196, 0
  %1198 = zext i1 %1197 to i8
  store i8 %1198, ptr %BRANCH_TAKEN, align 1
  %1199 = select i1 %1197, i32 %1192, i32 %1193
  store i32 %1199, ptr %NEXT_PC, align 4
  store ptr %1194, ptr %MEMORY, align 4
  %1200 = load i8, ptr %BRANCH_TAKEN, align 1
  %1201 = icmp eq i8 %1200, 1
  br i1 %1201, label %313, label %1155

1202:                                             ; preds = %1155
  %1203 = load i32, ptr %NEXT_PC, align 4
  store i32 %1203, ptr %PC, align 4
  %1204 = add i32 %1203, 5
  store i32 %1204, ptr %NEXT_PC, align 4
  %1205 = load i32, ptr %EBP, align 4
  %1206 = load i32, ptr %SSBASE, align 4
  %1207 = add i32 %1205, 12
  %1208 = add i32 %1207, %1206
  %1209 = load ptr, ptr %MEMORY, align 4
  %1210 = call float @__remill_read_memory_f32(ptr noundef %1209, i32 noundef %1208) #3
  store float %1210, ptr %XMM0, align 1
  %1211 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %1211, align 1
  %1212 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %1212, align 1
  %1213 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %1213, align 1
  store ptr %1209, ptr %MEMORY, align 4
  br label %1214

1214:                                             ; preds = %1202
  %1215 = load i32, ptr %NEXT_PC, align 4
  store i32 %1215, ptr %PC, align 4
  %1216 = add i32 %1215, 2
  store i32 %1216, ptr %NEXT_PC, align 4
  %1217 = load i32, ptr %EAX, align 4
  %1218 = load i32, ptr %ECX, align 4
  %1219 = load ptr, ptr %MEMORY, align 4
  %1220 = add i32 %1218, %1217
  store i32 %1220, ptr %EAX, align 4
  %1221 = icmp ult i32 %1220, %1217
  %1222 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1221, i32 noundef %1217, i32 noundef %1218, i32 noundef %1220) #3
  %1223 = zext i1 %1222 to i8
  %1224 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1223, ptr %1224, align 1
  %1225 = trunc i32 %1220 to i8
  %1226 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1225)
  %1227 = and i8 %1226, 1
  %1228 = xor i8 %1227, 1
  %1229 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1228, ptr %1229, align 1
  %1230 = xor i32 %1220, %1217
  %1231 = xor i32 %1230, %1218
  %1232 = trunc i32 %1231 to i8
  %1233 = lshr i8 %1232, 4
  %1234 = and i8 %1233, 1
  %1235 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1234, ptr %1235, align 1
  %1236 = icmp eq i32 %1220, 0
  %1237 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1236, i32 noundef %1217, i32 noundef %1218, i32 noundef %1220) #3
  %1238 = zext i1 %1237 to i8
  %1239 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1238, ptr %1239, align 1
  %1240 = icmp slt i32 %1220, 0
  %1241 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1240, i32 noundef %1217, i32 noundef %1218, i32 noundef %1220) #3
  %1242 = zext i1 %1241 to i8
  %1243 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1242, ptr %1243, align 1
  %1244 = lshr i32 %1230, 31
  %1245 = xor i32 %1220, %1218
  %1246 = lshr i32 %1245, 31
  %1247 = add nuw nsw i32 %1244, %1246
  %1248 = icmp eq i32 %1247, 2
  %1249 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1248, i32 noundef %1217, i32 noundef %1218, i32 noundef %1220) #3
  %1250 = zext i1 %1249 to i8
  %1251 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1250, ptr %1251, align 1
  store ptr %1219, ptr %MEMORY, align 4
  br label %1252

1252:                                             ; preds = %1214
  %1253 = load i32, ptr %NEXT_PC, align 4
  store i32 %1253, ptr %PC, align 4
  %1254 = add i32 %1253, 6
  store i32 %1254, ptr %NEXT_PC, align 4
  %1255 = load i32, ptr %ESI, align 4
  %1256 = load i32, ptr %DSBASE, align 4
  %1257 = add i32 %1255, 400
  %1258 = add i32 %1257, %1256
  %1259 = load ptr, ptr %MEMORY, align 4
  %1260 = call noundef i32 @__remill_read_memory_32(ptr noundef %1259, i32 noundef %1258) #3
  store i32 %1260, ptr %EDI, align 4
  store ptr %1259, ptr %MEMORY, align 4
  br label %1261

1261:                                             ; preds = %1252
  %1262 = load i32, ptr %NEXT_PC, align 4
  store i32 %1262, ptr %PC, align 4
  %1263 = add i32 %1262, 8
  store i32 %1263, ptr %NEXT_PC, align 4
  %1264 = load i32, ptr %ESI, align 4
  %1265 = load i32, ptr %DSBASE, align 4
  %1266 = add i32 %1264, 404
  %1267 = add i32 %1266, %1265
  %1268 = load ptr, ptr %MEMORY, align 4
  %1269 = load float, ptr %XMM0, align 1
  %1270 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1268, i32 noundef %1267, float noundef %1269) #3
  store ptr %1270, ptr %MEMORY, align 4
  br label %1271

1271:                                             ; preds = %1261
  %1272 = load i32, ptr %NEXT_PC, align 4
  store i32 %1272, ptr %PC, align 4
  %1273 = add i32 %1272, 2
  store i32 %1273, ptr %NEXT_PC, align 4
  %1274 = load i32, ptr %ESI, align 4
  %1275 = load i32, ptr %DSBASE, align 4
  %1276 = add i32 %1274, %1275
  %1277 = load i32, ptr %ECX, align 4
  %1278 = load ptr, ptr %MEMORY, align 4
  %1279 = call noundef ptr @__remill_write_memory_32(ptr noundef %1278, i32 noundef %1276, i32 noundef %1277) #3
  store ptr %1279, ptr %MEMORY, align 4
  br label %1280

1280:                                             ; preds = %1271
  %1281 = load i32, ptr %NEXT_PC, align 4
  store i32 %1281, ptr %PC, align 4
  %1282 = add i32 %1281, 3
  store i32 %1282, ptr %NEXT_PC, align 4
  %1283 = load i32, ptr %ESI, align 4
  %1284 = load i32, ptr %DSBASE, align 4
  %1285 = add i32 %1283, 4
  %1286 = add i32 %1285, %1284
  %1287 = load i32, ptr %EAX, align 4
  %1288 = load ptr, ptr %MEMORY, align 4
  %1289 = call noundef ptr @__remill_write_memory_32(ptr noundef %1288, i32 noundef %1286, i32 noundef %1287) #3
  store ptr %1289, ptr %MEMORY, align 4
  br label %1290

1290:                                             ; preds = %1280
  %1291 = load i32, ptr %NEXT_PC, align 4
  store i32 %1291, ptr %PC, align 4
  %1292 = add i32 %1291, 6
  store i32 %1292, ptr %NEXT_PC, align 4
  %1293 = load i32, ptr %DSBASE, align 4
  %1294 = add i32 13131616, %1293
  %1295 = load ptr, ptr %MEMORY, align 4
  %1296 = call noundef i32 @__remill_read_memory_32(ptr noundef %1295, i32 noundef %1294) #3
  store i32 %1296, ptr %EDX, align 4
  store ptr %1295, ptr %MEMORY, align 4
  br label %1297

1297:                                             ; preds = %1290
  %1298 = load i32, ptr %NEXT_PC, align 4
  store i32 %1298, ptr %PC, align 4
  %1299 = add i32 %1298, 2
  store i32 %1299, ptr %NEXT_PC, align 4
  %1300 = load i32, ptr %EDX, align 4
  %1301 = load i32, ptr %EDX, align 4
  %1302 = load ptr, ptr %MEMORY, align 4
  %1303 = and i32 %1301, %1300
  %1304 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1304, align 1
  %1305 = trunc i32 %1303 to i8
  %1306 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1305)
  %1307 = and i8 %1306, 1
  %1308 = xor i8 %1307, 1
  %1309 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1308, ptr %1309, align 1
  %1310 = icmp eq i32 %1303, 0
  %1311 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1310, i32 noundef %1300, i32 noundef %1301, i32 noundef %1303) #3
  %1312 = zext i1 %1311 to i8
  %1313 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1312, ptr %1313, align 1
  %1314 = icmp slt i32 %1303, 0
  %1315 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1314, i32 noundef %1300, i32 noundef %1301, i32 noundef %1303) #3
  %1316 = zext i1 %1315 to i8
  %1317 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1316, ptr %1317, align 1
  %1318 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1318, align 1
  %1319 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1319, align 1
  %1320 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1320, ptr %1319, align 1
  store ptr %1302, ptr %MEMORY, align 4
  br label %1321

1321:                                             ; preds = %1297
  %1322 = load i32, ptr %NEXT_PC, align 4
  store i32 %1322, ptr %PC, align 4
  %1323 = add i32 %1322, 2
  store i32 %1323, ptr %NEXT_PC, align 4
  %1324 = load i32, ptr %NEXT_PC, align 4
  %1325 = add i32 %1324, 26
  %1326 = load i32, ptr %NEXT_PC, align 4
  %1327 = load ptr, ptr %MEMORY, align 4
  %1328 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1329 = load i8, ptr %1328, align 1
  %1330 = icmp eq i8 %1329, 0
  %1331 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1330) #4
  %1332 = zext i1 %1331 to i8
  store i8 %1332, ptr %BRANCH_TAKEN, align 1
  %1333 = select i1 %1331, i32 %1325, i32 %1326
  store i32 %1333, ptr %NEXT_PC, align 4
  store ptr %1327, ptr %MEMORY, align 4
  %1334 = load i8, ptr %BRANCH_TAKEN, align 1
  %1335 = icmp eq i8 %1334, 1
  br i1 %1335, label %1336, label %1343

1336:                                             ; preds = %1467, %1452, %1321
  %1337 = load i32, ptr %NEXT_PC, align 4
  store i32 %1337, ptr %PC, align 4
  %1338 = add i32 %1337, 6
  store i32 %1338, ptr %NEXT_PC, align 4
  %1339 = load i32, ptr %DSBASE, align 4
  %1340 = add i32 13131620, %1339
  %1341 = load ptr, ptr %MEMORY, align 4
  %1342 = call noundef i32 @__remill_read_memory_32(ptr noundef %1341, i32 noundef %1340) #3
  store i32 %1342, ptr %ECX, align 4
  store ptr %1341, ptr %MEMORY, align 4
  br label %1482

1343:                                             ; preds = %1321
  %1344 = load i32, ptr %NEXT_PC, align 4
  store i32 %1344, ptr %PC, align 4
  %1345 = add i32 %1344, 5
  store i32 %1345, ptr %NEXT_PC, align 4
  %1346 = load ptr, ptr %MEMORY, align 4
  %1347 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1348 = load i32, ptr %1347, align 8
  %1349 = add i32 %1348, -4
  %1350 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1351 = load i32, ptr %1350, align 8
  %1352 = add i32 %1349, %1351
  %1353 = call noundef ptr @__remill_write_memory_32(ptr noundef %1346, i32 noundef %1352, i32 noundef 12125052) #3
  store i32 %1349, ptr %1347, align 8
  store ptr %1353, ptr %MEMORY, align 4
  br label %1354

1354:                                             ; preds = %1343
  %1355 = load i32, ptr %NEXT_PC, align 4
  store i32 %1355, ptr %PC, align 4
  %1356 = add i32 %1355, 2
  store i32 %1356, ptr %NEXT_PC, align 4
  %1357 = load ptr, ptr %MEMORY, align 4
  %1358 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1359 = load i32, ptr %1358, align 8
  %1360 = add i32 %1359, -4
  %1361 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1362 = load i32, ptr %1361, align 8
  %1363 = add i32 %1360, %1362
  %1364 = call noundef ptr @__remill_write_memory_32(ptr noundef %1357, i32 noundef %1363, i32 noundef 16) #3
  store i32 %1360, ptr %1358, align 8
  store ptr %1364, ptr %MEMORY, align 4
  br label %1365

1365:                                             ; preds = %1354
  %1366 = load i32, ptr %NEXT_PC, align 4
  store i32 %1366, ptr %PC, align 4
  %1367 = add i32 %1366, 5
  store i32 %1367, ptr %NEXT_PC, align 4
  %1368 = load i32, ptr %NEXT_PC, align 4
  %1369 = add i32 %1368, 948479
  %1370 = load i32, ptr %NEXT_PC, align 4
  %1371 = load ptr, ptr %MEMORY, align 4
  %1372 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1373 = load i32, ptr %1372, align 8
  %1374 = add i32 %1373, -4
  %1375 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1376 = load i32, ptr %1375, align 8
  %1377 = add i32 %1374, %1376
  %1378 = call noundef ptr @__remill_write_memory_32(ptr noundef %1371, i32 noundef %1377, i32 noundef %1370) #3
  store i32 %1374, ptr %1372, align 8
  %1379 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1369, ptr %1379, align 8
  store i32 %1369, ptr %NEXT_PC, align 4
  store i32 %1370, ptr %RETURN_PC, align 4
  store ptr %1378, ptr %MEMORY, align 4
  %1380 = load ptr, ptr %MEMORY, align 4
  %1381 = load i32, ptr %PC, align 4
  %1382 = call ptr @sub_a2ac20(ptr %state, i32 %1381, ptr %1380)
  %1383 = load i32, ptr %RETURN_PC, align 4
  store i32 %1383, ptr %NEXT_PC, align 4
  br label %1384

1384:                                             ; preds = %1365
  %1385 = load i32, ptr %NEXT_PC, align 4
  store i32 %1385, ptr %PC, align 4
  %1386 = add i32 %1385, 6
  store i32 %1386, ptr %NEXT_PC, align 4
  %1387 = load i32, ptr %DSBASE, align 4
  %1388 = add i32 13131616, %1387
  %1389 = load ptr, ptr %MEMORY, align 4
  %1390 = call noundef i32 @__remill_read_memory_32(ptr noundef %1389, i32 noundef %1388) #3
  store i32 %1390, ptr %EDX, align 4
  store ptr %1389, ptr %MEMORY, align 4
  br label %1391

1391:                                             ; preds = %1384
  %1392 = load i32, ptr %NEXT_PC, align 4
  store i32 %1392, ptr %PC, align 4
  %1393 = add i32 %1392, 3
  store i32 %1393, ptr %NEXT_PC, align 4
  %1394 = load i32, ptr %ESP, align 4
  %1395 = load ptr, ptr %MEMORY, align 4
  %1396 = add i32 8, %1394
  store i32 %1396, ptr %ESP, align 4
  %1397 = icmp ult i32 %1396, %1394
  %1398 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1397, i32 noundef %1394, i32 noundef 8, i32 noundef %1396) #3
  %1399 = zext i1 %1398 to i8
  %1400 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1399, ptr %1400, align 1
  %1401 = trunc i32 %1396 to i8
  %1402 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1401)
  %1403 = and i8 %1402, 1
  %1404 = xor i8 %1403, 1
  %1405 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1404, ptr %1405, align 1
  %1406 = xor i32 %1396, %1394
  %1407 = xor i32 %1406, 8
  %1408 = trunc i32 %1407 to i8
  %1409 = lshr i8 %1408, 4
  %1410 = and i8 %1409, 1
  %1411 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1410, ptr %1411, align 1
  %1412 = icmp eq i32 %1396, 0
  %1413 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1412, i32 noundef %1394, i32 noundef 8, i32 noundef %1396) #3
  %1414 = zext i1 %1413 to i8
  %1415 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1414, ptr %1415, align 1
  %1416 = icmp slt i32 %1396, 0
  %1417 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1416, i32 noundef %1394, i32 noundef 8, i32 noundef %1396) #3
  %1418 = zext i1 %1417 to i8
  %1419 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1418, ptr %1419, align 1
  %1420 = lshr i32 %1406, 31
  %1421 = xor i32 %1396, 8
  %1422 = lshr i32 %1421, 31
  %1423 = add nuw nsw i32 %1420, %1422
  %1424 = icmp eq i32 %1423, 2
  %1425 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1424, i32 noundef %1394, i32 noundef 8, i32 noundef %1396) #3
  %1426 = zext i1 %1425 to i8
  %1427 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1426, ptr %1427, align 1
  store ptr %1395, ptr %MEMORY, align 4
  br label %1428

1428:                                             ; preds = %1391
  %1429 = load i32, ptr %NEXT_PC, align 4
  store i32 %1429, ptr %PC, align 4
  %1430 = add i32 %1429, 2
  store i32 %1430, ptr %NEXT_PC, align 4
  %1431 = load i32, ptr %EDX, align 4
  %1432 = load i32, ptr %EDX, align 4
  %1433 = load ptr, ptr %MEMORY, align 4
  %1434 = and i32 %1432, %1431
  %1435 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1435, align 1
  %1436 = trunc i32 %1434 to i8
  %1437 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1436)
  %1438 = and i8 %1437, 1
  %1439 = xor i8 %1438, 1
  %1440 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1439, ptr %1440, align 1
  %1441 = icmp eq i32 %1434, 0
  %1442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1441, i32 noundef %1431, i32 noundef %1432, i32 noundef %1434) #3
  %1443 = zext i1 %1442 to i8
  %1444 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1443, ptr %1444, align 1
  %1445 = icmp slt i32 %1434, 0
  %1446 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1445, i32 noundef %1431, i32 noundef %1432, i32 noundef %1434) #3
  %1447 = zext i1 %1446 to i8
  %1448 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1447, ptr %1448, align 1
  %1449 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1449, align 1
  %1450 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1450, align 1
  %1451 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1451, ptr %1450, align 1
  store ptr %1433, ptr %MEMORY, align 4
  br label %1452

1452:                                             ; preds = %1428
  %1453 = load i32, ptr %NEXT_PC, align 4
  store i32 %1453, ptr %PC, align 4
  %1454 = add i32 %1453, 2
  store i32 %1454, ptr %NEXT_PC, align 4
  %1455 = load i32, ptr %NEXT_PC, align 4
  %1456 = add i32 %1455, 1
  %1457 = load i32, ptr %NEXT_PC, align 4
  %1458 = load ptr, ptr %MEMORY, align 4
  %1459 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1460 = load i8, ptr %1459, align 1
  %1461 = icmp eq i8 %1460, 0
  %1462 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1461) #4
  %1463 = zext i1 %1462 to i8
  store i8 %1463, ptr %BRANCH_TAKEN, align 1
  %1464 = select i1 %1462, i32 %1456, i32 %1457
  store i32 %1464, ptr %NEXT_PC, align 4
  store ptr %1458, ptr %MEMORY, align 4
  %1465 = load i8, ptr %BRANCH_TAKEN, align 1
  %1466 = icmp eq i8 %1465, 1
  br i1 %1466, label %1336, label %1467

1467:                                             ; preds = %1452
  %1468 = load i32, ptr %NEXT_PC, align 4
  store i32 %1468, ptr %PC, align 4
  %1469 = add i32 %1468, 1
  store i32 %1469, ptr %NEXT_PC, align 4
  %1470 = load ptr, ptr %MEMORY, align 4
  %1471 = getelementptr inbounds nuw i8, ptr %state, i32 8
  store i32 3, ptr %1471, align 8
  store i32 2, ptr %state, align 16
  store ptr %1470, ptr %MEMORY, align 4
  %1472 = load ptr, ptr %MEMORY, align 4
  %1473 = load i32, ptr %PC, align 4
  %1474 = call ptr @__remill_async_hyper_call(ptr %state, i32 %1473, ptr %1472)
  %1475 = load i32, ptr %PC, align 4
  %1476 = icmp eq i32 %1475, 9712431
  br i1 %1476, label %1336, label %1477

1477:                                             ; preds = %1467
  %1478 = load i32, ptr %NEXT_PC, align 4
  store i32 %1478, ptr %PC, align 4
  %1479 = load ptr, ptr %MEMORY, align 4
  %1480 = load i32, ptr %PC, align 4
  %1481 = tail call ptr @__remill_missing_block(ptr %state, i32 %1480, ptr %1479)
  ret ptr %1481

1482:                                             ; preds = %1336
  %1483 = load i32, ptr %NEXT_PC, align 4
  store i32 %1483, ptr %PC, align 4
  %1484 = add i32 %1483, 2
  store i32 %1484, ptr %NEXT_PC, align 4
  %1485 = load i32, ptr %EDX, align 4
  %1486 = load ptr, ptr %MEMORY, align 4
  store i32 %1485, ptr %EAX, align 4
  store ptr %1486, ptr %MEMORY, align 4
  br label %1487

1487:                                             ; preds = %1482
  %1488 = load i32, ptr %NEXT_PC, align 4
  store i32 %1488, ptr %PC, align 4
  %1489 = add i32 %1488, 2
  store i32 %1489, ptr %NEXT_PC, align 4
  %1490 = load i32, ptr %EAX, align 4
  %1491 = load i8, ptr %CL, align 1
  %1492 = zext i8 %1491 to i32
  %1493 = load ptr, ptr %MEMORY, align 4
  %1494 = and i32 %1492, 31
  switch i32 %1494, label %1498 [
    i32 0, label %1495
    i32 1, label %1496
  ]

1495:                                             ; preds = %1487
  store i32 %1490, ptr %EAX, align 4
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1

1496:                                             ; preds = %1487
  %1497 = icmp slt i32 %1490, 0
  br label %1503

1498:                                             ; preds = %1487
  %1499 = add nsw i32 %1494, -1
  %1500 = lshr i32 %1490, %1499
  %1501 = call zeroext i8 @__remill_undefined_8() #4
  %1502 = icmp ne i8 %1501, 0
  br label %1503

1503:                                             ; preds = %1498, %1496
  %1504 = phi i32 [ %1490, %1496 ], [ %1500, %1498 ]
  %1505 = phi i1 [ %1497, %1496 ], [ %1502, %1498 ]
  %1506 = lshr i32 %1504, 1
  store i32 %1506, ptr %EAX, align 4
  %1507 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1508 = trunc i32 %1504 to i8
  %1509 = and i8 %1508, 1
  store i8 %1509, ptr %1507, align 1
  %1510 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1511 = trunc i32 %1506 to i8
  %1512 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1511)
  %1513 = and i8 %1512, 1
  %1514 = xor i8 %1513, 1
  store i8 %1514, ptr %1510, align 1
  %1515 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1516 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1516, ptr %1515, align 1
  %1517 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1518 = icmp eq i32 %1506, 0
  %1519 = zext i1 %1518 to i8
  store i8 %1519, ptr %1517, align 1
  %1520 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1520, align 1
  %1521 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1522 = zext i1 %1505 to i8
  store i8 %1522, ptr %1521, align 1
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1

_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1: ; preds = %1503, %1495
  store ptr %1493, ptr %MEMORY, align 4
  br label %1523

1523:                                             ; preds = %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1
  %1524 = load i32, ptr %NEXT_PC, align 4
  store i32 %1524, ptr %PC, align 4
  %1525 = add i32 %1524, 6
  store i32 %1525, ptr %NEXT_PC, align 4
  %1526 = load i32, ptr %DSBASE, align 4
  %1527 = add i32 13131624, %1526
  %1528 = load ptr, ptr %MEMORY, align 4
  %1529 = call noundef i32 @__remill_read_memory_32(ptr noundef %1528, i32 noundef %1527) #3
  store i32 %1529, ptr %ECX, align 4
  store ptr %1528, ptr %MEMORY, align 4
  br label %1530

1530:                                             ; preds = %1523
  %1531 = load i32, ptr %NEXT_PC, align 4
  store i32 %1531, ptr %PC, align 4
  %1532 = add i32 %1531, 2
  store i32 %1532, ptr %NEXT_PC, align 4
  %1533 = load i32, ptr %EAX, align 4
  %1534 = load i32, ptr %EDX, align 4
  %1535 = load ptr, ptr %MEMORY, align 4
  %1536 = xor i32 %1534, %1533
  store i32 %1536, ptr %EAX, align 4
  %1537 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1537, align 1
  %1538 = trunc i32 %1536 to i8
  %1539 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1538)
  %1540 = and i8 %1539, 1
  %1541 = xor i8 %1540, 1
  %1542 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1541, ptr %1542, align 1
  %1543 = icmp eq i32 %1533, %1534
  %1544 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1543, i32 noundef %1533, i32 noundef %1534, i32 noundef %1536) #3
  %1545 = zext i1 %1544 to i8
  %1546 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1545, ptr %1546, align 1
  %1547 = icmp slt i32 %1536, 0
  %1548 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1547, i32 noundef %1533, i32 noundef %1534, i32 noundef %1536) #3
  %1549 = zext i1 %1548 to i8
  %1550 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1549, ptr %1550, align 1
  %1551 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1551, align 1
  %1552 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1552, align 1
  %1553 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1553, ptr %1552, align 1
  store ptr %1535, ptr %MEMORY, align 4
  br label %1554

1554:                                             ; preds = %1530
  %1555 = load i32, ptr %NEXT_PC, align 4
  store i32 %1555, ptr %PC, align 4
  %1556 = add i32 %1555, 2
  store i32 %1556, ptr %NEXT_PC, align 4
  %1557 = load i32, ptr %EAX, align 4
  %1558 = load ptr, ptr %MEMORY, align 4
  store i32 %1557, ptr %EDX, align 4
  store ptr %1558, ptr %MEMORY, align 4
  br label %1559

1559:                                             ; preds = %1554
  %1560 = load i32, ptr %NEXT_PC, align 4
  store i32 %1560, ptr %PC, align 4
  %1561 = add i32 %1560, 2
  store i32 %1561, ptr %NEXT_PC, align 4
  %1562 = load i32, ptr %EDX, align 4
  %1563 = load i8, ptr %CL, align 1
  %1564 = zext i8 %1563 to i32
  %1565 = load ptr, ptr %MEMORY, align 4
  %1566 = and i32 %1564, 31
  switch i32 %1566, label %1572 [
    i32 0, label %1567
    i32 1, label %1568
  ]

1567:                                             ; preds = %1559
  store i32 %1562, ptr %EDX, align 4
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

1568:                                             ; preds = %1559
  %1569 = shl i32 %1562, 1
  %1570 = xor i32 %1569, %1562
  %1571 = icmp slt i32 %1570, 0
  br label %1578

1572:                                             ; preds = %1559
  %1573 = add nsw i32 %1566, -1
  %1574 = shl i32 %1562, %1573
  %1575 = call zeroext i8 @__remill_undefined_8() #4
  %1576 = icmp ne i8 %1575, 0
  %1577 = shl i32 %1574, 1
  br label %1578

1578:                                             ; preds = %1572, %1568
  %1579 = phi i32 [ %1562, %1568 ], [ %1574, %1572 ]
  %1580 = phi i1 [ %1571, %1568 ], [ %1576, %1572 ]
  %1581 = phi i32 [ %1569, %1568 ], [ %1577, %1572 ]
  store i32 %1581, ptr %EDX, align 4
  %1582 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1583 = lshr i32 %1579, 31
  %1584 = trunc nuw nsw i32 %1583 to i8
  store i8 %1584, ptr %1582, align 1
  %1585 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1586 = trunc i32 %1581 to i8
  %1587 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %1586)
  %1588 = and i8 %1587, 1
  %1589 = xor i8 %1588, 1
  store i8 %1589, ptr %1585, align 1
  %1590 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1591 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1591, ptr %1590, align 1
  %1592 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1593 = icmp eq i32 %1581, 0
  %1594 = zext i1 %1593 to i8
  store i8 %1594, ptr %1592, align 1
  %1595 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1596 = lshr i32 %1581, 31
  %1597 = trunc nuw nsw i32 %1596 to i8
  store i8 %1597, ptr %1595, align 1
  %1598 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1599 = zext i1 %1580 to i8
  store i8 %1599, ptr %1598, align 1
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %1578, %1567
  store ptr %1565, ptr %MEMORY, align 4
  br label %1600

1600:                                             ; preds = %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %1601 = load i32, ptr %NEXT_PC, align 4
  store i32 %1601, ptr %PC, align 4
  %1602 = add i32 %1601, 6
  store i32 %1602, ptr %NEXT_PC, align 4
  %1603 = load i32, ptr %DSBASE, align 4
  %1604 = add i32 13131628, %1603
  %1605 = load ptr, ptr %MEMORY, align 4
  %1606 = call noundef i32 @__remill_read_memory_32(ptr noundef %1605, i32 noundef %1604) #3
  store i32 %1606, ptr %ECX, align 4
  store ptr %1605, ptr %MEMORY, align 4
  br label %1607

1607:                                             ; preds = %1600
  %1608 = load i32, ptr %NEXT_PC, align 4
  store i32 %1608, ptr %PC, align 4
  %1609 = add i32 %1608, 2
  store i32 %1609, ptr %NEXT_PC, align 4
  %1610 = load i32, ptr %EDX, align 4
  %1611 = load i32, ptr %EAX, align 4
  %1612 = load ptr, ptr %MEMORY, align 4
  %1613 = xor i32 %1611, %1610
  store i32 %1613, ptr %EDX, align 4
  %1614 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1614, align 1
  %1615 = trunc i32 %1613 to i8
  %1616 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1615)
  %1617 = and i8 %1616, 1
  %1618 = xor i8 %1617, 1
  %1619 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1618, ptr %1619, align 1
  %1620 = icmp eq i32 %1610, %1611
  %1621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1620, i32 noundef %1610, i32 noundef %1611, i32 noundef %1613) #3
  %1622 = zext i1 %1621 to i8
  %1623 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1622, ptr %1623, align 1
  %1624 = icmp slt i32 %1613, 0
  %1625 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1624, i32 noundef %1610, i32 noundef %1611, i32 noundef %1613) #3
  %1626 = zext i1 %1625 to i8
  %1627 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1626, ptr %1627, align 1
  %1628 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1628, align 1
  %1629 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1629, align 1
  %1630 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1630, ptr %1629, align 1
  store ptr %1612, ptr %MEMORY, align 4
  br label %1631

1631:                                             ; preds = %1607
  %1632 = load i32, ptr %NEXT_PC, align 4
  store i32 %1632, ptr %PC, align 4
  %1633 = add i32 %1632, 2
  store i32 %1633, ptr %NEXT_PC, align 4
  %1634 = load i32, ptr %EDX, align 4
  %1635 = load ptr, ptr %MEMORY, align 4
  store i32 %1634, ptr %EAX, align 4
  store ptr %1635, ptr %MEMORY, align 4
  br label %1636

1636:                                             ; preds = %1631
  %1637 = load i32, ptr %NEXT_PC, align 4
  store i32 %1637, ptr %PC, align 4
  %1638 = add i32 %1637, 2
  store i32 %1638, ptr %NEXT_PC, align 4
  %1639 = load i32, ptr %EAX, align 4
  %1640 = load i8, ptr %CL, align 1
  %1641 = zext i8 %1640 to i32
  %1642 = load ptr, ptr %MEMORY, align 4
  %1643 = and i32 %1641, 31
  switch i32 %1643, label %1647 [
    i32 0, label %1644
    i32 1, label %1645
  ]

1644:                                             ; preds = %1636
  store i32 %1639, ptr %EAX, align 4
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

1645:                                             ; preds = %1636
  %1646 = icmp slt i32 %1639, 0
  br label %1652

1647:                                             ; preds = %1636
  %1648 = add nsw i32 %1643, -1
  %1649 = lshr i32 %1639, %1648
  %1650 = call zeroext i8 @__remill_undefined_8() #4
  %1651 = icmp ne i8 %1650, 0
  br label %1652

1652:                                             ; preds = %1647, %1645
  %1653 = phi i32 [ %1639, %1645 ], [ %1649, %1647 ]
  %1654 = phi i1 [ %1646, %1645 ], [ %1651, %1647 ]
  %1655 = lshr i32 %1653, 1
  store i32 %1655, ptr %EAX, align 4
  %1656 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1657 = trunc i32 %1653 to i8
  %1658 = and i8 %1657, 1
  store i8 %1658, ptr %1656, align 1
  %1659 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1660 = trunc i32 %1655 to i8
  %1661 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1660)
  %1662 = and i8 %1661, 1
  %1663 = xor i8 %1662, 1
  store i8 %1663, ptr %1659, align 1
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1665 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1665, ptr %1664, align 1
  %1666 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1667 = icmp eq i32 %1655, 0
  %1668 = zext i1 %1667 to i8
  store i8 %1668, ptr %1666, align 1
  %1669 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1669, align 1
  %1670 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1671 = zext i1 %1654 to i8
  store i8 %1671, ptr %1670, align 1
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %1652, %1644
  store ptr %1642, ptr %MEMORY, align 4
  br label %1672

1672:                                             ; preds = %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %1673 = load i32, ptr %NEXT_PC, align 4
  store i32 %1673, ptr %PC, align 4
  %1674 = add i32 %1673, 2
  store i32 %1674, ptr %NEXT_PC, align 4
  %1675 = load i32, ptr %EAX, align 4
  %1676 = load i32, ptr %EDX, align 4
  %1677 = load ptr, ptr %MEMORY, align 4
  %1678 = xor i32 %1676, %1675
  store i32 %1678, ptr %EAX, align 4
  %1679 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1679, align 1
  %1680 = trunc i32 %1678 to i8
  %1681 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1680)
  %1682 = and i8 %1681, 1
  %1683 = xor i8 %1682, 1
  %1684 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1683, ptr %1684, align 1
  %1685 = icmp eq i32 %1675, %1676
  %1686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1685, i32 noundef %1675, i32 noundef %1676, i32 noundef %1678) #3
  %1687 = zext i1 %1686 to i8
  %1688 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1687, ptr %1688, align 1
  %1689 = icmp slt i32 %1678, 0
  %1690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1689, i32 noundef %1675, i32 noundef %1676, i32 noundef %1678) #3
  %1691 = zext i1 %1690 to i8
  %1692 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1691, ptr %1692, align 1
  %1693 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1693, align 1
  %1694 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1694, align 1
  %1695 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1695, ptr %1694, align 1
  store ptr %1677, ptr %MEMORY, align 4
  br label %1696

1696:                                             ; preds = %1672
  %1697 = load i32, ptr %NEXT_PC, align 4
  store i32 %1697, ptr %PC, align 4
  %1698 = add i32 %1697, 2
  store i32 %1698, ptr %NEXT_PC, align 4
  %1699 = load i32, ptr %EDX, align 4
  %1700 = load i32, ptr %EDX, align 4
  %1701 = load ptr, ptr %MEMORY, align 4
  %1702 = xor i32 %1700, %1699
  store i32 %1702, ptr %EDX, align 4
  %1703 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1703, align 1
  %1704 = trunc i32 %1702 to i8
  %1705 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1704)
  %1706 = and i8 %1705, 1
  %1707 = xor i8 %1706, 1
  %1708 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1707, ptr %1708, align 1
  %1709 = icmp eq i32 %1699, %1700
  %1710 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1709, i32 noundef %1699, i32 noundef %1700, i32 noundef %1702) #3
  %1711 = zext i1 %1710 to i8
  %1712 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1711, ptr %1712, align 1
  %1713 = icmp slt i32 %1702, 0
  %1714 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1713, i32 noundef %1699, i32 noundef %1700, i32 noundef %1702) #3
  %1715 = zext i1 %1714 to i8
  %1716 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1715, ptr %1716, align 1
  %1717 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1717, align 1
  %1718 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1718, align 1
  %1719 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1719, ptr %1718, align 1
  store ptr %1701, ptr %MEMORY, align 4
  br label %1720

1720:                                             ; preds = %1696
  %1721 = load i32, ptr %NEXT_PC, align 4
  store i32 %1721, ptr %PC, align 4
  %1722 = add i32 %1721, 5
  store i32 %1722, ptr %NEXT_PC, align 4
  %1723 = load i32, ptr %DSBASE, align 4
  %1724 = add i32 13131616, %1723
  %1725 = load i32, ptr %EAX, align 4
  %1726 = load ptr, ptr %MEMORY, align 4
  %1727 = call noundef ptr @__remill_write_memory_32(ptr noundef %1726, i32 noundef %1724, i32 noundef %1725) #3
  store ptr %1727, ptr %MEMORY, align 4
  br label %1728

1728:                                             ; preds = %1720
  %1729 = load i32, ptr %NEXT_PC, align 4
  store i32 %1729, ptr %PC, align 4
  %1730 = add i32 %1729, 2
  store i32 %1730, ptr %NEXT_PC, align 4
  %1731 = load i32, ptr %EDI, align 4
  %1732 = load i32, ptr %EDI, align 4
  %1733 = load ptr, ptr %MEMORY, align 4
  %1734 = and i32 %1732, %1731
  %1735 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1735, align 1
  %1736 = trunc i32 %1734 to i8
  %1737 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1736)
  %1738 = and i8 %1737, 1
  %1739 = xor i8 %1738, 1
  %1740 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1739, ptr %1740, align 1
  %1741 = icmp eq i32 %1734, 0
  %1742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1741, i32 noundef %1731, i32 noundef %1732, i32 noundef %1734) #3
  %1743 = zext i1 %1742 to i8
  %1744 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1743, ptr %1744, align 1
  %1745 = icmp slt i32 %1734, 0
  %1746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1745, i32 noundef %1731, i32 noundef %1732, i32 noundef %1734) #3
  %1747 = zext i1 %1746 to i8
  %1748 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1747, ptr %1748, align 1
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1749, align 1
  %1750 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1750, align 1
  %1751 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1751, ptr %1750, align 1
  store ptr %1733, ptr %MEMORY, align 4
  br label %1752

1752:                                             ; preds = %1728
  %1753 = load i32, ptr %NEXT_PC, align 4
  store i32 %1753, ptr %PC, align 4
  %1754 = add i32 %1753, 2
  store i32 %1754, ptr %NEXT_PC, align 4
  %1755 = load i32, ptr %NEXT_PC, align 4
  %1756 = add i32 %1755, 2
  %1757 = load i32, ptr %NEXT_PC, align 4
  %1758 = load ptr, ptr %MEMORY, align 4
  %1759 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1760 = load i8, ptr %1759, align 1
  %1761 = icmp ne i8 %1760, 0
  %1762 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1761) #4
  %1763 = zext i1 %1762 to i8
  store i8 %1763, ptr %BRANCH_TAKEN, align 1
  %1764 = select i1 %1762, i32 %1756, i32 %1757
  store i32 %1764, ptr %NEXT_PC, align 4
  store ptr %1758, ptr %MEMORY, align 4
  %1765 = load i8, ptr %BRANCH_TAKEN, align 1
  %1766 = icmp eq i8 %1765, 1
  br i1 %1766, label %1767, label %1774

1767:                                             ; preds = %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit, %1752
  %1768 = load i32, ptr %NEXT_PC, align 4
  store i32 %1768, ptr %PC, align 4
  %1769 = add i32 %1768, 7
  store i32 %1769, ptr %NEXT_PC, align 4
  %1770 = load i32, ptr %EDX, align 4
  %1771 = mul i32 %1770, 8
  %1772 = add i32 0, %1771
  %1773 = load ptr, ptr %MEMORY, align 4
  store i32 %1772, ptr %EAX, align 4
  store ptr %1773, ptr %MEMORY, align 4
  br label %1818

1774:                                             ; preds = %1752
  %1775 = load i32, ptr %NEXT_PC, align 4
  store i32 %1775, ptr %PC, align 4
  %1776 = add i32 %1775, 2
  store i32 %1776, ptr %NEXT_PC, align 4
  %1777 = load i32, ptr %EDI, align 4
  %1778 = load i32, ptr %NEXT_PC, align 4
  %1779 = load ptr, ptr %MEMORY, align 4
  %1780 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %1781 = load i32, ptr %1780, align 8
  %1782 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %1783 = load i32, ptr %1782, align 8
  %1784 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1778, ptr %1784, align 8
  %1785 = icmp eq i32 %1777, 0
  br i1 %1785, label %1786, label %1788

1786:                                             ; preds = %1774
  %1787 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1778, ptr noundef %1779) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

1788:                                             ; preds = %1774
  %1789 = zext i32 %1777 to i64
  %1790 = zext i32 %1783 to i64
  %1791 = shl nuw i64 %1790, 32
  %1792 = zext i32 %1781 to i64
  %1793 = or disjoint i64 %1791, %1792
  %1794 = freeze i64 %1793
  %1795 = freeze i64 %1789
  %1796 = udiv i64 %1794, %1795
  %1797 = icmp ult i64 %1796, 4294967296
  br i1 %1797, label %1800, label %1798

1798:                                             ; preds = %1788
  %1799 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1778, ptr noundef %1779) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

1800:                                             ; preds = %1788
  %1801 = trunc nuw i64 %1796 to i32
  %1802 = mul i64 %1796, %1795
  %1803 = sub i64 %1794, %1802
  %1804 = trunc nuw i64 %1803 to i32
  store i32 %1801, ptr %1780, align 8
  store i32 %1804, ptr %1782, align 8
  %1805 = call zeroext i8 @__remill_undefined_8() #4
  %1806 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1805, ptr %1806, align 1
  %1807 = call zeroext i8 @__remill_undefined_8() #4
  %1808 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1807, ptr %1808, align 1
  %1809 = call zeroext i8 @__remill_undefined_8() #4
  %1810 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1809, ptr %1810, align 1
  %1811 = call zeroext i8 @__remill_undefined_8() #4
  %1812 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1811, ptr %1812, align 1
  %1813 = call zeroext i8 @__remill_undefined_8() #4
  %1814 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1813, ptr %1814, align 1
  %1815 = call zeroext i8 @__remill_undefined_8() #4
  %1816 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1815, ptr %1816, align 1
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit: ; preds = %1800, %1798, %1786
  %1817 = phi ptr [ %1787, %1786 ], [ %1799, %1798 ], [ %1779, %1800 ]
  store ptr %1817, ptr %MEMORY, align 4
  br label %1767

1818:                                             ; preds = %1767
  %1819 = load i32, ptr %NEXT_PC, align 4
  store i32 %1819, ptr %PC, align 4
  %1820 = add i32 %1819, 2
  store i32 %1820, ptr %NEXT_PC, align 4
  %1821 = load i32, ptr %EAX, align 4
  %1822 = load i32, ptr %EDX, align 4
  %1823 = load ptr, ptr %MEMORY, align 4
  %1824 = sub i32 %1821, %1822
  store i32 %1824, ptr %EAX, align 4
  %1825 = icmp ult i32 %1821, %1822
  %1826 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1825, i32 noundef %1821, i32 noundef %1822, i32 noundef %1824) #3
  %1827 = zext i1 %1826 to i8
  %1828 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1827, ptr %1828, align 1
  %1829 = trunc i32 %1824 to i8
  %1830 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1829)
  %1831 = and i8 %1830, 1
  %1832 = xor i8 %1831, 1
  %1833 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1832, ptr %1833, align 1
  %1834 = xor i32 %1824, %1821
  %1835 = xor i32 %1834, %1822
  %1836 = trunc i32 %1835 to i8
  %1837 = lshr i8 %1836, 4
  %1838 = and i8 %1837, 1
  %1839 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1838, ptr %1839, align 1
  %1840 = icmp eq i32 %1821, %1822
  %1841 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1840, i32 noundef %1821, i32 noundef %1822, i32 noundef %1824) #3
  %1842 = zext i1 %1841 to i8
  %1843 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1842, ptr %1843, align 1
  %1844 = icmp slt i32 %1824, 0
  %1845 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1844, i32 noundef %1821, i32 noundef %1822, i32 noundef %1824) #3
  %1846 = zext i1 %1845 to i8
  %1847 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1846, ptr %1847, align 1
  %1848 = xor i32 %1822, %1821
  %1849 = lshr i32 %1848, 31
  %1850 = lshr i32 %1834, 31
  %1851 = add nuw nsw i32 %1850, %1849
  %1852 = icmp eq i32 %1851, 2
  %1853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1852, i32 noundef %1821, i32 noundef %1822, i32 noundef %1824) #3
  %1854 = zext i1 %1853 to i8
  %1855 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1854, ptr %1855, align 1
  store ptr %1823, ptr %MEMORY, align 4
  br label %1856

1856:                                             ; preds = %1818
  %1857 = load i32, ptr %NEXT_PC, align 4
  store i32 %1857, ptr %PC, align 4
  %1858 = add i32 %1857, 3
  store i32 %1858, ptr %NEXT_PC, align 4
  %1859 = load i32, ptr %ESI, align 4
  %1860 = load i32, ptr %EAX, align 4
  %1861 = mul i32 %1860, 8
  %1862 = add i32 %1859, %1861
  %1863 = load ptr, ptr %MEMORY, align 4
  store i32 %1862, ptr %ESI, align 4
  store ptr %1863, ptr %MEMORY, align 4
  br label %1864

1864:                                             ; preds = %1856
  %1865 = load i32, ptr %NEXT_PC, align 4
  store i32 %1865, ptr %PC, align 4
  %1866 = add i32 %1865, 3
  store i32 %1866, ptr %NEXT_PC, align 4
  %1867 = load i32, ptr %ESI, align 4
  %1868 = load ptr, ptr %MEMORY, align 4
  %1869 = add i32 8, %1867
  store i32 %1869, ptr %ESI, align 4
  %1870 = icmp ult i32 %1869, %1867
  %1871 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1870, i32 noundef %1867, i32 noundef 8, i32 noundef %1869) #3
  %1872 = zext i1 %1871 to i8
  %1873 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1872, ptr %1873, align 1
  %1874 = trunc i32 %1869 to i8
  %1875 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1874)
  %1876 = and i8 %1875, 1
  %1877 = xor i8 %1876, 1
  %1878 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1877, ptr %1878, align 1
  %1879 = xor i32 %1869, %1867
  %1880 = xor i32 %1879, 8
  %1881 = trunc i32 %1880 to i8
  %1882 = lshr i8 %1881, 4
  %1883 = and i8 %1882, 1
  %1884 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1883, ptr %1884, align 1
  %1885 = icmp eq i32 %1869, 0
  %1886 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1885, i32 noundef %1867, i32 noundef 8, i32 noundef %1869) #3
  %1887 = zext i1 %1886 to i8
  %1888 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1887, ptr %1888, align 1
  %1889 = icmp slt i32 %1869, 0
  %1890 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1889, i32 noundef %1867, i32 noundef 8, i32 noundef %1869) #3
  %1891 = zext i1 %1890 to i8
  %1892 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1891, ptr %1892, align 1
  %1893 = lshr i32 %1879, 31
  %1894 = xor i32 %1869, 8
  %1895 = lshr i32 %1894, 31
  %1896 = add nuw nsw i32 %1893, %1895
  %1897 = icmp eq i32 %1896, 2
  %1898 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1897, i32 noundef %1867, i32 noundef 8, i32 noundef %1869) #3
  %1899 = zext i1 %1898 to i8
  %1900 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1899, ptr %1900, align 1
  store ptr %1868, ptr %MEMORY, align 4
  br label %1901

1901:                                             ; preds = %1864
  %1902 = load i32, ptr %NEXT_PC, align 4
  store i32 %1902, ptr %PC, align 4
  %1903 = add i32 %1902, 4
  store i32 %1903, ptr %NEXT_PC, align 4
  %1904 = load i32, ptr %ESI, align 4
  %1905 = load i32, ptr %DSBASE, align 4
  %1906 = add i32 %1904, 48
  %1907 = add i32 %1906, %1905
  %1908 = load ptr, ptr %MEMORY, align 4
  %1909 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1908, i32 noundef %1907) #3
  %1910 = zext i8 %1909 to i32
  %1911 = zext i8 %1909 to i32
  %1912 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1910, i32 noundef 0, i32 noundef %1911) #3
  %1913 = zext i1 %1912 to i8
  %1914 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1913, ptr %1914, align 1
  %1915 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1909)
  %1916 = and i8 %1915, 1
  %1917 = xor i8 %1916, 1
  %1918 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1917, ptr %1918, align 1
  %1919 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1919, align 1
  %1920 = icmp eq i8 %1909, 0
  %1921 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1920, i32 noundef %1910, i32 noundef 0, i32 noundef %1911) #3
  %1922 = zext i1 %1921 to i8
  %1923 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1922, ptr %1923, align 1
  %1924 = icmp slt i8 %1909, 0
  %1925 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1924, i32 noundef %1910, i32 noundef 0, i32 noundef %1911) #3
  %1926 = zext i1 %1925 to i8
  %1927 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1926, ptr %1927, align 1
  %1928 = lshr i8 %1909, 7
  %1929 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1910, i32 noundef 0, i32 noundef %1911) #3
  %1930 = zext i1 %1929 to i8
  %1931 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1930, ptr %1931, align 1
  store ptr %1908, ptr %MEMORY, align 4
  br label %1932

1932:                                             ; preds = %1901
  %1933 = load i32, ptr %NEXT_PC, align 4
  store i32 %1933, ptr %PC, align 4
  %1934 = add i32 %1933, 3
  store i32 %1934, ptr %NEXT_PC, align 4
  %1935 = load i32, ptr %ESI, align 4
  %1936 = add i32 %1935, 24
  %1937 = load ptr, ptr %MEMORY, align 4
  store i32 %1936, ptr %EDI, align 4
  store ptr %1937, ptr %MEMORY, align 4
  br label %1938

1938:                                             ; preds = %1932
  %1939 = load i32, ptr %NEXT_PC, align 4
  store i32 %1939, ptr %PC, align 4
  %1940 = add i32 %1939, 2
  store i32 %1940, ptr %NEXT_PC, align 4
  %1941 = load i32, ptr %NEXT_PC, align 4
  %1942 = add i32 %1941, 42
  %1943 = load i32, ptr %NEXT_PC, align 4
  %1944 = load ptr, ptr %MEMORY, align 4
  %1945 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1946 = load i8, ptr %1945, align 1
  %1947 = icmp ne i8 %1946, 0
  %1948 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1947) #4
  %1949 = zext i1 %1948 to i8
  store i8 %1949, ptr %BRANCH_TAKEN, align 1
  %1950 = select i1 %1948, i32 %1942, i32 %1943
  store i32 %1950, ptr %NEXT_PC, align 4
  store ptr %1944, ptr %MEMORY, align 4
  %1951 = load i8, ptr %BRANCH_TAKEN, align 1
  %1952 = icmp eq i8 %1951, 1
  br i1 %1952, label %1953, label %1969

1953:                                             ; preds = %2214, %1938
  %1954 = load i32, ptr %NEXT_PC, align 4
  store i32 %1954, ptr %PC, align 4
  %1955 = add i32 %1954, 3
  store i32 %1955, ptr %NEXT_PC, align 4
  %1956 = load i32, ptr %EBP, align 4
  %1957 = load i32, ptr %SSBASE, align 4
  %1958 = add i32 %1956, 20
  %1959 = add i32 %1958, %1957
  %1960 = load ptr, ptr %MEMORY, align 4
  %1961 = call noundef i32 @__remill_read_memory_32(ptr noundef %1960, i32 noundef %1959) #3
  %1962 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1963 = load i32, ptr %1962, align 8
  %1964 = add i32 %1963, -4
  %1965 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1966 = load i32, ptr %1965, align 8
  %1967 = add i32 %1964, %1966
  %1968 = call noundef ptr @__remill_write_memory_32(ptr noundef %1960, i32 noundef %1967, i32 noundef %1961) #3
  store i32 %1964, ptr %1962, align 8
  store ptr %1968, ptr %MEMORY, align 4
  br label %2233

1969:                                             ; preds = %1938
  %1970 = load i32, ptr %NEXT_PC, align 4
  store i32 %1970, ptr %PC, align 4
  %1971 = add i32 %1970, 3
  store i32 %1971, ptr %NEXT_PC, align 4
  %1972 = load i32, ptr %ESI, align 4
  %1973 = load i32, ptr %DSBASE, align 4
  %1974 = add i32 %1972, 28
  %1975 = add i32 %1974, %1973
  %1976 = load ptr, ptr %MEMORY, align 4
  %1977 = call noundef i32 @__remill_read_memory_32(ptr noundef %1976, i32 noundef %1975) #3
  store i32 %1977, ptr %ECX, align 4
  store ptr %1976, ptr %MEMORY, align 4
  br label %1978

1978:                                             ; preds = %1969
  %1979 = load i32, ptr %NEXT_PC, align 4
  store i32 %1979, ptr %PC, align 4
  %1980 = add i32 %1979, 2
  store i32 %1980, ptr %NEXT_PC, align 4
  %1981 = load i32, ptr %ECX, align 4
  %1982 = load i32, ptr %ECX, align 4
  %1983 = load ptr, ptr %MEMORY, align 4
  %1984 = and i32 %1982, %1981
  %1985 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1985, align 1
  %1986 = trunc i32 %1984 to i8
  %1987 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1986)
  %1988 = and i8 %1987, 1
  %1989 = xor i8 %1988, 1
  %1990 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1989, ptr %1990, align 1
  %1991 = icmp eq i32 %1984, 0
  %1992 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1991, i32 noundef %1981, i32 noundef %1982, i32 noundef %1984) #3
  %1993 = zext i1 %1992 to i8
  %1994 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1993, ptr %1994, align 1
  %1995 = icmp slt i32 %1984, 0
  %1996 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1995, i32 noundef %1981, i32 noundef %1982, i32 noundef %1984) #3
  %1997 = zext i1 %1996 to i8
  %1998 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1997, ptr %1998, align 1
  %1999 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1999, align 1
  %2000 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2000, align 1
  %2001 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2001, ptr %2000, align 1
  store ptr %1983, ptr %MEMORY, align 4
  br label %2002

2002:                                             ; preds = %1978
  %2003 = load i32, ptr %NEXT_PC, align 4
  store i32 %2003, ptr %PC, align 4
  %2004 = add i32 %2003, 2
  store i32 %2004, ptr %NEXT_PC, align 4
  %2005 = load i32, ptr %NEXT_PC, align 4
  %2006 = add i32 %2005, 18
  %2007 = load i32, ptr %NEXT_PC, align 4
  %2008 = load ptr, ptr %MEMORY, align 4
  %2009 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2010 = load i8, ptr %2009, align 1
  %2011 = icmp ne i8 %2010, 0
  %2012 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2011) #4
  %2013 = zext i1 %2012 to i8
  store i8 %2013, ptr %BRANCH_TAKEN, align 1
  %2014 = select i1 %2012, i32 %2006, i32 %2007
  store i32 %2014, ptr %NEXT_PC, align 4
  store ptr %2008, ptr %MEMORY, align 4
  %2015 = load i8, ptr %BRANCH_TAKEN, align 1
  %2016 = icmp eq i8 %2015, 1
  br i1 %2016, label %2017, label %2058

2017:                                             ; preds = %2143, %2123, %2002
  %2018 = load i32, ptr %NEXT_PC, align 4
  store i32 %2018, ptr %PC, align 4
  %2019 = add i32 %2018, 4
  store i32 %2019, ptr %NEXT_PC, align 4
  %2020 = load i32, ptr %ESI, align 4
  %2021 = load i32, ptr %DSBASE, align 4
  %2022 = add i32 %2020, 20
  %2023 = add i32 %2022, %2021
  %2024 = load ptr, ptr %MEMORY, align 4
  %2025 = call noundef i32 @__remill_read_memory_32(ptr noundef %2024, i32 noundef %2023) #3
  %2026 = sub i32 %2025, 16
  %2027 = icmp ult i32 %2025, 16
  %2028 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2027, i32 noundef %2025, i32 noundef 16, i32 noundef %2026) #3
  %2029 = zext i1 %2028 to i8
  %2030 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2029, ptr %2030, align 1
  %2031 = trunc i32 %2026 to i8
  %2032 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2031)
  %2033 = and i8 %2032, 1
  %2034 = xor i8 %2033, 1
  %2035 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2034, ptr %2035, align 1
  %2036 = xor i32 %2026, %2025
  %2037 = xor i32 %2036, 16
  %2038 = trunc i32 %2037 to i8
  %2039 = lshr i8 %2038, 4
  %2040 = and i8 %2039, 1
  %2041 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2040, ptr %2041, align 1
  %2042 = icmp eq i32 %2025, 16
  %2043 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2042, i32 noundef %2025, i32 noundef 16, i32 noundef %2026) #3
  %2044 = zext i1 %2043 to i8
  %2045 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2044, ptr %2045, align 1
  %2046 = icmp slt i32 %2026, 0
  %2047 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2046, i32 noundef %2025, i32 noundef 16, i32 noundef %2026) #3
  %2048 = zext i1 %2047 to i8
  %2049 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2048, ptr %2049, align 1
  %2050 = xor i32 %2025, 16
  %2051 = lshr i32 %2050, 31
  %2052 = lshr i32 %2036, 31
  %2053 = add nuw nsw i32 %2052, %2051
  %2054 = icmp eq i32 %2053, 2
  %2055 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2054, i32 noundef %2025, i32 noundef 16, i32 noundef %2026) #3
  %2056 = zext i1 %2055 to i8
  %2057 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2056, ptr %2057, align 1
  store ptr %2024, ptr %MEMORY, align 4
  br label %2162

2058:                                             ; preds = %2002
  %2059 = load i32, ptr %NEXT_PC, align 4
  store i32 %2059, ptr %PC, align 4
  %2060 = add i32 %2059, 2
  store i32 %2060, ptr %NEXT_PC, align 4
  %2061 = load i32, ptr %ECX, align 4
  %2062 = load i32, ptr %DSBASE, align 4
  %2063 = add i32 %2061, %2062
  %2064 = load ptr, ptr %MEMORY, align 4
  %2065 = call noundef i32 @__remill_read_memory_32(ptr noundef %2064, i32 noundef %2063) #3
  store i32 %2065, ptr %EAX, align 4
  store ptr %2064, ptr %MEMORY, align 4
  br label %2066

2066:                                             ; preds = %2058
  %2067 = load i32, ptr %NEXT_PC, align 4
  store i32 %2067, ptr %PC, align 4
  %2068 = add i32 %2067, 3
  store i32 %2068, ptr %NEXT_PC, align 4
  %2069 = load i32, ptr %EAX, align 4
  %2070 = load i32, ptr %DSBASE, align 4
  %2071 = add i32 %2069, 12
  %2072 = add i32 %2071, %2070
  %2073 = load ptr, ptr %MEMORY, align 4
  %2074 = call noundef i32 @__remill_read_memory_32(ptr noundef %2073, i32 noundef %2072) #3
  store i32 %2074, ptr %EAX, align 4
  store ptr %2073, ptr %MEMORY, align 4
  br label %2075

2075:                                             ; preds = %2066
  %2076 = load i32, ptr %NEXT_PC, align 4
  store i32 %2076, ptr %PC, align 4
  %2077 = add i32 %2076, 2
  store i32 %2077, ptr %NEXT_PC, align 4
  %2078 = load i32, ptr %EAX, align 4
  %2079 = load i32, ptr %NEXT_PC, align 4
  %2080 = load ptr, ptr %MEMORY, align 4
  %2081 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2082 = load i32, ptr %2081, align 8
  %2083 = add i32 %2082, -4
  %2084 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2085 = load i32, ptr %2084, align 8
  %2086 = add i32 %2083, %2085
  %2087 = call noundef ptr @__remill_write_memory_32(ptr noundef %2080, i32 noundef %2086, i32 noundef %2079) #3
  store i32 %2083, ptr %2081, align 8
  %2088 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2078, ptr %2088, align 8
  store i32 %2078, ptr %NEXT_PC, align 4
  store i32 %2079, ptr %RETURN_PC, align 4
  store ptr %2087, ptr %MEMORY, align 4
  %2089 = load ptr, ptr %MEMORY, align 4
  %2090 = load i32, ptr %PC, align 4
  %2091 = call ptr @__remill_function_call(ptr %state, i32 %2090, ptr %2089)
  br label %2092

2092:                                             ; preds = %2075
  %2093 = load i32, ptr %RETURN_PC, align 4
  store i32 %2093, ptr %NEXT_PC, align 4
  br label %2094

2094:                                             ; preds = %2092
  %2095 = load i32, ptr %NEXT_PC, align 4
  store i32 %2095, ptr %PC, align 4
  %2096 = add i32 %2095, 2
  store i32 %2096, ptr %NEXT_PC, align 4
  %2097 = load i8, ptr %AL, align 1
  %2098 = zext i8 %2097 to i32
  %2099 = load i8, ptr %AL, align 1
  %2100 = zext i8 %2099 to i32
  %2101 = load ptr, ptr %MEMORY, align 4
  %2102 = and i32 %2100, %2098
  %2103 = trunc i32 %2102 to i8
  %2104 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2104, align 1
  %2105 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2103)
  %2106 = and i8 %2105, 1
  %2107 = xor i8 %2106, 1
  %2108 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2107, ptr %2108, align 1
  %2109 = and i32 %2102, 255
  %2110 = icmp eq i8 %2103, 0
  %2111 = and i32 %2098, 255
  %2112 = and i32 %2100, 255
  %2113 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2110, i32 noundef %2111, i32 noundef %2112, i32 noundef %2109) #3
  %2114 = zext i1 %2113 to i8
  %2115 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2114, ptr %2115, align 1
  %2116 = icmp slt i8 %2103, 0
  %2117 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2116, i32 noundef %2111, i32 noundef %2112, i32 noundef %2109) #3
  %2118 = zext i1 %2117 to i8
  %2119 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2118, ptr %2119, align 1
  %2120 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2120, align 1
  %2121 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2121, align 1
  %2122 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2122, ptr %2121, align 1
  store ptr %2101, ptr %MEMORY, align 4
  br label %2123

2123:                                             ; preds = %2094
  %2124 = load i32, ptr %NEXT_PC, align 4
  store i32 %2124, ptr %PC, align 4
  %2125 = add i32 %2124, 2
  store i32 %2125, ptr %NEXT_PC, align 4
  %2126 = load i32, ptr %NEXT_PC, align 4
  %2127 = add i32 %2126, 7
  %2128 = load i32, ptr %NEXT_PC, align 4
  %2129 = load ptr, ptr %MEMORY, align 4
  %2130 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2131 = load i8, ptr %2130, align 1
  %2132 = icmp ne i8 %2131, 0
  %2133 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2132) #4
  %2134 = zext i1 %2133 to i8
  store i8 %2134, ptr %BRANCH_TAKEN, align 1
  %2135 = select i1 %2133, i32 %2127, i32 %2128
  store i32 %2135, ptr %NEXT_PC, align 4
  store ptr %2129, ptr %MEMORY, align 4
  %2136 = load i8, ptr %BRANCH_TAKEN, align 1
  %2137 = icmp eq i8 %2136, 1
  br i1 %2137, label %2017, label %2138

2138:                                             ; preds = %2123
  %2139 = load i32, ptr %NEXT_PC, align 4
  store i32 %2139, ptr %PC, align 4
  %2140 = add i32 %2139, 2
  store i32 %2140, ptr %NEXT_PC, align 4
  %2141 = load i32, ptr %EDI, align 4
  %2142 = load ptr, ptr %MEMORY, align 4
  store i32 %2141, ptr %ECX, align 4
  store ptr %2142, ptr %MEMORY, align 4
  br label %2143

2143:                                             ; preds = %2138
  %2144 = load i32, ptr %NEXT_PC, align 4
  store i32 %2144, ptr %PC, align 4
  %2145 = add i32 %2144, 5
  store i32 %2145, ptr %NEXT_PC, align 4
  %2146 = load i32, ptr %NEXT_PC, align 4
  %2147 = add i32 %2146, 1058207
  %2148 = load i32, ptr %NEXT_PC, align 4
  %2149 = load ptr, ptr %MEMORY, align 4
  %2150 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2151 = load i32, ptr %2150, align 8
  %2152 = add i32 %2151, -4
  %2153 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2154 = load i32, ptr %2153, align 8
  %2155 = add i32 %2152, %2154
  %2156 = call noundef ptr @__remill_write_memory_32(ptr noundef %2149, i32 noundef %2155, i32 noundef %2148) #3
  store i32 %2152, ptr %2150, align 8
  %2157 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2147, ptr %2157, align 8
  store i32 %2147, ptr %NEXT_PC, align 4
  store i32 %2148, ptr %RETURN_PC, align 4
  store ptr %2156, ptr %MEMORY, align 4
  %2158 = load ptr, ptr %MEMORY, align 4
  %2159 = load i32, ptr %PC, align 4
  %2160 = call ptr @sub_a45930(ptr %state, i32 %2159, ptr %2158)
  %2161 = load i32, ptr %RETURN_PC, align 4
  store i32 %2161, ptr %NEXT_PC, align 4
  br label %2017

2162:                                             ; preds = %2017
  %2163 = load i32, ptr %NEXT_PC, align 4
  store i32 %2163, ptr %PC, align 4
  %2164 = add i32 %2163, 2
  store i32 %2164, ptr %NEXT_PC, align 4
  %2165 = load i32, ptr %NEXT_PC, align 4
  %2166 = add i32 %2165, 2
  %2167 = load i32, ptr %NEXT_PC, align 4
  %2168 = load ptr, ptr %MEMORY, align 4
  %2169 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2170 = load i8, ptr %2169, align 1
  %2171 = icmp ne i8 %2170, 0
  %2172 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %2171) #4
  %2173 = zext i1 %2172 to i8
  store i8 %2173, ptr %BRANCH_TAKEN, align 1
  %2174 = select i1 %2172, i32 %2166, i32 %2167
  store i32 %2174, ptr %NEXT_PC, align 4
  store ptr %2168, ptr %MEMORY, align 4
  %2175 = load i8, ptr %BRANCH_TAKEN, align 1
  %2176 = icmp eq i8 %2175, 1
  br i1 %2176, label %2177, label %2189

2177:                                             ; preds = %2189, %2162
  %2178 = load i32, ptr %NEXT_PC, align 4
  store i32 %2178, ptr %PC, align 4
  %2179 = add i32 %2178, 1
  store i32 %2179, ptr %NEXT_PC, align 4
  %2180 = load i32, ptr %ECX, align 4
  %2181 = load ptr, ptr %MEMORY, align 4
  %2182 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2183 = load i32, ptr %2182, align 8
  %2184 = add i32 %2183, -4
  %2185 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2186 = load i32, ptr %2185, align 8
  %2187 = add i32 %2184, %2186
  %2188 = call noundef ptr @__remill_write_memory_32(ptr noundef %2181, i32 noundef %2187, i32 noundef %2180) #3
  store i32 %2184, ptr %2182, align 8
  store ptr %2188, ptr %MEMORY, align 4
  br label %2197

2189:                                             ; preds = %2162
  %2190 = load i32, ptr %NEXT_PC, align 4
  store i32 %2190, ptr %PC, align 4
  %2191 = add i32 %2190, 2
  store i32 %2191, ptr %NEXT_PC, align 4
  %2192 = load i32, ptr %ESI, align 4
  %2193 = load i32, ptr %DSBASE, align 4
  %2194 = add i32 %2192, %2193
  %2195 = load ptr, ptr %MEMORY, align 4
  %2196 = call noundef i32 @__remill_read_memory_32(ptr noundef %2195, i32 noundef %2194) #3
  store i32 %2196, ptr %ESI, align 4
  store ptr %2195, ptr %MEMORY, align 4
  br label %2177

2197:                                             ; preds = %2177
  %2198 = load i32, ptr %NEXT_PC, align 4
  store i32 %2198, ptr %PC, align 4
  %2199 = add i32 %2198, 1
  store i32 %2199, ptr %NEXT_PC, align 4
  %2200 = load i32, ptr %ESI, align 4
  %2201 = load ptr, ptr %MEMORY, align 4
  %2202 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2203 = load i32, ptr %2202, align 8
  %2204 = add i32 %2203, -4
  %2205 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2206 = load i32, ptr %2205, align 8
  %2207 = add i32 %2204, %2206
  %2208 = call noundef ptr @__remill_write_memory_32(ptr noundef %2201, i32 noundef %2207, i32 noundef %2200) #3
  store i32 %2204, ptr %2202, align 8
  store ptr %2208, ptr %MEMORY, align 4
  br label %2209

2209:                                             ; preds = %2197
  %2210 = load i32, ptr %NEXT_PC, align 4
  store i32 %2210, ptr %PC, align 4
  %2211 = add i32 %2210, 2
  store i32 %2211, ptr %NEXT_PC, align 4
  %2212 = load i32, ptr %EDI, align 4
  %2213 = load ptr, ptr %MEMORY, align 4
  store i32 %2212, ptr %ECX, align 4
  store ptr %2213, ptr %MEMORY, align 4
  br label %2214

2214:                                             ; preds = %2209
  %2215 = load i32, ptr %NEXT_PC, align 4
  store i32 %2215, ptr %PC, align 4
  %2216 = add i32 %2215, 5
  store i32 %2216, ptr %NEXT_PC, align 4
  %2217 = load i32, ptr %NEXT_PC, align 4
  %2218 = add i32 %2217, 1058238
  %2219 = load i32, ptr %NEXT_PC, align 4
  %2220 = load ptr, ptr %MEMORY, align 4
  %2221 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2222 = load i32, ptr %2221, align 8
  %2223 = add i32 %2222, -4
  %2224 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2225 = load i32, ptr %2224, align 8
  %2226 = add i32 %2223, %2225
  %2227 = call noundef ptr @__remill_write_memory_32(ptr noundef %2220, i32 noundef %2226, i32 noundef %2219) #3
  store i32 %2223, ptr %2221, align 8
  %2228 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2218, ptr %2228, align 8
  store i32 %2218, ptr %NEXT_PC, align 4
  store i32 %2219, ptr %RETURN_PC, align 4
  store ptr %2227, ptr %MEMORY, align 4
  %2229 = load ptr, ptr %MEMORY, align 4
  %2230 = load i32, ptr %PC, align 4
  %2231 = call ptr @sub_a45960(ptr %state, i32 %2230, ptr %2229)
  %2232 = load i32, ptr %RETURN_PC, align 4
  store i32 %2232, ptr %NEXT_PC, align 4
  br label %1953

2233:                                             ; preds = %1953
  %2234 = load i32, ptr %NEXT_PC, align 4
  store i32 %2234, ptr %PC, align 4
  %2235 = add i32 %2234, 2
  store i32 %2235, ptr %NEXT_PC, align 4
  %2236 = load i32, ptr %EDI, align 4
  %2237 = load ptr, ptr %MEMORY, align 4
  store i32 %2236, ptr %ECX, align 4
  store ptr %2237, ptr %MEMORY, align 4
  br label %2238

2238:                                             ; preds = %2233
  %2239 = load i32, ptr %NEXT_PC, align 4
  store i32 %2239, ptr %PC, align 4
  %2240 = add i32 %2239, 5
  store i32 %2240, ptr %NEXT_PC, align 4
  %2241 = load i32, ptr %NEXT_PC, align 4
  %2242 = add i32 %2241, 1058468
  %2243 = load i32, ptr %NEXT_PC, align 4
  %2244 = load ptr, ptr %MEMORY, align 4
  %2245 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2246 = load i32, ptr %2245, align 8
  %2247 = add i32 %2246, -4
  %2248 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2249 = load i32, ptr %2248, align 8
  %2250 = add i32 %2247, %2249
  %2251 = call noundef ptr @__remill_write_memory_32(ptr noundef %2244, i32 noundef %2250, i32 noundef %2243) #3
  store i32 %2247, ptr %2245, align 8
  %2252 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2242, ptr %2252, align 8
  store i32 %2242, ptr %NEXT_PC, align 4
  store i32 %2243, ptr %RETURN_PC, align 4
  store ptr %2251, ptr %MEMORY, align 4
  %2253 = load ptr, ptr %MEMORY, align 4
  %2254 = load i32, ptr %PC, align 4
  %2255 = call ptr @sub_a45a50(ptr %state, i32 %2254, ptr %2253)
  %2256 = load i32, ptr %RETURN_PC, align 4
  store i32 %2256, ptr %NEXT_PC, align 4
  br label %2257

2257:                                             ; preds = %2238
  %2258 = load i32, ptr %NEXT_PC, align 4
  store i32 %2258, ptr %PC, align 4
  %2259 = add i32 %2258, 5
  store i32 %2259, ptr %NEXT_PC, align 4
  %2260 = load i32, ptr %EBP, align 4
  %2261 = load i32, ptr %SSBASE, align 4
  %2262 = add i32 %2260, 24
  %2263 = add i32 %2262, %2261
  %2264 = load ptr, ptr %MEMORY, align 4
  %2265 = call float @__remill_read_memory_f32(ptr noundef %2264, i32 noundef %2263) #3
  store float %2265, ptr %XMM0, align 1
  %2266 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2266, align 1
  %2267 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2267, align 1
  %2268 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2268, align 1
  store ptr %2264, ptr %MEMORY, align 4
  br label %2269

2269:                                             ; preds = %2257
  %2270 = load i32, ptr %NEXT_PC, align 4
  store i32 %2270, ptr %PC, align 4
  %2271 = add i32 %2270, 2
  store i32 %2271, ptr %NEXT_PC, align 4
  %2272 = load i32, ptr %EDI, align 4
  %2273 = load ptr, ptr %MEMORY, align 4
  store i32 %2272, ptr %ECX, align 4
  store ptr %2273, ptr %MEMORY, align 4
  br label %2274

2274:                                             ; preds = %2269
  %2275 = load i32, ptr %NEXT_PC, align 4
  store i32 %2275, ptr %PC, align 4
  %2276 = add i32 %2275, 5
  store i32 %2276, ptr %NEXT_PC, align 4
  %2277 = load i32, ptr %EDI, align 4
  %2278 = load i32, ptr %DSBASE, align 4
  %2279 = add i32 %2277, 20
  %2280 = add i32 %2279, %2278
  %2281 = load ptr, ptr %MEMORY, align 4
  %2282 = load float, ptr %XMM0, align 1
  %2283 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2281, i32 noundef %2280, float noundef %2282) #3
  store ptr %2283, ptr %MEMORY, align 4
  br label %2284

2284:                                             ; preds = %2274
  %2285 = load i32, ptr %NEXT_PC, align 4
  store i32 %2285, ptr %PC, align 4
  %2286 = add i32 %2285, 5
  store i32 %2286, ptr %NEXT_PC, align 4
  %2287 = load i32, ptr %NEXT_PC, align 4
  %2288 = add i32 %2287, 1058707
  %2289 = load i32, ptr %NEXT_PC, align 4
  %2290 = load ptr, ptr %MEMORY, align 4
  %2291 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2292 = load i32, ptr %2291, align 8
  %2293 = add i32 %2292, -4
  %2294 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2295 = load i32, ptr %2294, align 8
  %2296 = add i32 %2293, %2295
  %2297 = call noundef ptr @__remill_write_memory_32(ptr noundef %2290, i32 noundef %2296, i32 noundef %2289) #3
  store i32 %2293, ptr %2291, align 8
  %2298 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2288, ptr %2298, align 8
  store i32 %2288, ptr %NEXT_PC, align 4
  store i32 %2289, ptr %RETURN_PC, align 4
  store ptr %2297, ptr %MEMORY, align 4
  %2299 = load ptr, ptr %MEMORY, align 4
  %2300 = load i32, ptr %PC, align 4
  %2301 = call ptr @sub_a45b50(ptr %state, i32 %2300, ptr %2299)
  %2302 = load i32, ptr %RETURN_PC, align 4
  store i32 %2302, ptr %NEXT_PC, align 4
  br label %2303

2303:                                             ; preds = %2284
  %2304 = load i32, ptr %NEXT_PC, align 4
  store i32 %2304, ptr %PC, align 4
  %2305 = add i32 %2304, 5
  store i32 %2305, ptr %NEXT_PC, align 4
  %2306 = load i32, ptr %EBX, align 4
  %2307 = load i32, ptr %DSBASE, align 4
  %2308 = add i32 %2306, 16
  %2309 = add i32 %2308, %2307
  %2310 = load ptr, ptr %MEMORY, align 4
  %2311 = call float @__remill_read_memory_f32(ptr noundef %2310, i32 noundef %2309) #3
  store float %2311, ptr %XMM1, align 1
  %2312 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %2312, align 1
  %2313 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %2313, align 1
  %2314 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %2314, align 1
  store ptr %2310, ptr %MEMORY, align 4
  br label %2315

2315:                                             ; preds = %2303
  %2316 = load i32, ptr %NEXT_PC, align 4
  store i32 %2316, ptr %PC, align 4
  %2317 = add i32 %2316, 3
  store i32 %2317, ptr %NEXT_PC, align 4
  %2318 = load ptr, ptr %MEMORY, align 4
  %2319 = load i32, ptr %XMM0, align 1
  %2320 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2321 = load i32, ptr %2320, align 1
  %2322 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2323 = load i32, ptr %2322, align 1
  %2324 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2325 = load i32, ptr %2324, align 1
  %2326 = load i32, ptr %XMM0, align 1
  %2327 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2328 = load i32, ptr %2327, align 1
  %2329 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2330 = load i32, ptr %2329, align 1
  %2331 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2332 = load i32, ptr %2331, align 1
  %2333 = xor i32 %2326, %2319
  %2334 = xor i32 %2328, %2321
  %2335 = xor i32 %2330, %2323
  %2336 = xor i32 %2332, %2325
  store i32 %2333, ptr %XMM0, align 1
  %2337 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 %2334, ptr %2337, align 1
  %2338 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 %2335, ptr %2338, align 1
  %2339 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 %2336, ptr %2339, align 1
  store ptr %2318, ptr %MEMORY, align 4
  br label %2340

2340:                                             ; preds = %2315
  %2341 = load i32, ptr %NEXT_PC, align 4
  store i32 %2341, ptr %PC, align 4
  %2342 = add i32 %2341, 3
  store i32 %2342, ptr %NEXT_PC, align 4
  %2343 = load ptr, ptr %MEMORY, align 4
  %2344 = load float, ptr %XMM1, align 1
  %2345 = load float, ptr %XMM0, align 1
  %2346 = fcmp uno float %2344, %2345
  br i1 %2346, label %2347, label %2359

2347:                                             ; preds = %2340
  %2348 = fadd float %2344, %2345
  %2349 = bitcast float %2348 to i32
  %2350 = and i32 %2349, 2143289344
  %2351 = icmp eq i32 %2350, 2139095040
  %2352 = and i32 %2349, 4194303
  %2353 = icmp ne i32 %2352, 0
  %2354 = and i1 %2351, %2353
  br i1 %2354, label %2355, label %2365

2355:                                             ; preds = %2347
  %2356 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2357 = load i32, ptr %2356, align 8
  %2358 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2357, ptr noundef %2343) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

2359:                                             ; preds = %2340
  %2360 = fcmp ogt float %2344, %2345
  br i1 %2360, label %2365, label %2361

2361:                                             ; preds = %2359
  %2362 = fcmp olt float %2344, %2345
  br i1 %2362, label %2365, label %2363

2363:                                             ; preds = %2361
  %2364 = fcmp oeq float %2344, %2345
  br i1 %2364, label %2365, label %2372

2365:                                             ; preds = %2363, %2361, %2359, %2347
  %2366 = phi i8 [ 1, %2347 ], [ 0, %2359 ], [ 0, %2361 ], [ 1, %2363 ]
  %2367 = phi i8 [ 1, %2347 ], [ 0, %2359 ], [ 0, %2361 ], [ 0, %2363 ]
  %2368 = phi i8 [ 1, %2347 ], [ 0, %2359 ], [ 1, %2361 ], [ 0, %2363 ]
  %2369 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2366, ptr %2369, align 1
  %2370 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2367, ptr %2370, align 1
  %2371 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2368, ptr %2371, align 1
  br label %2372

2372:                                             ; preds = %2365, %2363
  %2373 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2373, align 1
  %2374 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2374, align 1
  %2375 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2375, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit: ; preds = %2372, %2355
  %2376 = phi ptr [ %2358, %2355 ], [ %2343, %2372 ]
  store ptr %2376, ptr %MEMORY, align 4
  br label %2377

2377:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit
  %2378 = load i32, ptr %NEXT_PC, align 4
  store i32 %2378, ptr %PC, align 4
  %2379 = add i32 %2378, 2
  store i32 %2379, ptr %NEXT_PC, align 4
  %2380 = load i32, ptr %NEXT_PC, align 4
  %2381 = add i32 %2380, 6
  %2382 = load i32, ptr %NEXT_PC, align 4
  %2383 = load ptr, ptr %MEMORY, align 4
  %2384 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2385 = load i8, ptr %2384, align 1
  %2386 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2387 = load i8, ptr %2386, align 1
  %2388 = or i8 %2387, %2385
  %2389 = icmp eq i8 %2388, 0
  %2390 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %2389) #4
  %2391 = zext i1 %2390 to i8
  store i8 %2391, ptr %BRANCH_TAKEN, align 1
  %2392 = select i1 %2390, i32 %2381, i32 %2382
  store i32 %2392, ptr %NEXT_PC, align 4
  store ptr %2383, ptr %MEMORY, align 4
  %2393 = load i8, ptr %BRANCH_TAKEN, align 1
  %2394 = icmp eq i8 %2393, 1
  br i1 %2394, label %2395, label %2406

2395:                                             ; preds = %2377
  %2396 = load i32, ptr %NEXT_PC, align 4
  store i32 %2396, ptr %PC, align 4
  %2397 = add i32 %2396, 4
  store i32 %2397, ptr %NEXT_PC, align 4
  %2398 = load ptr, ptr %MEMORY, align 4
  %2399 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2400 = load float, ptr %2399, align 1
  %2401 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2402 = load float, ptr %2401, align 1
  %2403 = load float, ptr %XMM1, align 1
  store float %2403, ptr %XMM1, align 1
  %2404 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2400, ptr %2404, align 1
  %2405 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2402, ptr %2405, align 1
  store ptr %2398, ptr %MEMORY, align 4
  br label %2424

2406:                                             ; preds = %2377
  %2407 = load i32, ptr %NEXT_PC, align 4
  store i32 %2407, ptr %PC, align 4
  %2408 = add i32 %2407, 4
  store i32 %2408, ptr %NEXT_PC, align 4
  %2409 = load ptr, ptr %MEMORY, align 4
  %2410 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2411 = load float, ptr %2410, align 1
  %2412 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2413 = load float, ptr %2412, align 1
  %2414 = load float, ptr %XMM0, align 1
  store float %2414, ptr %XMM1, align 1
  %2415 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2411, ptr %2415, align 1
  %2416 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2413, ptr %2416, align 1
  store ptr %2409, ptr %MEMORY, align 4
  br label %2417

2417:                                             ; preds = %2406
  %2418 = load i32, ptr %NEXT_PC, align 4
  store i32 %2418, ptr %PC, align 4
  %2419 = add i32 %2418, 2
  store i32 %2419, ptr %NEXT_PC, align 4
  %2420 = load i32, ptr %NEXT_PC, align 4
  %2421 = add i32 %2420, 4
  %2422 = load ptr, ptr %MEMORY, align 4
  %2423 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2421, ptr %2423, align 8
  store i32 %2421, ptr %NEXT_PC, align 4
  store ptr %2422, ptr %MEMORY, align 4
  br label %2424

2424:                                             ; preds = %2417, %2395
  %2425 = load i32, ptr %NEXT_PC, align 4
  store i32 %2425, ptr %PC, align 4
  %2426 = add i32 %2425, 3
  store i32 %2426, ptr %NEXT_PC, align 4
  %2427 = load i32, ptr %EBP, align 4
  %2428 = add i32 %2427, 8
  %2429 = load ptr, ptr %MEMORY, align 4
  store i32 %2428, ptr %ECX, align 4
  store ptr %2429, ptr %MEMORY, align 4
  br label %2430

2430:                                             ; preds = %2424
  %2431 = load i32, ptr %NEXT_PC, align 4
  store i32 %2431, ptr %PC, align 4
  %2432 = add i32 %2431, 5
  store i32 %2432, ptr %NEXT_PC, align 4
  %2433 = load i32, ptr %DSBASE, align 4
  %2434 = add i32 13218196, %2433
  %2435 = load ptr, ptr %MEMORY, align 4
  %2436 = call noundef i32 @__remill_read_memory_32(ptr noundef %2435, i32 noundef %2434) #3
  store i32 %2436, ptr %EAX, align 4
  store ptr %2435, ptr %MEMORY, align 4
  br label %2437

2437:                                             ; preds = %2430
  %2438 = load i32, ptr %NEXT_PC, align 4
  store i32 %2438, ptr %PC, align 4
  %2439 = add i32 %2438, 7
  store i32 %2439, ptr %NEXT_PC, align 4
  %2440 = load i32, ptr %EBP, align 4
  %2441 = load i32, ptr %SSBASE, align 4
  %2442 = add i32 %2440, 8
  %2443 = add i32 %2442, %2441
  %2444 = load ptr, ptr %MEMORY, align 4
  %2445 = call noundef ptr @__remill_write_memory_32(ptr noundef %2444, i32 noundef %2443, i32 noundef 1065353216) #3
  store ptr %2445, ptr %MEMORY, align 4
  br label %2446

2446:                                             ; preds = %2437
  %2447 = load i32, ptr %NEXT_PC, align 4
  store i32 %2447, ptr %PC, align 4
  %2448 = add i32 %2447, 5
  store i32 %2448, ptr %NEXT_PC, align 4
  %2449 = load i32, ptr %EBP, align 4
  %2450 = load i32, ptr %SSBASE, align 4
  %2451 = add i32 %2449, 12
  %2452 = add i32 %2451, %2450
  %2453 = load ptr, ptr %MEMORY, align 4
  %2454 = load float, ptr %XMM1, align 1
  %2455 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2456 = load float, ptr %2455, align 1
  %2457 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2458 = load float, ptr %2457, align 1
  %2459 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2460 = load float, ptr %2459, align 1
  %2461 = call float @__remill_read_memory_f32(ptr noundef %2453, i32 noundef %2452) #3
  %2462 = add i32 %2452, 4
  %2463 = call float @__remill_read_memory_f32(ptr noundef %2453, i32 noundef %2462) #3
  %2464 = add i32 %2452, 8
  %2465 = call float @__remill_read_memory_f32(ptr noundef %2453, i32 noundef %2464) #3
  %2466 = add i32 %2452, 12
  %2467 = call float @__remill_read_memory_f32(ptr noundef %2453, i32 noundef %2466) #3
  %2468 = fmul float %2454, %2461
  store float %2468, ptr %XMM1, align 1
  %2469 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2456, ptr %2469, align 1
  %2470 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2458, ptr %2470, align 1
  %2471 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2460, ptr %2471, align 1
  store ptr %2453, ptr %MEMORY, align 4
  br label %2472

2472:                                             ; preds = %2446
  %2473 = load i32, ptr %NEXT_PC, align 4
  store i32 %2473, ptr %PC, align 4
  %2474 = add i32 %2473, 8
  store i32 %2474, ptr %NEXT_PC, align 4
  %2475 = load i32, ptr %DSBASE, align 4
  %2476 = add i32 12383812, %2475
  %2477 = load ptr, ptr %MEMORY, align 4
  %2478 = call float @__remill_read_memory_f32(ptr noundef %2477, i32 noundef %2476) #3
  store float %2478, ptr %XMM0, align 1
  %2479 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2479, align 1
  %2480 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2480, align 1
  %2481 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2481, align 1
  store ptr %2477, ptr %MEMORY, align 4
  br label %2482

2482:                                             ; preds = %2472
  %2483 = load i32, ptr %NEXT_PC, align 4
  store i32 %2483, ptr %PC, align 4
  %2484 = add i32 %2483, 8
  store i32 %2484, ptr %NEXT_PC, align 4
  %2485 = load i32, ptr %EAX, align 4
  %2486 = load i32, ptr %DSBASE, align 4
  %2487 = add i32 %2485, 173608
  %2488 = add i32 %2487, %2486
  %2489 = load ptr, ptr %MEMORY, align 4
  %2490 = load float, ptr %XMM1, align 1
  %2491 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2492 = load float, ptr %2491, align 1
  %2493 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2494 = load float, ptr %2493, align 1
  %2495 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2496 = load float, ptr %2495, align 1
  %2497 = call float @__remill_read_memory_f32(ptr noundef %2489, i32 noundef %2488) #3
  %2498 = add i32 %2488, 4
  %2499 = call float @__remill_read_memory_f32(ptr noundef %2489, i32 noundef %2498) #3
  %2500 = add i32 %2488, 8
  %2501 = call float @__remill_read_memory_f32(ptr noundef %2489, i32 noundef %2500) #3
  %2502 = add i32 %2488, 12
  %2503 = call float @__remill_read_memory_f32(ptr noundef %2489, i32 noundef %2502) #3
  %2504 = fmul float %2490, %2497
  store float %2504, ptr %XMM1, align 1
  %2505 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2492, ptr %2505, align 1
  %2506 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2494, ptr %2506, align 1
  %2507 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2496, ptr %2507, align 1
  store ptr %2489, ptr %MEMORY, align 4
  br label %2508

2508:                                             ; preds = %2482
  %2509 = load i32, ptr %NEXT_PC, align 4
  store i32 %2509, ptr %PC, align 4
  %2510 = add i32 %2509, 3
  store i32 %2510, ptr %NEXT_PC, align 4
  %2511 = load i32, ptr %EBP, align 4
  %2512 = add i32 %2511, 12
  %2513 = load ptr, ptr %MEMORY, align 4
  store i32 %2512, ptr %EAX, align 4
  store ptr %2513, ptr %MEMORY, align 4
  br label %2514

2514:                                             ; preds = %2508
  %2515 = load i32, ptr %NEXT_PC, align 4
  store i32 %2515, ptr %PC, align 4
  %2516 = add i32 %2515, 3
  store i32 %2516, ptr %NEXT_PC, align 4
  %2517 = load ptr, ptr %MEMORY, align 4
  %2518 = load float, ptr %XMM0, align 1
  %2519 = load float, ptr %XMM1, align 1
  %2520 = fcmp uno float %2518, %2519
  br i1 %2520, label %2521, label %2533

2521:                                             ; preds = %2514
  %2522 = fadd float %2518, %2519
  %2523 = bitcast float %2522 to i32
  %2524 = and i32 %2523, 2143289344
  %2525 = icmp eq i32 %2524, 2139095040
  %2526 = and i32 %2523, 4194303
  %2527 = icmp ne i32 %2526, 0
  %2528 = and i1 %2525, %2527
  br i1 %2528, label %2529, label %2539

2529:                                             ; preds = %2521
  %2530 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2531 = load i32, ptr %2530, align 8
  %2532 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2531, ptr noundef %2517) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit2

2533:                                             ; preds = %2514
  %2534 = fcmp ogt float %2518, %2519
  br i1 %2534, label %2539, label %2535

2535:                                             ; preds = %2533
  %2536 = fcmp olt float %2518, %2519
  br i1 %2536, label %2539, label %2537

2537:                                             ; preds = %2535
  %2538 = fcmp oeq float %2518, %2519
  br i1 %2538, label %2539, label %2546

2539:                                             ; preds = %2537, %2535, %2533, %2521
  %2540 = phi i8 [ 1, %2521 ], [ 0, %2533 ], [ 0, %2535 ], [ 1, %2537 ]
  %2541 = phi i8 [ 1, %2521 ], [ 0, %2533 ], [ 0, %2535 ], [ 0, %2537 ]
  %2542 = phi i8 [ 1, %2521 ], [ 0, %2533 ], [ 1, %2535 ], [ 0, %2537 ]
  %2543 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2540, ptr %2543, align 1
  %2544 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2541, ptr %2544, align 1
  %2545 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2542, ptr %2545, align 1
  br label %2546

2546:                                             ; preds = %2539, %2537
  %2547 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2547, align 1
  %2548 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2548, align 1
  %2549 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2549, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit2

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit2: ; preds = %2546, %2529
  %2550 = phi ptr [ %2532, %2529 ], [ %2517, %2546 ]
  store ptr %2550, ptr %MEMORY, align 4
  br label %2551

2551:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit2
  %2552 = load i32, ptr %NEXT_PC, align 4
  store i32 %2552, ptr %PC, align 4
  %2553 = add i32 %2552, 5
  store i32 %2553, ptr %NEXT_PC, align 4
  %2554 = load i32, ptr %EBP, align 4
  %2555 = load i32, ptr %SSBASE, align 4
  %2556 = add i32 %2554, 12
  %2557 = add i32 %2556, %2555
  %2558 = load ptr, ptr %MEMORY, align 4
  %2559 = load float, ptr %XMM1, align 1
  %2560 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2558, i32 noundef %2557, float noundef %2559) #3
  store ptr %2560, ptr %MEMORY, align 4
  br label %2561

2561:                                             ; preds = %2551
  %2562 = load i32, ptr %NEXT_PC, align 4
  store i32 %2562, ptr %PC, align 4
  %2563 = add i32 %2562, 3
  store i32 %2563, ptr %NEXT_PC, align 4
  %2564 = load i32, ptr %ECX, align 4
  %2565 = load ptr, ptr %MEMORY, align 4
  %2566 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2567 = load i8, ptr %2566, align 1
  %2568 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2569 = load i8, ptr %2568, align 1
  %2570 = or i8 %2569, %2567
  %2571 = icmp ne i8 %2570, 0
  %2572 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2571) #4
  %2573 = load i32, ptr %EAX, align 4
  %2574 = select i1 %2572, i32 %2564, i32 %2573
  store i32 %2574, ptr %EAX, align 4
  store ptr %2565, ptr %MEMORY, align 4
  br label %2575

2575:                                             ; preds = %2561
  %2576 = load i32, ptr %NEXT_PC, align 4
  store i32 %2576, ptr %PC, align 4
  %2577 = add i32 %2576, 2
  store i32 %2577, ptr %NEXT_PC, align 4
  %2578 = load i32, ptr %EDI, align 4
  %2579 = load ptr, ptr %MEMORY, align 4
  store i32 %2578, ptr %ECX, align 4
  store ptr %2579, ptr %MEMORY, align 4
  br label %2580

2580:                                             ; preds = %2575
  %2581 = load i32, ptr %NEXT_PC, align 4
  store i32 %2581, ptr %PC, align 4
  %2582 = add i32 %2581, 2
  store i32 %2582, ptr %NEXT_PC, align 4
  %2583 = load i32, ptr %EAX, align 4
  %2584 = load i32, ptr %DSBASE, align 4
  %2585 = add i32 %2583, %2584
  %2586 = load ptr, ptr %MEMORY, align 4
  %2587 = call noundef i32 @__remill_read_memory_32(ptr noundef %2586, i32 noundef %2585) #3
  store i32 %2587, ptr %EAX, align 4
  store ptr %2586, ptr %MEMORY, align 4
  br label %2588

2588:                                             ; preds = %2580
  %2589 = load i32, ptr %NEXT_PC, align 4
  store i32 %2589, ptr %PC, align 4
  %2590 = add i32 %2589, 3
  store i32 %2590, ptr %NEXT_PC, align 4
  %2591 = load i32, ptr %EDI, align 4
  %2592 = load i32, ptr %DSBASE, align 4
  %2593 = add i32 %2591, 12
  %2594 = add i32 %2593, %2592
  %2595 = load i32, ptr %EAX, align 4
  %2596 = load ptr, ptr %MEMORY, align 4
  %2597 = call noundef ptr @__remill_write_memory_32(ptr noundef %2596, i32 noundef %2594, i32 noundef %2595) #3
  store ptr %2597, ptr %MEMORY, align 4
  br label %2598

2598:                                             ; preds = %2588
  %2599 = load i32, ptr %NEXT_PC, align 4
  store i32 %2599, ptr %PC, align 4
  %2600 = add i32 %2599, 5
  store i32 %2600, ptr %NEXT_PC, align 4
  %2601 = load i32, ptr %NEXT_PC, align 4
  %2602 = add i32 %2601, 1058622
  %2603 = load i32, ptr %NEXT_PC, align 4
  %2604 = load ptr, ptr %MEMORY, align 4
  %2605 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2606 = load i32, ptr %2605, align 8
  %2607 = add i32 %2606, -4
  %2608 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2609 = load i32, ptr %2608, align 8
  %2610 = add i32 %2607, %2609
  %2611 = call noundef ptr @__remill_write_memory_32(ptr noundef %2604, i32 noundef %2610, i32 noundef %2603) #3
  store i32 %2607, ptr %2605, align 8
  %2612 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2602, ptr %2612, align 8
  store i32 %2602, ptr %NEXT_PC, align 4
  store i32 %2603, ptr %RETURN_PC, align 4
  store ptr %2611, ptr %MEMORY, align 4
  %2613 = load ptr, ptr %MEMORY, align 4
  %2614 = load i32, ptr %PC, align 4
  %2615 = call ptr @sub_a45b50(ptr %state, i32 %2614, ptr %2613)
  %2616 = load i32, ptr %RETURN_PC, align 4
  store i32 %2616, ptr %NEXT_PC, align 4
  br label %2617

2617:                                             ; preds = %2598
  %2618 = load i32, ptr %NEXT_PC, align 4
  store i32 %2618, ptr %PC, align 4
  %2619 = add i32 %2618, 3
  store i32 %2619, ptr %NEXT_PC, align 4
  %2620 = load i32, ptr %EDI, align 4
  %2621 = load i32, ptr %DSBASE, align 4
  %2622 = add i32 %2620, 4
  %2623 = add i32 %2622, %2621
  %2624 = load ptr, ptr %MEMORY, align 4
  %2625 = call noundef i32 @__remill_read_memory_32(ptr noundef %2624, i32 noundef %2623) #3
  store i32 %2625, ptr %ECX, align 4
  store ptr %2624, ptr %MEMORY, align 4
  br label %2626

2626:                                             ; preds = %2617
  %2627 = load i32, ptr %NEXT_PC, align 4
  store i32 %2627, ptr %PC, align 4
  %2628 = add i32 %2627, 2
  store i32 %2628, ptr %NEXT_PC, align 4
  %2629 = load i32, ptr %ECX, align 4
  %2630 = load i32, ptr %ECX, align 4
  %2631 = load ptr, ptr %MEMORY, align 4
  %2632 = and i32 %2630, %2629
  %2633 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2633, align 1
  %2634 = trunc i32 %2632 to i8
  %2635 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2634)
  %2636 = and i8 %2635, 1
  %2637 = xor i8 %2636, 1
  %2638 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2637, ptr %2638, align 1
  %2639 = icmp eq i32 %2632, 0
  %2640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2639, i32 noundef %2629, i32 noundef %2630, i32 noundef %2632) #3
  %2641 = zext i1 %2640 to i8
  %2642 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2641, ptr %2642, align 1
  %2643 = icmp slt i32 %2632, 0
  %2644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2643, i32 noundef %2629, i32 noundef %2630, i32 noundef %2632) #3
  %2645 = zext i1 %2644 to i8
  %2646 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2645, ptr %2646, align 1
  %2647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2647, align 1
  %2648 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2648, align 1
  %2649 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2649, ptr %2648, align 1
  store ptr %2631, ptr %MEMORY, align 4
  br label %2650

2650:                                             ; preds = %2626
  %2651 = load i32, ptr %NEXT_PC, align 4
  store i32 %2651, ptr %PC, align 4
  %2652 = add i32 %2651, 2
  store i32 %2652, ptr %NEXT_PC, align 4
  %2653 = load i32, ptr %NEXT_PC, align 4
  %2654 = add i32 %2653, 18
  %2655 = load i32, ptr %NEXT_PC, align 4
  %2656 = load ptr, ptr %MEMORY, align 4
  %2657 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2658 = load i8, ptr %2657, align 1
  %2659 = icmp ne i8 %2658, 0
  %2660 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2659) #4
  %2661 = zext i1 %2660 to i8
  store i8 %2661, ptr %BRANCH_TAKEN, align 1
  %2662 = select i1 %2660, i32 %2654, i32 %2655
  store i32 %2662, ptr %NEXT_PC, align 4
  store ptr %2656, ptr %MEMORY, align 4
  %2663 = load i8, ptr %BRANCH_TAKEN, align 1
  %2664 = icmp eq i8 %2663, 1
  br i1 %2664, label %2665, label %2677

2665:                                             ; preds = %2773, %2650
  %2666 = load i32, ptr %NEXT_PC, align 4
  store i32 %2666, ptr %PC, align 4
  %2667 = add i32 %2666, 5
  store i32 %2667, ptr %NEXT_PC, align 4
  %2668 = load i32, ptr %EBP, align 4
  %2669 = load i32, ptr %SSBASE, align 4
  %2670 = add i32 %2668, 28
  %2671 = add i32 %2670, %2669
  %2672 = load ptr, ptr %MEMORY, align 4
  %2673 = call float @__remill_read_memory_f32(ptr noundef %2672, i32 noundef %2671) #3
  store float %2673, ptr %XMM1, align 1
  %2674 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %2674, align 1
  %2675 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %2675, align 1
  %2676 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %2676, align 1
  store ptr %2672, ptr %MEMORY, align 4
  br label %2783

2677:                                             ; preds = %2650
  %2678 = load i32, ptr %NEXT_PC, align 4
  store i32 %2678, ptr %PC, align 4
  %2679 = add i32 %2678, 2
  store i32 %2679, ptr %NEXT_PC, align 4
  %2680 = load i32, ptr %ECX, align 4
  %2681 = load i32, ptr %DSBASE, align 4
  %2682 = add i32 %2680, %2681
  %2683 = load ptr, ptr %MEMORY, align 4
  %2684 = call noundef i32 @__remill_read_memory_32(ptr noundef %2683, i32 noundef %2682) #3
  store i32 %2684, ptr %EAX, align 4
  store ptr %2683, ptr %MEMORY, align 4
  br label %2685

2685:                                             ; preds = %2677
  %2686 = load i32, ptr %NEXT_PC, align 4
  store i32 %2686, ptr %PC, align 4
  %2687 = add i32 %2686, 2
  store i32 %2687, ptr %NEXT_PC, align 4
  %2688 = load ptr, ptr %MEMORY, align 4
  %2689 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2690 = load i32, ptr %2689, align 8
  %2691 = add i32 %2690, -4
  %2692 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2693 = load i32, ptr %2692, align 8
  %2694 = add i32 %2691, %2693
  %2695 = call noundef ptr @__remill_write_memory_32(ptr noundef %2688, i32 noundef %2694, i32 noundef 1) #3
  store i32 %2691, ptr %2689, align 8
  store ptr %2695, ptr %MEMORY, align 4
  br label %2696

2696:                                             ; preds = %2685
  %2697 = load i32, ptr %NEXT_PC, align 4
  store i32 %2697, ptr %PC, align 4
  %2698 = add i32 %2697, 3
  store i32 %2698, ptr %NEXT_PC, align 4
  %2699 = load i32, ptr %EAX, align 4
  %2700 = load i32, ptr %DSBASE, align 4
  %2701 = add i32 %2699, 24
  %2702 = add i32 %2701, %2700
  %2703 = load i32, ptr %NEXT_PC, align 4
  %2704 = load ptr, ptr %MEMORY, align 4
  %2705 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2706 = load i32, ptr %2705, align 8
  %2707 = add i32 %2706, -4
  %2708 = call noundef i32 @__remill_read_memory_32(ptr noundef %2704, i32 noundef %2702) #3
  %2709 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2710 = load i32, ptr %2709, align 8
  %2711 = add i32 %2710, %2707
  %2712 = call noundef ptr @__remill_write_memory_32(ptr noundef %2704, i32 noundef %2711, i32 noundef %2703) #3
  store i32 %2707, ptr %2705, align 8
  %2713 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2708, ptr %2713, align 8
  store i32 %2708, ptr %NEXT_PC, align 4
  store i32 %2703, ptr %RETURN_PC, align 4
  store ptr %2712, ptr %MEMORY, align 4
  %2714 = load ptr, ptr %MEMORY, align 4
  %2715 = load i32, ptr %PC, align 4
  %2716 = call ptr @__remill_function_call(ptr %state, i32 %2715, ptr %2714)
  br label %2717

2717:                                             ; preds = %2696
  %2718 = load i32, ptr %RETURN_PC, align 4
  store i32 %2718, ptr %NEXT_PC, align 4
  br label %2719

2719:                                             ; preds = %2717
  %2720 = load i32, ptr %NEXT_PC, align 4
  store i32 %2720, ptr %PC, align 4
  %2721 = add i32 %2720, 3
  store i32 %2721, ptr %NEXT_PC, align 4
  %2722 = load i32, ptr %EDI, align 4
  %2723 = load i32, ptr %DSBASE, align 4
  %2724 = add i32 %2722, %2723
  %2725 = load ptr, ptr %MEMORY, align 4
  %2726 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %2725, i32 noundef %2724) #3
  %2727 = zext i8 %2726 to i32
  store i32 %2727, ptr %EAX, align 4
  store ptr %2725, ptr %MEMORY, align 4
  br label %2728

2728:                                             ; preds = %2719
  %2729 = load i32, ptr %NEXT_PC, align 4
  store i32 %2729, ptr %PC, align 4
  %2730 = add i32 %2729, 4
  store i32 %2730, ptr %NEXT_PC, align 4
  %2731 = load i32, ptr %EAX, align 4
  %2732 = load ptr, ptr %MEMORY, align 4
  %2733 = or i32 2, %2731
  store i32 %2733, ptr %EAX, align 4
  %2734 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2735 = lshr i32 %2731, 1
  %2736 = trunc i32 %2735 to i8
  %2737 = and i8 %2736, 1
  store i8 %2737, ptr %2734, align 1
  %2738 = call zeroext i8 @__remill_undefined_8() #4
  %2739 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2738, ptr %2739, align 1
  %2740 = call zeroext i8 @__remill_undefined_8() #4
  %2741 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2740, ptr %2741, align 1
  %2742 = call zeroext i8 @__remill_undefined_8() #4
  %2743 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2742, ptr %2743, align 1
  %2744 = call zeroext i8 @__remill_undefined_8() #4
  %2745 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2744, ptr %2745, align 1
  %2746 = call zeroext i8 @__remill_undefined_8() #4
  %2747 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2746, ptr %2747, align 1
  store ptr %2732, ptr %MEMORY, align 4
  br label %2748

2748:                                             ; preds = %2728
  %2749 = load i32, ptr %NEXT_PC, align 4
  store i32 %2749, ptr %PC, align 4
  %2750 = add i32 %2749, 2
  store i32 %2750, ptr %NEXT_PC, align 4
  %2751 = load i8, ptr %AL, align 1
  %2752 = zext i8 %2751 to i32
  %2753 = load ptr, ptr %MEMORY, align 4
  %2754 = and i32 -5, %2752
  %2755 = trunc i32 %2754 to i8
  store i8 %2755, ptr %AL, align 1
  %2756 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2756, align 1
  %2757 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2755)
  %2758 = and i8 %2757, 1
  %2759 = xor i8 %2758, 1
  %2760 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2759, ptr %2760, align 1
  %2761 = and i32 %2754, 255
  %2762 = icmp eq i8 %2755, 0
  %2763 = and i32 %2752, 255
  %2764 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2762, i32 noundef %2763, i32 noundef 251, i32 noundef %2761) #3
  %2765 = zext i1 %2764 to i8
  %2766 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2765, ptr %2766, align 1
  %2767 = icmp slt i8 %2755, 0
  %2768 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2767, i32 noundef %2763, i32 noundef 251, i32 noundef %2761) #3
  %2769 = zext i1 %2768 to i8
  %2770 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2769, ptr %2770, align 1
  %2771 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2771, align 1
  %2772 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2772, align 1
  store ptr %2753, ptr %MEMORY, align 4
  br label %2773

2773:                                             ; preds = %2748
  %2774 = load i32, ptr %NEXT_PC, align 4
  store i32 %2774, ptr %PC, align 4
  %2775 = add i32 %2774, 2
  store i32 %2775, ptr %NEXT_PC, align 4
  %2776 = load i32, ptr %EDI, align 4
  %2777 = load i32, ptr %DSBASE, align 4
  %2778 = add i32 %2776, %2777
  %2779 = load i8, ptr %AL, align 1
  %2780 = zext i8 %2779 to i32
  %2781 = load ptr, ptr %MEMORY, align 4
  %2782 = call noundef ptr @__remill_write_memory_8(ptr noundef %2781, i32 noundef %2778, i8 noundef zeroext %2779) #3
  store ptr %2782, ptr %MEMORY, align 4
  br label %2665

2783:                                             ; preds = %2665
  %2784 = load i32, ptr %NEXT_PC, align 4
  store i32 %2784, ptr %PC, align 4
  %2785 = add i32 %2784, 2
  store i32 %2785, ptr %NEXT_PC, align 4
  %2786 = load i32, ptr %EDI, align 4
  %2787 = load ptr, ptr %MEMORY, align 4
  store i32 %2786, ptr %ECX, align 4
  store ptr %2787, ptr %MEMORY, align 4
  br label %2788

2788:                                             ; preds = %2783
  %2789 = load i32, ptr %NEXT_PC, align 4
  store i32 %2789, ptr %PC, align 4
  %2790 = add i32 %2789, 5
  store i32 %2790, ptr %NEXT_PC, align 4
  %2791 = load i32, ptr %NEXT_PC, align 4
  %2792 = add i32 %2791, 1058377
  %2793 = load i32, ptr %NEXT_PC, align 4
  %2794 = load ptr, ptr %MEMORY, align 4
  %2795 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2796 = load i32, ptr %2795, align 8
  %2797 = add i32 %2796, -4
  %2798 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2799 = load i32, ptr %2798, align 8
  %2800 = add i32 %2797, %2799
  %2801 = call noundef ptr @__remill_write_memory_32(ptr noundef %2794, i32 noundef %2800, i32 noundef %2793) #3
  store i32 %2797, ptr %2795, align 8
  %2802 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2792, ptr %2802, align 8
  store i32 %2792, ptr %NEXT_PC, align 4
  store i32 %2793, ptr %RETURN_PC, align 4
  store ptr %2801, ptr %MEMORY, align 4
  %2803 = load ptr, ptr %MEMORY, align 4
  %2804 = load i32, ptr %PC, align 4
  %2805 = call ptr @sub_a45a80(ptr %state, i32 %2804, ptr %2803)
  %2806 = load i32, ptr %RETURN_PC, align 4
  store i32 %2806, ptr %NEXT_PC, align 4
  br label %313

2807:                                             ; preds = %313
  %2808 = load i32, ptr %NEXT_PC, align 4
  store i32 %2808, ptr %PC, align 4
  %2809 = add i32 %2808, 7
  store i32 %2809, ptr %NEXT_PC, align 4
  %2810 = load i32, ptr %FSBASE, align 4
  %2811 = add i32 0, %2810
  %2812 = load i32, ptr %ECX, align 4
  %2813 = load ptr, ptr %MEMORY, align 4
  %2814 = call noundef ptr @__remill_write_memory_32(ptr noundef %2813, i32 noundef %2811, i32 noundef %2812) #3
  store ptr %2814, ptr %MEMORY, align 4
  br label %2815

2815:                                             ; preds = %2807
  %2816 = load i32, ptr %NEXT_PC, align 4
  store i32 %2816, ptr %PC, align 4
  %2817 = add i32 %2816, 1
  store i32 %2817, ptr %NEXT_PC, align 4
  %2818 = load ptr, ptr %MEMORY, align 4
  %2819 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2820 = load i32, ptr %2819, align 8
  %2821 = add i32 %2820, 4
  store i32 %2821, ptr %2819, align 8
  %2822 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2823 = load i32, ptr %2822, align 8
  %2824 = add i32 %2823, %2820
  %2825 = call noundef i32 @__remill_read_memory_32(ptr noundef %2818, i32 noundef %2824) #3
  store i32 %2825, ptr %ECX, align 4
  store ptr %2818, ptr %MEMORY, align 4
  br label %2826

2826:                                             ; preds = %2815
  %2827 = load i32, ptr %NEXT_PC, align 4
  store i32 %2827, ptr %PC, align 4
  %2828 = add i32 %2827, 1
  store i32 %2828, ptr %NEXT_PC, align 4
  %2829 = load ptr, ptr %MEMORY, align 4
  %2830 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2831 = load i32, ptr %2830, align 8
  %2832 = add i32 %2831, 4
  store i32 %2832, ptr %2830, align 8
  %2833 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2834 = load i32, ptr %2833, align 8
  %2835 = add i32 %2834, %2831
  %2836 = call noundef i32 @__remill_read_memory_32(ptr noundef %2829, i32 noundef %2835) #3
  store i32 %2836, ptr %EDI, align 4
  store ptr %2829, ptr %MEMORY, align 4
  br label %2837

2837:                                             ; preds = %2826
  %2838 = load i32, ptr %NEXT_PC, align 4
  store i32 %2838, ptr %PC, align 4
  %2839 = add i32 %2838, 1
  store i32 %2839, ptr %NEXT_PC, align 4
  %2840 = load ptr, ptr %MEMORY, align 4
  %2841 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2842 = load i32, ptr %2841, align 8
  %2843 = add i32 %2842, 4
  store i32 %2843, ptr %2841, align 8
  %2844 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2845 = load i32, ptr %2844, align 8
  %2846 = add i32 %2845, %2842
  %2847 = call noundef i32 @__remill_read_memory_32(ptr noundef %2840, i32 noundef %2846) #3
  store i32 %2847, ptr %ESI, align 4
  store ptr %2840, ptr %MEMORY, align 4
  br label %2848

2848:                                             ; preds = %2837
  %2849 = load i32, ptr %NEXT_PC, align 4
  store i32 %2849, ptr %PC, align 4
  %2850 = add i32 %2849, 1
  store i32 %2850, ptr %NEXT_PC, align 4
  %2851 = load ptr, ptr %MEMORY, align 4
  %2852 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2853 = load i32, ptr %2852, align 8
  %2854 = add i32 %2853, 4
  store i32 %2854, ptr %2852, align 8
  %2855 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2856 = load i32, ptr %2855, align 8
  %2857 = add i32 %2856, %2853
  %2858 = call noundef i32 @__remill_read_memory_32(ptr noundef %2851, i32 noundef %2857) #3
  store i32 %2858, ptr %EBX, align 4
  store ptr %2851, ptr %MEMORY, align 4
  br label %2859

2859:                                             ; preds = %2848
  %2860 = load i32, ptr %NEXT_PC, align 4
  store i32 %2860, ptr %PC, align 4
  %2861 = add i32 %2860, 2
  store i32 %2861, ptr %NEXT_PC, align 4
  %2862 = load i32, ptr %EBP, align 4
  %2863 = load ptr, ptr %MEMORY, align 4
  store i32 %2862, ptr %ESP, align 4
  store ptr %2863, ptr %MEMORY, align 4
  br label %2864

2864:                                             ; preds = %2859
  %2865 = load i32, ptr %NEXT_PC, align 4
  store i32 %2865, ptr %PC, align 4
  %2866 = add i32 %2865, 1
  store i32 %2866, ptr %NEXT_PC, align 4
  %2867 = load ptr, ptr %MEMORY, align 4
  %2868 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2869 = load i32, ptr %2868, align 8
  %2870 = add i32 %2869, 4
  store i32 %2870, ptr %2868, align 8
  %2871 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2872 = load i32, ptr %2871, align 8
  %2873 = add i32 %2872, %2869
  %2874 = call noundef i32 @__remill_read_memory_32(ptr noundef %2867, i32 noundef %2873) #3
  store i32 %2874, ptr %EBP, align 4
  store ptr %2867, ptr %MEMORY, align 4
  br label %2875

2875:                                             ; preds = %2864
  %2876 = load i32, ptr %NEXT_PC, align 4
  store i32 %2876, ptr %PC, align 4
  %2877 = add i32 %2876, 3
  store i32 %2877, ptr %NEXT_PC, align 4
  %2878 = load ptr, ptr %MEMORY, align 4
  %2879 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2880 = load i32, ptr %2879, align 8
  %2881 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2882 = load i32, ptr %2881, align 8
  %2883 = add i32 %2882, %2880
  %2884 = call noundef i32 @__remill_read_memory_32(ptr noundef %2878, i32 noundef %2883) #3
  %2885 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2884, ptr %2885, align 8
  store i32 %2884, ptr %NEXT_PC, align 4
  %2886 = load i32, ptr %2879, align 8
  %2887 = add i32 28, %2886
  store i32 %2887, ptr %2879, align 8
  store ptr %2878, ptr %MEMORY, align 4
  %2888 = load i32, ptr %NEXT_PC, align 4
  store i32 %2888, ptr %PC, align 4
  %2889 = load ptr, ptr %MEMORY, align 4
  %2890 = load i32, ptr %PC, align 4
  %2891 = tail call ptr @__remill_function_return(ptr %state, i32 %2890, ptr %2889)
  ret ptr %2891

2892:                                             ; preds = %256
  %2893 = load i32, ptr %NEXT_PC, align 4
  store i32 %2893, ptr %PC, align 4
  %2894 = add i32 %2893, 5
  store i32 %2894, ptr %NEXT_PC, align 4
  %2895 = load i32, ptr %NEXT_PC, align 4
  %2896 = add i32 %2895, 1887515
  %2897 = load i32, ptr %NEXT_PC, align 4
  %2898 = load ptr, ptr %MEMORY, align 4
  %2899 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2900 = load i32, ptr %2899, align 8
  %2901 = add i32 %2900, -4
  %2902 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2903 = load i32, ptr %2902, align 8
  %2904 = add i32 %2901, %2903
  %2905 = call noundef ptr @__remill_write_memory_32(ptr noundef %2898, i32 noundef %2904, i32 noundef %2897) #3
  store i32 %2901, ptr %2899, align 8
  %2906 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2896, ptr %2906, align 8
  store i32 %2896, ptr %NEXT_PC, align 4
  store i32 %2897, ptr %RETURN_PC, align 4
  store ptr %2905, ptr %MEMORY, align 4
  %2907 = load ptr, ptr %MEMORY, align 4
  %2908 = load i32, ptr %PC, align 4
  %2909 = call ptr @sub_b10170(ptr %state, i32 %2908, ptr %2907)
  %2910 = load i32, ptr %RETURN_PC, align 4
  store i32 %2910, ptr %NEXT_PC, align 4
  br label %2911

2911:                                             ; preds = %2892
  %2912 = load i32, ptr %NEXT_PC, align 4
  store i32 %2912, ptr %PC, align 4
  %2913 = add i32 %2912, 3
  store i32 %2913, ptr %NEXT_PC, align 4
  %2914 = load i32, ptr %ESP, align 4
  %2915 = load ptr, ptr %MEMORY, align 4
  %2916 = add i32 4, %2914
  store i32 %2916, ptr %ESP, align 4
  %2917 = icmp ult i32 %2916, %2914
  %2918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2917, i32 noundef %2914, i32 noundef 4, i32 noundef %2916) #3
  %2919 = zext i1 %2918 to i8
  %2920 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2919, ptr %2920, align 1
  %2921 = trunc i32 %2916 to i8
  %2922 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2921)
  %2923 = and i8 %2922, 1
  %2924 = xor i8 %2923, 1
  %2925 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2924, ptr %2925, align 1
  %2926 = xor i32 %2916, %2914
  %2927 = xor i32 %2926, 4
  %2928 = trunc i32 %2927 to i8
  %2929 = lshr i8 %2928, 4
  %2930 = and i8 %2929, 1
  %2931 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2930, ptr %2931, align 1
  %2932 = icmp eq i32 %2916, 0
  %2933 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2932, i32 noundef %2914, i32 noundef 4, i32 noundef %2916) #3
  %2934 = zext i1 %2933 to i8
  %2935 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2934, ptr %2935, align 1
  %2936 = icmp slt i32 %2916, 0
  %2937 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2936, i32 noundef %2914, i32 noundef 4, i32 noundef %2916) #3
  %2938 = zext i1 %2937 to i8
  %2939 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2938, ptr %2939, align 1
  %2940 = lshr i32 %2926, 31
  %2941 = xor i32 %2916, 4
  %2942 = lshr i32 %2941, 31
  %2943 = add nuw nsw i32 %2940, %2942
  %2944 = icmp eq i32 %2943, 2
  %2945 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2944, i32 noundef %2914, i32 noundef 4, i32 noundef %2916) #3
  %2946 = zext i1 %2945 to i8
  %2947 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2946, ptr %2947, align 1
  store ptr %2915, ptr %MEMORY, align 4
  br label %2948

2948:                                             ; preds = %2911
  %2949 = load i32, ptr %NEXT_PC, align 4
  store i32 %2949, ptr %PC, align 4
  %2950 = add i32 %2949, 7
  store i32 %2950, ptr %NEXT_PC, align 4
  %2951 = load i32, ptr %DSBASE, align 4
  %2952 = add i32 13345088, %2951
  %2953 = load ptr, ptr %MEMORY, align 4
  %2954 = call noundef i32 @__remill_read_memory_32(ptr noundef %2953, i32 noundef %2952) #3
  %2955 = sub i32 %2954, -1
  %2956 = icmp ult i32 %2954, -1
  %2957 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2956, i32 noundef %2954, i32 noundef -1, i32 noundef %2955) #3
  %2958 = zext i1 %2957 to i8
  %2959 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2958, ptr %2959, align 1
  %2960 = trunc i32 %2955 to i8
  %2961 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2960)
  %2962 = and i8 %2961, 1
  %2963 = xor i8 %2962, 1
  %2964 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2963, ptr %2964, align 1
  %2965 = xor i32 %2955, %2954
  %2966 = xor i32 %2965, -1
  %2967 = trunc i32 %2966 to i8
  %2968 = lshr i8 %2967, 4
  %2969 = and i8 %2968, 1
  %2970 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2969, ptr %2970, align 1
  %2971 = icmp eq i32 %2954, -1
  %2972 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2971, i32 noundef %2954, i32 noundef -1, i32 noundef %2955) #3
  %2973 = zext i1 %2972 to i8
  %2974 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2973, ptr %2974, align 1
  %2975 = icmp slt i32 %2955, 0
  %2976 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2975, i32 noundef %2954, i32 noundef -1, i32 noundef %2955) #3
  %2977 = zext i1 %2976 to i8
  %2978 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2977, ptr %2978, align 1
  %2979 = xor i32 %2954, -1
  %2980 = lshr i32 %2979, 31
  %2981 = lshr i32 %2965, 31
  %2982 = add nuw nsw i32 %2981, %2980
  %2983 = icmp eq i32 %2982, 2
  %2984 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2983, i32 noundef %2954, i32 noundef -1, i32 noundef %2955) #3
  %2985 = zext i1 %2984 to i8
  %2986 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2985, ptr %2986, align 1
  store ptr %2953, ptr %MEMORY, align 4
  br label %2987

2987:                                             ; preds = %2948
  %2988 = load i32, ptr %NEXT_PC, align 4
  store i32 %2988, ptr %PC, align 4
  %2989 = add i32 %2988, 6
  store i32 %2989, ptr %NEXT_PC, align 4
  %2990 = load i32, ptr %NEXT_PC, align 4
  %2991 = sub i32 %2990, 532
  %2992 = load i32, ptr %NEXT_PC, align 4
  %2993 = load ptr, ptr %MEMORY, align 4
  %2994 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2995 = load i8, ptr %2994, align 1
  %2996 = icmp eq i8 %2995, 0
  %2997 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2996) #4
  %2998 = zext i1 %2997 to i8
  store i8 %2998, ptr %BRANCH_TAKEN, align 1
  %2999 = select i1 %2997, i32 %2991, i32 %2992
  store i32 %2999, ptr %NEXT_PC, align 4
  store ptr %2993, ptr %MEMORY, align 4
  %3000 = load i8, ptr %BRANCH_TAKEN, align 1
  %3001 = icmp eq i8 %3000, 1
  br i1 %3001, label %267, label %3002

3002:                                             ; preds = %2987
  %3003 = load i32, ptr %NEXT_PC, align 4
  store i32 %3003, ptr %PC, align 4
  %3004 = add i32 %3003, 8
  store i32 %3004, ptr %NEXT_PC, align 4
  %3005 = load i32, ptr %DSBASE, align 4
  %3006 = add i32 11796616, %3005
  %3007 = load ptr, ptr %MEMORY, align 4
  %3008 = call i64 @__remill_read_memory_64(ptr noundef %3007, i32 noundef %3006) #3
  store i64 %3008, ptr %XMM0, align 1
  %3009 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i64 0, ptr %3009, align 1
  store ptr %3007, ptr %MEMORY, align 4
  br label %3010

3010:                                             ; preds = %3002
  %3011 = load i32, ptr %NEXT_PC, align 4
  store i32 %3011, ptr %PC, align 4
  %3012 = add i32 %3011, 5
  store i32 %3012, ptr %NEXT_PC, align 4
  %3013 = load i32, ptr %DSBASE, align 4
  %3014 = add i32 11796624, %3013
  %3015 = load ptr, ptr %MEMORY, align 4
  %3016 = call noundef i32 @__remill_read_memory_32(ptr noundef %3015, i32 noundef %3014) #3
  store i32 %3016, ptr %EAX, align 4
  store ptr %3015, ptr %MEMORY, align 4
  br label %3017

3017:                                             ; preds = %3010
  %3018 = load i32, ptr %NEXT_PC, align 4
  store i32 %3018, ptr %PC, align 4
  %3019 = add i32 %3018, 5
  store i32 %3019, ptr %NEXT_PC, align 4
  %3020 = load ptr, ptr %MEMORY, align 4
  %3021 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3022 = load i32, ptr %3021, align 8
  %3023 = add i32 %3022, -4
  %3024 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3025 = load i32, ptr %3024, align 8
  %3026 = add i32 %3023, %3025
  %3027 = call noundef ptr @__remill_write_memory_32(ptr noundef %3020, i32 noundef %3026, i32 noundef 11769296) #3
  store i32 %3023, ptr %3021, align 8
  store ptr %3027, ptr %MEMORY, align 4
  br label %3028

3028:                                             ; preds = %3017
  %3029 = load i32, ptr %NEXT_PC, align 4
  store i32 %3029, ptr %PC, align 4
  %3030 = add i32 %3029, 8
  store i32 %3030, ptr %NEXT_PC, align 4
  %3031 = load i32, ptr %DSBASE, align 4
  %3032 = add i32 13131620, %3031
  %3033 = load ptr, ptr %MEMORY, align 4
  %3034 = load i64, ptr %XMM0, align 1
  %3035 = call noundef ptr @__remill_write_memory_64(ptr noundef %3033, i32 noundef %3032, i64 noundef %3034) #3
  store ptr %3035, ptr %MEMORY, align 4
  br label %3036

3036:                                             ; preds = %3028
  %3037 = load i32, ptr %NEXT_PC, align 4
  store i32 %3037, ptr %PC, align 4
  %3038 = add i32 %3037, 5
  store i32 %3038, ptr %NEXT_PC, align 4
  %3039 = load i32, ptr %DSBASE, align 4
  %3040 = add i32 13131628, %3039
  %3041 = load i32, ptr %EAX, align 4
  %3042 = load ptr, ptr %MEMORY, align 4
  %3043 = call noundef ptr @__remill_write_memory_32(ptr noundef %3042, i32 noundef %3040, i32 noundef %3041) #3
  store ptr %3043, ptr %MEMORY, align 4
  br label %3044

3044:                                             ; preds = %3036
  %3045 = load i32, ptr %NEXT_PC, align 4
  store i32 %3045, ptr %PC, align 4
  %3046 = add i32 %3045, 5
  store i32 %3046, ptr %NEXT_PC, align 4
  %3047 = load i32, ptr %NEXT_PC, align 4
  %3048 = add i32 %3047, 1888249
  %3049 = load i32, ptr %NEXT_PC, align 4
  %3050 = load ptr, ptr %MEMORY, align 4
  %3051 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3052 = load i32, ptr %3051, align 8
  %3053 = add i32 %3052, -4
  %3054 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3055 = load i32, ptr %3054, align 8
  %3056 = add i32 %3053, %3055
  %3057 = call noundef ptr @__remill_write_memory_32(ptr noundef %3050, i32 noundef %3056, i32 noundef %3049) #3
  store i32 %3053, ptr %3051, align 8
  %3058 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3048, ptr %3058, align 8
  store i32 %3048, ptr %NEXT_PC, align 4
  store i32 %3049, ptr %RETURN_PC, align 4
  store ptr %3057, ptr %MEMORY, align 4
  %3059 = load ptr, ptr %MEMORY, align 4
  %3060 = load i32, ptr %PC, align 4
  %3061 = call ptr @sub_b10482(ptr %state, i32 %3060, ptr %3059)
  %3062 = load i32, ptr %RETURN_PC, align 4
  store i32 %3062, ptr %NEXT_PC, align 4
  br label %3063

3063:                                             ; preds = %3044
  %3064 = load i32, ptr %NEXT_PC, align 4
  store i32 %3064, ptr %PC, align 4
  %3065 = add i32 %3064, 3
  store i32 %3065, ptr %NEXT_PC, align 4
  %3066 = load i32, ptr %ESP, align 4
  %3067 = load ptr, ptr %MEMORY, align 4
  %3068 = add i32 4, %3066
  store i32 %3068, ptr %ESP, align 4
  %3069 = icmp ult i32 %3068, %3066
  %3070 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3069, i32 noundef %3066, i32 noundef 4, i32 noundef %3068) #3
  %3071 = zext i1 %3070 to i8
  %3072 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3071, ptr %3072, align 1
  %3073 = trunc i32 %3068 to i8
  %3074 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3073)
  %3075 = and i8 %3074, 1
  %3076 = xor i8 %3075, 1
  %3077 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3076, ptr %3077, align 1
  %3078 = xor i32 %3068, %3066
  %3079 = xor i32 %3078, 4
  %3080 = trunc i32 %3079 to i8
  %3081 = lshr i8 %3080, 4
  %3082 = and i8 %3081, 1
  %3083 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3082, ptr %3083, align 1
  %3084 = icmp eq i32 %3068, 0
  %3085 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3084, i32 noundef %3066, i32 noundef 4, i32 noundef %3068) #3
  %3086 = zext i1 %3085 to i8
  %3087 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3086, ptr %3087, align 1
  %3088 = icmp slt i32 %3068, 0
  %3089 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3088, i32 noundef %3066, i32 noundef 4, i32 noundef %3068) #3
  %3090 = zext i1 %3089 to i8
  %3091 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3090, ptr %3091, align 1
  %3092 = lshr i32 %3078, 31
  %3093 = xor i32 %3068, 4
  %3094 = lshr i32 %3093, 31
  %3095 = add nuw nsw i32 %3092, %3094
  %3096 = icmp eq i32 %3095, 2
  %3097 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3096, i32 noundef %3066, i32 noundef 4, i32 noundef %3068) #3
  %3098 = zext i1 %3097 to i8
  %3099 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3098, ptr %3099, align 1
  store ptr %3067, ptr %MEMORY, align 4
  br label %3100

3100:                                             ; preds = %3063
  %3101 = load i32, ptr %NEXT_PC, align 4
  store i32 %3101, ptr %PC, align 4
  %3102 = add i32 %3101, 7
  store i32 %3102, ptr %NEXT_PC, align 4
  %3103 = load i32, ptr %EBP, align 4
  %3104 = load i32, ptr %SSBASE, align 4
  %3105 = sub i32 %3103, 4
  %3106 = add i32 %3105, %3104
  %3107 = load ptr, ptr %MEMORY, align 4
  %3108 = call noundef ptr @__remill_write_memory_32(ptr noundef %3107, i32 noundef %3106, i32 noundef -1) #3
  store ptr %3108, ptr %MEMORY, align 4
  br label %3109

3109:                                             ; preds = %3100
  %3110 = load i32, ptr %NEXT_PC, align 4
  store i32 %3110, ptr %PC, align 4
  %3111 = add i32 %3110, 5
  store i32 %3111, ptr %NEXT_PC, align 4
  %3112 = load ptr, ptr %MEMORY, align 4
  %3113 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3114 = load i32, ptr %3113, align 8
  %3115 = add i32 %3114, -4
  %3116 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3117 = load i32, ptr %3116, align 8
  %3118 = add i32 %3115, %3117
  %3119 = call noundef ptr @__remill_write_memory_32(ptr noundef %3112, i32 noundef %3118, i32 noundef 13345088) #3
  store i32 %3115, ptr %3113, align 8
  store ptr %3119, ptr %MEMORY, align 4
  br label %3120

3120:                                             ; preds = %3109
  %3121 = load i32, ptr %NEXT_PC, align 4
  store i32 %3121, ptr %PC, align 4
  %3122 = add i32 %3121, 5
  store i32 %3122, ptr %NEXT_PC, align 4
  %3123 = load i32, ptr %NEXT_PC, align 4
  %3124 = add i32 %3123, 1887369
  %3125 = load i32, ptr %NEXT_PC, align 4
  %3126 = load ptr, ptr %MEMORY, align 4
  %3127 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3128 = load i32, ptr %3127, align 8
  %3129 = add i32 %3128, -4
  %3130 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3131 = load i32, ptr %3130, align 8
  %3132 = add i32 %3129, %3131
  %3133 = call noundef ptr @__remill_write_memory_32(ptr noundef %3126, i32 noundef %3132, i32 noundef %3125) #3
  store i32 %3129, ptr %3127, align 8
  %3134 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3124, ptr %3134, align 8
  store i32 %3124, ptr %NEXT_PC, align 4
  store i32 %3125, ptr %RETURN_PC, align 4
  store ptr %3133, ptr %MEMORY, align 4
  %3135 = load ptr, ptr %MEMORY, align 4
  %3136 = load i32, ptr %PC, align 4
  %3137 = call ptr @sub_b10126(ptr %state, i32 %3136, ptr %3135)
  %3138 = load i32, ptr %RETURN_PC, align 4
  store i32 %3138, ptr %NEXT_PC, align 4
  br label %3139

3139:                                             ; preds = %3120
  %3140 = load i32, ptr %NEXT_PC, align 4
  store i32 %3140, ptr %PC, align 4
  %3141 = add i32 %3140, 3
  store i32 %3141, ptr %NEXT_PC, align 4
  %3142 = load i32, ptr %ESP, align 4
  %3143 = load ptr, ptr %MEMORY, align 4
  %3144 = add i32 4, %3142
  store i32 %3144, ptr %ESP, align 4
  %3145 = icmp ult i32 %3144, %3142
  %3146 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3145, i32 noundef %3142, i32 noundef 4, i32 noundef %3144) #3
  %3147 = zext i1 %3146 to i8
  %3148 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3147, ptr %3148, align 1
  %3149 = trunc i32 %3144 to i8
  %3150 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3149)
  %3151 = and i8 %3150, 1
  %3152 = xor i8 %3151, 1
  %3153 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3152, ptr %3153, align 1
  %3154 = xor i32 %3144, %3142
  %3155 = xor i32 %3154, 4
  %3156 = trunc i32 %3155 to i8
  %3157 = lshr i8 %3156, 4
  %3158 = and i8 %3157, 1
  %3159 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3158, ptr %3159, align 1
  %3160 = icmp eq i32 %3144, 0
  %3161 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3160, i32 noundef %3142, i32 noundef 4, i32 noundef %3144) #3
  %3162 = zext i1 %3161 to i8
  %3163 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3162, ptr %3163, align 1
  %3164 = icmp slt i32 %3144, 0
  %3165 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3164, i32 noundef %3142, i32 noundef 4, i32 noundef %3144) #3
  %3166 = zext i1 %3165 to i8
  %3167 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3166, ptr %3167, align 1
  %3168 = lshr i32 %3154, 31
  %3169 = xor i32 %3144, 4
  %3170 = lshr i32 %3169, 31
  %3171 = add nuw nsw i32 %3168, %3170
  %3172 = icmp eq i32 %3171, 2
  %3173 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3172, i32 noundef %3142, i32 noundef 4, i32 noundef %3144) #3
  %3174 = zext i1 %3173 to i8
  %3175 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3174, ptr %3175, align 1
  store ptr %3143, ptr %MEMORY, align 4
  br label %3176

3176:                                             ; preds = %3139
  %3177 = load i32, ptr %NEXT_PC, align 4
  store i32 %3177, ptr %PC, align 4
  %3178 = add i32 %3177, 5
  store i32 %3178, ptr %NEXT_PC, align 4
  %3179 = load i32, ptr %NEXT_PC, align 4
  %3180 = sub i32 %3179, 596
  %3181 = load ptr, ptr %MEMORY, align 4
  %3182 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3180, ptr %3182, align 8
  store i32 %3180, ptr %NEXT_PC, align 4
  store ptr %3181, ptr %MEMORY, align 4
  br label %267
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sgt(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_942480(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_async_hyper_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_a45930(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_a45960(ptr noalias, i32, ptr noalias)

declare ptr @sub_a45a50(ptr noalias, i32, ptr noalias)

declare ptr @sub_a45b50(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

declare ptr @sub_a45a80(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10170(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i64 @__remill_read_memory_64(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_64(ptr noundef, i32 noundef, i64 noundef) #0

declare ptr @sub_b10482(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10126(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
