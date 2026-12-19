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

define ptr @sub_40d2c0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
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
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11607077) #3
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
  %61 = add i32 %60, 3
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %ESP, align 4
  %63 = load ptr, ptr %MEMORY, align 4
  %64 = sub i32 %62, 48
  store i32 %64, ptr %ESP, align 4
  %65 = icmp ult i32 %62, 48
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %65, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %67, ptr %68, align 1
  %69 = trunc i32 %64 to i8
  %70 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %69)
  %71 = and i8 %70, 1
  %72 = xor i8 %71, 1
  %73 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %72, ptr %73, align 1
  %74 = xor i32 %64, %62
  %75 = xor i32 %74, 48
  %76 = trunc i32 %75 to i8
  %77 = lshr i8 %76, 4
  %78 = and i8 %77, 1
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %78, ptr %79, align 1
  %80 = icmp eq i32 %62, 48
  %81 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %80, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %82 = zext i1 %81 to i8
  %83 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %82, ptr %83, align 1
  %84 = icmp slt i32 %64, 0
  %85 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %84, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %86 = zext i1 %85 to i8
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %86, ptr %87, align 1
  %88 = xor i32 48, %62
  %89 = lshr i32 %88, 31
  %90 = lshr i32 %74, 31
  %91 = add nuw nsw i32 %90, %89
  %92 = icmp eq i32 %91, 2
  %93 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %92, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %94 = zext i1 %93 to i8
  %95 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %94, ptr %95, align 1
  store ptr %63, ptr %MEMORY, align 4
  br label %96

96:                                               ; preds = %59
  %97 = load i32, ptr %NEXT_PC, align 4
  store i32 %97, ptr %PC, align 4
  %98 = add i32 %97, 1
  store i32 %98, ptr %NEXT_PC, align 4
  %99 = load i32, ptr %EBX, align 4
  %100 = load ptr, ptr %MEMORY, align 4
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %102 = load i32, ptr %101, align 8
  %103 = add i32 %102, -4
  %104 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %105 = load i32, ptr %104, align 8
  %106 = add i32 %103, %105
  %107 = call noundef ptr @__remill_write_memory_32(ptr noundef %100, i32 noundef %106, i32 noundef %99) #3
  store i32 %103, ptr %101, align 8
  store ptr %107, ptr %MEMORY, align 4
  br label %108

108:                                              ; preds = %96
  %109 = load i32, ptr %NEXT_PC, align 4
  store i32 %109, ptr %PC, align 4
  %110 = add i32 %109, 1
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %ESI, align 4
  %112 = load ptr, ptr %MEMORY, align 4
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %114 = load i32, ptr %113, align 8
  %115 = add i32 %114, -4
  %116 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %117 = load i32, ptr %116, align 8
  %118 = add i32 %115, %117
  %119 = call noundef ptr @__remill_write_memory_32(ptr noundef %112, i32 noundef %118, i32 noundef %111) #3
  store i32 %115, ptr %113, align 8
  store ptr %119, ptr %MEMORY, align 4
  br label %120

120:                                              ; preds = %108
  %121 = load i32, ptr %NEXT_PC, align 4
  store i32 %121, ptr %PC, align 4
  %122 = add i32 %121, 1
  store i32 %122, ptr %NEXT_PC, align 4
  %123 = load i32, ptr %EDI, align 4
  %124 = load ptr, ptr %MEMORY, align 4
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %126 = load i32, ptr %125, align 8
  %127 = add i32 %126, -4
  %128 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %129 = load i32, ptr %128, align 8
  %130 = add i32 %127, %129
  %131 = call noundef ptr @__remill_write_memory_32(ptr noundef %124, i32 noundef %130, i32 noundef %123) #3
  store i32 %127, ptr %125, align 8
  store ptr %131, ptr %MEMORY, align 4
  br label %132

132:                                              ; preds = %120
  %133 = load i32, ptr %NEXT_PC, align 4
  store i32 %133, ptr %PC, align 4
  %134 = add i32 %133, 5
  store i32 %134, ptr %NEXT_PC, align 4
  %135 = load i32, ptr %DSBASE, align 4
  %136 = add i32 12719028, %135
  %137 = load ptr, ptr %MEMORY, align 4
  %138 = call noundef i32 @__remill_read_memory_32(ptr noundef %137, i32 noundef %136) #3
  store i32 %138, ptr %EAX, align 4
  store ptr %137, ptr %MEMORY, align 4
  br label %139

139:                                              ; preds = %132
  %140 = load i32, ptr %NEXT_PC, align 4
  store i32 %140, ptr %PC, align 4
  %141 = add i32 %140, 2
  store i32 %141, ptr %NEXT_PC, align 4
  %142 = load i32, ptr %EAX, align 4
  %143 = load i32, ptr %EBP, align 4
  %144 = load ptr, ptr %MEMORY, align 4
  %145 = xor i32 %143, %142
  store i32 %145, ptr %EAX, align 4
  %146 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %146, align 1
  %147 = trunc i32 %145 to i8
  %148 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %147)
  %149 = and i8 %148, 1
  %150 = xor i8 %149, 1
  %151 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %150, ptr %151, align 1
  %152 = icmp eq i32 %142, %143
  %153 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %152, i32 noundef %142, i32 noundef %143, i32 noundef %145) #3
  %154 = zext i1 %153 to i8
  %155 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %154, ptr %155, align 1
  %156 = icmp slt i32 %145, 0
  %157 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %156, i32 noundef %142, i32 noundef %143, i32 noundef %145) #3
  %158 = zext i1 %157 to i8
  %159 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %158, ptr %159, align 1
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %160, align 1
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %161, align 1
  %162 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %162, ptr %161, align 1
  store ptr %144, ptr %MEMORY, align 4
  br label %163

163:                                              ; preds = %139
  %164 = load i32, ptr %NEXT_PC, align 4
  store i32 %164, ptr %PC, align 4
  %165 = add i32 %164, 1
  store i32 %165, ptr %NEXT_PC, align 4
  %166 = load i32, ptr %EAX, align 4
  %167 = load ptr, ptr %MEMORY, align 4
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %169 = load i32, ptr %168, align 8
  %170 = add i32 %169, -4
  %171 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %172 = load i32, ptr %171, align 8
  %173 = add i32 %170, %172
  %174 = call noundef ptr @__remill_write_memory_32(ptr noundef %167, i32 noundef %173, i32 noundef %166) #3
  store i32 %170, ptr %168, align 8
  store ptr %174, ptr %MEMORY, align 4
  br label %175

175:                                              ; preds = %163
  %176 = load i32, ptr %NEXT_PC, align 4
  store i32 %176, ptr %PC, align 4
  %177 = add i32 %176, 3
  store i32 %177, ptr %NEXT_PC, align 4
  %178 = load i32, ptr %EBP, align 4
  %179 = sub i32 %178, 12
  %180 = load ptr, ptr %MEMORY, align 4
  store i32 %179, ptr %EAX, align 4
  store ptr %180, ptr %MEMORY, align 4
  br label %181

181:                                              ; preds = %175
  %182 = load i32, ptr %NEXT_PC, align 4
  store i32 %182, ptr %PC, align 4
  %183 = add i32 %182, 6
  store i32 %183, ptr %NEXT_PC, align 4
  %184 = load i32, ptr %FSBASE, align 4
  %185 = add i32 0, %184
  %186 = load i32, ptr %EAX, align 4
  %187 = load ptr, ptr %MEMORY, align 4
  %188 = call noundef ptr @__remill_write_memory_32(ptr noundef %187, i32 noundef %185, i32 noundef %186) #3
  store ptr %188, ptr %MEMORY, align 4
  br label %189

189:                                              ; preds = %181
  %190 = load i32, ptr %NEXT_PC, align 4
  store i32 %190, ptr %PC, align 4
  %191 = add i32 %190, 2
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load i32, ptr %ECX, align 4
  %193 = load ptr, ptr %MEMORY, align 4
  store i32 %192, ptr %ESI, align 4
  store ptr %193, ptr %MEMORY, align 4
  br label %194

194:                                              ; preds = %189
  %195 = load i32, ptr %NEXT_PC, align 4
  store i32 %195, ptr %PC, align 4
  %196 = add i32 %195, 3
  store i32 %196, ptr %NEXT_PC, align 4
  %197 = load i32, ptr %EBP, align 4
  %198 = load i32, ptr %SSBASE, align 4
  %199 = sub i32 %197, 28
  %200 = add i32 %199, %198
  %201 = load i32, ptr %ESI, align 4
  %202 = load ptr, ptr %MEMORY, align 4
  %203 = call noundef ptr @__remill_write_memory_32(ptr noundef %202, i32 noundef %200, i32 noundef %201) #3
  store ptr %203, ptr %MEMORY, align 4
  br label %204

204:                                              ; preds = %194
  %205 = load i32, ptr %NEXT_PC, align 4
  store i32 %205, ptr %PC, align 4
  %206 = add i32 %205, 2
  store i32 %206, ptr %NEXT_PC, align 4
  %207 = load i32, ptr %ECX, align 4
  %208 = load i32, ptr %ECX, align 4
  %209 = load ptr, ptr %MEMORY, align 4
  %210 = xor i32 %208, %207
  store i32 %210, ptr %ECX, align 4
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %211, align 1
  %212 = trunc i32 %210 to i8
  %213 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %212)
  %214 = and i8 %213, 1
  %215 = xor i8 %214, 1
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %215, ptr %216, align 1
  %217 = icmp eq i32 %207, %208
  %218 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %217, i32 noundef %207, i32 noundef %208, i32 noundef %210) #3
  %219 = zext i1 %218 to i8
  %220 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %219, ptr %220, align 1
  %221 = icmp slt i32 %210, 0
  %222 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %221, i32 noundef %207, i32 noundef %208, i32 noundef %210) #3
  %223 = zext i1 %222 to i8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %223, ptr %224, align 1
  %225 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %225, align 1
  %226 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %226, align 1
  %227 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %227, ptr %226, align 1
  store ptr %209, ptr %MEMORY, align 4
  br label %228

228:                                              ; preds = %204
  %229 = load i32, ptr %NEXT_PC, align 4
  store i32 %229, ptr %PC, align 4
  %230 = add i32 %229, 3
  store i32 %230, ptr %NEXT_PC, align 4
  %231 = load i32, ptr %EBP, align 4
  %232 = load i32, ptr %SSBASE, align 4
  %233 = sub i32 %231, 24
  %234 = add i32 %233, %232
  %235 = load i32, ptr %ECX, align 4
  %236 = load ptr, ptr %MEMORY, align 4
  %237 = call noundef ptr @__remill_write_memory_32(ptr noundef %236, i32 noundef %234, i32 noundef %235) #3
  store ptr %237, ptr %MEMORY, align 4
  br label %238

238:                                              ; preds = %228
  %239 = load i32, ptr %NEXT_PC, align 4
  store i32 %239, ptr %PC, align 4
  %240 = add i32 %239, 6
  store i32 %240, ptr %NEXT_PC, align 4
  %241 = load i32, ptr %ESI, align 4
  %242 = load i32, ptr %DSBASE, align 4
  %243 = add i32 %241, 128
  %244 = add i32 %243, %242
  %245 = load i32, ptr %ECX, align 4
  %246 = load ptr, ptr %MEMORY, align 4
  %247 = call noundef i32 @__remill_read_memory_32(ptr noundef %246, i32 noundef %244) #3
  %248 = sub i32 %247, %245
  %249 = icmp ult i32 %247, %245
  %250 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %249, i32 noundef %247, i32 noundef %245, i32 noundef %248) #3
  %251 = zext i1 %250 to i8
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %251, ptr %252, align 1
  %253 = trunc i32 %248 to i8
  %254 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %253)
  %255 = and i8 %254, 1
  %256 = xor i8 %255, 1
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %256, ptr %257, align 1
  %258 = xor i32 %248, %247
  %259 = xor i32 %258, %245
  %260 = trunc i32 %259 to i8
  %261 = lshr i8 %260, 4
  %262 = and i8 %261, 1
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %262, ptr %263, align 1
  %264 = icmp eq i32 %247, %245
  %265 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %264, i32 noundef %247, i32 noundef %245, i32 noundef %248) #3
  %266 = zext i1 %265 to i8
  %267 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %266, ptr %267, align 1
  %268 = icmp slt i32 %248, 0
  %269 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %268, i32 noundef %247, i32 noundef %245, i32 noundef %248) #3
  %270 = zext i1 %269 to i8
  %271 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %270, ptr %271, align 1
  %272 = xor i32 %247, %245
  %273 = lshr i32 %272, 31
  %274 = lshr i32 %258, 31
  %275 = add nuw nsw i32 %274, %273
  %276 = icmp eq i32 %275, 2
  %277 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %276, i32 noundef %247, i32 noundef %245, i32 noundef %248) #3
  %278 = zext i1 %277 to i8
  %279 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %278, ptr %279, align 1
  store ptr %246, ptr %MEMORY, align 4
  br label %280

280:                                              ; preds = %238
  %281 = load i32, ptr %NEXT_PC, align 4
  store i32 %281, ptr %PC, align 4
  %282 = add i32 %281, 6
  store i32 %282, ptr %NEXT_PC, align 4
  %283 = load i32, ptr %NEXT_PC, align 4
  %284 = add i32 %283, 391
  %285 = load i32, ptr %NEXT_PC, align 4
  %286 = load ptr, ptr %MEMORY, align 4
  %287 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %288 = load i8, ptr %287, align 1
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %290 = load i8, ptr %289, align 1
  %291 = or i8 %290, %288
  %292 = icmp ne i8 %291, 0
  %293 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %292) #4
  %294 = zext i1 %293 to i8
  store i8 %294, ptr %BRANCH_TAKEN, align 1
  %295 = select i1 %293, i32 %284, i32 %285
  store i32 %295, ptr %NEXT_PC, align 4
  store ptr %286, ptr %MEMORY, align 4
  %296 = load i8, ptr %BRANCH_TAKEN, align 1
  %297 = icmp eq i8 %296, 1
  br i1 %297, label %298, label %307

298:                                              ; preds = %2454, %280
  %299 = load i32, ptr %NEXT_PC, align 4
  store i32 %299, ptr %PC, align 4
  %300 = add i32 %299, 3
  store i32 %300, ptr %NEXT_PC, align 4
  %301 = load i32, ptr %EBP, align 4
  %302 = load i32, ptr %SSBASE, align 4
  %303 = sub i32 %301, 12
  %304 = add i32 %303, %302
  %305 = load ptr, ptr %MEMORY, align 4
  %306 = call noundef i32 @__remill_read_memory_32(ptr noundef %305, i32 noundef %304) #3
  store i32 %306, ptr %ECX, align 4
  store ptr %305, ptr %MEMORY, align 4
  br label %2469

307:                                              ; preds = %280
  %308 = load i32, ptr %NEXT_PC, align 4
  store i32 %308, ptr %PC, align 4
  %309 = add i32 %308, 2
  store i32 %309, ptr %NEXT_PC, align 4
  %310 = load i32, ptr %EBX, align 4
  %311 = load i32, ptr %EBX, align 4
  %312 = load ptr, ptr %MEMORY, align 4
  %313 = xor i32 %311, %310
  store i32 %313, ptr %EBX, align 4
  %314 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %314, align 1
  %315 = trunc i32 %313 to i8
  %316 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %315)
  %317 = and i8 %316, 1
  %318 = xor i8 %317, 1
  %319 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %318, ptr %319, align 1
  %320 = icmp eq i32 %310, %311
  %321 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %320, i32 noundef %310, i32 noundef %311, i32 noundef %313) #3
  %322 = zext i1 %321 to i8
  %323 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %322, ptr %323, align 1
  %324 = icmp slt i32 %313, 0
  %325 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %324, i32 noundef %310, i32 noundef %311, i32 noundef %313) #3
  %326 = zext i1 %325 to i8
  %327 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %326, ptr %327, align 1
  %328 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %328, align 1
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %329, align 1
  %330 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %330, ptr %329, align 1
  store ptr %312, ptr %MEMORY, align 4
  br label %331

331:                                              ; preds = %2454, %307
  %332 = load i32, ptr %NEXT_PC, align 4
  store i32 %332, ptr %PC, align 4
  %333 = add i32 %332, 3
  store i32 %333, ptr %NEXT_PC, align 4
  %334 = load i32, ptr %ESI, align 4
  %335 = load i32, ptr %DSBASE, align 4
  %336 = add i32 %334, 124
  %337 = add i32 %336, %335
  %338 = load ptr, ptr %MEMORY, align 4
  %339 = call noundef i32 @__remill_read_memory_32(ptr noundef %338, i32 noundef %337) #3
  store i32 %339, ptr %EAX, align 4
  store ptr %338, ptr %MEMORY, align 4
  br label %340

340:                                              ; preds = %331
  %341 = load i32, ptr %NEXT_PC, align 4
  store i32 %341, ptr %PC, align 4
  %342 = add i32 %341, 5
  store i32 %342, ptr %NEXT_PC, align 4
  %343 = load i32, ptr %EBX, align 4
  %344 = load i32, ptr %EAX, align 4
  %345 = load i32, ptr %DSBASE, align 4
  %346 = mul i32 %344, 1
  %347 = add i32 %343, %346
  %348 = add i32 %347, 48
  %349 = add i32 %348, %345
  %350 = load ptr, ptr %MEMORY, align 4
  %351 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %350, i32 noundef %349) #3
  %352 = zext i8 %351 to i32
  %353 = zext i8 %351 to i32
  %354 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %352, i32 noundef 0, i32 noundef %353) #3
  %355 = zext i1 %354 to i8
  %356 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %355, ptr %356, align 1
  %357 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %351)
  %358 = and i8 %357, 1
  %359 = xor i8 %358, 1
  %360 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %359, ptr %360, align 1
  %361 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %361, align 1
  %362 = icmp eq i8 %351, 0
  %363 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %362, i32 noundef %352, i32 noundef 0, i32 noundef %353) #3
  %364 = zext i1 %363 to i8
  %365 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %364, ptr %365, align 1
  %366 = icmp slt i8 %351, 0
  %367 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %366, i32 noundef %352, i32 noundef 0, i32 noundef %353) #3
  %368 = zext i1 %367 to i8
  %369 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %368, ptr %369, align 1
  %370 = lshr i8 %351, 7
  %371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %352, i32 noundef 0, i32 noundef %353) #3
  %372 = zext i1 %371 to i8
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %372, ptr %373, align 1
  store ptr %350, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %340
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 6
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load i32, ptr %NEXT_PC, align 4
  %378 = add i32 %377, 353
  %379 = load i32, ptr %NEXT_PC, align 4
  %380 = load ptr, ptr %MEMORY, align 4
  %381 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %382 = load i8, ptr %381, align 1
  %383 = icmp eq i8 %382, 0
  %384 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %383) #4
  %385 = zext i1 %384 to i8
  store i8 %385, ptr %BRANCH_TAKEN, align 1
  %386 = select i1 %384, i32 %378, i32 %379
  store i32 %386, ptr %NEXT_PC, align 4
  store ptr %380, ptr %MEMORY, align 4
  %387 = load i8, ptr %BRANCH_TAKEN, align 1
  %388 = icmp eq i8 %387, 1
  br i1 %388, label %389, label %420

389:                                              ; preds = %2356, %374
  %390 = load i32, ptr %NEXT_PC, align 4
  store i32 %390, ptr %PC, align 4
  %391 = add i32 %390, 1
  store i32 %391, ptr %NEXT_PC, align 4
  %392 = load i32, ptr %ECX, align 4
  %393 = load ptr, ptr %MEMORY, align 4
  %394 = add i32 %392, 1
  store i32 %394, ptr %ECX, align 4
  %395 = trunc i32 %394 to i8
  %396 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %395)
  %397 = and i8 %396, 1
  %398 = xor i8 %397, 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %398, ptr %399, align 1
  %400 = xor i32 %394, %392
  %401 = trunc i32 %400 to i8
  %402 = lshr i8 %401, 4
  %403 = and i8 %402, 1
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %403, ptr %404, align 1
  %405 = icmp eq i32 %394, 0
  %406 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %405, i32 noundef %392, i32 noundef 1, i32 noundef %394) #3
  %407 = zext i1 %406 to i8
  %408 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %407, ptr %408, align 1
  %409 = icmp slt i32 %394, 0
  %410 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %409, i32 noundef %392, i32 noundef 1, i32 noundef %394) #3
  %411 = zext i1 %410 to i8
  %412 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %411, ptr %412, align 1
  %413 = lshr i32 %400, 31
  %414 = lshr i32 %394, 31
  %415 = add nuw nsw i32 %413, %414
  %416 = icmp eq i32 %415, 2
  %417 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %416, i32 noundef %392, i32 noundef 1, i32 noundef %394) #3
  %418 = zext i1 %417 to i8
  %419 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %418, ptr %419, align 1
  store ptr %393, ptr %MEMORY, align 4
  br label %2365

420:                                              ; preds = %374
  %421 = load i32, ptr %NEXT_PC, align 4
  store i32 %421, ptr %PC, align 4
  %422 = add i32 %421, 3
  store i32 %422, ptr %NEXT_PC, align 4
  %423 = load i32, ptr %EAX, align 4
  %424 = load ptr, ptr %MEMORY, align 4
  %425 = add i32 8, %423
  store i32 %425, ptr %EAX, align 4
  %426 = icmp ult i32 %425, %423
  %427 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %426, i32 noundef %423, i32 noundef 8, i32 noundef %425) #3
  %428 = zext i1 %427 to i8
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %428, ptr %429, align 1
  %430 = trunc i32 %425 to i8
  %431 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %430)
  %432 = and i8 %431, 1
  %433 = xor i8 %432, 1
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %433, ptr %434, align 1
  %435 = xor i32 %425, %423
  %436 = xor i32 %435, 8
  %437 = trunc i32 %436 to i8
  %438 = lshr i8 %437, 4
  %439 = and i8 %438, 1
  %440 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %439, ptr %440, align 1
  %441 = icmp eq i32 %425, 0
  %442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %441, i32 noundef %423, i32 noundef 8, i32 noundef %425) #3
  %443 = zext i1 %442 to i8
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %443, ptr %444, align 1
  %445 = icmp slt i32 %425, 0
  %446 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %445, i32 noundef %423, i32 noundef 8, i32 noundef %425) #3
  %447 = zext i1 %446 to i8
  %448 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %447, ptr %448, align 1
  %449 = lshr i32 %435, 31
  %450 = xor i32 %425, 8
  %451 = lshr i32 %450, 31
  %452 = add nuw nsw i32 %449, %451
  %453 = icmp eq i32 %452, 2
  %454 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %453, i32 noundef %423, i32 noundef 8, i32 noundef %425) #3
  %455 = zext i1 %454 to i8
  %456 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %455, ptr %456, align 1
  store ptr %424, ptr %MEMORY, align 4
  br label %457

457:                                              ; preds = %420
  %458 = load i32, ptr %NEXT_PC, align 4
  store i32 %458, ptr %PC, align 4
  %459 = add i32 %458, 2
  store i32 %459, ptr %NEXT_PC, align 4
  %460 = load i32, ptr %EAX, align 4
  %461 = load i32, ptr %EBX, align 4
  %462 = load ptr, ptr %MEMORY, align 4
  %463 = add i32 %461, %460
  store i32 %463, ptr %EAX, align 4
  %464 = icmp ult i32 %463, %460
  %465 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %464, i32 noundef %460, i32 noundef %461, i32 noundef %463) #3
  %466 = zext i1 %465 to i8
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %466, ptr %467, align 1
  %468 = trunc i32 %463 to i8
  %469 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %468)
  %470 = and i8 %469, 1
  %471 = xor i8 %470, 1
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %471, ptr %472, align 1
  %473 = xor i32 %463, %460
  %474 = xor i32 %473, %461
  %475 = trunc i32 %474 to i8
  %476 = lshr i8 %475, 4
  %477 = and i8 %476, 1
  %478 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %477, ptr %478, align 1
  %479 = icmp eq i32 %463, 0
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %479, i32 noundef %460, i32 noundef %461, i32 noundef %463) #3
  %481 = zext i1 %480 to i8
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %481, ptr %482, align 1
  %483 = icmp slt i32 %463, 0
  %484 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %483, i32 noundef %460, i32 noundef %461, i32 noundef %463) #3
  %485 = zext i1 %484 to i8
  %486 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %485, ptr %486, align 1
  %487 = lshr i32 %473, 31
  %488 = xor i32 %463, %461
  %489 = lshr i32 %488, 31
  %490 = add nuw nsw i32 %487, %489
  %491 = icmp eq i32 %490, 2
  %492 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %491, i32 noundef %460, i32 noundef %461, i32 noundef %463) #3
  %493 = zext i1 %492 to i8
  %494 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %493, ptr %494, align 1
  store ptr %462, ptr %MEMORY, align 4
  br label %495

495:                                              ; preds = %457
  %496 = load i32, ptr %NEXT_PC, align 4
  store i32 %496, ptr %PC, align 4
  %497 = add i32 %496, 4
  store i32 %497, ptr %NEXT_PC, align 4
  %498 = load i32, ptr %EAX, align 4
  %499 = load i32, ptr %DSBASE, align 4
  %500 = add i32 %498, 20
  %501 = add i32 %500, %499
  %502 = load ptr, ptr %MEMORY, align 4
  %503 = call noundef i32 @__remill_read_memory_32(ptr noundef %502, i32 noundef %501) #3
  %504 = sub i32 %503, 16
  %505 = icmp ult i32 %503, 16
  %506 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %505, i32 noundef %503, i32 noundef 16, i32 noundef %504) #3
  %507 = zext i1 %506 to i8
  %508 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %507, ptr %508, align 1
  %509 = trunc i32 %504 to i8
  %510 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %509)
  %511 = and i8 %510, 1
  %512 = xor i8 %511, 1
  %513 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %512, ptr %513, align 1
  %514 = xor i32 %504, %503
  %515 = xor i32 %514, 16
  %516 = trunc i32 %515 to i8
  %517 = lshr i8 %516, 4
  %518 = and i8 %517, 1
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %518, ptr %519, align 1
  %520 = icmp eq i32 %503, 16
  %521 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %520, i32 noundef %503, i32 noundef 16, i32 noundef %504) #3
  %522 = zext i1 %521 to i8
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %522, ptr %523, align 1
  %524 = icmp slt i32 %504, 0
  %525 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %524, i32 noundef %503, i32 noundef 16, i32 noundef %504) #3
  %526 = zext i1 %525 to i8
  %527 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %526, ptr %527, align 1
  %528 = xor i32 %503, 16
  %529 = lshr i32 %528, 31
  %530 = lshr i32 %514, 31
  %531 = add nuw nsw i32 %530, %529
  %532 = icmp eq i32 %531, 2
  %533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %532, i32 noundef %503, i32 noundef 16, i32 noundef %504) #3
  %534 = zext i1 %533 to i8
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %534, ptr %535, align 1
  store ptr %502, ptr %MEMORY, align 4
  br label %536

536:                                              ; preds = %495
  %537 = load i32, ptr %NEXT_PC, align 4
  store i32 %537, ptr %PC, align 4
  %538 = add i32 %537, 2
  store i32 %538, ptr %NEXT_PC, align 4
  %539 = load i32, ptr %NEXT_PC, align 4
  %540 = add i32 %539, 2
  %541 = load i32, ptr %NEXT_PC, align 4
  %542 = load ptr, ptr %MEMORY, align 4
  %543 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %544 = load i8, ptr %543, align 1
  %545 = icmp ne i8 %544, 0
  %546 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %545) #4
  %547 = zext i1 %546 to i8
  store i8 %547, ptr %BRANCH_TAKEN, align 1
  %548 = select i1 %546, i32 %540, i32 %541
  store i32 %548, ptr %NEXT_PC, align 4
  store ptr %542, ptr %MEMORY, align 4
  %549 = load i8, ptr %BRANCH_TAKEN, align 1
  %550 = icmp eq i8 %549, 1
  br i1 %550, label %551, label %563

551:                                              ; preds = %563, %536
  %552 = load i32, ptr %NEXT_PC, align 4
  store i32 %552, ptr %PC, align 4
  %553 = add i32 %552, 1
  store i32 %553, ptr %NEXT_PC, align 4
  %554 = load i32, ptr %EAX, align 4
  %555 = load ptr, ptr %MEMORY, align 4
  %556 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %557 = load i32, ptr %556, align 8
  %558 = add i32 %557, -4
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %560 = load i32, ptr %559, align 8
  %561 = add i32 %558, %560
  %562 = call noundef ptr @__remill_write_memory_32(ptr noundef %555, i32 noundef %561, i32 noundef %554) #3
  store i32 %558, ptr %556, align 8
  store ptr %562, ptr %MEMORY, align 4
  br label %571

563:                                              ; preds = %536
  %564 = load i32, ptr %NEXT_PC, align 4
  store i32 %564, ptr %PC, align 4
  %565 = add i32 %564, 2
  store i32 %565, ptr %NEXT_PC, align 4
  %566 = load i32, ptr %EAX, align 4
  %567 = load i32, ptr %DSBASE, align 4
  %568 = add i32 %566, %567
  %569 = load ptr, ptr %MEMORY, align 4
  %570 = call noundef i32 @__remill_read_memory_32(ptr noundef %569, i32 noundef %568) #3
  store i32 %570, ptr %EAX, align 4
  store ptr %569, ptr %MEMORY, align 4
  br label %551

571:                                              ; preds = %551
  %572 = load i32, ptr %NEXT_PC, align 4
  store i32 %572, ptr %PC, align 4
  %573 = add i32 %572, 3
  store i32 %573, ptr %NEXT_PC, align 4
  %574 = load i32, ptr %EBP, align 4
  %575 = sub i32 %574, 48
  %576 = load ptr, ptr %MEMORY, align 4
  store i32 %575, ptr %EAX, align 4
  store ptr %576, ptr %MEMORY, align 4
  br label %577

577:                                              ; preds = %571
  %578 = load i32, ptr %NEXT_PC, align 4
  store i32 %578, ptr %PC, align 4
  %579 = add i32 %578, 1
  store i32 %579, ptr %NEXT_PC, align 4
  %580 = load i32, ptr %EAX, align 4
  %581 = load ptr, ptr %MEMORY, align 4
  %582 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %583 = load i32, ptr %582, align 8
  %584 = add i32 %583, -4
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %586 = load i32, ptr %585, align 8
  %587 = add i32 %584, %586
  %588 = call noundef ptr @__remill_write_memory_32(ptr noundef %581, i32 noundef %587, i32 noundef %580) #3
  store i32 %584, ptr %582, align 8
  store ptr %588, ptr %MEMORY, align 4
  br label %589

589:                                              ; preds = %577
  %590 = load i32, ptr %NEXT_PC, align 4
  store i32 %590, ptr %PC, align 4
  %591 = add i32 %590, 5
  store i32 %591, ptr %NEXT_PC, align 4
  %592 = load i32, ptr %NEXT_PC, align 4
  %593 = add i32 %592, 5641435
  %594 = load i32, ptr %NEXT_PC, align 4
  %595 = load ptr, ptr %MEMORY, align 4
  %596 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %597 = load i32, ptr %596, align 8
  %598 = add i32 %597, -4
  %599 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %600 = load i32, ptr %599, align 8
  %601 = add i32 %598, %600
  %602 = call noundef ptr @__remill_write_memory_32(ptr noundef %595, i32 noundef %601, i32 noundef %594) #3
  store i32 %598, ptr %596, align 8
  %603 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %593, ptr %603, align 8
  store i32 %593, ptr %NEXT_PC, align 4
  store i32 %594, ptr %RETURN_PC, align 4
  store ptr %602, ptr %MEMORY, align 4
  %604 = load ptr, ptr %MEMORY, align 4
  %605 = load i32, ptr %PC, align 4
  %606 = call ptr @sub_96e800(ptr %state, i32 %605, ptr %604)
  %607 = load i32, ptr %RETURN_PC, align 4
  store i32 %607, ptr %NEXT_PC, align 4
  br label %608

608:                                              ; preds = %589
  %609 = load i32, ptr %NEXT_PC, align 4
  store i32 %609, ptr %PC, align 4
  %610 = add i32 %609, 7
  store i32 %610, ptr %NEXT_PC, align 4
  %611 = load i32, ptr %EBP, align 4
  %612 = load i32, ptr %SSBASE, align 4
  %613 = sub i32 %611, 4
  %614 = add i32 %613, %612
  %615 = load ptr, ptr %MEMORY, align 4
  %616 = call noundef ptr @__remill_write_memory_32(ptr noundef %615, i32 noundef %614, i32 noundef 0) #3
  store ptr %616, ptr %MEMORY, align 4
  br label %617

617:                                              ; preds = %608
  %618 = load i32, ptr %NEXT_PC, align 4
  store i32 %618, ptr %PC, align 4
  %619 = add i32 %618, 3
  store i32 %619, ptr %NEXT_PC, align 4
  %620 = load i32, ptr %EBP, align 4
  %621 = load i32, ptr %SSBASE, align 4
  %622 = sub i32 %620, 48
  %623 = add i32 %622, %621
  %624 = load ptr, ptr %MEMORY, align 4
  %625 = call noundef i32 @__remill_read_memory_32(ptr noundef %624, i32 noundef %623) #3
  store i32 %625, ptr %ECX, align 4
  store ptr %624, ptr %MEMORY, align 4
  br label %626

626:                                              ; preds = %617
  %627 = load i32, ptr %NEXT_PC, align 4
  store i32 %627, ptr %PC, align 4
  %628 = add i32 %627, 2
  store i32 %628, ptr %NEXT_PC, align 4
  %629 = load i32, ptr %ECX, align 4
  %630 = load i32, ptr %ECX, align 4
  %631 = load ptr, ptr %MEMORY, align 4
  %632 = and i32 %630, %629
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %633, align 1
  %634 = trunc i32 %632 to i8
  %635 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %634)
  %636 = and i8 %635, 1
  %637 = xor i8 %636, 1
  %638 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %637, ptr %638, align 1
  %639 = icmp eq i32 %632, 0
  %640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %639, i32 noundef %629, i32 noundef %630, i32 noundef %632) #3
  %641 = zext i1 %640 to i8
  %642 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %641, ptr %642, align 1
  %643 = icmp slt i32 %632, 0
  %644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %643, i32 noundef %629, i32 noundef %630, i32 noundef %632) #3
  %645 = zext i1 %644 to i8
  %646 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %645, ptr %646, align 1
  %647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %647, align 1
  %648 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %648, align 1
  %649 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %649, ptr %648, align 1
  store ptr %631, ptr %MEMORY, align 4
  br label %650

650:                                              ; preds = %626
  %651 = load i32, ptr %NEXT_PC, align 4
  store i32 %651, ptr %PC, align 4
  %652 = add i32 %651, 2
  store i32 %652, ptr %NEXT_PC, align 4
  %653 = load i32, ptr %NEXT_PC, align 4
  %654 = add i32 %653, 35
  %655 = load i32, ptr %NEXT_PC, align 4
  %656 = load ptr, ptr %MEMORY, align 4
  %657 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %658 = load i8, ptr %657, align 1
  %659 = icmp ne i8 %658, 0
  %660 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %659) #4
  %661 = zext i1 %660 to i8
  store i8 %661, ptr %BRANCH_TAKEN, align 1
  %662 = select i1 %660, i32 %654, i32 %655
  store i32 %662, ptr %NEXT_PC, align 4
  store ptr %656, ptr %MEMORY, align 4
  %663 = load i8, ptr %BRANCH_TAKEN, align 1
  %664 = icmp eq i8 %663, 1
  br i1 %664, label %665, label %674

665:                                              ; preds = %738, %650
  %666 = load i32, ptr %NEXT_PC, align 4
  store i32 %666, ptr %PC, align 4
  %667 = add i32 %666, 4
  store i32 %667, ptr %NEXT_PC, align 4
  %668 = load i32, ptr %EBP, align 4
  %669 = load i32, ptr %SSBASE, align 4
  %670 = sub i32 %668, 17
  %671 = add i32 %670, %669
  %672 = load ptr, ptr %MEMORY, align 4
  %673 = call noundef ptr @__remill_write_memory_8(ptr noundef %672, i32 noundef %671, i8 noundef zeroext 0) #3
  store ptr %673, ptr %MEMORY, align 4
  br label %867

674:                                              ; preds = %650
  %675 = load i32, ptr %NEXT_PC, align 4
  store i32 %675, ptr %PC, align 4
  %676 = add i32 %675, 2
  store i32 %676, ptr %NEXT_PC, align 4
  %677 = load i32, ptr %ECX, align 4
  %678 = load i32, ptr %DSBASE, align 4
  %679 = add i32 %677, %678
  %680 = load ptr, ptr %MEMORY, align 4
  %681 = call noundef i32 @__remill_read_memory_32(ptr noundef %680, i32 noundef %679) #3
  store i32 %681, ptr %EAX, align 4
  store ptr %680, ptr %MEMORY, align 4
  br label %682

682:                                              ; preds = %674
  %683 = load i32, ptr %NEXT_PC, align 4
  store i32 %683, ptr %PC, align 4
  %684 = add i32 %683, 2
  store i32 %684, ptr %NEXT_PC, align 4
  %685 = load i32, ptr %EAX, align 4
  %686 = load i32, ptr %DSBASE, align 4
  %687 = add i32 %685, %686
  %688 = load ptr, ptr %MEMORY, align 4
  %689 = call noundef i32 @__remill_read_memory_32(ptr noundef %688, i32 noundef %687) #3
  store i32 %689, ptr %EAX, align 4
  store ptr %688, ptr %MEMORY, align 4
  br label %690

690:                                              ; preds = %682
  %691 = load i32, ptr %NEXT_PC, align 4
  store i32 %691, ptr %PC, align 4
  %692 = add i32 %691, 2
  store i32 %692, ptr %NEXT_PC, align 4
  %693 = load i32, ptr %EAX, align 4
  %694 = load i32, ptr %NEXT_PC, align 4
  %695 = load ptr, ptr %MEMORY, align 4
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %697 = load i32, ptr %696, align 8
  %698 = add i32 %697, -4
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %700 = load i32, ptr %699, align 8
  %701 = add i32 %698, %700
  %702 = call noundef ptr @__remill_write_memory_32(ptr noundef %695, i32 noundef %701, i32 noundef %694) #3
  store i32 %698, ptr %696, align 8
  %703 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %693, ptr %703, align 8
  store i32 %693, ptr %NEXT_PC, align 4
  store i32 %694, ptr %RETURN_PC, align 4
  store ptr %702, ptr %MEMORY, align 4
  %704 = load ptr, ptr %MEMORY, align 4
  %705 = load i32, ptr %PC, align 4
  %706 = call ptr @__remill_function_call(ptr %state, i32 %705, ptr %704)
  br label %707

707:                                              ; preds = %690
  %708 = load i32, ptr %RETURN_PC, align 4
  store i32 %708, ptr %NEXT_PC, align 4
  br label %709

709:                                              ; preds = %707
  %710 = load i32, ptr %NEXT_PC, align 4
  store i32 %710, ptr %PC, align 4
  %711 = add i32 %710, 2
  store i32 %711, ptr %NEXT_PC, align 4
  %712 = load i8, ptr %AL, align 1
  %713 = zext i8 %712 to i32
  %714 = load i8, ptr %AL, align 1
  %715 = zext i8 %714 to i32
  %716 = load ptr, ptr %MEMORY, align 4
  %717 = and i32 %715, %713
  %718 = trunc i32 %717 to i8
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %719, align 1
  %720 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %718)
  %721 = and i8 %720, 1
  %722 = xor i8 %721, 1
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %722, ptr %723, align 1
  %724 = and i32 %717, 255
  %725 = icmp eq i8 %718, 0
  %726 = and i32 %713, 255
  %727 = and i32 %715, 255
  %728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %725, i32 noundef %726, i32 noundef %727, i32 noundef %724) #3
  %729 = zext i1 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %729, ptr %730, align 1
  %731 = icmp slt i8 %718, 0
  %732 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %731, i32 noundef %726, i32 noundef %727, i32 noundef %724) #3
  %733 = zext i1 %732 to i8
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %733, ptr %734, align 1
  %735 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %735, align 1
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %736, align 1
  %737 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %737, ptr %736, align 1
  store ptr %716, ptr %MEMORY, align 4
  br label %738

738:                                              ; preds = %709
  %739 = load i32, ptr %NEXT_PC, align 4
  store i32 %739, ptr %PC, align 4
  %740 = add i32 %739, 2
  store i32 %740, ptr %NEXT_PC, align 4
  %741 = load i32, ptr %NEXT_PC, align 4
  %742 = add i32 %741, 25
  %743 = load i32, ptr %NEXT_PC, align 4
  %744 = load ptr, ptr %MEMORY, align 4
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %746 = load i8, ptr %745, align 1
  %747 = icmp ne i8 %746, 0
  %748 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %747) #4
  %749 = zext i1 %748 to i8
  store i8 %749, ptr %BRANCH_TAKEN, align 1
  %750 = select i1 %748, i32 %742, i32 %743
  store i32 %750, ptr %NEXT_PC, align 4
  store ptr %744, ptr %MEMORY, align 4
  %751 = load i8, ptr %BRANCH_TAKEN, align 1
  %752 = icmp eq i8 %751, 1
  br i1 %752, label %665, label %753

753:                                              ; preds = %738
  %754 = load i32, ptr %NEXT_PC, align 4
  store i32 %754, ptr %PC, align 4
  %755 = add i32 %754, 3
  store i32 %755, ptr %NEXT_PC, align 4
  %756 = load i32, ptr %ESP, align 4
  %757 = load ptr, ptr %MEMORY, align 4
  %758 = sub i32 %756, 8
  store i32 %758, ptr %ESP, align 4
  %759 = icmp ult i32 %756, 8
  %760 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %759, i32 noundef %756, i32 noundef 8, i32 noundef %758) #3
  %761 = zext i1 %760 to i8
  %762 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %761, ptr %762, align 1
  %763 = trunc i32 %758 to i8
  %764 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %763)
  %765 = and i8 %764, 1
  %766 = xor i8 %765, 1
  %767 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %766, ptr %767, align 1
  %768 = xor i32 %758, %756
  %769 = xor i32 %768, 8
  %770 = trunc i32 %769 to i8
  %771 = lshr i8 %770, 4
  %772 = and i8 %771, 1
  %773 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %772, ptr %773, align 1
  %774 = icmp eq i32 %756, 8
  %775 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %774, i32 noundef %756, i32 noundef 8, i32 noundef %758) #3
  %776 = zext i1 %775 to i8
  %777 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %776, ptr %777, align 1
  %778 = icmp slt i32 %758, 0
  %779 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %778, i32 noundef %756, i32 noundef 8, i32 noundef %758) #3
  %780 = zext i1 %779 to i8
  %781 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %780, ptr %781, align 1
  %782 = xor i32 8, %756
  %783 = lshr i32 %782, 31
  %784 = lshr i32 %768, 31
  %785 = add nuw nsw i32 %784, %783
  %786 = icmp eq i32 %785, 2
  %787 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %786, i32 noundef %756, i32 noundef 8, i32 noundef %758) #3
  %788 = zext i1 %787 to i8
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %788, ptr %789, align 1
  store ptr %757, ptr %MEMORY, align 4
  br label %790

790:                                              ; preds = %753
  %791 = load i32, ptr %NEXT_PC, align 4
  store i32 %791, ptr %PC, align 4
  %792 = add i32 %791, 4
  store i32 %792, ptr %NEXT_PC, align 4
  %793 = load i32, ptr %EBP, align 4
  %794 = load i32, ptr %SSBASE, align 4
  %795 = sub i32 %793, 17
  %796 = add i32 %795, %794
  %797 = load ptr, ptr %MEMORY, align 4
  %798 = call noundef ptr @__remill_write_memory_8(ptr noundef %797, i32 noundef %796, i8 noundef zeroext 1) #3
  store ptr %798, ptr %MEMORY, align 4
  br label %799

799:                                              ; preds = %790
  %800 = load i32, ptr %NEXT_PC, align 4
  store i32 %800, ptr %PC, align 4
  %801 = add i32 %800, 3
  store i32 %801, ptr %NEXT_PC, align 4
  %802 = load i32, ptr %EBP, align 4
  %803 = sub i32 %802, 48
  %804 = load ptr, ptr %MEMORY, align 4
  store i32 %803, ptr %EAX, align 4
  store ptr %804, ptr %MEMORY, align 4
  br label %805

805:                                              ; preds = %799
  %806 = load i32, ptr %NEXT_PC, align 4
  store i32 %806, ptr %PC, align 4
  %807 = add i32 %806, 2
  store i32 %807, ptr %NEXT_PC, align 4
  %808 = load i32, ptr %ESP, align 4
  %809 = load ptr, ptr %MEMORY, align 4
  store i32 %808, ptr %ECX, align 4
  store ptr %809, ptr %MEMORY, align 4
  br label %810

810:                                              ; preds = %805
  %811 = load i32, ptr %NEXT_PC, align 4
  store i32 %811, ptr %PC, align 4
  %812 = add i32 %811, 1
  store i32 %812, ptr %NEXT_PC, align 4
  %813 = load i32, ptr %EAX, align 4
  %814 = load ptr, ptr %MEMORY, align 4
  %815 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %816 = load i32, ptr %815, align 8
  %817 = add i32 %816, -4
  %818 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %819 = load i32, ptr %818, align 8
  %820 = add i32 %817, %819
  %821 = call noundef ptr @__remill_write_memory_32(ptr noundef %814, i32 noundef %820, i32 noundef %813) #3
  store i32 %817, ptr %815, align 8
  store ptr %821, ptr %MEMORY, align 4
  br label %822

822:                                              ; preds = %810
  %823 = load i32, ptr %NEXT_PC, align 4
  store i32 %823, ptr %PC, align 4
  %824 = add i32 %823, 5
  store i32 %824, ptr %NEXT_PC, align 4
  %825 = load i32, ptr %NEXT_PC, align 4
  %826 = add i32 %825, 1137
  %827 = load i32, ptr %NEXT_PC, align 4
  %828 = load ptr, ptr %MEMORY, align 4
  %829 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %830 = load i32, ptr %829, align 8
  %831 = add i32 %830, -4
  %832 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %833 = load i32, ptr %832, align 8
  %834 = add i32 %831, %833
  %835 = call noundef ptr @__remill_write_memory_32(ptr noundef %828, i32 noundef %834, i32 noundef %827) #3
  store i32 %831, ptr %829, align 8
  %836 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %826, ptr %836, align 8
  store i32 %826, ptr %NEXT_PC, align 4
  store i32 %827, ptr %RETURN_PC, align 4
  store ptr %835, ptr %MEMORY, align 4
  %837 = load ptr, ptr %MEMORY, align 4
  %838 = load i32, ptr %PC, align 4
  %839 = call ptr @sub_40d7c0(ptr %state, i32 %838, ptr %837)
  %840 = load i32, ptr %RETURN_PC, align 4
  store i32 %840, ptr %NEXT_PC, align 4
  br label %841

841:                                              ; preds = %822
  %842 = load i32, ptr %NEXT_PC, align 4
  store i32 %842, ptr %PC, align 4
  %843 = add i32 %842, 5
  store i32 %843, ptr %NEXT_PC, align 4
  %844 = load i32, ptr %NEXT_PC, align 4
  %845 = add i32 %844, 9036
  %846 = load i32, ptr %NEXT_PC, align 4
  %847 = load ptr, ptr %MEMORY, align 4
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %849 = load i32, ptr %848, align 8
  %850 = add i32 %849, -4
  %851 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %852 = load i32, ptr %851, align 8
  %853 = add i32 %850, %852
  %854 = call noundef ptr @__remill_write_memory_32(ptr noundef %847, i32 noundef %853, i32 noundef %846) #3
  store i32 %850, ptr %848, align 8
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %845, ptr %855, align 8
  store i32 %845, ptr %NEXT_PC, align 4
  store i32 %846, ptr %RETURN_PC, align 4
  store ptr %854, ptr %MEMORY, align 4
  %856 = load ptr, ptr %MEMORY, align 4
  %857 = load i32, ptr %PC, align 4
  %858 = call ptr @sub_40f6a0(ptr %state, i32 %857, ptr %856)
  %859 = load i32, ptr %RETURN_PC, align 4
  store i32 %859, ptr %NEXT_PC, align 4
  br label %860

860:                                              ; preds = %841
  %861 = load i32, ptr %NEXT_PC, align 4
  store i32 %861, ptr %PC, align 4
  %862 = add i32 %861, 2
  store i32 %862, ptr %NEXT_PC, align 4
  %863 = load i32, ptr %NEXT_PC, align 4
  %864 = add i32 %863, 4
  %865 = load ptr, ptr %MEMORY, align 4
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %864, ptr %866, align 8
  store i32 %864, ptr %NEXT_PC, align 4
  store ptr %865, ptr %MEMORY, align 4
  br label %867

867:                                              ; preds = %860, %665
  %868 = load i32, ptr %NEXT_PC, align 4
  store i32 %868, ptr %PC, align 4
  %869 = add i32 %868, 3
  store i32 %869, ptr %NEXT_PC, align 4
  %870 = load i32, ptr %ESI, align 4
  %871 = load i32, ptr %DSBASE, align 4
  %872 = add i32 %870, 124
  %873 = add i32 %872, %871
  %874 = load ptr, ptr %MEMORY, align 4
  %875 = call noundef i32 @__remill_read_memory_32(ptr noundef %874, i32 noundef %873) #3
  store i32 %875, ptr %ECX, align 4
  store ptr %874, ptr %MEMORY, align 4
  br label %876

876:                                              ; preds = %867
  %877 = load i32, ptr %NEXT_PC, align 4
  store i32 %877, ptr %PC, align 4
  %878 = add i32 %877, 3
  store i32 %878, ptr %NEXT_PC, align 4
  %879 = load i32, ptr %EBP, align 4
  %880 = sub i32 %879, 56
  %881 = load ptr, ptr %MEMORY, align 4
  store i32 %880, ptr %EAX, align 4
  store ptr %881, ptr %MEMORY, align 4
  br label %882

882:                                              ; preds = %876
  %883 = load i32, ptr %NEXT_PC, align 4
  store i32 %883, ptr %PC, align 4
  %884 = add i32 %883, 2
  store i32 %884, ptr %NEXT_PC, align 4
  %885 = load i32, ptr %ECX, align 4
  %886 = load i32, ptr %EBX, align 4
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = add i32 %886, %885
  store i32 %888, ptr %ECX, align 4
  %889 = icmp ult i32 %888, %885
  %890 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %889, i32 noundef %885, i32 noundef %886, i32 noundef %888) #3
  %891 = zext i1 %890 to i8
  %892 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %891, ptr %892, align 1
  %893 = trunc i32 %888 to i8
  %894 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %893)
  %895 = and i8 %894, 1
  %896 = xor i8 %895, 1
  %897 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %896, ptr %897, align 1
  %898 = xor i32 %888, %885
  %899 = xor i32 %898, %886
  %900 = trunc i32 %899 to i8
  %901 = lshr i8 %900, 4
  %902 = and i8 %901, 1
  %903 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %902, ptr %903, align 1
  %904 = icmp eq i32 %888, 0
  %905 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %904, i32 noundef %885, i32 noundef %886, i32 noundef %888) #3
  %906 = zext i1 %905 to i8
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %906, ptr %907, align 1
  %908 = icmp slt i32 %888, 0
  %909 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %908, i32 noundef %885, i32 noundef %886, i32 noundef %888) #3
  %910 = zext i1 %909 to i8
  %911 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %910, ptr %911, align 1
  %912 = lshr i32 %898, 31
  %913 = xor i32 %888, %886
  %914 = lshr i32 %913, 31
  %915 = add nuw nsw i32 %912, %914
  %916 = icmp eq i32 %915, 2
  %917 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %916, i32 noundef %885, i32 noundef %886, i32 noundef %888) #3
  %918 = zext i1 %917 to i8
  %919 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %918, ptr %919, align 1
  store ptr %887, ptr %MEMORY, align 4
  br label %920

920:                                              ; preds = %882
  %921 = load i32, ptr %NEXT_PC, align 4
  store i32 %921, ptr %PC, align 4
  %922 = add i32 %921, 1
  store i32 %922, ptr %NEXT_PC, align 4
  %923 = load i32, ptr %EAX, align 4
  %924 = load ptr, ptr %MEMORY, align 4
  %925 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %926 = load i32, ptr %925, align 8
  %927 = add i32 %926, -4
  %928 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %929 = load i32, ptr %928, align 8
  %930 = add i32 %927, %929
  %931 = call noundef ptr @__remill_write_memory_32(ptr noundef %924, i32 noundef %930, i32 noundef %923) #3
  store i32 %927, ptr %925, align 8
  store ptr %931, ptr %MEMORY, align 4
  br label %932

932:                                              ; preds = %920
  %933 = load i32, ptr %NEXT_PC, align 4
  store i32 %933, ptr %PC, align 4
  %934 = add i32 %933, 5
  store i32 %934, ptr %NEXT_PC, align 4
  %935 = load i32, ptr %NEXT_PC, align 4
  %936 = sub i32 %935, 15192
  %937 = load i32, ptr %NEXT_PC, align 4
  %938 = load ptr, ptr %MEMORY, align 4
  %939 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %940 = load i32, ptr %939, align 8
  %941 = add i32 %940, -4
  %942 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %943 = load i32, ptr %942, align 8
  %944 = add i32 %941, %943
  %945 = call noundef ptr @__remill_write_memory_32(ptr noundef %938, i32 noundef %944, i32 noundef %937) #3
  store i32 %941, ptr %939, align 8
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %936, ptr %946, align 8
  store i32 %936, ptr %NEXT_PC, align 4
  store i32 %937, ptr %RETURN_PC, align 4
  store ptr %945, ptr %MEMORY, align 4
  %947 = load ptr, ptr %MEMORY, align 4
  %948 = load i32, ptr %PC, align 4
  %949 = call ptr @sub_409810(ptr %state, i32 %948, ptr %947)
  %950 = load i32, ptr %RETURN_PC, align 4
  store i32 %950, ptr %NEXT_PC, align 4
  br label %951

951:                                              ; preds = %932
  %952 = load i32, ptr %NEXT_PC, align 4
  store i32 %952, ptr %PC, align 4
  %953 = add i32 %952, 4
  store i32 %953, ptr %NEXT_PC, align 4
  %954 = load i32, ptr %EBP, align 4
  %955 = load i32, ptr %SSBASE, align 4
  %956 = sub i32 %954, 4
  %957 = add i32 %956, %955
  %958 = load ptr, ptr %MEMORY, align 4
  %959 = call noundef ptr @__remill_write_memory_8(ptr noundef %958, i32 noundef %957, i8 noundef zeroext 1) #3
  store ptr %959, ptr %MEMORY, align 4
  br label %960

960:                                              ; preds = %951
  %961 = load i32, ptr %NEXT_PC, align 4
  store i32 %961, ptr %PC, align 4
  %962 = add i32 %961, 3
  store i32 %962, ptr %NEXT_PC, align 4
  %963 = load i32, ptr %EBP, align 4
  %964 = load i32, ptr %SSBASE, align 4
  %965 = sub i32 %963, 56
  %966 = add i32 %965, %964
  %967 = load ptr, ptr %MEMORY, align 4
  %968 = call noundef i32 @__remill_read_memory_32(ptr noundef %967, i32 noundef %966) #3
  store i32 %968, ptr %EDI, align 4
  store ptr %967, ptr %MEMORY, align 4
  br label %969

969:                                              ; preds = %960
  %970 = load i32, ptr %NEXT_PC, align 4
  store i32 %970, ptr %PC, align 4
  %971 = add i32 %970, 2
  store i32 %971, ptr %NEXT_PC, align 4
  %972 = load i32, ptr %EDI, align 4
  %973 = load i32, ptr %EDI, align 4
  %974 = load ptr, ptr %MEMORY, align 4
  %975 = and i32 %973, %972
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %976, align 1
  %977 = trunc i32 %975 to i8
  %978 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %977)
  %979 = and i8 %978, 1
  %980 = xor i8 %979, 1
  %981 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %980, ptr %981, align 1
  %982 = icmp eq i32 %975, 0
  %983 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %982, i32 noundef %972, i32 noundef %973, i32 noundef %975) #3
  %984 = zext i1 %983 to i8
  %985 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %984, ptr %985, align 1
  %986 = icmp slt i32 %975, 0
  %987 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %986, i32 noundef %972, i32 noundef %973, i32 noundef %975) #3
  %988 = zext i1 %987 to i8
  %989 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %988, ptr %989, align 1
  %990 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %990, align 1
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %991, align 1
  %992 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %992, ptr %991, align 1
  store ptr %974, ptr %MEMORY, align 4
  br label %993

993:                                              ; preds = %969
  %994 = load i32, ptr %NEXT_PC, align 4
  store i32 %994, ptr %PC, align 4
  %995 = add i32 %994, 2
  store i32 %995, ptr %NEXT_PC, align 4
  %996 = load i32, ptr %NEXT_PC, align 4
  %997 = add i32 %996, 36
  %998 = load i32, ptr %NEXT_PC, align 4
  %999 = load ptr, ptr %MEMORY, align 4
  %1000 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1001 = load i8, ptr %1000, align 1
  %1002 = icmp ne i8 %1001, 0
  %1003 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1002) #4
  %1004 = zext i1 %1003 to i8
  store i8 %1004, ptr %BRANCH_TAKEN, align 1
  %1005 = select i1 %1003, i32 %997, i32 %998
  store i32 %1005, ptr %NEXT_PC, align 4
  store ptr %999, ptr %MEMORY, align 4
  %1006 = load i8, ptr %BRANCH_TAKEN, align 1
  %1007 = icmp eq i8 %1006, 1
  br i1 %1007, label %1008, label %1017

1008:                                             ; preds = %1200, %993
  %1009 = load i32, ptr %NEXT_PC, align 4
  store i32 %1009, ptr %PC, align 4
  %1010 = add i32 %1009, 3
  store i32 %1010, ptr %NEXT_PC, align 4
  %1011 = load i32, ptr %ESI, align 4
  %1012 = load i32, ptr %DSBASE, align 4
  %1013 = add i32 %1011, 124
  %1014 = add i32 %1013, %1012
  %1015 = load ptr, ptr %MEMORY, align 4
  %1016 = call noundef i32 @__remill_read_memory_32(ptr noundef %1015, i32 noundef %1014) #3
  store i32 %1016, ptr %ECX, align 4
  store ptr %1015, ptr %MEMORY, align 4
  br label %1209

1017:                                             ; preds = %993
  %1018 = load i32, ptr %NEXT_PC, align 4
  store i32 %1018, ptr %PC, align 4
  %1019 = add i32 %1018, 3
  store i32 %1019, ptr %NEXT_PC, align 4
  %1020 = load i32, ptr %ESI, align 4
  %1021 = load i32, ptr %DSBASE, align 4
  %1022 = add i32 %1020, 124
  %1023 = add i32 %1022, %1021
  %1024 = load ptr, ptr %MEMORY, align 4
  %1025 = call noundef i32 @__remill_read_memory_32(ptr noundef %1024, i32 noundef %1023) #3
  store i32 %1025, ptr %ESI, align 4
  store ptr %1024, ptr %MEMORY, align 4
  br label %1026

1026:                                             ; preds = %1017
  %1027 = load i32, ptr %NEXT_PC, align 4
  store i32 %1027, ptr %PC, align 4
  %1028 = add i32 %1027, 3
  store i32 %1028, ptr %NEXT_PC, align 4
  %1029 = load i32, ptr %ESP, align 4
  %1030 = load ptr, ptr %MEMORY, align 4
  %1031 = sub i32 %1029, 8
  store i32 %1031, ptr %ESP, align 4
  %1032 = icmp ult i32 %1029, 8
  %1033 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1032, i32 noundef %1029, i32 noundef 8, i32 noundef %1031) #3
  %1034 = zext i1 %1033 to i8
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1034, ptr %1035, align 1
  %1036 = trunc i32 %1031 to i8
  %1037 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1036)
  %1038 = and i8 %1037, 1
  %1039 = xor i8 %1038, 1
  %1040 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1039, ptr %1040, align 1
  %1041 = xor i32 %1031, %1029
  %1042 = xor i32 %1041, 8
  %1043 = trunc i32 %1042 to i8
  %1044 = lshr i8 %1043, 4
  %1045 = and i8 %1044, 1
  %1046 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1045, ptr %1046, align 1
  %1047 = icmp eq i32 %1029, 8
  %1048 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1047, i32 noundef %1029, i32 noundef 8, i32 noundef %1031) #3
  %1049 = zext i1 %1048 to i8
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1049, ptr %1050, align 1
  %1051 = icmp slt i32 %1031, 0
  %1052 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1051, i32 noundef %1029, i32 noundef 8, i32 noundef %1031) #3
  %1053 = zext i1 %1052 to i8
  %1054 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1053, ptr %1054, align 1
  %1055 = xor i32 8, %1029
  %1056 = lshr i32 %1055, 31
  %1057 = lshr i32 %1041, 31
  %1058 = add nuw nsw i32 %1057, %1056
  %1059 = icmp eq i32 %1058, 2
  %1060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1059, i32 noundef %1029, i32 noundef 8, i32 noundef %1031) #3
  %1061 = zext i1 %1060 to i8
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1061, ptr %1062, align 1
  store ptr %1030, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1026
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 3
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load i32, ptr %EDI, align 4
  %1067 = load i32, ptr %DSBASE, align 4
  %1068 = add i32 %1066, 68
  %1069 = add i32 %1068, %1067
  %1070 = load ptr, ptr %MEMORY, align 4
  %1071 = call noundef i32 @__remill_read_memory_32(ptr noundef %1070, i32 noundef %1069) #3
  store i32 %1071, ptr %EDI, align 4
  store ptr %1070, ptr %MEMORY, align 4
  br label %1072

1072:                                             ; preds = %1063
  %1073 = load i32, ptr %NEXT_PC, align 4
  store i32 %1073, ptr %PC, align 4
  %1074 = add i32 %1073, 2
  store i32 %1074, ptr %NEXT_PC, align 4
  %1075 = load i32, ptr %ESP, align 4
  %1076 = load ptr, ptr %MEMORY, align 4
  store i32 %1075, ptr %ECX, align 4
  store ptr %1076, ptr %MEMORY, align 4
  br label %1077

1077:                                             ; preds = %1072
  %1078 = load i32, ptr %NEXT_PC, align 4
  store i32 %1078, ptr %PC, align 4
  %1079 = add i32 %1078, 2
  store i32 %1079, ptr %NEXT_PC, align 4
  %1080 = load i32, ptr %ESI, align 4
  %1081 = load i32, ptr %EBX, align 4
  %1082 = load ptr, ptr %MEMORY, align 4
  %1083 = add i32 %1081, %1080
  store i32 %1083, ptr %ESI, align 4
  %1084 = icmp ult i32 %1083, %1080
  %1085 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1084, i32 noundef %1080, i32 noundef %1081, i32 noundef %1083) #3
  %1086 = zext i1 %1085 to i8
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1086, ptr %1087, align 1
  %1088 = trunc i32 %1083 to i8
  %1089 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1088)
  %1090 = and i8 %1089, 1
  %1091 = xor i8 %1090, 1
  %1092 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1091, ptr %1092, align 1
  %1093 = xor i32 %1083, %1080
  %1094 = xor i32 %1093, %1081
  %1095 = trunc i32 %1094 to i8
  %1096 = lshr i8 %1095, 4
  %1097 = and i8 %1096, 1
  %1098 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1097, ptr %1098, align 1
  %1099 = icmp eq i32 %1083, 0
  %1100 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1099, i32 noundef %1080, i32 noundef %1081, i32 noundef %1083) #3
  %1101 = zext i1 %1100 to i8
  %1102 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1101, ptr %1102, align 1
  %1103 = icmp slt i32 %1083, 0
  %1104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1103, i32 noundef %1080, i32 noundef %1081, i32 noundef %1083) #3
  %1105 = zext i1 %1104 to i8
  %1106 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1105, ptr %1106, align 1
  %1107 = lshr i32 %1093, 31
  %1108 = xor i32 %1083, %1081
  %1109 = lshr i32 %1108, 31
  %1110 = add nuw nsw i32 %1107, %1109
  %1111 = icmp eq i32 %1110, 2
  %1112 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1111, i32 noundef %1080, i32 noundef %1081, i32 noundef %1083) #3
  %1113 = zext i1 %1112 to i8
  %1114 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1113, ptr %1114, align 1
  store ptr %1082, ptr %MEMORY, align 4
  br label %1115

1115:                                             ; preds = %1077
  %1116 = load i32, ptr %NEXT_PC, align 4
  store i32 %1116, ptr %PC, align 4
  %1117 = add i32 %1116, 2
  store i32 %1117, ptr %NEXT_PC, align 4
  %1118 = load ptr, ptr %MEMORY, align 4
  %1119 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1120 = load i32, ptr %1119, align 8
  %1121 = add i32 %1120, -4
  %1122 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1123 = load i32, ptr %1122, align 8
  %1124 = add i32 %1121, %1123
  %1125 = call noundef ptr @__remill_write_memory_32(ptr noundef %1118, i32 noundef %1124, i32 noundef 0) #3
  store i32 %1121, ptr %1119, align 8
  store ptr %1125, ptr %MEMORY, align 4
  br label %1126

1126:                                             ; preds = %1115
  %1127 = load i32, ptr %NEXT_PC, align 4
  store i32 %1127, ptr %PC, align 4
  %1128 = add i32 %1127, 5
  store i32 %1128, ptr %NEXT_PC, align 4
  %1129 = load i32, ptr %NEXT_PC, align 4
  %1130 = add i32 %1129, 905
  %1131 = load i32, ptr %NEXT_PC, align 4
  %1132 = load ptr, ptr %MEMORY, align 4
  %1133 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1134 = load i32, ptr %1133, align 8
  %1135 = add i32 %1134, -4
  %1136 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1137 = load i32, ptr %1136, align 8
  %1138 = add i32 %1135, %1137
  %1139 = call noundef ptr @__remill_write_memory_32(ptr noundef %1132, i32 noundef %1138, i32 noundef %1131) #3
  store i32 %1135, ptr %1133, align 8
  %1140 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1130, ptr %1140, align 8
  store i32 %1130, ptr %NEXT_PC, align 4
  store i32 %1131, ptr %RETURN_PC, align 4
  store ptr %1139, ptr %MEMORY, align 4
  %1141 = load ptr, ptr %MEMORY, align 4
  %1142 = load i32, ptr %PC, align 4
  %1143 = call ptr @sub_40d710(ptr %state, i32 %1142, ptr %1141)
  %1144 = load i32, ptr %RETURN_PC, align 4
  store i32 %1144, ptr %NEXT_PC, align 4
  br label %1145

1145:                                             ; preds = %1126
  %1146 = load i32, ptr %NEXT_PC, align 4
  store i32 %1146, ptr %PC, align 4
  %1147 = add i32 %1146, 2
  store i32 %1147, ptr %NEXT_PC, align 4
  %1148 = load i32, ptr %ESI, align 4
  %1149 = load ptr, ptr %MEMORY, align 4
  store i32 %1148, ptr %ECX, align 4
  store ptr %1149, ptr %MEMORY, align 4
  br label %1150

1150:                                             ; preds = %1145
  %1151 = load i32, ptr %NEXT_PC, align 4
  store i32 %1151, ptr %PC, align 4
  %1152 = add i32 %1151, 5
  store i32 %1152, ptr %NEXT_PC, align 4
  %1153 = load i32, ptr %NEXT_PC, align 4
  %1154 = sub i32 %1153, 15054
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
  %1167 = call ptr @sub_4098c0(ptr %state, i32 %1166, ptr %1165)
  %1168 = load i32, ptr %RETURN_PC, align 4
  store i32 %1168, ptr %NEXT_PC, align 4
  br label %1169

1169:                                             ; preds = %1150
  %1170 = load i32, ptr %NEXT_PC, align 4
  store i32 %1170, ptr %PC, align 4
  %1171 = add i32 %1170, 1
  store i32 %1171, ptr %NEXT_PC, align 4
  %1172 = load i32, ptr %EDI, align 4
  %1173 = load ptr, ptr %MEMORY, align 4
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1175 = load i32, ptr %1174, align 8
  %1176 = add i32 %1175, -4
  %1177 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1178 = load i32, ptr %1177, align 8
  %1179 = add i32 %1176, %1178
  %1180 = call noundef ptr @__remill_write_memory_32(ptr noundef %1173, i32 noundef %1179, i32 noundef %1172) #3
  store i32 %1176, ptr %1174, align 8
  store ptr %1180, ptr %MEMORY, align 4
  br label %1181

1181:                                             ; preds = %1169
  %1182 = load i32, ptr %NEXT_PC, align 4
  store i32 %1182, ptr %PC, align 4
  %1183 = add i32 %1182, 5
  store i32 %1183, ptr %NEXT_PC, align 4
  %1184 = load i32, ptr %NEXT_PC, align 4
  %1185 = add i32 %1184, 9516
  %1186 = load i32, ptr %NEXT_PC, align 4
  %1187 = load ptr, ptr %MEMORY, align 4
  %1188 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1189 = load i32, ptr %1188, align 8
  %1190 = add i32 %1189, -4
  %1191 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1192 = load i32, ptr %1191, align 8
  %1193 = add i32 %1190, %1192
  %1194 = call noundef ptr @__remill_write_memory_32(ptr noundef %1187, i32 noundef %1193, i32 noundef %1186) #3
  store i32 %1190, ptr %1188, align 8
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1185, ptr %1195, align 8
  store i32 %1185, ptr %NEXT_PC, align 4
  store i32 %1186, ptr %RETURN_PC, align 4
  store ptr %1194, ptr %MEMORY, align 4
  %1196 = load ptr, ptr %MEMORY, align 4
  %1197 = load i32, ptr %PC, align 4
  %1198 = call ptr @sub_40f8c0(ptr %state, i32 %1197, ptr %1196)
  %1199 = load i32, ptr %RETURN_PC, align 4
  store i32 %1199, ptr %NEXT_PC, align 4
  br label %1200

1200:                                             ; preds = %1181
  %1201 = load i32, ptr %NEXT_PC, align 4
  store i32 %1201, ptr %PC, align 4
  %1202 = add i32 %1201, 3
  store i32 %1202, ptr %NEXT_PC, align 4
  %1203 = load i32, ptr %EBP, align 4
  %1204 = load i32, ptr %SSBASE, align 4
  %1205 = sub i32 %1203, 28
  %1206 = add i32 %1205, %1204
  %1207 = load ptr, ptr %MEMORY, align 4
  %1208 = call noundef i32 @__remill_read_memory_32(ptr noundef %1207, i32 noundef %1206) #3
  store i32 %1208, ptr %ESI, align 4
  store ptr %1207, ptr %MEMORY, align 4
  br label %1008

1209:                                             ; preds = %1008
  %1210 = load i32, ptr %NEXT_PC, align 4
  store i32 %1210, ptr %PC, align 4
  %1211 = add i32 %1210, 3
  store i32 %1211, ptr %NEXT_PC, align 4
  %1212 = load i32, ptr %ESP, align 4
  %1213 = load ptr, ptr %MEMORY, align 4
  %1214 = sub i32 %1212, 8
  store i32 %1214, ptr %ESP, align 4
  %1215 = icmp ult i32 %1212, 8
  %1216 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1215, i32 noundef %1212, i32 noundef 8, i32 noundef %1214) #3
  %1217 = zext i1 %1216 to i8
  %1218 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1217, ptr %1218, align 1
  %1219 = trunc i32 %1214 to i8
  %1220 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1219)
  %1221 = and i8 %1220, 1
  %1222 = xor i8 %1221, 1
  %1223 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1222, ptr %1223, align 1
  %1224 = xor i32 %1214, %1212
  %1225 = xor i32 %1224, 8
  %1226 = trunc i32 %1225 to i8
  %1227 = lshr i8 %1226, 4
  %1228 = and i8 %1227, 1
  %1229 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1228, ptr %1229, align 1
  %1230 = icmp eq i32 %1212, 8
  %1231 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1230, i32 noundef %1212, i32 noundef 8, i32 noundef %1214) #3
  %1232 = zext i1 %1231 to i8
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1232, ptr %1233, align 1
  %1234 = icmp slt i32 %1214, 0
  %1235 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1234, i32 noundef %1212, i32 noundef 8, i32 noundef %1214) #3
  %1236 = zext i1 %1235 to i8
  %1237 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1236, ptr %1237, align 1
  %1238 = xor i32 8, %1212
  %1239 = lshr i32 %1238, 31
  %1240 = lshr i32 %1224, 31
  %1241 = add nuw nsw i32 %1240, %1239
  %1242 = icmp eq i32 %1241, 2
  %1243 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1242, i32 noundef %1212, i32 noundef 8, i32 noundef %1214) #3
  %1244 = zext i1 %1243 to i8
  %1245 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1244, ptr %1245, align 1
  store ptr %1213, ptr %MEMORY, align 4
  br label %1246

1246:                                             ; preds = %1209
  %1247 = load i32, ptr %NEXT_PC, align 4
  store i32 %1247, ptr %PC, align 4
  %1248 = add i32 %1247, 2
  store i32 %1248, ptr %NEXT_PC, align 4
  %1249 = load i32, ptr %ESP, align 4
  %1250 = load ptr, ptr %MEMORY, align 4
  store i32 %1249, ptr %EDI, align 4
  store ptr %1250, ptr %MEMORY, align 4
  br label %1251

1251:                                             ; preds = %1246
  %1252 = load i32, ptr %NEXT_PC, align 4
  store i32 %1252, ptr %PC, align 4
  %1253 = add i32 %1252, 2
  store i32 %1253, ptr %NEXT_PC, align 4
  %1254 = load i32, ptr %ECX, align 4
  %1255 = load i32, ptr %EBX, align 4
  %1256 = load ptr, ptr %MEMORY, align 4
  %1257 = add i32 %1255, %1254
  store i32 %1257, ptr %ECX, align 4
  %1258 = icmp ult i32 %1257, %1254
  %1259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1258, i32 noundef %1254, i32 noundef %1255, i32 noundef %1257) #3
  %1260 = zext i1 %1259 to i8
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1260, ptr %1261, align 1
  %1262 = trunc i32 %1257 to i8
  %1263 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1262)
  %1264 = and i8 %1263, 1
  %1265 = xor i8 %1264, 1
  %1266 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1265, ptr %1266, align 1
  %1267 = xor i32 %1257, %1254
  %1268 = xor i32 %1267, %1255
  %1269 = trunc i32 %1268 to i8
  %1270 = lshr i8 %1269, 4
  %1271 = and i8 %1270, 1
  %1272 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1271, ptr %1272, align 1
  %1273 = icmp eq i32 %1257, 0
  %1274 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1273, i32 noundef %1254, i32 noundef %1255, i32 noundef %1257) #3
  %1275 = zext i1 %1274 to i8
  %1276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1275, ptr %1276, align 1
  %1277 = icmp slt i32 %1257, 0
  %1278 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1277, i32 noundef %1254, i32 noundef %1255, i32 noundef %1257) #3
  %1279 = zext i1 %1278 to i8
  %1280 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1279, ptr %1280, align 1
  %1281 = lshr i32 %1267, 31
  %1282 = xor i32 %1257, %1255
  %1283 = lshr i32 %1282, 31
  %1284 = add nuw nsw i32 %1281, %1283
  %1285 = icmp eq i32 %1284, 2
  %1286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1285, i32 noundef %1254, i32 noundef %1255, i32 noundef %1257) #3
  %1287 = zext i1 %1286 to i8
  %1288 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1287, ptr %1288, align 1
  store ptr %1256, ptr %MEMORY, align 4
  br label %1289

1289:                                             ; preds = %1251
  %1290 = load i32, ptr %NEXT_PC, align 4
  store i32 %1290, ptr %PC, align 4
  %1291 = add i32 %1290, 3
  store i32 %1291, ptr %NEXT_PC, align 4
  %1292 = load i32, ptr %EBP, align 4
  %1293 = load i32, ptr %SSBASE, align 4
  %1294 = sub i32 %1292, 40
  %1295 = add i32 %1294, %1293
  %1296 = load i32, ptr %ECX, align 4
  %1297 = load ptr, ptr %MEMORY, align 4
  %1298 = call noundef ptr @__remill_write_memory_32(ptr noundef %1297, i32 noundef %1295, i32 noundef %1296) #3
  store ptr %1298, ptr %MEMORY, align 4
  br label %1299

1299:                                             ; preds = %1289
  %1300 = load i32, ptr %NEXT_PC, align 4
  store i32 %1300, ptr %PC, align 4
  %1301 = add i32 %1300, 6
  store i32 %1301, ptr %NEXT_PC, align 4
  %1302 = load i32, ptr %EDI, align 4
  %1303 = load i32, ptr %DSBASE, align 4
  %1304 = add i32 %1302, %1303
  %1305 = load ptr, ptr %MEMORY, align 4
  %1306 = call noundef ptr @__remill_write_memory_32(ptr noundef %1305, i32 noundef %1304, i32 noundef 0) #3
  store ptr %1306, ptr %MEMORY, align 4
  br label %1307

1307:                                             ; preds = %1299
  %1308 = load i32, ptr %NEXT_PC, align 4
  store i32 %1308, ptr %PC, align 4
  %1309 = add i32 %1308, 7
  store i32 %1309, ptr %NEXT_PC, align 4
  %1310 = load i32, ptr %EDI, align 4
  %1311 = load i32, ptr %DSBASE, align 4
  %1312 = add i32 %1310, 4
  %1313 = add i32 %1312, %1311
  %1314 = load ptr, ptr %MEMORY, align 4
  %1315 = call noundef ptr @__remill_write_memory_32(ptr noundef %1314, i32 noundef %1313, i32 noundef 0) #3
  store ptr %1315, ptr %MEMORY, align 4
  br label %1316

1316:                                             ; preds = %1307
  %1317 = load i32, ptr %NEXT_PC, align 4
  store i32 %1317, ptr %PC, align 4
  %1318 = add i32 %1317, 3
  store i32 %1318, ptr %NEXT_PC, align 4
  %1319 = load i32, ptr %EBP, align 4
  %1320 = load i32, ptr %SSBASE, align 4
  %1321 = sub i32 %1319, 44
  %1322 = add i32 %1321, %1320
  %1323 = load ptr, ptr %MEMORY, align 4
  %1324 = call noundef i32 @__remill_read_memory_32(ptr noundef %1323, i32 noundef %1322) #3
  store i32 %1324, ptr %ECX, align 4
  store ptr %1323, ptr %MEMORY, align 4
  br label %1325

1325:                                             ; preds = %1316
  %1326 = load i32, ptr %NEXT_PC, align 4
  store i32 %1326, ptr %PC, align 4
  %1327 = add i32 %1326, 3
  store i32 %1327, ptr %NEXT_PC, align 4
  %1328 = load i32, ptr %EBP, align 4
  %1329 = load i32, ptr %SSBASE, align 4
  %1330 = sub i32 %1328, 48
  %1331 = add i32 %1330, %1329
  %1332 = load ptr, ptr %MEMORY, align 4
  %1333 = call noundef i32 @__remill_read_memory_32(ptr noundef %1332, i32 noundef %1331) #3
  store i32 %1333, ptr %EAX, align 4
  store ptr %1332, ptr %MEMORY, align 4
  br label %1334

1334:                                             ; preds = %1325
  %1335 = load i32, ptr %NEXT_PC, align 4
  store i32 %1335, ptr %PC, align 4
  %1336 = add i32 %1335, 3
  store i32 %1336, ptr %NEXT_PC, align 4
  %1337 = load i32, ptr %EBP, align 4
  %1338 = load i32, ptr %SSBASE, align 4
  %1339 = sub i32 %1337, 32
  %1340 = add i32 %1339, %1338
  %1341 = load i32, ptr %ECX, align 4
  %1342 = load ptr, ptr %MEMORY, align 4
  %1343 = call noundef ptr @__remill_write_memory_32(ptr noundef %1342, i32 noundef %1340, i32 noundef %1341) #3
  store ptr %1343, ptr %MEMORY, align 4
  br label %1344

1344:                                             ; preds = %1334
  %1345 = load i32, ptr %NEXT_PC, align 4
  store i32 %1345, ptr %PC, align 4
  %1346 = add i32 %1345, 3
  store i32 %1346, ptr %NEXT_PC, align 4
  %1347 = load i32, ptr %EBP, align 4
  %1348 = load i32, ptr %SSBASE, align 4
  %1349 = sub i32 %1347, 36
  %1350 = add i32 %1349, %1348
  %1351 = load i32, ptr %EAX, align 4
  %1352 = load ptr, ptr %MEMORY, align 4
  %1353 = call noundef ptr @__remill_write_memory_32(ptr noundef %1352, i32 noundef %1350, i32 noundef %1351) #3
  store ptr %1353, ptr %MEMORY, align 4
  br label %1354

1354:                                             ; preds = %1344
  %1355 = load i32, ptr %NEXT_PC, align 4
  store i32 %1355, ptr %PC, align 4
  %1356 = add i32 %1355, 2
  store i32 %1356, ptr %NEXT_PC, align 4
  %1357 = load i32, ptr %ECX, align 4
  %1358 = load i32, ptr %ECX, align 4
  %1359 = load ptr, ptr %MEMORY, align 4
  %1360 = and i32 %1358, %1357
  %1361 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1361, align 1
  %1362 = trunc i32 %1360 to i8
  %1363 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1362)
  %1364 = and i8 %1363, 1
  %1365 = xor i8 %1364, 1
  %1366 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1365, ptr %1366, align 1
  %1367 = icmp eq i32 %1360, 0
  %1368 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1367, i32 noundef %1357, i32 noundef %1358, i32 noundef %1360) #3
  %1369 = zext i1 %1368 to i8
  %1370 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1369, ptr %1370, align 1
  %1371 = icmp slt i32 %1360, 0
  %1372 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1371, i32 noundef %1357, i32 noundef %1358, i32 noundef %1360) #3
  %1373 = zext i1 %1372 to i8
  %1374 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1373, ptr %1374, align 1
  %1375 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1375, align 1
  %1376 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1376, align 1
  %1377 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1377, ptr %1376, align 1
  store ptr %1359, ptr %MEMORY, align 4
  br label %1378

1378:                                             ; preds = %1354
  %1379 = load i32, ptr %NEXT_PC, align 4
  store i32 %1379, ptr %PC, align 4
  %1380 = add i32 %1379, 2
  store i32 %1380, ptr %NEXT_PC, align 4
  %1381 = load i32, ptr %NEXT_PC, align 4
  %1382 = add i32 %1381, 55
  %1383 = load i32, ptr %NEXT_PC, align 4
  %1384 = load ptr, ptr %MEMORY, align 4
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1386 = load i8, ptr %1385, align 1
  %1387 = icmp ne i8 %1386, 0
  %1388 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1387) #4
  %1389 = zext i1 %1388 to i8
  store i8 %1389, ptr %BRANCH_TAKEN, align 1
  %1390 = select i1 %1388, i32 %1382, i32 %1383
  store i32 %1390, ptr %NEXT_PC, align 4
  store ptr %1384, ptr %MEMORY, align 4
  %1391 = load i8, ptr %BRANCH_TAKEN, align 1
  %1392 = icmp eq i8 %1391, 1
  br i1 %1392, label %1393, label %1402

1393:                                             ; preds = %1752, %1467, %1378
  %1394 = load i32, ptr %NEXT_PC, align 4
  store i32 %1394, ptr %PC, align 4
  %1395 = add i32 %1394, 3
  store i32 %1395, ptr %NEXT_PC, align 4
  %1396 = load i32, ptr %EBP, align 4
  %1397 = load i32, ptr %SSBASE, align 4
  %1398 = sub i32 %1396, 40
  %1399 = add i32 %1398, %1397
  %1400 = load ptr, ptr %MEMORY, align 4
  %1401 = call noundef i32 @__remill_read_memory_32(ptr noundef %1400, i32 noundef %1399) #3
  store i32 %1401, ptr %ECX, align 4
  store ptr %1400, ptr %MEMORY, align 4
  br label %1761

1402:                                             ; preds = %1378
  %1403 = load i32, ptr %NEXT_PC, align 4
  store i32 %1403, ptr %PC, align 4
  %1404 = add i32 %1403, 2
  store i32 %1404, ptr %NEXT_PC, align 4
  %1405 = load i32, ptr %ECX, align 4
  %1406 = load i32, ptr %DSBASE, align 4
  %1407 = add i32 %1405, %1406
  %1408 = load ptr, ptr %MEMORY, align 4
  %1409 = call noundef i32 @__remill_read_memory_32(ptr noundef %1408, i32 noundef %1407) #3
  store i32 %1409, ptr %EAX, align 4
  store ptr %1408, ptr %MEMORY, align 4
  br label %1410

1410:                                             ; preds = %1402
  %1411 = load i32, ptr %NEXT_PC, align 4
  store i32 %1411, ptr %PC, align 4
  %1412 = add i32 %1411, 3
  store i32 %1412, ptr %NEXT_PC, align 4
  %1413 = load i32, ptr %EAX, align 4
  %1414 = load i32, ptr %DSBASE, align 4
  %1415 = add i32 %1413, 4
  %1416 = add i32 %1415, %1414
  %1417 = load ptr, ptr %MEMORY, align 4
  %1418 = call noundef i32 @__remill_read_memory_32(ptr noundef %1417, i32 noundef %1416) #3
  store i32 %1418, ptr %EAX, align 4
  store ptr %1417, ptr %MEMORY, align 4
  br label %1419

1419:                                             ; preds = %1410
  %1420 = load i32, ptr %NEXT_PC, align 4
  store i32 %1420, ptr %PC, align 4
  %1421 = add i32 %1420, 2
  store i32 %1421, ptr %NEXT_PC, align 4
  %1422 = load i32, ptr %EAX, align 4
  %1423 = load i32, ptr %NEXT_PC, align 4
  %1424 = load ptr, ptr %MEMORY, align 4
  %1425 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1426 = load i32, ptr %1425, align 8
  %1427 = add i32 %1426, -4
  %1428 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1429 = load i32, ptr %1428, align 8
  %1430 = add i32 %1427, %1429
  %1431 = call noundef ptr @__remill_write_memory_32(ptr noundef %1424, i32 noundef %1430, i32 noundef %1423) #3
  store i32 %1427, ptr %1425, align 8
  %1432 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1422, ptr %1432, align 8
  store i32 %1422, ptr %NEXT_PC, align 4
  store i32 %1423, ptr %RETURN_PC, align 4
  store ptr %1431, ptr %MEMORY, align 4
  %1433 = load ptr, ptr %MEMORY, align 4
  %1434 = load i32, ptr %PC, align 4
  %1435 = call ptr @__remill_function_call(ptr %state, i32 %1434, ptr %1433)
  br label %1436

1436:                                             ; preds = %1419
  %1437 = load i32, ptr %RETURN_PC, align 4
  store i32 %1437, ptr %NEXT_PC, align 4
  br label %1438

1438:                                             ; preds = %1436
  %1439 = load i32, ptr %NEXT_PC, align 4
  store i32 %1439, ptr %PC, align 4
  %1440 = add i32 %1439, 2
  store i32 %1440, ptr %NEXT_PC, align 4
  %1441 = load i8, ptr %AL, align 1
  %1442 = zext i8 %1441 to i32
  %1443 = load i8, ptr %AL, align 1
  %1444 = zext i8 %1443 to i32
  %1445 = load ptr, ptr %MEMORY, align 4
  %1446 = and i32 %1444, %1442
  %1447 = trunc i32 %1446 to i8
  %1448 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1448, align 1
  %1449 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1447)
  %1450 = and i8 %1449, 1
  %1451 = xor i8 %1450, 1
  %1452 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1451, ptr %1452, align 1
  %1453 = and i32 %1446, 255
  %1454 = icmp eq i8 %1447, 0
  %1455 = and i32 %1442, 255
  %1456 = and i32 %1444, 255
  %1457 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1454, i32 noundef %1455, i32 noundef %1456, i32 noundef %1453) #3
  %1458 = zext i1 %1457 to i8
  %1459 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1458, ptr %1459, align 1
  %1460 = icmp slt i8 %1447, 0
  %1461 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1460, i32 noundef %1455, i32 noundef %1456, i32 noundef %1453) #3
  %1462 = zext i1 %1461 to i8
  %1463 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1462, ptr %1463, align 1
  %1464 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1464, align 1
  %1465 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1465, align 1
  %1466 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1466, ptr %1465, align 1
  store ptr %1445, ptr %MEMORY, align 4
  br label %1467

1467:                                             ; preds = %1438
  %1468 = load i32, ptr %NEXT_PC, align 4
  store i32 %1468, ptr %PC, align 4
  %1469 = add i32 %1468, 2
  store i32 %1469, ptr %NEXT_PC, align 4
  %1470 = load i32, ptr %NEXT_PC, align 4
  %1471 = add i32 %1470, 44
  %1472 = load i32, ptr %NEXT_PC, align 4
  %1473 = load ptr, ptr %MEMORY, align 4
  %1474 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1475 = load i8, ptr %1474, align 1
  %1476 = icmp ne i8 %1475, 0
  %1477 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1476) #4
  %1478 = zext i1 %1477 to i8
  store i8 %1478, ptr %BRANCH_TAKEN, align 1
  %1479 = select i1 %1477, i32 %1471, i32 %1472
  store i32 %1479, ptr %NEXT_PC, align 4
  store ptr %1473, ptr %MEMORY, align 4
  %1480 = load i8, ptr %BRANCH_TAKEN, align 1
  %1481 = icmp eq i8 %1480, 1
  br i1 %1481, label %1393, label %1482

1482:                                             ; preds = %1467
  %1483 = load i32, ptr %NEXT_PC, align 4
  store i32 %1483, ptr %PC, align 4
  %1484 = add i32 %1483, 3
  store i32 %1484, ptr %NEXT_PC, align 4
  %1485 = load i32, ptr %EDI, align 4
  %1486 = load i32, ptr %DSBASE, align 4
  %1487 = add i32 %1485, 4
  %1488 = add i32 %1487, %1486
  %1489 = load ptr, ptr %MEMORY, align 4
  %1490 = call noundef i32 @__remill_read_memory_32(ptr noundef %1489, i32 noundef %1488) #3
  store i32 %1490, ptr %ECX, align 4
  store ptr %1489, ptr %MEMORY, align 4
  br label %1491

1491:                                             ; preds = %1482
  %1492 = load i32, ptr %NEXT_PC, align 4
  store i32 %1492, ptr %PC, align 4
  %1493 = add i32 %1492, 2
  store i32 %1493, ptr %NEXT_PC, align 4
  %1494 = load i32, ptr %ECX, align 4
  %1495 = load i32, ptr %ECX, align 4
  %1496 = load ptr, ptr %MEMORY, align 4
  %1497 = and i32 %1495, %1494
  %1498 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1498, align 1
  %1499 = trunc i32 %1497 to i8
  %1500 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1499)
  %1501 = and i8 %1500, 1
  %1502 = xor i8 %1501, 1
  %1503 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1502, ptr %1503, align 1
  %1504 = icmp eq i32 %1497, 0
  %1505 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1504, i32 noundef %1494, i32 noundef %1495, i32 noundef %1497) #3
  %1506 = zext i1 %1505 to i8
  %1507 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1506, ptr %1507, align 1
  %1508 = icmp slt i32 %1497, 0
  %1509 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1508, i32 noundef %1494, i32 noundef %1495, i32 noundef %1497) #3
  %1510 = zext i1 %1509 to i8
  %1511 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1510, ptr %1511, align 1
  %1512 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1512, align 1
  %1513 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1513, align 1
  %1514 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1514, ptr %1513, align 1
  store ptr %1496, ptr %MEMORY, align 4
  br label %1515

1515:                                             ; preds = %1491
  %1516 = load i32, ptr %NEXT_PC, align 4
  store i32 %1516, ptr %PC, align 4
  %1517 = add i32 %1516, 2
  store i32 %1517, ptr %NEXT_PC, align 4
  %1518 = load i32, ptr %NEXT_PC, align 4
  %1519 = add i32 %1518, 26
  %1520 = load i32, ptr %NEXT_PC, align 4
  %1521 = load ptr, ptr %MEMORY, align 4
  %1522 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1523 = load i8, ptr %1522, align 1
  %1524 = icmp ne i8 %1523, 0
  %1525 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1524) #4
  %1526 = zext i1 %1525 to i8
  store i8 %1526, ptr %BRANCH_TAKEN, align 1
  %1527 = select i1 %1525, i32 %1519, i32 %1520
  store i32 %1527, ptr %NEXT_PC, align 4
  store ptr %1521, ptr %MEMORY, align 4
  %1528 = load i8, ptr %BRANCH_TAKEN, align 1
  %1529 = icmp eq i8 %1528, 1
  br i1 %1529, label %1530, label %1539

1530:                                             ; preds = %1696, %1650, %1604, %1515
  %1531 = load i32, ptr %NEXT_PC, align 4
  store i32 %1531, ptr %PC, align 4
  %1532 = add i32 %1531, 3
  store i32 %1532, ptr %NEXT_PC, align 4
  %1533 = load i32, ptr %EBP, align 4
  %1534 = load i32, ptr %SSBASE, align 4
  %1535 = sub i32 %1533, 32
  %1536 = add i32 %1535, %1534
  %1537 = load ptr, ptr %MEMORY, align 4
  %1538 = call noundef i32 @__remill_read_memory_32(ptr noundef %1537, i32 noundef %1536) #3
  store i32 %1538, ptr %EAX, align 4
  store ptr %1537, ptr %MEMORY, align 4
  br label %1733

1539:                                             ; preds = %1515
  %1540 = load i32, ptr %NEXT_PC, align 4
  store i32 %1540, ptr %PC, align 4
  %1541 = add i32 %1540, 2
  store i32 %1541, ptr %NEXT_PC, align 4
  %1542 = load i32, ptr %ECX, align 4
  %1543 = load i32, ptr %DSBASE, align 4
  %1544 = add i32 %1542, %1543
  %1545 = load ptr, ptr %MEMORY, align 4
  %1546 = call noundef i32 @__remill_read_memory_32(ptr noundef %1545, i32 noundef %1544) #3
  store i32 %1546, ptr %EAX, align 4
  store ptr %1545, ptr %MEMORY, align 4
  br label %1547

1547:                                             ; preds = %1539
  %1548 = load i32, ptr %NEXT_PC, align 4
  store i32 %1548, ptr %PC, align 4
  %1549 = add i32 %1548, 3
  store i32 %1549, ptr %NEXT_PC, align 4
  %1550 = load i32, ptr %EAX, align 4
  %1551 = load i32, ptr %DSBASE, align 4
  %1552 = add i32 %1550, 12
  %1553 = add i32 %1552, %1551
  %1554 = load ptr, ptr %MEMORY, align 4
  %1555 = call noundef i32 @__remill_read_memory_32(ptr noundef %1554, i32 noundef %1553) #3
  store i32 %1555, ptr %EAX, align 4
  store ptr %1554, ptr %MEMORY, align 4
  br label %1556

1556:                                             ; preds = %1547
  %1557 = load i32, ptr %NEXT_PC, align 4
  store i32 %1557, ptr %PC, align 4
  %1558 = add i32 %1557, 2
  store i32 %1558, ptr %NEXT_PC, align 4
  %1559 = load i32, ptr %EAX, align 4
  %1560 = load i32, ptr %NEXT_PC, align 4
  %1561 = load ptr, ptr %MEMORY, align 4
  %1562 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1563 = load i32, ptr %1562, align 8
  %1564 = add i32 %1563, -4
  %1565 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1566 = load i32, ptr %1565, align 8
  %1567 = add i32 %1564, %1566
  %1568 = call noundef ptr @__remill_write_memory_32(ptr noundef %1561, i32 noundef %1567, i32 noundef %1560) #3
  store i32 %1564, ptr %1562, align 8
  %1569 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1559, ptr %1569, align 8
  store i32 %1559, ptr %NEXT_PC, align 4
  store i32 %1560, ptr %RETURN_PC, align 4
  store ptr %1568, ptr %MEMORY, align 4
  %1570 = load ptr, ptr %MEMORY, align 4
  %1571 = load i32, ptr %PC, align 4
  %1572 = call ptr @__remill_function_call(ptr %state, i32 %1571, ptr %1570)
  br label %1573

1573:                                             ; preds = %1556
  %1574 = load i32, ptr %RETURN_PC, align 4
  store i32 %1574, ptr %NEXT_PC, align 4
  br label %1575

1575:                                             ; preds = %1573
  %1576 = load i32, ptr %NEXT_PC, align 4
  store i32 %1576, ptr %PC, align 4
  %1577 = add i32 %1576, 2
  store i32 %1577, ptr %NEXT_PC, align 4
  %1578 = load i8, ptr %AL, align 1
  %1579 = zext i8 %1578 to i32
  %1580 = load i8, ptr %AL, align 1
  %1581 = zext i8 %1580 to i32
  %1582 = load ptr, ptr %MEMORY, align 4
  %1583 = and i32 %1581, %1579
  %1584 = trunc i32 %1583 to i8
  %1585 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1585, align 1
  %1586 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1584)
  %1587 = and i8 %1586, 1
  %1588 = xor i8 %1587, 1
  %1589 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1588, ptr %1589, align 1
  %1590 = and i32 %1583, 255
  %1591 = icmp eq i8 %1584, 0
  %1592 = and i32 %1579, 255
  %1593 = and i32 %1581, 255
  %1594 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1591, i32 noundef %1592, i32 noundef %1593, i32 noundef %1590) #3
  %1595 = zext i1 %1594 to i8
  %1596 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1595, ptr %1596, align 1
  %1597 = icmp slt i8 %1584, 0
  %1598 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1597, i32 noundef %1592, i32 noundef %1593, i32 noundef %1590) #3
  %1599 = zext i1 %1598 to i8
  %1600 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1599, ptr %1600, align 1
  %1601 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1601, align 1
  %1602 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1602, align 1
  %1603 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1603, ptr %1602, align 1
  store ptr %1582, ptr %MEMORY, align 4
  br label %1604

1604:                                             ; preds = %1575
  %1605 = load i32, ptr %NEXT_PC, align 4
  store i32 %1605, ptr %PC, align 4
  %1606 = add i32 %1605, 2
  store i32 %1606, ptr %NEXT_PC, align 4
  %1607 = load i32, ptr %NEXT_PC, align 4
  %1608 = add i32 %1607, 15
  %1609 = load i32, ptr %NEXT_PC, align 4
  %1610 = load ptr, ptr %MEMORY, align 4
  %1611 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1612 = load i8, ptr %1611, align 1
  %1613 = icmp ne i8 %1612, 0
  %1614 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1613) #4
  %1615 = zext i1 %1614 to i8
  store i8 %1615, ptr %BRANCH_TAKEN, align 1
  %1616 = select i1 %1614, i32 %1608, i32 %1609
  store i32 %1616, ptr %NEXT_PC, align 4
  store ptr %1610, ptr %MEMORY, align 4
  %1617 = load i8, ptr %BRANCH_TAKEN, align 1
  %1618 = icmp eq i8 %1617, 1
  br i1 %1618, label %1530, label %1619

1619:                                             ; preds = %1604
  %1620 = load i32, ptr %NEXT_PC, align 4
  store i32 %1620, ptr %PC, align 4
  %1621 = add i32 %1620, 5
  store i32 %1621, ptr %NEXT_PC, align 4
  %1622 = load i32, ptr %DSBASE, align 4
  %1623 = add i32 13215164, %1622
  %1624 = load ptr, ptr %MEMORY, align 4
  %1625 = call noundef i32 @__remill_read_memory_32(ptr noundef %1624, i32 noundef %1623) #3
  store i32 %1625, ptr %EAX, align 4
  store ptr %1624, ptr %MEMORY, align 4
  br label %1626

1626:                                             ; preds = %1619
  %1627 = load i32, ptr %NEXT_PC, align 4
  store i32 %1627, ptr %PC, align 4
  %1628 = add i32 %1627, 2
  store i32 %1628, ptr %NEXT_PC, align 4
  %1629 = load i32, ptr %EAX, align 4
  %1630 = load i32, ptr %EAX, align 4
  %1631 = load ptr, ptr %MEMORY, align 4
  %1632 = and i32 %1630, %1629
  %1633 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1633, align 1
  %1634 = trunc i32 %1632 to i8
  %1635 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1634)
  %1636 = and i8 %1635, 1
  %1637 = xor i8 %1636, 1
  %1638 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1637, ptr %1638, align 1
  %1639 = icmp eq i32 %1632, 0
  %1640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1639, i32 noundef %1629, i32 noundef %1630, i32 noundef %1632) #3
  %1641 = zext i1 %1640 to i8
  %1642 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1641, ptr %1642, align 1
  %1643 = icmp slt i32 %1632, 0
  %1644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1643, i32 noundef %1629, i32 noundef %1630, i32 noundef %1632) #3
  %1645 = zext i1 %1644 to i8
  %1646 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1645, ptr %1646, align 1
  %1647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1647, align 1
  %1648 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1648, align 1
  %1649 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1649, ptr %1648, align 1
  store ptr %1631, ptr %MEMORY, align 4
  br label %1650

1650:                                             ; preds = %1626
  %1651 = load i32, ptr %NEXT_PC, align 4
  store i32 %1651, ptr %PC, align 4
  %1652 = add i32 %1651, 2
  store i32 %1652, ptr %NEXT_PC, align 4
  %1653 = load i32, ptr %NEXT_PC, align 4
  %1654 = add i32 %1653, 6
  %1655 = load i32, ptr %NEXT_PC, align 4
  %1656 = load ptr, ptr %MEMORY, align 4
  %1657 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1658 = load i8, ptr %1657, align 1
  %1659 = icmp ne i8 %1658, 0
  %1660 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1659) #4
  %1661 = zext i1 %1660 to i8
  store i8 %1661, ptr %BRANCH_TAKEN, align 1
  %1662 = select i1 %1660, i32 %1654, i32 %1655
  store i32 %1662, ptr %NEXT_PC, align 4
  store ptr %1656, ptr %MEMORY, align 4
  %1663 = load i8, ptr %BRANCH_TAKEN, align 1
  %1664 = icmp eq i8 %1663, 1
  br i1 %1664, label %1530, label %1665

1665:                                             ; preds = %1650
  %1666 = load i32, ptr %NEXT_PC, align 4
  store i32 %1666, ptr %PC, align 4
  %1667 = add i32 %1666, 1
  store i32 %1667, ptr %NEXT_PC, align 4
  %1668 = load i32, ptr %EDI, align 4
  %1669 = load ptr, ptr %MEMORY, align 4
  %1670 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1671 = load i32, ptr %1670, align 8
  %1672 = add i32 %1671, -4
  %1673 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1674 = load i32, ptr %1673, align 8
  %1675 = add i32 %1672, %1674
  %1676 = call noundef ptr @__remill_write_memory_32(ptr noundef %1669, i32 noundef %1675, i32 noundef %1668) #3
  store i32 %1672, ptr %1670, align 8
  store ptr %1676, ptr %MEMORY, align 4
  br label %1677

1677:                                             ; preds = %1665
  %1678 = load i32, ptr %NEXT_PC, align 4
  store i32 %1678, ptr %PC, align 4
  %1679 = add i32 %1678, 2
  store i32 %1679, ptr %NEXT_PC, align 4
  %1680 = load i32, ptr %EAX, align 4
  %1681 = load i32, ptr %NEXT_PC, align 4
  %1682 = load ptr, ptr %MEMORY, align 4
  %1683 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1684 = load i32, ptr %1683, align 8
  %1685 = add i32 %1684, -4
  %1686 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1687 = load i32, ptr %1686, align 8
  %1688 = add i32 %1685, %1687
  %1689 = call noundef ptr @__remill_write_memory_32(ptr noundef %1682, i32 noundef %1688, i32 noundef %1681) #3
  store i32 %1685, ptr %1683, align 8
  %1690 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1680, ptr %1690, align 8
  store i32 %1680, ptr %NEXT_PC, align 4
  store i32 %1681, ptr %RETURN_PC, align 4
  store ptr %1689, ptr %MEMORY, align 4
  %1691 = load ptr, ptr %MEMORY, align 4
  %1692 = load i32, ptr %PC, align 4
  %1693 = call ptr @__remill_function_call(ptr %state, i32 %1692, ptr %1691)
  br label %1694

1694:                                             ; preds = %1677
  %1695 = load i32, ptr %RETURN_PC, align 4
  store i32 %1695, ptr %NEXT_PC, align 4
  br label %1696

1696:                                             ; preds = %1694
  %1697 = load i32, ptr %NEXT_PC, align 4
  store i32 %1697, ptr %PC, align 4
  %1698 = add i32 %1697, 3
  store i32 %1698, ptr %NEXT_PC, align 4
  %1699 = load i32, ptr %ESP, align 4
  %1700 = load ptr, ptr %MEMORY, align 4
  %1701 = add i32 4, %1699
  store i32 %1701, ptr %ESP, align 4
  %1702 = icmp ult i32 %1701, %1699
  %1703 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1702, i32 noundef %1699, i32 noundef 4, i32 noundef %1701) #3
  %1704 = zext i1 %1703 to i8
  %1705 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1704, ptr %1705, align 1
  %1706 = trunc i32 %1701 to i8
  %1707 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1706)
  %1708 = and i8 %1707, 1
  %1709 = xor i8 %1708, 1
  %1710 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1709, ptr %1710, align 1
  %1711 = xor i32 %1701, %1699
  %1712 = xor i32 %1711, 4
  %1713 = trunc i32 %1712 to i8
  %1714 = lshr i8 %1713, 4
  %1715 = and i8 %1714, 1
  %1716 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1715, ptr %1716, align 1
  %1717 = icmp eq i32 %1701, 0
  %1718 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1717, i32 noundef %1699, i32 noundef 4, i32 noundef %1701) #3
  %1719 = zext i1 %1718 to i8
  %1720 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1719, ptr %1720, align 1
  %1721 = icmp slt i32 %1701, 0
  %1722 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1721, i32 noundef %1699, i32 noundef 4, i32 noundef %1701) #3
  %1723 = zext i1 %1722 to i8
  %1724 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1723, ptr %1724, align 1
  %1725 = lshr i32 %1711, 31
  %1726 = xor i32 %1701, 4
  %1727 = lshr i32 %1726, 31
  %1728 = add nuw nsw i32 %1725, %1727
  %1729 = icmp eq i32 %1728, 2
  %1730 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1729, i32 noundef %1699, i32 noundef 4, i32 noundef %1701) #3
  %1731 = zext i1 %1730 to i8
  %1732 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1731, ptr %1732, align 1
  store ptr %1700, ptr %MEMORY, align 4
  br label %1530

1733:                                             ; preds = %1530
  %1734 = load i32, ptr %NEXT_PC, align 4
  store i32 %1734, ptr %PC, align 4
  %1735 = add i32 %1734, 3
  store i32 %1735, ptr %NEXT_PC, align 4
  %1736 = load i32, ptr %EDI, align 4
  %1737 = load i32, ptr %DSBASE, align 4
  %1738 = add i32 %1736, 4
  %1739 = add i32 %1738, %1737
  %1740 = load i32, ptr %EAX, align 4
  %1741 = load ptr, ptr %MEMORY, align 4
  %1742 = call noundef ptr @__remill_write_memory_32(ptr noundef %1741, i32 noundef %1739, i32 noundef %1740) #3
  store ptr %1742, ptr %MEMORY, align 4
  br label %1743

1743:                                             ; preds = %1733
  %1744 = load i32, ptr %NEXT_PC, align 4
  store i32 %1744, ptr %PC, align 4
  %1745 = add i32 %1744, 3
  store i32 %1745, ptr %NEXT_PC, align 4
  %1746 = load i32, ptr %EBP, align 4
  %1747 = load i32, ptr %SSBASE, align 4
  %1748 = sub i32 %1746, 36
  %1749 = add i32 %1748, %1747
  %1750 = load ptr, ptr %MEMORY, align 4
  %1751 = call noundef i32 @__remill_read_memory_32(ptr noundef %1750, i32 noundef %1749) #3
  store i32 %1751, ptr %EAX, align 4
  store ptr %1750, ptr %MEMORY, align 4
  br label %1752

1752:                                             ; preds = %1743
  %1753 = load i32, ptr %NEXT_PC, align 4
  store i32 %1753, ptr %PC, align 4
  %1754 = add i32 %1753, 2
  store i32 %1754, ptr %NEXT_PC, align 4
  %1755 = load i32, ptr %EDI, align 4
  %1756 = load i32, ptr %DSBASE, align 4
  %1757 = add i32 %1755, %1756
  %1758 = load i32, ptr %EAX, align 4
  %1759 = load ptr, ptr %MEMORY, align 4
  %1760 = call noundef ptr @__remill_write_memory_32(ptr noundef %1759, i32 noundef %1757, i32 noundef %1758) #3
  store ptr %1760, ptr %MEMORY, align 4
  br label %1393

1761:                                             ; preds = %1393
  %1762 = load i32, ptr %NEXT_PC, align 4
  store i32 %1762, ptr %PC, align 4
  %1763 = add i32 %1762, 5
  store i32 %1763, ptr %NEXT_PC, align 4
  %1764 = load i32, ptr %NEXT_PC, align 4
  %1765 = sub i32 %1764, 15168
  %1766 = load i32, ptr %NEXT_PC, align 4
  %1767 = load ptr, ptr %MEMORY, align 4
  %1768 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1769 = load i32, ptr %1768, align 8
  %1770 = add i32 %1769, -4
  %1771 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1772 = load i32, ptr %1771, align 8
  %1773 = add i32 %1770, %1772
  %1774 = call noundef ptr @__remill_write_memory_32(ptr noundef %1767, i32 noundef %1773, i32 noundef %1766) #3
  store i32 %1770, ptr %1768, align 8
  %1775 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1765, ptr %1775, align 8
  store i32 %1765, ptr %NEXT_PC, align 4
  store i32 %1766, ptr %RETURN_PC, align 4
  store ptr %1774, ptr %MEMORY, align 4
  %1776 = load ptr, ptr %MEMORY, align 4
  %1777 = load i32, ptr %PC, align 4
  %1778 = call ptr @sub_4098c0(ptr %state, i32 %1777, ptr %1776)
  %1779 = load i32, ptr %RETURN_PC, align 4
  store i32 %1779, ptr %NEXT_PC, align 4
  br label %1780

1780:                                             ; preds = %1761
  %1781 = load i32, ptr %NEXT_PC, align 4
  store i32 %1781, ptr %PC, align 4
  %1782 = add i32 %1781, 3
  store i32 %1782, ptr %NEXT_PC, align 4
  %1783 = load i32, ptr %ESI, align 4
  %1784 = load i32, ptr %DSBASE, align 4
  %1785 = add i32 %1783, 124
  %1786 = add i32 %1785, %1784
  %1787 = load ptr, ptr %MEMORY, align 4
  %1788 = call noundef i32 @__remill_read_memory_32(ptr noundef %1787, i32 noundef %1786) #3
  store i32 %1788, ptr %EAX, align 4
  store ptr %1787, ptr %MEMORY, align 4
  br label %1789

1789:                                             ; preds = %1780
  %1790 = load i32, ptr %NEXT_PC, align 4
  store i32 %1790, ptr %PC, align 4
  %1791 = add i32 %1790, 3
  store i32 %1791, ptr %NEXT_PC, align 4
  %1792 = load i32, ptr %EBP, align 4
  %1793 = load i32, ptr %SSBASE, align 4
  %1794 = sub i32 %1792, 17
  %1795 = add i32 %1794, %1793
  %1796 = load ptr, ptr %MEMORY, align 4
  %1797 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1796, i32 noundef %1795) #3
  store i8 %1797, ptr %CL, align 1
  store ptr %1796, ptr %MEMORY, align 4
  br label %1798

1798:                                             ; preds = %1789
  %1799 = load i32, ptr %NEXT_PC, align 4
  store i32 %1799, ptr %PC, align 4
  %1800 = add i32 %1799, 4
  store i32 %1800, ptr %NEXT_PC, align 4
  %1801 = load i32, ptr %EBX, align 4
  %1802 = load i32, ptr %EAX, align 4
  %1803 = load i32, ptr %DSBASE, align 4
  %1804 = mul i32 %1802, 1
  %1805 = add i32 %1801, %1804
  %1806 = add i32 %1805, 48
  %1807 = add i32 %1806, %1803
  %1808 = load i8, ptr %CL, align 1
  %1809 = zext i8 %1808 to i32
  %1810 = load ptr, ptr %MEMORY, align 4
  %1811 = call noundef ptr @__remill_write_memory_8(ptr noundef %1810, i32 noundef %1807, i8 noundef zeroext %1808) #3
  store ptr %1811, ptr %MEMORY, align 4
  br label %1812

1812:                                             ; preds = %1798
  %1813 = load i32, ptr %NEXT_PC, align 4
  store i32 %1813, ptr %PC, align 4
  %1814 = add i32 %1813, 3
  store i32 %1814, ptr %NEXT_PC, align 4
  %1815 = load i32, ptr %ESI, align 4
  %1816 = load i32, ptr %DSBASE, align 4
  %1817 = add i32 %1815, 124
  %1818 = add i32 %1817, %1816
  %1819 = load ptr, ptr %MEMORY, align 4
  %1820 = call noundef i32 @__remill_read_memory_32(ptr noundef %1819, i32 noundef %1818) #3
  store i32 %1820, ptr %EAX, align 4
  store ptr %1819, ptr %MEMORY, align 4
  br label %1821

1821:                                             ; preds = %1812
  %1822 = load i32, ptr %NEXT_PC, align 4
  store i32 %1822, ptr %PC, align 4
  %1823 = add i32 %1822, 5
  store i32 %1823, ptr %NEXT_PC, align 4
  %1824 = load i32, ptr %EBX, align 4
  %1825 = load i32, ptr %EAX, align 4
  %1826 = load i32, ptr %DSBASE, align 4
  %1827 = mul i32 %1825, 1
  %1828 = add i32 %1824, %1827
  %1829 = add i32 %1828, 49
  %1830 = add i32 %1829, %1826
  %1831 = load ptr, ptr %MEMORY, align 4
  %1832 = call noundef ptr @__remill_write_memory_8(ptr noundef %1831, i32 noundef %1830, i8 noundef zeroext 0) #3
  store ptr %1832, ptr %MEMORY, align 4
  br label %1833

1833:                                             ; preds = %1821
  %1834 = load i32, ptr %NEXT_PC, align 4
  store i32 %1834, ptr %PC, align 4
  %1835 = add i32 %1834, 4
  store i32 %1835, ptr %NEXT_PC, align 4
  %1836 = load i32, ptr %EBP, align 4
  %1837 = load i32, ptr %SSBASE, align 4
  %1838 = sub i32 %1836, 4
  %1839 = add i32 %1838, %1837
  %1840 = load ptr, ptr %MEMORY, align 4
  %1841 = call noundef ptr @__remill_write_memory_8(ptr noundef %1840, i32 noundef %1839, i8 noundef zeroext 2) #3
  store ptr %1841, ptr %MEMORY, align 4
  br label %1842

1842:                                             ; preds = %1833
  %1843 = load i32, ptr %NEXT_PC, align 4
  store i32 %1843, ptr %PC, align 4
  %1844 = add i32 %1843, 3
  store i32 %1844, ptr %NEXT_PC, align 4
  %1845 = load i32, ptr %EBP, align 4
  %1846 = load i32, ptr %SSBASE, align 4
  %1847 = sub i32 %1845, 52
  %1848 = add i32 %1847, %1846
  %1849 = load ptr, ptr %MEMORY, align 4
  %1850 = call noundef i32 @__remill_read_memory_32(ptr noundef %1849, i32 noundef %1848) #3
  store i32 %1850, ptr %ECX, align 4
  store ptr %1849, ptr %MEMORY, align 4
  br label %1851

1851:                                             ; preds = %1842
  %1852 = load i32, ptr %NEXT_PC, align 4
  store i32 %1852, ptr %PC, align 4
  %1853 = add i32 %1852, 2
  store i32 %1853, ptr %NEXT_PC, align 4
  %1854 = load i32, ptr %ECX, align 4
  %1855 = load i32, ptr %ECX, align 4
  %1856 = load ptr, ptr %MEMORY, align 4
  %1857 = and i32 %1855, %1854
  %1858 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1858, align 1
  %1859 = trunc i32 %1857 to i8
  %1860 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1859)
  %1861 = and i8 %1860, 1
  %1862 = xor i8 %1861, 1
  %1863 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1862, ptr %1863, align 1
  %1864 = icmp eq i32 %1857, 0
  %1865 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1864, i32 noundef %1854, i32 noundef %1855, i32 noundef %1857) #3
  %1866 = zext i1 %1865 to i8
  %1867 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1866, ptr %1867, align 1
  %1868 = icmp slt i32 %1857, 0
  %1869 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1868, i32 noundef %1854, i32 noundef %1855, i32 noundef %1857) #3
  %1870 = zext i1 %1869 to i8
  %1871 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1870, ptr %1871, align 1
  %1872 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1872, align 1
  %1873 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1873, align 1
  %1874 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1874, ptr %1873, align 1
  store ptr %1856, ptr %MEMORY, align 4
  br label %1875

1875:                                             ; preds = %1851
  %1876 = load i32, ptr %NEXT_PC, align 4
  store i32 %1876, ptr %PC, align 4
  %1877 = add i32 %1876, 2
  store i32 %1877, ptr %NEXT_PC, align 4
  %1878 = load i32, ptr %NEXT_PC, align 4
  %1879 = add i32 %1878, 29
  %1880 = load i32, ptr %NEXT_PC, align 4
  %1881 = load ptr, ptr %MEMORY, align 4
  %1882 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1883 = load i8, ptr %1882, align 1
  %1884 = icmp ne i8 %1883, 0
  %1885 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1884) #4
  %1886 = zext i1 %1885 to i8
  store i8 %1886, ptr %BRANCH_TAKEN, align 1
  %1887 = select i1 %1885, i32 %1879, i32 %1880
  store i32 %1887, ptr %NEXT_PC, align 4
  store ptr %1881, ptr %MEMORY, align 4
  %1888 = load i8, ptr %BRANCH_TAKEN, align 1
  %1889 = icmp eq i8 %1888, 1
  br i1 %1889, label %1890, label %1899

1890:                                             ; preds = %2062, %2010, %1964, %1875
  %1891 = load i32, ptr %NEXT_PC, align 4
  store i32 %1891, ptr %PC, align 4
  %1892 = add i32 %1891, 7
  store i32 %1892, ptr %NEXT_PC, align 4
  %1893 = load i32, ptr %EBP, align 4
  %1894 = load i32, ptr %SSBASE, align 4
  %1895 = sub i32 %1893, 4
  %1896 = add i32 %1895, %1894
  %1897 = load ptr, ptr %MEMORY, align 4
  %1898 = call noundef ptr @__remill_write_memory_32(ptr noundef %1897, i32 noundef %1896, i32 noundef 3) #3
  store ptr %1898, ptr %MEMORY, align 4
  br label %2099

1899:                                             ; preds = %1875
  %1900 = load i32, ptr %NEXT_PC, align 4
  store i32 %1900, ptr %PC, align 4
  %1901 = add i32 %1900, 2
  store i32 %1901, ptr %NEXT_PC, align 4
  %1902 = load i32, ptr %ECX, align 4
  %1903 = load i32, ptr %DSBASE, align 4
  %1904 = add i32 %1902, %1903
  %1905 = load ptr, ptr %MEMORY, align 4
  %1906 = call noundef i32 @__remill_read_memory_32(ptr noundef %1905, i32 noundef %1904) #3
  store i32 %1906, ptr %EAX, align 4
  store ptr %1905, ptr %MEMORY, align 4
  br label %1907

1907:                                             ; preds = %1899
  %1908 = load i32, ptr %NEXT_PC, align 4
  store i32 %1908, ptr %PC, align 4
  %1909 = add i32 %1908, 3
  store i32 %1909, ptr %NEXT_PC, align 4
  %1910 = load i32, ptr %EAX, align 4
  %1911 = load i32, ptr %DSBASE, align 4
  %1912 = add i32 %1910, 12
  %1913 = add i32 %1912, %1911
  %1914 = load ptr, ptr %MEMORY, align 4
  %1915 = call noundef i32 @__remill_read_memory_32(ptr noundef %1914, i32 noundef %1913) #3
  store i32 %1915, ptr %EAX, align 4
  store ptr %1914, ptr %MEMORY, align 4
  br label %1916

1916:                                             ; preds = %1907
  %1917 = load i32, ptr %NEXT_PC, align 4
  store i32 %1917, ptr %PC, align 4
  %1918 = add i32 %1917, 2
  store i32 %1918, ptr %NEXT_PC, align 4
  %1919 = load i32, ptr %EAX, align 4
  %1920 = load i32, ptr %NEXT_PC, align 4
  %1921 = load ptr, ptr %MEMORY, align 4
  %1922 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1923 = load i32, ptr %1922, align 8
  %1924 = add i32 %1923, -4
  %1925 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1926 = load i32, ptr %1925, align 8
  %1927 = add i32 %1924, %1926
  %1928 = call noundef ptr @__remill_write_memory_32(ptr noundef %1921, i32 noundef %1927, i32 noundef %1920) #3
  store i32 %1924, ptr %1922, align 8
  %1929 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1919, ptr %1929, align 8
  store i32 %1919, ptr %NEXT_PC, align 4
  store i32 %1920, ptr %RETURN_PC, align 4
  store ptr %1928, ptr %MEMORY, align 4
  %1930 = load ptr, ptr %MEMORY, align 4
  %1931 = load i32, ptr %PC, align 4
  %1932 = call ptr @__remill_function_call(ptr %state, i32 %1931, ptr %1930)
  br label %1933

1933:                                             ; preds = %1916
  %1934 = load i32, ptr %RETURN_PC, align 4
  store i32 %1934, ptr %NEXT_PC, align 4
  br label %1935

1935:                                             ; preds = %1933
  %1936 = load i32, ptr %NEXT_PC, align 4
  store i32 %1936, ptr %PC, align 4
  %1937 = add i32 %1936, 2
  store i32 %1937, ptr %NEXT_PC, align 4
  %1938 = load i8, ptr %AL, align 1
  %1939 = zext i8 %1938 to i32
  %1940 = load i8, ptr %AL, align 1
  %1941 = zext i8 %1940 to i32
  %1942 = load ptr, ptr %MEMORY, align 4
  %1943 = and i32 %1941, %1939
  %1944 = trunc i32 %1943 to i8
  %1945 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1945, align 1
  %1946 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1944)
  %1947 = and i8 %1946, 1
  %1948 = xor i8 %1947, 1
  %1949 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1948, ptr %1949, align 1
  %1950 = and i32 %1943, 255
  %1951 = icmp eq i8 %1944, 0
  %1952 = and i32 %1939, 255
  %1953 = and i32 %1941, 255
  %1954 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1951, i32 noundef %1952, i32 noundef %1953, i32 noundef %1950) #3
  %1955 = zext i1 %1954 to i8
  %1956 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1955, ptr %1956, align 1
  %1957 = icmp slt i8 %1944, 0
  %1958 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1957, i32 noundef %1952, i32 noundef %1953, i32 noundef %1950) #3
  %1959 = zext i1 %1958 to i8
  %1960 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1959, ptr %1960, align 1
  %1961 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1961, align 1
  %1962 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1962, align 1
  %1963 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1963, ptr %1962, align 1
  store ptr %1942, ptr %MEMORY, align 4
  br label %1964

1964:                                             ; preds = %1935
  %1965 = load i32, ptr %NEXT_PC, align 4
  store i32 %1965, ptr %PC, align 4
  %1966 = add i32 %1965, 2
  store i32 %1966, ptr %NEXT_PC, align 4
  %1967 = load i32, ptr %NEXT_PC, align 4
  %1968 = add i32 %1967, 18
  %1969 = load i32, ptr %NEXT_PC, align 4
  %1970 = load ptr, ptr %MEMORY, align 4
  %1971 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1972 = load i8, ptr %1971, align 1
  %1973 = icmp ne i8 %1972, 0
  %1974 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1973) #4
  %1975 = zext i1 %1974 to i8
  store i8 %1975, ptr %BRANCH_TAKEN, align 1
  %1976 = select i1 %1974, i32 %1968, i32 %1969
  store i32 %1976, ptr %NEXT_PC, align 4
  store ptr %1970, ptr %MEMORY, align 4
  %1977 = load i8, ptr %BRANCH_TAKEN, align 1
  %1978 = icmp eq i8 %1977, 1
  br i1 %1978, label %1890, label %1979

1979:                                             ; preds = %1964
  %1980 = load i32, ptr %NEXT_PC, align 4
  store i32 %1980, ptr %PC, align 4
  %1981 = add i32 %1980, 5
  store i32 %1981, ptr %NEXT_PC, align 4
  %1982 = load i32, ptr %DSBASE, align 4
  %1983 = add i32 13215164, %1982
  %1984 = load ptr, ptr %MEMORY, align 4
  %1985 = call noundef i32 @__remill_read_memory_32(ptr noundef %1984, i32 noundef %1983) #3
  store i32 %1985, ptr %EAX, align 4
  store ptr %1984, ptr %MEMORY, align 4
  br label %1986

1986:                                             ; preds = %1979
  %1987 = load i32, ptr %NEXT_PC, align 4
  store i32 %1987, ptr %PC, align 4
  %1988 = add i32 %1987, 2
  store i32 %1988, ptr %NEXT_PC, align 4
  %1989 = load i32, ptr %EAX, align 4
  %1990 = load i32, ptr %EAX, align 4
  %1991 = load ptr, ptr %MEMORY, align 4
  %1992 = and i32 %1990, %1989
  %1993 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1993, align 1
  %1994 = trunc i32 %1992 to i8
  %1995 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1994)
  %1996 = and i8 %1995, 1
  %1997 = xor i8 %1996, 1
  %1998 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1997, ptr %1998, align 1
  %1999 = icmp eq i32 %1992, 0
  %2000 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1999, i32 noundef %1989, i32 noundef %1990, i32 noundef %1992) #3
  %2001 = zext i1 %2000 to i8
  %2002 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2001, ptr %2002, align 1
  %2003 = icmp slt i32 %1992, 0
  %2004 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2003, i32 noundef %1989, i32 noundef %1990, i32 noundef %1992) #3
  %2005 = zext i1 %2004 to i8
  %2006 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2005, ptr %2006, align 1
  %2007 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2007, align 1
  %2008 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2008, align 1
  %2009 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2009, ptr %2008, align 1
  store ptr %1991, ptr %MEMORY, align 4
  br label %2010

2010:                                             ; preds = %1986
  %2011 = load i32, ptr %NEXT_PC, align 4
  store i32 %2011, ptr %PC, align 4
  %2012 = add i32 %2011, 2
  store i32 %2012, ptr %NEXT_PC, align 4
  %2013 = load i32, ptr %NEXT_PC, align 4
  %2014 = add i32 %2013, 9
  %2015 = load i32, ptr %NEXT_PC, align 4
  %2016 = load ptr, ptr %MEMORY, align 4
  %2017 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2018 = load i8, ptr %2017, align 1
  %2019 = icmp ne i8 %2018, 0
  %2020 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2019) #4
  %2021 = zext i1 %2020 to i8
  store i8 %2021, ptr %BRANCH_TAKEN, align 1
  %2022 = select i1 %2020, i32 %2014, i32 %2015
  store i32 %2022, ptr %NEXT_PC, align 4
  store ptr %2016, ptr %MEMORY, align 4
  %2023 = load i8, ptr %BRANCH_TAKEN, align 1
  %2024 = icmp eq i8 %2023, 1
  br i1 %2024, label %1890, label %2025

2025:                                             ; preds = %2010
  %2026 = load i32, ptr %NEXT_PC, align 4
  store i32 %2026, ptr %PC, align 4
  %2027 = add i32 %2026, 3
  store i32 %2027, ptr %NEXT_PC, align 4
  %2028 = load i32, ptr %EBP, align 4
  %2029 = sub i32 %2028, 56
  %2030 = load ptr, ptr %MEMORY, align 4
  store i32 %2029, ptr %ECX, align 4
  store ptr %2030, ptr %MEMORY, align 4
  br label %2031

2031:                                             ; preds = %2025
  %2032 = load i32, ptr %NEXT_PC, align 4
  store i32 %2032, ptr %PC, align 4
  %2033 = add i32 %2032, 1
  store i32 %2033, ptr %NEXT_PC, align 4
  %2034 = load i32, ptr %ECX, align 4
  %2035 = load ptr, ptr %MEMORY, align 4
  %2036 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2037 = load i32, ptr %2036, align 8
  %2038 = add i32 %2037, -4
  %2039 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2040 = load i32, ptr %2039, align 8
  %2041 = add i32 %2038, %2040
  %2042 = call noundef ptr @__remill_write_memory_32(ptr noundef %2035, i32 noundef %2041, i32 noundef %2034) #3
  store i32 %2038, ptr %2036, align 8
  store ptr %2042, ptr %MEMORY, align 4
  br label %2043

2043:                                             ; preds = %2031
  %2044 = load i32, ptr %NEXT_PC, align 4
  store i32 %2044, ptr %PC, align 4
  %2045 = add i32 %2044, 2
  store i32 %2045, ptr %NEXT_PC, align 4
  %2046 = load i32, ptr %EAX, align 4
  %2047 = load i32, ptr %NEXT_PC, align 4
  %2048 = load ptr, ptr %MEMORY, align 4
  %2049 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2050 = load i32, ptr %2049, align 8
  %2051 = add i32 %2050, -4
  %2052 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2053 = load i32, ptr %2052, align 8
  %2054 = add i32 %2051, %2053
  %2055 = call noundef ptr @__remill_write_memory_32(ptr noundef %2048, i32 noundef %2054, i32 noundef %2047) #3
  store i32 %2051, ptr %2049, align 8
  %2056 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2046, ptr %2056, align 8
  store i32 %2046, ptr %NEXT_PC, align 4
  store i32 %2047, ptr %RETURN_PC, align 4
  store ptr %2055, ptr %MEMORY, align 4
  %2057 = load ptr, ptr %MEMORY, align 4
  %2058 = load i32, ptr %PC, align 4
  %2059 = call ptr @__remill_function_call(ptr %state, i32 %2058, ptr %2057)
  br label %2060

2060:                                             ; preds = %2043
  %2061 = load i32, ptr %RETURN_PC, align 4
  store i32 %2061, ptr %NEXT_PC, align 4
  br label %2062

2062:                                             ; preds = %2060
  %2063 = load i32, ptr %NEXT_PC, align 4
  store i32 %2063, ptr %PC, align 4
  %2064 = add i32 %2063, 3
  store i32 %2064, ptr %NEXT_PC, align 4
  %2065 = load i32, ptr %ESP, align 4
  %2066 = load ptr, ptr %MEMORY, align 4
  %2067 = add i32 4, %2065
  store i32 %2067, ptr %ESP, align 4
  %2068 = icmp ult i32 %2067, %2065
  %2069 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2068, i32 noundef %2065, i32 noundef 4, i32 noundef %2067) #3
  %2070 = zext i1 %2069 to i8
  %2071 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2070, ptr %2071, align 1
  %2072 = trunc i32 %2067 to i8
  %2073 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2072)
  %2074 = and i8 %2073, 1
  %2075 = xor i8 %2074, 1
  %2076 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2075, ptr %2076, align 1
  %2077 = xor i32 %2067, %2065
  %2078 = xor i32 %2077, 4
  %2079 = trunc i32 %2078 to i8
  %2080 = lshr i8 %2079, 4
  %2081 = and i8 %2080, 1
  %2082 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2081, ptr %2082, align 1
  %2083 = icmp eq i32 %2067, 0
  %2084 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2083, i32 noundef %2065, i32 noundef 4, i32 noundef %2067) #3
  %2085 = zext i1 %2084 to i8
  %2086 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2085, ptr %2086, align 1
  %2087 = icmp slt i32 %2067, 0
  %2088 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2087, i32 noundef %2065, i32 noundef 4, i32 noundef %2067) #3
  %2089 = zext i1 %2088 to i8
  %2090 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2089, ptr %2090, align 1
  %2091 = lshr i32 %2077, 31
  %2092 = xor i32 %2067, 4
  %2093 = lshr i32 %2092, 31
  %2094 = add nuw nsw i32 %2091, %2093
  %2095 = icmp eq i32 %2094, 2
  %2096 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2095, i32 noundef %2065, i32 noundef 4, i32 noundef %2067) #3
  %2097 = zext i1 %2096 to i8
  %2098 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2097, ptr %2098, align 1
  store ptr %2066, ptr %MEMORY, align 4
  br label %1890

2099:                                             ; preds = %1890
  %2100 = load i32, ptr %NEXT_PC, align 4
  store i32 %2100, ptr %PC, align 4
  %2101 = add i32 %2100, 3
  store i32 %2101, ptr %NEXT_PC, align 4
  %2102 = load i32, ptr %EBP, align 4
  %2103 = load i32, ptr %SSBASE, align 4
  %2104 = sub i32 %2102, 44
  %2105 = add i32 %2104, %2103
  %2106 = load ptr, ptr %MEMORY, align 4
  %2107 = call noundef i32 @__remill_read_memory_32(ptr noundef %2106, i32 noundef %2105) #3
  store i32 %2107, ptr %ECX, align 4
  store ptr %2106, ptr %MEMORY, align 4
  br label %2108

2108:                                             ; preds = %2099
  %2109 = load i32, ptr %NEXT_PC, align 4
  store i32 %2109, ptr %PC, align 4
  %2110 = add i32 %2109, 2
  store i32 %2110, ptr %NEXT_PC, align 4
  %2111 = load i32, ptr %ECX, align 4
  %2112 = load i32, ptr %ECX, align 4
  %2113 = load ptr, ptr %MEMORY, align 4
  %2114 = and i32 %2112, %2111
  %2115 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2115, align 1
  %2116 = trunc i32 %2114 to i8
  %2117 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2116)
  %2118 = and i8 %2117, 1
  %2119 = xor i8 %2118, 1
  %2120 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2119, ptr %2120, align 1
  %2121 = icmp eq i32 %2114, 0
  %2122 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2121, i32 noundef %2111, i32 noundef %2112, i32 noundef %2114) #3
  %2123 = zext i1 %2122 to i8
  %2124 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2123, ptr %2124, align 1
  %2125 = icmp slt i32 %2114, 0
  %2126 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2125, i32 noundef %2111, i32 noundef %2112, i32 noundef %2114) #3
  %2127 = zext i1 %2126 to i8
  %2128 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2127, ptr %2128, align 1
  %2129 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2129, align 1
  %2130 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2130, align 1
  %2131 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2131, ptr %2130, align 1
  store ptr %2113, ptr %MEMORY, align 4
  br label %2132

2132:                                             ; preds = %2108
  %2133 = load i32, ptr %NEXT_PC, align 4
  store i32 %2133, ptr %PC, align 4
  %2134 = add i32 %2133, 2
  store i32 %2134, ptr %NEXT_PC, align 4
  %2135 = load i32, ptr %NEXT_PC, align 4
  %2136 = add i32 %2135, 29
  %2137 = load i32, ptr %NEXT_PC, align 4
  %2138 = load ptr, ptr %MEMORY, align 4
  %2139 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2140 = load i8, ptr %2139, align 1
  %2141 = icmp ne i8 %2140, 0
  %2142 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2141) #4
  %2143 = zext i1 %2142 to i8
  store i8 %2143, ptr %BRANCH_TAKEN, align 1
  %2144 = select i1 %2142, i32 %2136, i32 %2137
  store i32 %2144, ptr %NEXT_PC, align 4
  store ptr %2138, ptr %MEMORY, align 4
  %2145 = load i8, ptr %BRANCH_TAKEN, align 1
  %2146 = icmp eq i8 %2145, 1
  br i1 %2146, label %2147, label %2156

2147:                                             ; preds = %2319, %2267, %2221, %2132
  %2148 = load i32, ptr %NEXT_PC, align 4
  store i32 %2148, ptr %PC, align 4
  %2149 = add i32 %2148, 3
  store i32 %2149, ptr %NEXT_PC, align 4
  %2150 = load i32, ptr %EBP, align 4
  %2151 = load i32, ptr %SSBASE, align 4
  %2152 = sub i32 %2150, 24
  %2153 = add i32 %2152, %2151
  %2154 = load ptr, ptr %MEMORY, align 4
  %2155 = call noundef i32 @__remill_read_memory_32(ptr noundef %2154, i32 noundef %2153) #3
  store i32 %2155, ptr %ECX, align 4
  store ptr %2154, ptr %MEMORY, align 4
  br label %2356

2156:                                             ; preds = %2132
  %2157 = load i32, ptr %NEXT_PC, align 4
  store i32 %2157, ptr %PC, align 4
  %2158 = add i32 %2157, 2
  store i32 %2158, ptr %NEXT_PC, align 4
  %2159 = load i32, ptr %ECX, align 4
  %2160 = load i32, ptr %DSBASE, align 4
  %2161 = add i32 %2159, %2160
  %2162 = load ptr, ptr %MEMORY, align 4
  %2163 = call noundef i32 @__remill_read_memory_32(ptr noundef %2162, i32 noundef %2161) #3
  store i32 %2163, ptr %EAX, align 4
  store ptr %2162, ptr %MEMORY, align 4
  br label %2164

2164:                                             ; preds = %2156
  %2165 = load i32, ptr %NEXT_PC, align 4
  store i32 %2165, ptr %PC, align 4
  %2166 = add i32 %2165, 3
  store i32 %2166, ptr %NEXT_PC, align 4
  %2167 = load i32, ptr %EAX, align 4
  %2168 = load i32, ptr %DSBASE, align 4
  %2169 = add i32 %2167, 12
  %2170 = add i32 %2169, %2168
  %2171 = load ptr, ptr %MEMORY, align 4
  %2172 = call noundef i32 @__remill_read_memory_32(ptr noundef %2171, i32 noundef %2170) #3
  store i32 %2172, ptr %EAX, align 4
  store ptr %2171, ptr %MEMORY, align 4
  br label %2173

2173:                                             ; preds = %2164
  %2174 = load i32, ptr %NEXT_PC, align 4
  store i32 %2174, ptr %PC, align 4
  %2175 = add i32 %2174, 2
  store i32 %2175, ptr %NEXT_PC, align 4
  %2176 = load i32, ptr %EAX, align 4
  %2177 = load i32, ptr %NEXT_PC, align 4
  %2178 = load ptr, ptr %MEMORY, align 4
  %2179 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2180 = load i32, ptr %2179, align 8
  %2181 = add i32 %2180, -4
  %2182 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2183 = load i32, ptr %2182, align 8
  %2184 = add i32 %2181, %2183
  %2185 = call noundef ptr @__remill_write_memory_32(ptr noundef %2178, i32 noundef %2184, i32 noundef %2177) #3
  store i32 %2181, ptr %2179, align 8
  %2186 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2176, ptr %2186, align 8
  store i32 %2176, ptr %NEXT_PC, align 4
  store i32 %2177, ptr %RETURN_PC, align 4
  store ptr %2185, ptr %MEMORY, align 4
  %2187 = load ptr, ptr %MEMORY, align 4
  %2188 = load i32, ptr %PC, align 4
  %2189 = call ptr @__remill_function_call(ptr %state, i32 %2188, ptr %2187)
  br label %2190

2190:                                             ; preds = %2173
  %2191 = load i32, ptr %RETURN_PC, align 4
  store i32 %2191, ptr %NEXT_PC, align 4
  br label %2192

2192:                                             ; preds = %2190
  %2193 = load i32, ptr %NEXT_PC, align 4
  store i32 %2193, ptr %PC, align 4
  %2194 = add i32 %2193, 2
  store i32 %2194, ptr %NEXT_PC, align 4
  %2195 = load i8, ptr %AL, align 1
  %2196 = zext i8 %2195 to i32
  %2197 = load i8, ptr %AL, align 1
  %2198 = zext i8 %2197 to i32
  %2199 = load ptr, ptr %MEMORY, align 4
  %2200 = and i32 %2198, %2196
  %2201 = trunc i32 %2200 to i8
  %2202 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2202, align 1
  %2203 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2201)
  %2204 = and i8 %2203, 1
  %2205 = xor i8 %2204, 1
  %2206 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2205, ptr %2206, align 1
  %2207 = and i32 %2200, 255
  %2208 = icmp eq i8 %2201, 0
  %2209 = and i32 %2196, 255
  %2210 = and i32 %2198, 255
  %2211 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2208, i32 noundef %2209, i32 noundef %2210, i32 noundef %2207) #3
  %2212 = zext i1 %2211 to i8
  %2213 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2212, ptr %2213, align 1
  %2214 = icmp slt i8 %2201, 0
  %2215 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2214, i32 noundef %2209, i32 noundef %2210, i32 noundef %2207) #3
  %2216 = zext i1 %2215 to i8
  %2217 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2216, ptr %2217, align 1
  %2218 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2218, align 1
  %2219 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2219, align 1
  %2220 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2220, ptr %2219, align 1
  store ptr %2199, ptr %MEMORY, align 4
  br label %2221

2221:                                             ; preds = %2192
  %2222 = load i32, ptr %NEXT_PC, align 4
  store i32 %2222, ptr %PC, align 4
  %2223 = add i32 %2222, 2
  store i32 %2223, ptr %NEXT_PC, align 4
  %2224 = load i32, ptr %NEXT_PC, align 4
  %2225 = add i32 %2224, 18
  %2226 = load i32, ptr %NEXT_PC, align 4
  %2227 = load ptr, ptr %MEMORY, align 4
  %2228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2229 = load i8, ptr %2228, align 1
  %2230 = icmp ne i8 %2229, 0
  %2231 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2230) #4
  %2232 = zext i1 %2231 to i8
  store i8 %2232, ptr %BRANCH_TAKEN, align 1
  %2233 = select i1 %2231, i32 %2225, i32 %2226
  store i32 %2233, ptr %NEXT_PC, align 4
  store ptr %2227, ptr %MEMORY, align 4
  %2234 = load i8, ptr %BRANCH_TAKEN, align 1
  %2235 = icmp eq i8 %2234, 1
  br i1 %2235, label %2147, label %2236

2236:                                             ; preds = %2221
  %2237 = load i32, ptr %NEXT_PC, align 4
  store i32 %2237, ptr %PC, align 4
  %2238 = add i32 %2237, 5
  store i32 %2238, ptr %NEXT_PC, align 4
  %2239 = load i32, ptr %DSBASE, align 4
  %2240 = add i32 13215164, %2239
  %2241 = load ptr, ptr %MEMORY, align 4
  %2242 = call noundef i32 @__remill_read_memory_32(ptr noundef %2241, i32 noundef %2240) #3
  store i32 %2242, ptr %EAX, align 4
  store ptr %2241, ptr %MEMORY, align 4
  br label %2243

2243:                                             ; preds = %2236
  %2244 = load i32, ptr %NEXT_PC, align 4
  store i32 %2244, ptr %PC, align 4
  %2245 = add i32 %2244, 2
  store i32 %2245, ptr %NEXT_PC, align 4
  %2246 = load i32, ptr %EAX, align 4
  %2247 = load i32, ptr %EAX, align 4
  %2248 = load ptr, ptr %MEMORY, align 4
  %2249 = and i32 %2247, %2246
  %2250 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2250, align 1
  %2251 = trunc i32 %2249 to i8
  %2252 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2251)
  %2253 = and i8 %2252, 1
  %2254 = xor i8 %2253, 1
  %2255 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2254, ptr %2255, align 1
  %2256 = icmp eq i32 %2249, 0
  %2257 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2256, i32 noundef %2246, i32 noundef %2247, i32 noundef %2249) #3
  %2258 = zext i1 %2257 to i8
  %2259 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2258, ptr %2259, align 1
  %2260 = icmp slt i32 %2249, 0
  %2261 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2260, i32 noundef %2246, i32 noundef %2247, i32 noundef %2249) #3
  %2262 = zext i1 %2261 to i8
  %2263 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2262, ptr %2263, align 1
  %2264 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2264, align 1
  %2265 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2265, align 1
  %2266 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2266, ptr %2265, align 1
  store ptr %2248, ptr %MEMORY, align 4
  br label %2267

2267:                                             ; preds = %2243
  %2268 = load i32, ptr %NEXT_PC, align 4
  store i32 %2268, ptr %PC, align 4
  %2269 = add i32 %2268, 2
  store i32 %2269, ptr %NEXT_PC, align 4
  %2270 = load i32, ptr %NEXT_PC, align 4
  %2271 = add i32 %2270, 9
  %2272 = load i32, ptr %NEXT_PC, align 4
  %2273 = load ptr, ptr %MEMORY, align 4
  %2274 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2275 = load i8, ptr %2274, align 1
  %2276 = icmp ne i8 %2275, 0
  %2277 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2276) #4
  %2278 = zext i1 %2277 to i8
  store i8 %2278, ptr %BRANCH_TAKEN, align 1
  %2279 = select i1 %2277, i32 %2271, i32 %2272
  store i32 %2279, ptr %NEXT_PC, align 4
  store ptr %2273, ptr %MEMORY, align 4
  %2280 = load i8, ptr %BRANCH_TAKEN, align 1
  %2281 = icmp eq i8 %2280, 1
  br i1 %2281, label %2147, label %2282

2282:                                             ; preds = %2267
  %2283 = load i32, ptr %NEXT_PC, align 4
  store i32 %2283, ptr %PC, align 4
  %2284 = add i32 %2283, 3
  store i32 %2284, ptr %NEXT_PC, align 4
  %2285 = load i32, ptr %EBP, align 4
  %2286 = sub i32 %2285, 48
  %2287 = load ptr, ptr %MEMORY, align 4
  store i32 %2286, ptr %ECX, align 4
  store ptr %2287, ptr %MEMORY, align 4
  br label %2288

2288:                                             ; preds = %2282
  %2289 = load i32, ptr %NEXT_PC, align 4
  store i32 %2289, ptr %PC, align 4
  %2290 = add i32 %2289, 1
  store i32 %2290, ptr %NEXT_PC, align 4
  %2291 = load i32, ptr %ECX, align 4
  %2292 = load ptr, ptr %MEMORY, align 4
  %2293 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2294 = load i32, ptr %2293, align 8
  %2295 = add i32 %2294, -4
  %2296 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2297 = load i32, ptr %2296, align 8
  %2298 = add i32 %2295, %2297
  %2299 = call noundef ptr @__remill_write_memory_32(ptr noundef %2292, i32 noundef %2298, i32 noundef %2291) #3
  store i32 %2295, ptr %2293, align 8
  store ptr %2299, ptr %MEMORY, align 4
  br label %2300

2300:                                             ; preds = %2288
  %2301 = load i32, ptr %NEXT_PC, align 4
  store i32 %2301, ptr %PC, align 4
  %2302 = add i32 %2301, 2
  store i32 %2302, ptr %NEXT_PC, align 4
  %2303 = load i32, ptr %EAX, align 4
  %2304 = load i32, ptr %NEXT_PC, align 4
  %2305 = load ptr, ptr %MEMORY, align 4
  %2306 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2307 = load i32, ptr %2306, align 8
  %2308 = add i32 %2307, -4
  %2309 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2310 = load i32, ptr %2309, align 8
  %2311 = add i32 %2308, %2310
  %2312 = call noundef ptr @__remill_write_memory_32(ptr noundef %2305, i32 noundef %2311, i32 noundef %2304) #3
  store i32 %2308, ptr %2306, align 8
  %2313 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2303, ptr %2313, align 8
  store i32 %2303, ptr %NEXT_PC, align 4
  store i32 %2304, ptr %RETURN_PC, align 4
  store ptr %2312, ptr %MEMORY, align 4
  %2314 = load ptr, ptr %MEMORY, align 4
  %2315 = load i32, ptr %PC, align 4
  %2316 = call ptr @__remill_function_call(ptr %state, i32 %2315, ptr %2314)
  br label %2317

2317:                                             ; preds = %2300
  %2318 = load i32, ptr %RETURN_PC, align 4
  store i32 %2318, ptr %NEXT_PC, align 4
  br label %2319

2319:                                             ; preds = %2317
  %2320 = load i32, ptr %NEXT_PC, align 4
  store i32 %2320, ptr %PC, align 4
  %2321 = add i32 %2320, 3
  store i32 %2321, ptr %NEXT_PC, align 4
  %2322 = load i32, ptr %ESP, align 4
  %2323 = load ptr, ptr %MEMORY, align 4
  %2324 = add i32 4, %2322
  store i32 %2324, ptr %ESP, align 4
  %2325 = icmp ult i32 %2324, %2322
  %2326 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2325, i32 noundef %2322, i32 noundef 4, i32 noundef %2324) #3
  %2327 = zext i1 %2326 to i8
  %2328 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2327, ptr %2328, align 1
  %2329 = trunc i32 %2324 to i8
  %2330 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2329)
  %2331 = and i8 %2330, 1
  %2332 = xor i8 %2331, 1
  %2333 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2332, ptr %2333, align 1
  %2334 = xor i32 %2324, %2322
  %2335 = xor i32 %2334, 4
  %2336 = trunc i32 %2335 to i8
  %2337 = lshr i8 %2336, 4
  %2338 = and i8 %2337, 1
  %2339 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2338, ptr %2339, align 1
  %2340 = icmp eq i32 %2324, 0
  %2341 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2340, i32 noundef %2322, i32 noundef 4, i32 noundef %2324) #3
  %2342 = zext i1 %2341 to i8
  %2343 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2342, ptr %2343, align 1
  %2344 = icmp slt i32 %2324, 0
  %2345 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2344, i32 noundef %2322, i32 noundef 4, i32 noundef %2324) #3
  %2346 = zext i1 %2345 to i8
  %2347 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2346, ptr %2347, align 1
  %2348 = lshr i32 %2334, 31
  %2349 = xor i32 %2324, 4
  %2350 = lshr i32 %2349, 31
  %2351 = add nuw nsw i32 %2348, %2350
  %2352 = icmp eq i32 %2351, 2
  %2353 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2352, i32 noundef %2322, i32 noundef 4, i32 noundef %2324) #3
  %2354 = zext i1 %2353 to i8
  %2355 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2354, ptr %2355, align 1
  store ptr %2323, ptr %MEMORY, align 4
  br label %2147

2356:                                             ; preds = %2147
  %2357 = load i32, ptr %NEXT_PC, align 4
  store i32 %2357, ptr %PC, align 4
  %2358 = add i32 %2357, 7
  store i32 %2358, ptr %NEXT_PC, align 4
  %2359 = load i32, ptr %EBP, align 4
  %2360 = load i32, ptr %SSBASE, align 4
  %2361 = sub i32 %2359, 4
  %2362 = add i32 %2361, %2360
  %2363 = load ptr, ptr %MEMORY, align 4
  %2364 = call noundef ptr @__remill_write_memory_32(ptr noundef %2363, i32 noundef %2362, i32 noundef -1) #3
  store ptr %2364, ptr %MEMORY, align 4
  br label %389

2365:                                             ; preds = %389
  %2366 = load i32, ptr %NEXT_PC, align 4
  store i32 %2366, ptr %PC, align 4
  %2367 = add i32 %2366, 6
  store i32 %2367, ptr %NEXT_PC, align 4
  %2368 = load i32, ptr %EBX, align 4
  %2369 = load ptr, ptr %MEMORY, align 4
  %2370 = add i32 160, %2368
  store i32 %2370, ptr %EBX, align 4
  %2371 = icmp ult i32 %2370, %2368
  %2372 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2371, i32 noundef %2368, i32 noundef 160, i32 noundef %2370) #3
  %2373 = zext i1 %2372 to i8
  %2374 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2373, ptr %2374, align 1
  %2375 = trunc i32 %2370 to i8
  %2376 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2375)
  %2377 = and i8 %2376, 1
  %2378 = xor i8 %2377, 1
  %2379 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2378, ptr %2379, align 1
  %2380 = xor i32 %2370, %2368
  %2381 = xor i32 %2380, 160
  %2382 = trunc i32 %2381 to i8
  %2383 = lshr i8 %2382, 4
  %2384 = and i8 %2383, 1
  %2385 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2384, ptr %2385, align 1
  %2386 = icmp eq i32 %2370, 0
  %2387 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2386, i32 noundef %2368, i32 noundef 160, i32 noundef %2370) #3
  %2388 = zext i1 %2387 to i8
  %2389 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2388, ptr %2389, align 1
  %2390 = icmp slt i32 %2370, 0
  %2391 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2390, i32 noundef %2368, i32 noundef 160, i32 noundef %2370) #3
  %2392 = zext i1 %2391 to i8
  %2393 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2392, ptr %2393, align 1
  %2394 = lshr i32 %2380, 31
  %2395 = xor i32 %2370, 160
  %2396 = lshr i32 %2395, 31
  %2397 = add nuw nsw i32 %2394, %2396
  %2398 = icmp eq i32 %2397, 2
  %2399 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2398, i32 noundef %2368, i32 noundef 160, i32 noundef %2370) #3
  %2400 = zext i1 %2399 to i8
  %2401 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2400, ptr %2401, align 1
  store ptr %2369, ptr %MEMORY, align 4
  br label %2402

2402:                                             ; preds = %2365
  %2403 = load i32, ptr %NEXT_PC, align 4
  store i32 %2403, ptr %PC, align 4
  %2404 = add i32 %2403, 3
  store i32 %2404, ptr %NEXT_PC, align 4
  %2405 = load i32, ptr %EBP, align 4
  %2406 = load i32, ptr %SSBASE, align 4
  %2407 = sub i32 %2405, 24
  %2408 = add i32 %2407, %2406
  %2409 = load i32, ptr %ECX, align 4
  %2410 = load ptr, ptr %MEMORY, align 4
  %2411 = call noundef ptr @__remill_write_memory_32(ptr noundef %2410, i32 noundef %2408, i32 noundef %2409) #3
  store ptr %2411, ptr %MEMORY, align 4
  br label %2412

2412:                                             ; preds = %2402
  %2413 = load i32, ptr %NEXT_PC, align 4
  store i32 %2413, ptr %PC, align 4
  %2414 = add i32 %2413, 6
  store i32 %2414, ptr %NEXT_PC, align 4
  %2415 = load i32, ptr %ECX, align 4
  %2416 = load i32, ptr %ESI, align 4
  %2417 = load i32, ptr %DSBASE, align 4
  %2418 = add i32 %2416, 128
  %2419 = add i32 %2418, %2417
  %2420 = load ptr, ptr %MEMORY, align 4
  %2421 = call noundef i32 @__remill_read_memory_32(ptr noundef %2420, i32 noundef %2419) #3
  %2422 = sub i32 %2415, %2421
  %2423 = icmp ult i32 %2415, %2421
  %2424 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2423, i32 noundef %2415, i32 noundef %2421, i32 noundef %2422) #3
  %2425 = zext i1 %2424 to i8
  %2426 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2425, ptr %2426, align 1
  %2427 = trunc i32 %2422 to i8
  %2428 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2427)
  %2429 = and i8 %2428, 1
  %2430 = xor i8 %2429, 1
  %2431 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2430, ptr %2431, align 1
  %2432 = xor i32 %2422, %2415
  %2433 = xor i32 %2432, %2421
  %2434 = trunc i32 %2433 to i8
  %2435 = lshr i8 %2434, 4
  %2436 = and i8 %2435, 1
  %2437 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2436, ptr %2437, align 1
  %2438 = icmp eq i32 %2415, %2421
  %2439 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2438, i32 noundef %2415, i32 noundef %2421, i32 noundef %2422) #3
  %2440 = zext i1 %2439 to i8
  %2441 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2440, ptr %2441, align 1
  %2442 = icmp slt i32 %2422, 0
  %2443 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2442, i32 noundef %2415, i32 noundef %2421, i32 noundef %2422) #3
  %2444 = zext i1 %2443 to i8
  %2445 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2444, ptr %2445, align 1
  %2446 = xor i32 %2421, %2415
  %2447 = lshr i32 %2446, 31
  %2448 = lshr i32 %2432, 31
  %2449 = add nuw nsw i32 %2448, %2447
  %2450 = icmp eq i32 %2449, 2
  %2451 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2450, i32 noundef %2415, i32 noundef %2421, i32 noundef %2422) #3
  %2452 = zext i1 %2451 to i8
  %2453 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2452, ptr %2453, align 1
  store ptr %2420, ptr %MEMORY, align 4
  br label %2454

2454:                                             ; preds = %2412
  %2455 = load i32, ptr %NEXT_PC, align 4
  store i32 %2455, ptr %PC, align 4
  %2456 = add i32 %2455, 6
  store i32 %2456, ptr %NEXT_PC, align 4
  %2457 = load i32, ptr %NEXT_PC, align 4
  %2458 = sub i32 %2457, 389
  %2459 = load i32, ptr %NEXT_PC, align 4
  %2460 = load ptr, ptr %MEMORY, align 4
  %2461 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2462 = load i8, ptr %2461, align 1
  %2463 = icmp ne i8 %2462, 0
  %2464 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %2463) #4
  %2465 = zext i1 %2464 to i8
  store i8 %2465, ptr %BRANCH_TAKEN, align 1
  %2466 = select i1 %2464, i32 %2458, i32 %2459
  store i32 %2466, ptr %NEXT_PC, align 4
  store ptr %2460, ptr %MEMORY, align 4
  %2467 = load i8, ptr %BRANCH_TAKEN, align 1
  %2468 = icmp eq i8 %2467, 1
  br i1 %2468, label %331, label %298

2469:                                             ; preds = %298
  %2470 = load i32, ptr %NEXT_PC, align 4
  store i32 %2470, ptr %PC, align 4
  %2471 = add i32 %2470, 7
  store i32 %2471, ptr %NEXT_PC, align 4
  %2472 = load i32, ptr %FSBASE, align 4
  %2473 = add i32 0, %2472
  %2474 = load i32, ptr %ECX, align 4
  %2475 = load ptr, ptr %MEMORY, align 4
  %2476 = call noundef ptr @__remill_write_memory_32(ptr noundef %2475, i32 noundef %2473, i32 noundef %2474) #3
  store ptr %2476, ptr %MEMORY, align 4
  br label %2477

2477:                                             ; preds = %2469
  %2478 = load i32, ptr %NEXT_PC, align 4
  store i32 %2478, ptr %PC, align 4
  %2479 = add i32 %2478, 1
  store i32 %2479, ptr %NEXT_PC, align 4
  %2480 = load ptr, ptr %MEMORY, align 4
  %2481 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2482 = load i32, ptr %2481, align 8
  %2483 = add i32 %2482, 4
  store i32 %2483, ptr %2481, align 8
  %2484 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2485 = load i32, ptr %2484, align 8
  %2486 = add i32 %2485, %2482
  %2487 = call noundef i32 @__remill_read_memory_32(ptr noundef %2480, i32 noundef %2486) #3
  store i32 %2487, ptr %ECX, align 4
  store ptr %2480, ptr %MEMORY, align 4
  br label %2488

2488:                                             ; preds = %2477
  %2489 = load i32, ptr %NEXT_PC, align 4
  store i32 %2489, ptr %PC, align 4
  %2490 = add i32 %2489, 1
  store i32 %2490, ptr %NEXT_PC, align 4
  %2491 = load ptr, ptr %MEMORY, align 4
  %2492 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2493 = load i32, ptr %2492, align 8
  %2494 = add i32 %2493, 4
  store i32 %2494, ptr %2492, align 8
  %2495 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2496 = load i32, ptr %2495, align 8
  %2497 = add i32 %2496, %2493
  %2498 = call noundef i32 @__remill_read_memory_32(ptr noundef %2491, i32 noundef %2497) #3
  store i32 %2498, ptr %EDI, align 4
  store ptr %2491, ptr %MEMORY, align 4
  br label %2499

2499:                                             ; preds = %2488
  %2500 = load i32, ptr %NEXT_PC, align 4
  store i32 %2500, ptr %PC, align 4
  %2501 = add i32 %2500, 1
  store i32 %2501, ptr %NEXT_PC, align 4
  %2502 = load ptr, ptr %MEMORY, align 4
  %2503 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2504 = load i32, ptr %2503, align 8
  %2505 = add i32 %2504, 4
  store i32 %2505, ptr %2503, align 8
  %2506 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2507 = load i32, ptr %2506, align 8
  %2508 = add i32 %2507, %2504
  %2509 = call noundef i32 @__remill_read_memory_32(ptr noundef %2502, i32 noundef %2508) #3
  store i32 %2509, ptr %ESI, align 4
  store ptr %2502, ptr %MEMORY, align 4
  br label %2510

2510:                                             ; preds = %2499
  %2511 = load i32, ptr %NEXT_PC, align 4
  store i32 %2511, ptr %PC, align 4
  %2512 = add i32 %2511, 1
  store i32 %2512, ptr %NEXT_PC, align 4
  %2513 = load ptr, ptr %MEMORY, align 4
  %2514 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2515 = load i32, ptr %2514, align 8
  %2516 = add i32 %2515, 4
  store i32 %2516, ptr %2514, align 8
  %2517 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2518 = load i32, ptr %2517, align 8
  %2519 = add i32 %2518, %2515
  %2520 = call noundef i32 @__remill_read_memory_32(ptr noundef %2513, i32 noundef %2519) #3
  store i32 %2520, ptr %EBX, align 4
  store ptr %2513, ptr %MEMORY, align 4
  br label %2521

2521:                                             ; preds = %2510
  %2522 = load i32, ptr %NEXT_PC, align 4
  store i32 %2522, ptr %PC, align 4
  %2523 = add i32 %2522, 2
  store i32 %2523, ptr %NEXT_PC, align 4
  %2524 = load i32, ptr %EBP, align 4
  %2525 = load ptr, ptr %MEMORY, align 4
  store i32 %2524, ptr %ESP, align 4
  store ptr %2525, ptr %MEMORY, align 4
  br label %2526

2526:                                             ; preds = %2521
  %2527 = load i32, ptr %NEXT_PC, align 4
  store i32 %2527, ptr %PC, align 4
  %2528 = add i32 %2527, 1
  store i32 %2528, ptr %NEXT_PC, align 4
  %2529 = load ptr, ptr %MEMORY, align 4
  %2530 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2531 = load i32, ptr %2530, align 8
  %2532 = add i32 %2531, 4
  store i32 %2532, ptr %2530, align 8
  %2533 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2534 = load i32, ptr %2533, align 8
  %2535 = add i32 %2534, %2531
  %2536 = call noundef i32 @__remill_read_memory_32(ptr noundef %2529, i32 noundef %2535) #3
  store i32 %2536, ptr %EBP, align 4
  store ptr %2529, ptr %MEMORY, align 4
  br label %2537

2537:                                             ; preds = %2526
  %2538 = load i32, ptr %NEXT_PC, align 4
  store i32 %2538, ptr %PC, align 4
  %2539 = add i32 %2538, 3
  store i32 %2539, ptr %NEXT_PC, align 4
  %2540 = load ptr, ptr %MEMORY, align 4
  %2541 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2542 = load i32, ptr %2541, align 8
  %2543 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2544 = load i32, ptr %2543, align 8
  %2545 = add i32 %2544, %2542
  %2546 = call noundef i32 @__remill_read_memory_32(ptr noundef %2540, i32 noundef %2545) #3
  %2547 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2546, ptr %2547, align 8
  store i32 %2546, ptr %NEXT_PC, align 4
  %2548 = load i32, ptr %2541, align 8
  %2549 = add i32 8, %2548
  store i32 %2549, ptr %2541, align 8
  store ptr %2540, ptr %MEMORY, align 4
  %2550 = load i32, ptr %NEXT_PC, align 4
  store i32 %2550, ptr %PC, align 4
  %2551 = load ptr, ptr %MEMORY, align 4
  %2552 = load i32, ptr %PC, align 4
  %2553 = tail call ptr @__remill_function_return(ptr %state, i32 %2552, ptr %2551)
  ret ptr %2553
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
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_96e800(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_40d7c0(ptr noalias, i32, ptr noalias)

declare ptr @sub_40f6a0(ptr noalias, i32, ptr noalias)

declare ptr @sub_409810(ptr noalias, i32, ptr noalias)

declare ptr @sub_40d710(ptr noalias, i32, ptr noalias)

declare ptr @sub_4098c0(ptr noalias, i32, ptr noalias)

declare ptr @sub_40f8c0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
