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

define ptr @sub_96c4c0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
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
  %20 = add i32 %19, 2
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load ptr, ptr %MEMORY, align 4
  %22 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %23 = load i32, ptr %22, align 8
  %24 = add i32 %23, -4
  %25 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %26 = load i32, ptr %25, align 8
  %27 = add i32 %24, %26
  %28 = call noundef ptr @__remill_write_memory_32(ptr noundef %21, i32 noundef %27, i32 noundef -1) #2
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
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11724145) #2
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
  %46 = call noundef i32 @__remill_read_memory_32(ptr noundef %45, i32 noundef %44) #2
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
  %58 = call noundef ptr @__remill_write_memory_32(ptr noundef %51, i32 noundef %57, i32 noundef %50) #2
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
  %64 = sub i32 %62, 16
  store i32 %64, ptr %ESP, align 4
  %65 = icmp ult i32 %62, 16
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %65, i32 noundef %62, i32 noundef 16, i32 noundef %64) #2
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
  %75 = xor i32 %74, 16
  %76 = trunc i32 %75 to i8
  %77 = lshr i8 %76, 4
  %78 = and i8 %77, 1
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %78, ptr %79, align 1
  %80 = icmp eq i32 %62, 16
  %81 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %80, i32 noundef %62, i32 noundef 16, i32 noundef %64) #2
  %82 = zext i1 %81 to i8
  %83 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %82, ptr %83, align 1
  %84 = icmp slt i32 %64, 0
  %85 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %84, i32 noundef %62, i32 noundef 16, i32 noundef %64) #2
  %86 = zext i1 %85 to i8
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %86, ptr %87, align 1
  %88 = xor i32 16, %62
  %89 = lshr i32 %88, 31
  %90 = lshr i32 %74, 31
  %91 = add nuw nsw i32 %90, %89
  %92 = icmp eq i32 %91, 2
  %93 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %92, i32 noundef %62, i32 noundef 16, i32 noundef %64) #2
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
  %99 = load i32, ptr %ESI, align 4
  %100 = load ptr, ptr %MEMORY, align 4
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %102 = load i32, ptr %101, align 8
  %103 = add i32 %102, -4
  %104 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %105 = load i32, ptr %104, align 8
  %106 = add i32 %103, %105
  %107 = call noundef ptr @__remill_write_memory_32(ptr noundef %100, i32 noundef %106, i32 noundef %99) #2
  store i32 %103, ptr %101, align 8
  store ptr %107, ptr %MEMORY, align 4
  br label %108

108:                                              ; preds = %96
  %109 = load i32, ptr %NEXT_PC, align 4
  store i32 %109, ptr %PC, align 4
  %110 = add i32 %109, 1
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %EDI, align 4
  %112 = load ptr, ptr %MEMORY, align 4
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %114 = load i32, ptr %113, align 8
  %115 = add i32 %114, -4
  %116 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %117 = load i32, ptr %116, align 8
  %118 = add i32 %115, %117
  %119 = call noundef ptr @__remill_write_memory_32(ptr noundef %112, i32 noundef %118, i32 noundef %111) #2
  store i32 %115, ptr %113, align 8
  store ptr %119, ptr %MEMORY, align 4
  br label %120

120:                                              ; preds = %108
  %121 = load i32, ptr %NEXT_PC, align 4
  store i32 %121, ptr %PC, align 4
  %122 = add i32 %121, 5
  store i32 %122, ptr %NEXT_PC, align 4
  %123 = load i32, ptr %DSBASE, align 4
  %124 = add i32 12719028, %123
  %125 = load ptr, ptr %MEMORY, align 4
  %126 = call noundef i32 @__remill_read_memory_32(ptr noundef %125, i32 noundef %124) #2
  store i32 %126, ptr %EAX, align 4
  store ptr %125, ptr %MEMORY, align 4
  br label %127

127:                                              ; preds = %120
  %128 = load i32, ptr %NEXT_PC, align 4
  store i32 %128, ptr %PC, align 4
  %129 = add i32 %128, 2
  store i32 %129, ptr %NEXT_PC, align 4
  %130 = load i32, ptr %EAX, align 4
  %131 = load i32, ptr %EBP, align 4
  %132 = load ptr, ptr %MEMORY, align 4
  %133 = xor i32 %131, %130
  store i32 %133, ptr %EAX, align 4
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %134, align 1
  %135 = trunc i32 %133 to i8
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %135)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = icmp eq i32 %130, %131
  %141 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %140, i32 noundef %130, i32 noundef %131, i32 noundef %133) #2
  %142 = zext i1 %141 to i8
  %143 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %142, ptr %143, align 1
  %144 = icmp slt i32 %133, 0
  %145 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %144, i32 noundef %130, i32 noundef %131, i32 noundef %133) #2
  %146 = zext i1 %145 to i8
  %147 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %146, ptr %147, align 1
  %148 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %148, align 1
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %149, align 1
  %150 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %150, ptr %149, align 1
  store ptr %132, ptr %MEMORY, align 4
  br label %151

151:                                              ; preds = %127
  %152 = load i32, ptr %NEXT_PC, align 4
  store i32 %152, ptr %PC, align 4
  %153 = add i32 %152, 1
  store i32 %153, ptr %NEXT_PC, align 4
  %154 = load i32, ptr %EAX, align 4
  %155 = load ptr, ptr %MEMORY, align 4
  %156 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %157 = load i32, ptr %156, align 8
  %158 = add i32 %157, -4
  %159 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %160 = load i32, ptr %159, align 8
  %161 = add i32 %158, %160
  %162 = call noundef ptr @__remill_write_memory_32(ptr noundef %155, i32 noundef %161, i32 noundef %154) #2
  store i32 %158, ptr %156, align 8
  store ptr %162, ptr %MEMORY, align 4
  br label %163

163:                                              ; preds = %151
  %164 = load i32, ptr %NEXT_PC, align 4
  store i32 %164, ptr %PC, align 4
  %165 = add i32 %164, 3
  store i32 %165, ptr %NEXT_PC, align 4
  %166 = load i32, ptr %EBP, align 4
  %167 = sub i32 %166, 12
  %168 = load ptr, ptr %MEMORY, align 4
  store i32 %167, ptr %EAX, align 4
  store ptr %168, ptr %MEMORY, align 4
  br label %169

169:                                              ; preds = %163
  %170 = load i32, ptr %NEXT_PC, align 4
  store i32 %170, ptr %PC, align 4
  %171 = add i32 %170, 6
  store i32 %171, ptr %NEXT_PC, align 4
  %172 = load i32, ptr %FSBASE, align 4
  %173 = add i32 0, %172
  %174 = load i32, ptr %EAX, align 4
  %175 = load ptr, ptr %MEMORY, align 4
  %176 = call noundef ptr @__remill_write_memory_32(ptr noundef %175, i32 noundef %173, i32 noundef %174) #2
  store ptr %176, ptr %MEMORY, align 4
  br label %177

177:                                              ; preds = %169
  %178 = load i32, ptr %NEXT_PC, align 4
  store i32 %178, ptr %PC, align 4
  %179 = add i32 %178, 2
  store i32 %179, ptr %NEXT_PC, align 4
  %180 = load i32, ptr %ECX, align 4
  %181 = load ptr, ptr %MEMORY, align 4
  store i32 %180, ptr %EDI, align 4
  store ptr %181, ptr %MEMORY, align 4
  br label %182

182:                                              ; preds = %177
  %183 = load i32, ptr %NEXT_PC, align 4
  store i32 %183, ptr %PC, align 4
  %184 = add i32 %183, 5
  store i32 %184, ptr %NEXT_PC, align 4
  %185 = load i32, ptr %DSBASE, align 4
  %186 = add i32 13215224, %185
  %187 = load ptr, ptr %MEMORY, align 4
  %188 = call noundef i32 @__remill_read_memory_32(ptr noundef %187, i32 noundef %186) #2
  store i32 %188, ptr %EAX, align 4
  store ptr %187, ptr %MEMORY, align 4
  br label %189

189:                                              ; preds = %182
  %190 = load i32, ptr %NEXT_PC, align 4
  store i32 %190, ptr %PC, align 4
  %191 = add i32 %190, 2
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load i32, ptr %EAX, align 4
  %193 = load i32, ptr %EAX, align 4
  %194 = load ptr, ptr %MEMORY, align 4
  %195 = and i32 %193, %192
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %196, align 1
  %197 = trunc i32 %195 to i8
  %198 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %197)
  %199 = and i8 %198, 1
  %200 = xor i8 %199, 1
  %201 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %200, ptr %201, align 1
  %202 = icmp eq i32 %195, 0
  %203 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %202, i32 noundef %192, i32 noundef %193, i32 noundef %195) #2
  %204 = zext i1 %203 to i8
  %205 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %204, ptr %205, align 1
  %206 = icmp slt i32 %195, 0
  %207 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %206, i32 noundef %192, i32 noundef %193, i32 noundef %195) #2
  %208 = zext i1 %207 to i8
  %209 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %208, ptr %209, align 1
  %210 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %210, align 1
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %211, align 1
  %212 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %212, ptr %211, align 1
  store ptr %194, ptr %MEMORY, align 4
  br label %213

213:                                              ; preds = %189
  %214 = load i32, ptr %NEXT_PC, align 4
  store i32 %214, ptr %PC, align 4
  %215 = add i32 %214, 6
  store i32 %215, ptr %NEXT_PC, align 4
  %216 = load i32, ptr %NEXT_PC, align 4
  %217 = add i32 %216, 190
  %218 = load i32, ptr %NEXT_PC, align 4
  %219 = load ptr, ptr %MEMORY, align 4
  %220 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %221 = load i8, ptr %220, align 1
  %222 = icmp ne i8 %221, 0
  %223 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %222) #3
  %224 = zext i1 %223 to i8
  store i8 %224, ptr %BRANCH_TAKEN, align 1
  %225 = select i1 %223, i32 %217, i32 %218
  store i32 %225, ptr %NEXT_PC, align 4
  store ptr %219, ptr %MEMORY, align 4
  %226 = load i8, ptr %BRANCH_TAKEN, align 1
  %227 = icmp eq i8 %226, 1
  br i1 %227, label %228, label %237

228:                                              ; preds = %1151, %1136, %472, %408, %352, %213
  %229 = load i32, ptr %NEXT_PC, align 4
  store i32 %229, ptr %PC, align 4
  %230 = add i32 %229, 3
  store i32 %230, ptr %NEXT_PC, align 4
  %231 = load i32, ptr %EBP, align 4
  %232 = load i32, ptr %SSBASE, align 4
  %233 = sub i32 %231, 12
  %234 = add i32 %233, %232
  %235 = load ptr, ptr %MEMORY, align 4
  %236 = call noundef i32 @__remill_read_memory_32(ptr noundef %235, i32 noundef %234) #2
  store i32 %236, ptr %ECX, align 4
  store ptr %235, ptr %MEMORY, align 4
  br label %1159

237:                                              ; preds = %213
  %238 = load i32, ptr %NEXT_PC, align 4
  store i32 %238, ptr %PC, align 4
  %239 = add i32 %238, 6
  store i32 %239, ptr %NEXT_PC, align 4
  %240 = load i32, ptr %EAX, align 4
  %241 = add i32 %240, 113624
  %242 = load ptr, ptr %MEMORY, align 4
  store i32 %241, ptr %ESI, align 4
  store ptr %242, ptr %MEMORY, align 4
  br label %243

243:                                              ; preds = %237
  %244 = load i32, ptr %NEXT_PC, align 4
  store i32 %244, ptr %PC, align 4
  %245 = add i32 %244, 7
  store i32 %245, ptr %NEXT_PC, align 4
  %246 = load i32, ptr %EBP, align 4
  %247 = load i32, ptr %SSBASE, align 4
  %248 = sub i32 %246, 16
  %249 = add i32 %248, %247
  %250 = load ptr, ptr %MEMORY, align 4
  %251 = call noundef ptr @__remill_write_memory_32(ptr noundef %250, i32 noundef %249, i32 noundef 7) #2
  store ptr %251, ptr %MEMORY, align 4
  br label %252

252:                                              ; preds = %243
  %253 = load i32, ptr %NEXT_PC, align 4
  store i32 %253, ptr %PC, align 4
  %254 = add i32 %253, 3
  store i32 %254, ptr %NEXT_PC, align 4
  %255 = load i32, ptr %EBP, align 4
  %256 = sub i32 %255, 16
  %257 = load ptr, ptr %MEMORY, align 4
  store i32 %256, ptr %EAX, align 4
  store ptr %257, ptr %MEMORY, align 4
  br label %258

258:                                              ; preds = %252
  %259 = load i32, ptr %NEXT_PC, align 4
  store i32 %259, ptr %PC, align 4
  %260 = add i32 %259, 2
  store i32 %260, ptr %NEXT_PC, align 4
  %261 = load i32, ptr %ESI, align 4
  %262 = load ptr, ptr %MEMORY, align 4
  store i32 %261, ptr %ECX, align 4
  store ptr %262, ptr %MEMORY, align 4
  br label %263

263:                                              ; preds = %258
  %264 = load i32, ptr %NEXT_PC, align 4
  store i32 %264, ptr %PC, align 4
  %265 = add i32 %264, 1
  store i32 %265, ptr %NEXT_PC, align 4
  %266 = load i32, ptr %EAX, align 4
  %267 = load ptr, ptr %MEMORY, align 4
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %269 = load i32, ptr %268, align 8
  %270 = add i32 %269, -4
  %271 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %272 = load i32, ptr %271, align 8
  %273 = add i32 %270, %272
  %274 = call noundef ptr @__remill_write_memory_32(ptr noundef %267, i32 noundef %273, i32 noundef %266) #2
  store i32 %270, ptr %268, align 8
  store ptr %274, ptr %MEMORY, align 4
  br label %275

275:                                              ; preds = %263
  %276 = load i32, ptr %NEXT_PC, align 4
  store i32 %276, ptr %PC, align 4
  %277 = add i32 %276, 3
  store i32 %277, ptr %NEXT_PC, align 4
  %278 = load i32, ptr %EBP, align 4
  %279 = sub i32 %278, 28
  %280 = load ptr, ptr %MEMORY, align 4
  store i32 %279, ptr %EAX, align 4
  store ptr %280, ptr %MEMORY, align 4
  br label %281

281:                                              ; preds = %275
  %282 = load i32, ptr %NEXT_PC, align 4
  store i32 %282, ptr %PC, align 4
  %283 = add i32 %282, 1
  store i32 %283, ptr %NEXT_PC, align 4
  %284 = load i32, ptr %EAX, align 4
  %285 = load ptr, ptr %MEMORY, align 4
  %286 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %287 = load i32, ptr %286, align 8
  %288 = add i32 %287, -4
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %290 = load i32, ptr %289, align 8
  %291 = add i32 %288, %290
  %292 = call noundef ptr @__remill_write_memory_32(ptr noundef %285, i32 noundef %291, i32 noundef %284) #2
  store i32 %288, ptr %286, align 8
  store ptr %292, ptr %MEMORY, align 4
  br label %293

293:                                              ; preds = %281
  %294 = load i32, ptr %NEXT_PC, align 4
  store i32 %294, ptr %PC, align 4
  %295 = add i32 %294, 5
  store i32 %295, ptr %NEXT_PC, align 4
  %296 = load i32, ptr %NEXT_PC, align 4
  %297 = sub i32 %296, 5511586
  %298 = load i32, ptr %NEXT_PC, align 4
  %299 = load ptr, ptr %MEMORY, align 4
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %301 = load i32, ptr %300, align 8
  %302 = add i32 %301, -4
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %304 = load i32, ptr %303, align 8
  %305 = add i32 %302, %304
  %306 = call noundef ptr @__remill_write_memory_32(ptr noundef %299, i32 noundef %305, i32 noundef %298) #2
  store i32 %302, ptr %300, align 8
  %307 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %297, ptr %307, align 8
  store i32 %297, ptr %NEXT_PC, align 4
  store i32 %298, ptr %RETURN_PC, align 4
  store ptr %306, ptr %MEMORY, align 4
  %308 = load ptr, ptr %MEMORY, align 4
  %309 = load i32, ptr %PC, align 4
  %310 = call ptr @sub_42ab70(ptr %state, i32 %309, ptr %308)
  %311 = load i32, ptr %RETURN_PC, align 4
  store i32 %311, ptr %NEXT_PC, align 4
  br label %312

312:                                              ; preds = %293
  %313 = load i32, ptr %NEXT_PC, align 4
  store i32 %313, ptr %PC, align 4
  %314 = add i32 %313, 3
  store i32 %314, ptr %NEXT_PC, align 4
  %315 = load i32, ptr %EBP, align 4
  %316 = load i32, ptr %SSBASE, align 4
  %317 = sub i32 %315, 20
  %318 = add i32 %317, %316
  %319 = load ptr, ptr %MEMORY, align 4
  %320 = call noundef i32 @__remill_read_memory_32(ptr noundef %319, i32 noundef %318) #2
  store i32 %320, ptr %EAX, align 4
  store ptr %319, ptr %MEMORY, align 4
  br label %321

321:                                              ; preds = %312
  %322 = load i32, ptr %NEXT_PC, align 4
  store i32 %322, ptr %PC, align 4
  %323 = add i32 %322, 4
  store i32 %323, ptr %NEXT_PC, align 4
  %324 = load i32, ptr %EAX, align 4
  %325 = load i32, ptr %DSBASE, align 4
  %326 = add i32 %324, 13
  %327 = add i32 %326, %325
  %328 = load ptr, ptr %MEMORY, align 4
  %329 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %328, i32 noundef %327) #2
  %330 = zext i8 %329 to i32
  %331 = zext i8 %329 to i32
  %332 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %330, i32 noundef 0, i32 noundef %331) #2
  %333 = zext i1 %332 to i8
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %333, ptr %334, align 1
  %335 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %329)
  %336 = and i8 %335, 1
  %337 = xor i8 %336, 1
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %337, ptr %338, align 1
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %339, align 1
  %340 = icmp eq i8 %329, 0
  %341 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %340, i32 noundef %330, i32 noundef 0, i32 noundef %331) #2
  %342 = zext i1 %341 to i8
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %342, ptr %343, align 1
  %344 = icmp slt i8 %329, 0
  %345 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %344, i32 noundef %330, i32 noundef 0, i32 noundef %331) #2
  %346 = zext i1 %345 to i8
  %347 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %346, ptr %347, align 1
  %348 = lshr i8 %329, 7
  %349 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %330, i32 noundef 0, i32 noundef %331) #2
  %350 = zext i1 %349 to i8
  %351 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %350, ptr %351, align 1
  store ptr %328, ptr %MEMORY, align 4
  br label %352

352:                                              ; preds = %321
  %353 = load i32, ptr %NEXT_PC, align 4
  store i32 %353, ptr %PC, align 4
  %354 = add i32 %353, 6
  store i32 %354, ptr %NEXT_PC, align 4
  %355 = load i32, ptr %NEXT_PC, align 4
  %356 = add i32 %355, 149
  %357 = load i32, ptr %NEXT_PC, align 4
  %358 = load ptr, ptr %MEMORY, align 4
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %360 = load i8, ptr %359, align 1
  %361 = icmp eq i8 %360, 0
  %362 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %361) #3
  %363 = zext i1 %362 to i8
  store i8 %363, ptr %BRANCH_TAKEN, align 1
  %364 = select i1 %362, i32 %356, i32 %357
  store i32 %364, ptr %NEXT_PC, align 4
  store ptr %358, ptr %MEMORY, align 4
  %365 = load i8, ptr %BRANCH_TAKEN, align 1
  %366 = icmp eq i8 %365, 1
  br i1 %366, label %228, label %367

367:                                              ; preds = %352
  %368 = load i32, ptr %NEXT_PC, align 4
  store i32 %368, ptr %PC, align 4
  %369 = add i32 %368, 4
  store i32 %369, ptr %NEXT_PC, align 4
  %370 = load i32, ptr %EAX, align 4
  %371 = load i32, ptr %DSBASE, align 4
  %372 = add i32 %370, 16
  %373 = add i32 %372, %371
  %374 = load ptr, ptr %MEMORY, align 4
  %375 = call noundef i32 @__remill_read_memory_32(ptr noundef %374, i32 noundef %373) #2
  %376 = sub i32 %375, 7
  %377 = icmp ult i32 %375, 7
  %378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %377, i32 noundef %375, i32 noundef 7, i32 noundef %376) #2
  %379 = zext i1 %378 to i8
  %380 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %379, ptr %380, align 1
  %381 = trunc i32 %376 to i8
  %382 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %381)
  %383 = and i8 %382, 1
  %384 = xor i8 %383, 1
  %385 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %384, ptr %385, align 1
  %386 = xor i32 %376, %375
  %387 = xor i32 %386, 7
  %388 = trunc i32 %387 to i8
  %389 = lshr i8 %388, 4
  %390 = and i8 %389, 1
  %391 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %390, ptr %391, align 1
  %392 = icmp eq i32 %375, 7
  %393 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %392, i32 noundef %375, i32 noundef 7, i32 noundef %376) #2
  %394 = zext i1 %393 to i8
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %394, ptr %395, align 1
  %396 = icmp slt i32 %376, 0
  %397 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %396, i32 noundef %375, i32 noundef 7, i32 noundef %376) #2
  %398 = zext i1 %397 to i8
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %398, ptr %399, align 1
  %400 = xor i32 %375, 7
  %401 = lshr i32 %400, 31
  %402 = lshr i32 %386, 31
  %403 = add nuw nsw i32 %402, %401
  %404 = icmp eq i32 %403, 2
  %405 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %404, i32 noundef %375, i32 noundef 7, i32 noundef %376) #2
  %406 = zext i1 %405 to i8
  %407 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %406, ptr %407, align 1
  store ptr %374, ptr %MEMORY, align 4
  br label %408

408:                                              ; preds = %367
  %409 = load i32, ptr %NEXT_PC, align 4
  store i32 %409, ptr %PC, align 4
  %410 = add i32 %409, 6
  store i32 %410, ptr %NEXT_PC, align 4
  %411 = load i32, ptr %NEXT_PC, align 4
  %412 = add i32 %411, 139
  %413 = load i32, ptr %NEXT_PC, align 4
  %414 = load ptr, ptr %MEMORY, align 4
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %416 = load i8, ptr %415, align 1
  %417 = icmp eq i8 %416, 0
  %418 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %419 = load i8, ptr %418, align 1
  %420 = icmp ne i8 %419, 0
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %422 = load i8, ptr %421, align 1
  %423 = icmp eq i8 %422, 0
  %424 = xor i1 %420, %423
  %425 = and i1 %417, %424
  %426 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %425) #3
  %427 = zext i1 %426 to i8
  store i8 %427, ptr %BRANCH_TAKEN, align 1
  %428 = select i1 %426, i32 %412, i32 %413
  store i32 %428, ptr %NEXT_PC, align 4
  store ptr %414, ptr %MEMORY, align 4
  %429 = load i8, ptr %BRANCH_TAKEN, align 1
  %430 = icmp eq i8 %429, 1
  br i1 %430, label %228, label %431

431:                                              ; preds = %408
  %432 = load i32, ptr %NEXT_PC, align 4
  store i32 %432, ptr %PC, align 4
  %433 = add i32 %432, 2
  store i32 %433, ptr %NEXT_PC, align 4
  %434 = load i32, ptr %EAX, align 4
  %435 = load i32, ptr %ESI, align 4
  %436 = load i32, ptr %DSBASE, align 4
  %437 = add i32 %435, %436
  %438 = load ptr, ptr %MEMORY, align 4
  %439 = call noundef i32 @__remill_read_memory_32(ptr noundef %438, i32 noundef %437) #2
  %440 = sub i32 %434, %439
  %441 = icmp ult i32 %434, %439
  %442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %441, i32 noundef %434, i32 noundef %439, i32 noundef %440) #2
  %443 = zext i1 %442 to i8
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %443, ptr %444, align 1
  %445 = trunc i32 %440 to i8
  %446 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %445)
  %447 = and i8 %446, 1
  %448 = xor i8 %447, 1
  %449 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %448, ptr %449, align 1
  %450 = xor i32 %440, %434
  %451 = xor i32 %450, %439
  %452 = trunc i32 %451 to i8
  %453 = lshr i8 %452, 4
  %454 = and i8 %453, 1
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %454, ptr %455, align 1
  %456 = icmp eq i32 %434, %439
  %457 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %456, i32 noundef %434, i32 noundef %439, i32 noundef %440) #2
  %458 = zext i1 %457 to i8
  %459 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %458, ptr %459, align 1
  %460 = icmp slt i32 %440, 0
  %461 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %460, i32 noundef %434, i32 noundef %439, i32 noundef %440) #2
  %462 = zext i1 %461 to i8
  %463 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %462, ptr %463, align 1
  %464 = xor i32 %439, %434
  %465 = lshr i32 %464, 31
  %466 = lshr i32 %450, 31
  %467 = add nuw nsw i32 %466, %465
  %468 = icmp eq i32 %467, 2
  %469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %468, i32 noundef %434, i32 noundef %439, i32 noundef %440) #2
  %470 = zext i1 %469 to i8
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %470, ptr %471, align 1
  store ptr %438, ptr %MEMORY, align 4
  br label %472

472:                                              ; preds = %431
  %473 = load i32, ptr %NEXT_PC, align 4
  store i32 %473, ptr %PC, align 4
  %474 = add i32 %473, 6
  store i32 %474, ptr %NEXT_PC, align 4
  %475 = load i32, ptr %NEXT_PC, align 4
  %476 = add i32 %475, 131
  %477 = load i32, ptr %NEXT_PC, align 4
  %478 = load ptr, ptr %MEMORY, align 4
  %479 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %480 = load i8, ptr %479, align 1
  %481 = icmp ne i8 %480, 0
  %482 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %481) #3
  %483 = zext i1 %482 to i8
  store i8 %483, ptr %BRANCH_TAKEN, align 1
  %484 = select i1 %482, i32 %476, i32 %477
  store i32 %484, ptr %NEXT_PC, align 4
  store ptr %478, ptr %MEMORY, align 4
  %485 = load i8, ptr %BRANCH_TAKEN, align 1
  %486 = icmp eq i8 %485, 1
  br i1 %486, label %228, label %487

487:                                              ; preds = %472
  %488 = load i32, ptr %NEXT_PC, align 4
  store i32 %488, ptr %PC, align 4
  %489 = add i32 %488, 6
  store i32 %489, ptr %NEXT_PC, align 4
  %490 = load i32, ptr %FSBASE, align 4
  %491 = add i32 44, %490
  %492 = load ptr, ptr %MEMORY, align 4
  %493 = call noundef i32 @__remill_read_memory_32(ptr noundef %492, i32 noundef %491) #2
  store i32 %493, ptr %EAX, align 4
  store ptr %492, ptr %MEMORY, align 4
  br label %494

494:                                              ; preds = %487
  %495 = load i32, ptr %NEXT_PC, align 4
  store i32 %495, ptr %PC, align 4
  %496 = add i32 %495, 2
  store i32 %496, ptr %NEXT_PC, align 4
  %497 = load i32, ptr %EAX, align 4
  %498 = load i32, ptr %DSBASE, align 4
  %499 = add i32 %497, %498
  %500 = load ptr, ptr %MEMORY, align 4
  %501 = call noundef i32 @__remill_read_memory_32(ptr noundef %500, i32 noundef %499) #2
  store i32 %501, ptr %ECX, align 4
  store ptr %500, ptr %MEMORY, align 4
  br label %502

502:                                              ; preds = %494
  %503 = load i32, ptr %NEXT_PC, align 4
  store i32 %503, ptr %PC, align 4
  %504 = add i32 %503, 5
  store i32 %504, ptr %NEXT_PC, align 4
  %505 = load i32, ptr %DSBASE, align 4
  %506 = add i32 13345396, %505
  %507 = load ptr, ptr %MEMORY, align 4
  %508 = call noundef i32 @__remill_read_memory_32(ptr noundef %507, i32 noundef %506) #2
  store i32 %508, ptr %EAX, align 4
  store ptr %507, ptr %MEMORY, align 4
  br label %509

509:                                              ; preds = %502
  %510 = load i32, ptr %NEXT_PC, align 4
  store i32 %510, ptr %PC, align 4
  %511 = add i32 %510, 6
  store i32 %511, ptr %NEXT_PC, align 4
  %512 = load i32, ptr %EAX, align 4
  %513 = load i32, ptr %ECX, align 4
  %514 = load i32, ptr %DSBASE, align 4
  %515 = add i32 %513, 12
  %516 = add i32 %515, %514
  %517 = load ptr, ptr %MEMORY, align 4
  %518 = call noundef i32 @__remill_read_memory_32(ptr noundef %517, i32 noundef %516) #2
  %519 = sub i32 %512, %518
  %520 = icmp ult i32 %512, %518
  %521 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %520, i32 noundef %512, i32 noundef %518, i32 noundef %519) #2
  %522 = zext i1 %521 to i8
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %522, ptr %523, align 1
  %524 = trunc i32 %519 to i8
  %525 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %524)
  %526 = and i8 %525, 1
  %527 = xor i8 %526, 1
  %528 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %527, ptr %528, align 1
  %529 = xor i32 %519, %512
  %530 = xor i32 %529, %518
  %531 = trunc i32 %530 to i8
  %532 = lshr i8 %531, 4
  %533 = and i8 %532, 1
  %534 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %533, ptr %534, align 1
  %535 = icmp eq i32 %512, %518
  %536 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %535, i32 noundef %512, i32 noundef %518, i32 noundef %519) #2
  %537 = zext i1 %536 to i8
  %538 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %537, ptr %538, align 1
  %539 = icmp slt i32 %519, 0
  %540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %539, i32 noundef %512, i32 noundef %518, i32 noundef %519) #2
  %541 = zext i1 %540 to i8
  %542 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %541, ptr %542, align 1
  %543 = xor i32 %518, %512
  %544 = lshr i32 %543, 31
  %545 = lshr i32 %529, 31
  %546 = add nuw nsw i32 %545, %544
  %547 = icmp eq i32 %546, 2
  %548 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %547, i32 noundef %512, i32 noundef %518, i32 noundef %519) #2
  %549 = zext i1 %548 to i8
  %550 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %549, ptr %550, align 1
  store ptr %517, ptr %MEMORY, align 4
  br label %551

551:                                              ; preds = %509
  %552 = load i32, ptr %NEXT_PC, align 4
  store i32 %552, ptr %PC, align 4
  %553 = add i32 %552, 2
  store i32 %553, ptr %NEXT_PC, align 4
  %554 = load i32, ptr %NEXT_PC, align 4
  %555 = add i32 %554, 127
  %556 = load i32, ptr %NEXT_PC, align 4
  %557 = load ptr, ptr %MEMORY, align 4
  %558 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %559 = load i8, ptr %558, align 1
  %560 = icmp eq i8 %559, 0
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %562 = load i8, ptr %561, align 1
  %563 = icmp ne i8 %562, 0
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %565 = load i8, ptr %564, align 1
  %566 = icmp eq i8 %565, 0
  %567 = xor i1 %563, %566
  %568 = and i1 %560, %567
  %569 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %568) #3
  %570 = zext i1 %569 to i8
  store i8 %570, ptr %BRANCH_TAKEN, align 1
  %571 = select i1 %569, i32 %555, i32 %556
  store i32 %571, ptr %NEXT_PC, align 4
  store ptr %557, ptr %MEMORY, align 4
  %572 = load i8, ptr %BRANCH_TAKEN, align 1
  %573 = icmp eq i8 %572, 1
  br i1 %573, label %574, label %585

574:                                              ; preds = %551
  %575 = load i32, ptr %NEXT_PC, align 4
  store i32 %575, ptr %PC, align 4
  %576 = add i32 %575, 5
  store i32 %576, ptr %NEXT_PC, align 4
  %577 = load ptr, ptr %MEMORY, align 4
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %579 = load i32, ptr %578, align 8
  %580 = add i32 %579, -4
  %581 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %582 = load i32, ptr %581, align 8
  %583 = add i32 %580, %582
  %584 = call noundef ptr @__remill_write_memory_32(ptr noundef %577, i32 noundef %583, i32 noundef 13345396) #2
  store i32 %580, ptr %578, align 8
  store ptr %584, ptr %MEMORY, align 4
  br label %1233

585:                                              ; preds = %1517, %1328, %551
  %586 = load i32, ptr %NEXT_PC, align 4
  store i32 %586, ptr %PC, align 4
  %587 = add i32 %586, 6
  store i32 %587, ptr %NEXT_PC, align 4
  %588 = load i32, ptr %EDI, align 4
  %589 = load i32, ptr %DSBASE, align 4
  %590 = add i32 %588, %589
  %591 = load ptr, ptr %MEMORY, align 4
  %592 = call noundef ptr @__remill_write_memory_32(ptr noundef %591, i32 noundef %590, i32 noundef 37) #2
  store ptr %592, ptr %MEMORY, align 4
  br label %593

593:                                              ; preds = %585
  %594 = load i32, ptr %NEXT_PC, align 4
  store i32 %594, ptr %PC, align 4
  %595 = add i32 %594, 6
  store i32 %595, ptr %NEXT_PC, align 4
  %596 = load i32, ptr %DSBASE, align 4
  %597 = add i32 13131632, %596
  %598 = load ptr, ptr %MEMORY, align 4
  %599 = call noundef i32 @__remill_read_memory_32(ptr noundef %598, i32 noundef %597) #2
  store i32 %599, ptr %EDX, align 4
  store ptr %598, ptr %MEMORY, align 4
  br label %600

600:                                              ; preds = %593
  %601 = load i32, ptr %NEXT_PC, align 4
  store i32 %601, ptr %PC, align 4
  %602 = add i32 %601, 2
  store i32 %602, ptr %NEXT_PC, align 4
  %603 = load i32, ptr %EDX, align 4
  %604 = load i32, ptr %EDX, align 4
  %605 = load ptr, ptr %MEMORY, align 4
  %606 = and i32 %604, %603
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %607, align 1
  %608 = trunc i32 %606 to i8
  %609 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %608)
  %610 = and i8 %609, 1
  %611 = xor i8 %610, 1
  %612 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %611, ptr %612, align 1
  %613 = icmp eq i32 %606, 0
  %614 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %613, i32 noundef %603, i32 noundef %604, i32 noundef %606) #2
  %615 = zext i1 %614 to i8
  %616 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %615, ptr %616, align 1
  %617 = icmp slt i32 %606, 0
  %618 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %617, i32 noundef %603, i32 noundef %604, i32 noundef %606) #2
  %619 = zext i1 %618 to i8
  %620 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %619, ptr %620, align 1
  %621 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %621, align 1
  %622 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %622, align 1
  %623 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %623, ptr %622, align 1
  store ptr %605, ptr %MEMORY, align 4
  br label %624

624:                                              ; preds = %600
  %625 = load i32, ptr %NEXT_PC, align 4
  store i32 %625, ptr %PC, align 4
  %626 = add i32 %625, 2
  store i32 %626, ptr %NEXT_PC, align 4
  %627 = load i32, ptr %NEXT_PC, align 4
  %628 = add i32 %627, 26
  %629 = load i32, ptr %NEXT_PC, align 4
  %630 = load ptr, ptr %MEMORY, align 4
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %632 = load i8, ptr %631, align 1
  %633 = icmp eq i8 %632, 0
  %634 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %633) #3
  %635 = zext i1 %634 to i8
  store i8 %635, ptr %BRANCH_TAKEN, align 1
  %636 = select i1 %634, i32 %628, i32 %629
  store i32 %636, ptr %NEXT_PC, align 4
  store ptr %630, ptr %MEMORY, align 4
  %637 = load i8, ptr %BRANCH_TAKEN, align 1
  %638 = icmp eq i8 %637, 1
  br i1 %638, label %639, label %646

639:                                              ; preds = %770, %755, %624
  %640 = load i32, ptr %NEXT_PC, align 4
  store i32 %640, ptr %PC, align 4
  %641 = add i32 %640, 6
  store i32 %641, ptr %NEXT_PC, align 4
  %642 = load i32, ptr %DSBASE, align 4
  %643 = add i32 13131636, %642
  %644 = load ptr, ptr %MEMORY, align 4
  %645 = call noundef i32 @__remill_read_memory_32(ptr noundef %644, i32 noundef %643) #2
  store i32 %645, ptr %ECX, align 4
  store ptr %644, ptr %MEMORY, align 4
  br label %785

646:                                              ; preds = %624
  %647 = load i32, ptr %NEXT_PC, align 4
  store i32 %647, ptr %PC, align 4
  %648 = add i32 %647, 5
  store i32 %648, ptr %NEXT_PC, align 4
  %649 = load ptr, ptr %MEMORY, align 4
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %651 = load i32, ptr %650, align 8
  %652 = add i32 %651, -4
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %654 = load i32, ptr %653, align 8
  %655 = add i32 %652, %654
  %656 = call noundef ptr @__remill_write_memory_32(ptr noundef %649, i32 noundef %655, i32 noundef 12125052) #2
  store i32 %652, ptr %650, align 8
  store ptr %656, ptr %MEMORY, align 4
  br label %657

657:                                              ; preds = %646
  %658 = load i32, ptr %NEXT_PC, align 4
  store i32 %658, ptr %PC, align 4
  %659 = add i32 %658, 2
  store i32 %659, ptr %NEXT_PC, align 4
  %660 = load ptr, ptr %MEMORY, align 4
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %662 = load i32, ptr %661, align 8
  %663 = add i32 %662, -4
  %664 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %665 = load i32, ptr %664, align 8
  %666 = add i32 %663, %665
  %667 = call noundef ptr @__remill_write_memory_32(ptr noundef %660, i32 noundef %666, i32 noundef 16) #2
  store i32 %663, ptr %661, align 8
  store ptr %667, ptr %MEMORY, align 4
  br label %668

668:                                              ; preds = %657
  %669 = load i32, ptr %NEXT_PC, align 4
  store i32 %669, ptr %PC, align 4
  %670 = add i32 %669, 5
  store i32 %670, ptr %NEXT_PC, align 4
  %671 = load i32, ptr %NEXT_PC, align 4
  %672 = add i32 %671, 779966
  %673 = load i32, ptr %NEXT_PC, align 4
  %674 = load ptr, ptr %MEMORY, align 4
  %675 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %676 = load i32, ptr %675, align 8
  %677 = add i32 %676, -4
  %678 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %679 = load i32, ptr %678, align 8
  %680 = add i32 %677, %679
  %681 = call noundef ptr @__remill_write_memory_32(ptr noundef %674, i32 noundef %680, i32 noundef %673) #2
  store i32 %677, ptr %675, align 8
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %672, ptr %682, align 8
  store i32 %672, ptr %NEXT_PC, align 4
  store i32 %673, ptr %RETURN_PC, align 4
  store ptr %681, ptr %MEMORY, align 4
  %683 = load ptr, ptr %MEMORY, align 4
  %684 = load i32, ptr %PC, align 4
  %685 = call ptr @sub_a2ac20(ptr %state, i32 %684, ptr %683)
  %686 = load i32, ptr %RETURN_PC, align 4
  store i32 %686, ptr %NEXT_PC, align 4
  br label %687

687:                                              ; preds = %668
  %688 = load i32, ptr %NEXT_PC, align 4
  store i32 %688, ptr %PC, align 4
  %689 = add i32 %688, 6
  store i32 %689, ptr %NEXT_PC, align 4
  %690 = load i32, ptr %DSBASE, align 4
  %691 = add i32 13131632, %690
  %692 = load ptr, ptr %MEMORY, align 4
  %693 = call noundef i32 @__remill_read_memory_32(ptr noundef %692, i32 noundef %691) #2
  store i32 %693, ptr %EDX, align 4
  store ptr %692, ptr %MEMORY, align 4
  br label %694

694:                                              ; preds = %687
  %695 = load i32, ptr %NEXT_PC, align 4
  store i32 %695, ptr %PC, align 4
  %696 = add i32 %695, 3
  store i32 %696, ptr %NEXT_PC, align 4
  %697 = load i32, ptr %ESP, align 4
  %698 = load ptr, ptr %MEMORY, align 4
  %699 = add i32 8, %697
  store i32 %699, ptr %ESP, align 4
  %700 = icmp ult i32 %699, %697
  %701 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %700, i32 noundef %697, i32 noundef 8, i32 noundef %699) #2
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
  %710 = xor i32 %709, 8
  %711 = trunc i32 %710 to i8
  %712 = lshr i8 %711, 4
  %713 = and i8 %712, 1
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %713, ptr %714, align 1
  %715 = icmp eq i32 %699, 0
  %716 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %715, i32 noundef %697, i32 noundef 8, i32 noundef %699) #2
  %717 = zext i1 %716 to i8
  %718 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %717, ptr %718, align 1
  %719 = icmp slt i32 %699, 0
  %720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %719, i32 noundef %697, i32 noundef 8, i32 noundef %699) #2
  %721 = zext i1 %720 to i8
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %721, ptr %722, align 1
  %723 = lshr i32 %709, 31
  %724 = xor i32 %699, 8
  %725 = lshr i32 %724, 31
  %726 = add nuw nsw i32 %723, %725
  %727 = icmp eq i32 %726, 2
  %728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %727, i32 noundef %697, i32 noundef 8, i32 noundef %699) #2
  %729 = zext i1 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %729, ptr %730, align 1
  store ptr %698, ptr %MEMORY, align 4
  br label %731

731:                                              ; preds = %694
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 2
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %EDX, align 4
  %735 = load i32, ptr %EDX, align 4
  %736 = load ptr, ptr %MEMORY, align 4
  %737 = and i32 %735, %734
  %738 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %738, align 1
  %739 = trunc i32 %737 to i8
  %740 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %739)
  %741 = and i8 %740, 1
  %742 = xor i8 %741, 1
  %743 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %742, ptr %743, align 1
  %744 = icmp eq i32 %737, 0
  %745 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %744, i32 noundef %734, i32 noundef %735, i32 noundef %737) #2
  %746 = zext i1 %745 to i8
  %747 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %746, ptr %747, align 1
  %748 = icmp slt i32 %737, 0
  %749 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %748, i32 noundef %734, i32 noundef %735, i32 noundef %737) #2
  %750 = zext i1 %749 to i8
  %751 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %750, ptr %751, align 1
  %752 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %752, align 1
  %753 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %753, align 1
  %754 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %754, ptr %753, align 1
  store ptr %736, ptr %MEMORY, align 4
  br label %755

755:                                              ; preds = %731
  %756 = load i32, ptr %NEXT_PC, align 4
  store i32 %756, ptr %PC, align 4
  %757 = add i32 %756, 2
  store i32 %757, ptr %NEXT_PC, align 4
  %758 = load i32, ptr %NEXT_PC, align 4
  %759 = add i32 %758, 1
  %760 = load i32, ptr %NEXT_PC, align 4
  %761 = load ptr, ptr %MEMORY, align 4
  %762 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %763 = load i8, ptr %762, align 1
  %764 = icmp eq i8 %763, 0
  %765 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %764) #3
  %766 = zext i1 %765 to i8
  store i8 %766, ptr %BRANCH_TAKEN, align 1
  %767 = select i1 %765, i32 %759, i32 %760
  store i32 %767, ptr %NEXT_PC, align 4
  store ptr %761, ptr %MEMORY, align 4
  %768 = load i8, ptr %BRANCH_TAKEN, align 1
  %769 = icmp eq i8 %768, 1
  br i1 %769, label %639, label %770

770:                                              ; preds = %755
  %771 = load i32, ptr %NEXT_PC, align 4
  store i32 %771, ptr %PC, align 4
  %772 = add i32 %771, 1
  store i32 %772, ptr %NEXT_PC, align 4
  %773 = load ptr, ptr %MEMORY, align 4
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 8
  store i32 3, ptr %774, align 8
  store i32 2, ptr %state, align 16
  store ptr %773, ptr %MEMORY, align 4
  %775 = load ptr, ptr %MEMORY, align 4
  %776 = load i32, ptr %PC, align 4
  %777 = call ptr @__remill_async_hyper_call(ptr %state, i32 %776, ptr %775)
  %778 = load i32, ptr %PC, align 4
  %779 = icmp eq i32 %778, 9880944
  br i1 %779, label %639, label %780

780:                                              ; preds = %770
  %781 = load i32, ptr %NEXT_PC, align 4
  store i32 %781, ptr %PC, align 4
  %782 = load ptr, ptr %MEMORY, align 4
  %783 = load i32, ptr %PC, align 4
  %784 = tail call ptr @__remill_missing_block(ptr %state, i32 %783, ptr %782)
  ret ptr %784

785:                                              ; preds = %639
  %786 = load i32, ptr %NEXT_PC, align 4
  store i32 %786, ptr %PC, align 4
  %787 = add i32 %786, 2
  store i32 %787, ptr %NEXT_PC, align 4
  %788 = load i32, ptr %EDX, align 4
  %789 = load ptr, ptr %MEMORY, align 4
  store i32 %788, ptr %EAX, align 4
  store ptr %789, ptr %MEMORY, align 4
  br label %790

790:                                              ; preds = %785
  %791 = load i32, ptr %NEXT_PC, align 4
  store i32 %791, ptr %PC, align 4
  %792 = add i32 %791, 2
  store i32 %792, ptr %NEXT_PC, align 4
  %793 = load i32, ptr %EAX, align 4
  %794 = load i8, ptr %CL, align 1
  %795 = zext i8 %794 to i32
  %796 = load ptr, ptr %MEMORY, align 4
  %797 = and i32 %795, 31
  switch i32 %797, label %801 [
    i32 0, label %798
    i32 1, label %799
  ]

798:                                              ; preds = %790
  store i32 %793, ptr %EAX, align 4
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

799:                                              ; preds = %790
  %800 = icmp slt i32 %793, 0
  br label %806

801:                                              ; preds = %790
  %802 = add nsw i32 %797, -1
  %803 = lshr i32 %793, %802
  %804 = call zeroext i8 @__remill_undefined_8() #3
  %805 = icmp ne i8 %804, 0
  br label %806

806:                                              ; preds = %801, %799
  %807 = phi i32 [ %793, %799 ], [ %803, %801 ]
  %808 = phi i1 [ %800, %799 ], [ %805, %801 ]
  %809 = lshr i32 %807, 1
  store i32 %809, ptr %EAX, align 4
  %810 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %811 = trunc i32 %807 to i8
  %812 = and i8 %811, 1
  store i8 %812, ptr %810, align 1
  %813 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %814 = trunc i32 %809 to i8
  %815 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %814)
  %816 = and i8 %815, 1
  %817 = xor i8 %816, 1
  store i8 %817, ptr %813, align 1
  %818 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %819 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %819, ptr %818, align 1
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %821 = icmp eq i32 %809, 0
  %822 = zext i1 %821 to i8
  store i8 %822, ptr %820, align 1
  %823 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %823, align 1
  %824 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %825 = zext i1 %808 to i8
  store i8 %825, ptr %824, align 1
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %806, %798
  store ptr %796, ptr %MEMORY, align 4
  br label %826

826:                                              ; preds = %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %827 = load i32, ptr %NEXT_PC, align 4
  store i32 %827, ptr %PC, align 4
  %828 = add i32 %827, 6
  store i32 %828, ptr %NEXT_PC, align 4
  %829 = load i32, ptr %DSBASE, align 4
  %830 = add i32 13131640, %829
  %831 = load ptr, ptr %MEMORY, align 4
  %832 = call noundef i32 @__remill_read_memory_32(ptr noundef %831, i32 noundef %830) #2
  store i32 %832, ptr %ECX, align 4
  store ptr %831, ptr %MEMORY, align 4
  br label %833

833:                                              ; preds = %826
  %834 = load i32, ptr %NEXT_PC, align 4
  store i32 %834, ptr %PC, align 4
  %835 = add i32 %834, 2
  store i32 %835, ptr %NEXT_PC, align 4
  %836 = load i32, ptr %EAX, align 4
  %837 = load i32, ptr %EDX, align 4
  %838 = load ptr, ptr %MEMORY, align 4
  %839 = xor i32 %837, %836
  store i32 %839, ptr %EAX, align 4
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %840, align 1
  %841 = trunc i32 %839 to i8
  %842 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %841)
  %843 = and i8 %842, 1
  %844 = xor i8 %843, 1
  %845 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %844, ptr %845, align 1
  %846 = icmp eq i32 %836, %837
  %847 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %846, i32 noundef %836, i32 noundef %837, i32 noundef %839) #2
  %848 = zext i1 %847 to i8
  %849 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %848, ptr %849, align 1
  %850 = icmp slt i32 %839, 0
  %851 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %850, i32 noundef %836, i32 noundef %837, i32 noundef %839) #2
  %852 = zext i1 %851 to i8
  %853 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %852, ptr %853, align 1
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %854, align 1
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %855, align 1
  %856 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %856, ptr %855, align 1
  store ptr %838, ptr %MEMORY, align 4
  br label %857

857:                                              ; preds = %833
  %858 = load i32, ptr %NEXT_PC, align 4
  store i32 %858, ptr %PC, align 4
  %859 = add i32 %858, 2
  store i32 %859, ptr %NEXT_PC, align 4
  %860 = load i32, ptr %EAX, align 4
  %861 = load ptr, ptr %MEMORY, align 4
  store i32 %860, ptr %EDX, align 4
  store ptr %861, ptr %MEMORY, align 4
  br label %862

862:                                              ; preds = %857
  %863 = load i32, ptr %NEXT_PC, align 4
  store i32 %863, ptr %PC, align 4
  %864 = add i32 %863, 2
  store i32 %864, ptr %NEXT_PC, align 4
  %865 = load i32, ptr %EDX, align 4
  %866 = load i8, ptr %CL, align 1
  %867 = zext i8 %866 to i32
  %868 = load ptr, ptr %MEMORY, align 4
  %869 = and i32 %867, 31
  switch i32 %869, label %875 [
    i32 0, label %870
    i32 1, label %871
  ]

870:                                              ; preds = %862
  store i32 %865, ptr %EDX, align 4
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

871:                                              ; preds = %862
  %872 = shl i32 %865, 1
  %873 = xor i32 %872, %865
  %874 = icmp slt i32 %873, 0
  br label %881

875:                                              ; preds = %862
  %876 = add nsw i32 %869, -1
  %877 = shl i32 %865, %876
  %878 = call zeroext i8 @__remill_undefined_8() #3
  %879 = icmp ne i8 %878, 0
  %880 = shl i32 %877, 1
  br label %881

881:                                              ; preds = %875, %871
  %882 = phi i32 [ %865, %871 ], [ %877, %875 ]
  %883 = phi i1 [ %874, %871 ], [ %879, %875 ]
  %884 = phi i32 [ %872, %871 ], [ %880, %875 ]
  store i32 %884, ptr %EDX, align 4
  %885 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %886 = lshr i32 %882, 31
  %887 = trunc nuw nsw i32 %886 to i8
  store i8 %887, ptr %885, align 1
  %888 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %889 = trunc i32 %884 to i8
  %890 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %889)
  %891 = and i8 %890, 1
  %892 = xor i8 %891, 1
  store i8 %892, ptr %888, align 1
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %894 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %894, ptr %893, align 1
  %895 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %896 = icmp eq i32 %884, 0
  %897 = zext i1 %896 to i8
  store i8 %897, ptr %895, align 1
  %898 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %899 = lshr i32 %884, 31
  %900 = trunc nuw nsw i32 %899 to i8
  store i8 %900, ptr %898, align 1
  %901 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %902 = zext i1 %883 to i8
  store i8 %902, ptr %901, align 1
  br label %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %881, %870
  store ptr %868, ptr %MEMORY, align 4
  br label %903

903:                                              ; preds = %_ZN12_GLOBAL__N_13SHLI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %904 = load i32, ptr %NEXT_PC, align 4
  store i32 %904, ptr %PC, align 4
  %905 = add i32 %904, 6
  store i32 %905, ptr %NEXT_PC, align 4
  %906 = load i32, ptr %DSBASE, align 4
  %907 = add i32 13131644, %906
  %908 = load ptr, ptr %MEMORY, align 4
  %909 = call noundef i32 @__remill_read_memory_32(ptr noundef %908, i32 noundef %907) #2
  store i32 %909, ptr %ECX, align 4
  store ptr %908, ptr %MEMORY, align 4
  br label %910

910:                                              ; preds = %903
  %911 = load i32, ptr %NEXT_PC, align 4
  store i32 %911, ptr %PC, align 4
  %912 = add i32 %911, 2
  store i32 %912, ptr %NEXT_PC, align 4
  %913 = load i32, ptr %EDX, align 4
  %914 = load i32, ptr %EAX, align 4
  %915 = load ptr, ptr %MEMORY, align 4
  %916 = xor i32 %914, %913
  store i32 %916, ptr %EDX, align 4
  %917 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %917, align 1
  %918 = trunc i32 %916 to i8
  %919 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %918)
  %920 = and i8 %919, 1
  %921 = xor i8 %920, 1
  %922 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %921, ptr %922, align 1
  %923 = icmp eq i32 %913, %914
  %924 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %923, i32 noundef %913, i32 noundef %914, i32 noundef %916) #2
  %925 = zext i1 %924 to i8
  %926 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %925, ptr %926, align 1
  %927 = icmp slt i32 %916, 0
  %928 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %927, i32 noundef %913, i32 noundef %914, i32 noundef %916) #2
  %929 = zext i1 %928 to i8
  %930 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %929, ptr %930, align 1
  %931 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %931, align 1
  %932 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %932, align 1
  %933 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %933, ptr %932, align 1
  store ptr %915, ptr %MEMORY, align 4
  br label %934

934:                                              ; preds = %910
  %935 = load i32, ptr %NEXT_PC, align 4
  store i32 %935, ptr %PC, align 4
  %936 = add i32 %935, 2
  store i32 %936, ptr %NEXT_PC, align 4
  %937 = load i32, ptr %EDX, align 4
  %938 = load ptr, ptr %MEMORY, align 4
  store i32 %937, ptr %ESI, align 4
  store ptr %938, ptr %MEMORY, align 4
  br label %939

939:                                              ; preds = %934
  %940 = load i32, ptr %NEXT_PC, align 4
  store i32 %940, ptr %PC, align 4
  %941 = add i32 %940, 5
  store i32 %941, ptr %NEXT_PC, align 4
  %942 = load ptr, ptr %MEMORY, align 4
  store i32 -858993459, ptr %EAX, align 4
  store ptr %942, ptr %MEMORY, align 4
  br label %943

943:                                              ; preds = %939
  %944 = load i32, ptr %NEXT_PC, align 4
  store i32 %944, ptr %PC, align 4
  %945 = add i32 %944, 2
  store i32 %945, ptr %NEXT_PC, align 4
  %946 = load i32, ptr %ESI, align 4
  %947 = load i8, ptr %CL, align 1
  %948 = zext i8 %947 to i32
  %949 = load ptr, ptr %MEMORY, align 4
  %950 = and i32 %948, 31
  switch i32 %950, label %954 [
    i32 0, label %951
    i32 1, label %952
  ]

951:                                              ; preds = %943
  store i32 %946, ptr %ESI, align 4
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1

952:                                              ; preds = %943
  %953 = icmp slt i32 %946, 0
  br label %959

954:                                              ; preds = %943
  %955 = add nsw i32 %950, -1
  %956 = lshr i32 %946, %955
  %957 = call zeroext i8 @__remill_undefined_8() #3
  %958 = icmp ne i8 %957, 0
  br label %959

959:                                              ; preds = %954, %952
  %960 = phi i32 [ %946, %952 ], [ %956, %954 ]
  %961 = phi i1 [ %953, %952 ], [ %958, %954 ]
  %962 = lshr i32 %960, 1
  store i32 %962, ptr %ESI, align 4
  %963 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %964 = trunc i32 %960 to i8
  %965 = and i8 %964, 1
  store i8 %965, ptr %963, align 1
  %966 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %967 = trunc i32 %962 to i8
  %968 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %967)
  %969 = and i8 %968, 1
  %970 = xor i8 %969, 1
  store i8 %970, ptr %966, align 1
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %972 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %972, ptr %971, align 1
  %973 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %974 = icmp eq i32 %962, 0
  %975 = zext i1 %974 to i8
  store i8 %975, ptr %973, align 1
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %976, align 1
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %978 = zext i1 %961 to i8
  store i8 %978, ptr %977, align 1
  br label %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1

_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1: ; preds = %959, %951
  store ptr %949, ptr %MEMORY, align 4
  br label %979

979:                                              ; preds = %_ZN12_GLOBAL__N_13SHRI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit1
  %980 = load i32, ptr %NEXT_PC, align 4
  store i32 %980, ptr %PC, align 4
  %981 = add i32 %980, 2
  store i32 %981, ptr %NEXT_PC, align 4
  %982 = load i32, ptr %ESI, align 4
  %983 = load i32, ptr %EDX, align 4
  %984 = load ptr, ptr %MEMORY, align 4
  %985 = xor i32 %983, %982
  store i32 %985, ptr %ESI, align 4
  %986 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %986, align 1
  %987 = trunc i32 %985 to i8
  %988 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %987)
  %989 = and i8 %988, 1
  %990 = xor i8 %989, 1
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %990, ptr %991, align 1
  %992 = icmp eq i32 %982, %983
  %993 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %992, i32 noundef %982, i32 noundef %983, i32 noundef %985) #2
  %994 = zext i1 %993 to i8
  %995 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %994, ptr %995, align 1
  %996 = icmp slt i32 %985, 0
  %997 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %996, i32 noundef %982, i32 noundef %983, i32 noundef %985) #2
  %998 = zext i1 %997 to i8
  %999 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %998, ptr %999, align 1
  %1000 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1000, align 1
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1001, align 1
  %1002 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %1002, ptr %1001, align 1
  store ptr %984, ptr %MEMORY, align 4
  br label %1003

1003:                                             ; preds = %979
  %1004 = load i32, ptr %NEXT_PC, align 4
  store i32 %1004, ptr %PC, align 4
  %1005 = add i32 %1004, 2
  store i32 %1005, ptr %NEXT_PC, align 4
  %1006 = load i32, ptr %ESI, align 4
  %1007 = load ptr, ptr %MEMORY, align 4
  %1008 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %1009 = load i32, ptr %1008, align 8
  %1010 = zext i32 %1009 to i64
  %1011 = zext i32 %1006 to i64
  %1012 = mul nuw i64 %1010, %1011
  %1013 = trunc i64 %1012 to i32
  store i32 %1013, ptr %1008, align 8
  %1014 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %1015 = lshr i64 %1012, 32
  %1016 = trunc nuw i64 %1015 to i32
  store i32 %1016, ptr %1014, align 8
  %1017 = icmp ugt i64 %1012, 4294967295
  %1018 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1017, i32 noundef %1009, i32 noundef %1006, i64 noundef range(i64 0, -8589934590) %1012) #2
  %1019 = zext i1 %1018 to i8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1019, ptr %1020, align 1
  %1021 = call zeroext i8 @__remill_undefined_8() #2
  %1022 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1021, ptr %1022, align 1
  %1023 = call zeroext i8 @__remill_undefined_8() #2
  %1024 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1023, ptr %1024, align 1
  %1025 = call zeroext i8 @__remill_undefined_8() #2
  %1026 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1025, ptr %1026, align 1
  %1027 = call zeroext i8 @__remill_undefined_8() #2
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1027, ptr %1028, align 1
  %1029 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1019, ptr %1029, align 1
  store ptr %1007, ptr %MEMORY, align 4
  br label %1030

1030:                                             ; preds = %1003
  %1031 = load i32, ptr %NEXT_PC, align 4
  store i32 %1031, ptr %PC, align 4
  %1032 = add i32 %1031, 6
  store i32 %1032, ptr %NEXT_PC, align 4
  %1033 = load i32, ptr %DSBASE, align 4
  %1034 = add i32 13131632, %1033
  %1035 = load i32, ptr %ESI, align 4
  %1036 = load ptr, ptr %MEMORY, align 4
  %1037 = call noundef ptr @__remill_write_memory_32(ptr noundef %1036, i32 noundef %1034, i32 noundef %1035) #2
  store ptr %1037, ptr %MEMORY, align 4
  br label %1038

1038:                                             ; preds = %1030
  %1039 = load i32, ptr %NEXT_PC, align 4
  store i32 %1039, ptr %PC, align 4
  %1040 = add i32 %1039, 3
  store i32 %1040, ptr %NEXT_PC, align 4
  %1041 = load i32, ptr %EDX, align 4
  %1042 = load ptr, ptr %MEMORY, align 4
  %1043 = lshr i32 %1041, 3
  %1044 = call zeroext i8 @__remill_undefined_8() #3
  %1045 = icmp ne i8 %1044, 0
  %1046 = lshr i32 %1043, 1
  store i32 %1046, ptr %EDX, align 4
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1048 = trunc i32 %1043 to i8
  %1049 = and i8 %1048, 1
  store i8 %1049, ptr %1047, align 1
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1051 = trunc i32 %1046 to i8
  %1052 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1051)
  %1053 = and i8 %1052, 1
  %1054 = xor i8 %1053, 1
  store i8 %1054, ptr %1050, align 1
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1056 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %1056, ptr %1055, align 1
  %1057 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1058 = icmp eq i32 %1046, 0
  %1059 = zext i1 %1058 to i8
  store i8 %1059, ptr %1057, align 1
  %1060 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %1060, align 1
  %1061 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1062 = zext i1 %1045 to i8
  store i8 %1062, ptr %1061, align 1
  store ptr %1042, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1038
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 3
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load i32, ptr %EDX, align 4
  %1067 = load i32, ptr %EDX, align 4
  %1068 = mul i32 %1067, 4
  %1069 = add i32 %1066, %1068
  %1070 = load ptr, ptr %MEMORY, align 4
  store i32 %1069, ptr %EAX, align 4
  store ptr %1070, ptr %MEMORY, align 4
  br label %1071

1071:                                             ; preds = %1063
  %1072 = load i32, ptr %NEXT_PC, align 4
  store i32 %1072, ptr %PC, align 4
  %1073 = add i32 %1072, 3
  store i32 %1073, ptr %NEXT_PC, align 4
  %1074 = load i32, ptr %EAX, align 4
  %1075 = load ptr, ptr %MEMORY, align 4
  %1076 = shl i32 %1074, 1
  %1077 = call zeroext i8 @__remill_undefined_8() #3
  %1078 = icmp ne i8 %1077, 0
  %1079 = shl i32 %1076, 1
  store i32 %1079, ptr %EAX, align 4
  %1080 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1081 = lshr i32 %1076, 31
  %1082 = trunc nuw nsw i32 %1081 to i8
  store i8 %1082, ptr %1080, align 1
  %1083 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1084 = trunc i32 %1079 to i8
  %1085 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %1084)
  %1086 = and i8 %1085, 1
  %1087 = xor i8 %1086, 1
  store i8 %1087, ptr %1083, align 1
  %1088 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1089 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %1089, ptr %1088, align 1
  %1090 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1091 = icmp eq i32 %1079, 0
  %1092 = zext i1 %1091 to i8
  store i8 %1092, ptr %1090, align 1
  %1093 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1094 = lshr i32 %1079, 31
  %1095 = trunc nuw nsw i32 %1094 to i8
  store i8 %1095, ptr %1093, align 1
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1097 = zext i1 %1078 to i8
  store i8 %1097, ptr %1096, align 1
  store ptr %1075, ptr %MEMORY, align 4
  br label %1098

1098:                                             ; preds = %1071
  %1099 = load i32, ptr %NEXT_PC, align 4
  store i32 %1099, ptr %PC, align 4
  %1100 = add i32 %1099, 2
  store i32 %1100, ptr %NEXT_PC, align 4
  %1101 = load i32, ptr %ESI, align 4
  %1102 = load i32, ptr %EAX, align 4
  %1103 = load ptr, ptr %MEMORY, align 4
  %1104 = sub i32 %1101, %1102
  store i32 %1104, ptr %ESI, align 4
  %1105 = icmp ult i32 %1101, %1102
  %1106 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1105, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #2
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
  %1121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1120, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #2
  %1122 = zext i1 %1121 to i8
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1122, ptr %1123, align 1
  %1124 = icmp slt i32 %1104, 0
  %1125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1124, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #2
  %1126 = zext i1 %1125 to i8
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1126, ptr %1127, align 1
  %1128 = xor i32 %1102, %1101
  %1129 = lshr i32 %1128, 31
  %1130 = lshr i32 %1114, 31
  %1131 = add nuw nsw i32 %1130, %1129
  %1132 = icmp eq i32 %1131, 2
  %1133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1132, i32 noundef %1101, i32 noundef %1102, i32 noundef %1104) #2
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
  %1140 = add i32 %1139, 6
  %1141 = load i32, ptr %NEXT_PC, align 4
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1144 = load i8, ptr %1143, align 1
  %1145 = icmp eq i8 %1144, 0
  %1146 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1145) #3
  %1147 = zext i1 %1146 to i8
  store i8 %1147, ptr %BRANCH_TAKEN, align 1
  %1148 = select i1 %1146, i32 %1140, i32 %1141
  store i32 %1148, ptr %NEXT_PC, align 4
  store ptr %1142, ptr %MEMORY, align 4
  %1149 = load i8, ptr %BRANCH_TAKEN, align 1
  %1150 = icmp eq i8 %1149, 1
  br i1 %1150, label %228, label %1151

1151:                                             ; preds = %1136
  %1152 = load i32, ptr %NEXT_PC, align 4
  store i32 %1152, ptr %PC, align 4
  %1153 = add i32 %1152, 6
  store i32 %1153, ptr %NEXT_PC, align 4
  %1154 = load i32, ptr %EDI, align 4
  %1155 = load i32, ptr %DSBASE, align 4
  %1156 = add i32 %1154, %1155
  %1157 = load ptr, ptr %MEMORY, align 4
  %1158 = call noundef ptr @__remill_write_memory_32(ptr noundef %1157, i32 noundef %1156, i32 noundef 301) #2
  store ptr %1158, ptr %MEMORY, align 4
  br label %228

1159:                                             ; preds = %228
  %1160 = load i32, ptr %NEXT_PC, align 4
  store i32 %1160, ptr %PC, align 4
  %1161 = add i32 %1160, 7
  store i32 %1161, ptr %NEXT_PC, align 4
  %1162 = load i32, ptr %FSBASE, align 4
  %1163 = add i32 0, %1162
  %1164 = load i32, ptr %ECX, align 4
  %1165 = load ptr, ptr %MEMORY, align 4
  %1166 = call noundef ptr @__remill_write_memory_32(ptr noundef %1165, i32 noundef %1163, i32 noundef %1164) #2
  store ptr %1166, ptr %MEMORY, align 4
  br label %1167

1167:                                             ; preds = %1159
  %1168 = load i32, ptr %NEXT_PC, align 4
  store i32 %1168, ptr %PC, align 4
  %1169 = add i32 %1168, 1
  store i32 %1169, ptr %NEXT_PC, align 4
  %1170 = load ptr, ptr %MEMORY, align 4
  %1171 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1172 = load i32, ptr %1171, align 8
  %1173 = add i32 %1172, 4
  store i32 %1173, ptr %1171, align 8
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1175 = load i32, ptr %1174, align 8
  %1176 = add i32 %1175, %1172
  %1177 = call noundef i32 @__remill_read_memory_32(ptr noundef %1170, i32 noundef %1176) #2
  store i32 %1177, ptr %ECX, align 4
  store ptr %1170, ptr %MEMORY, align 4
  br label %1178

1178:                                             ; preds = %1167
  %1179 = load i32, ptr %NEXT_PC, align 4
  store i32 %1179, ptr %PC, align 4
  %1180 = add i32 %1179, 1
  store i32 %1180, ptr %NEXT_PC, align 4
  %1181 = load ptr, ptr %MEMORY, align 4
  %1182 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1183 = load i32, ptr %1182, align 8
  %1184 = add i32 %1183, 4
  store i32 %1184, ptr %1182, align 8
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1186 = load i32, ptr %1185, align 8
  %1187 = add i32 %1186, %1183
  %1188 = call noundef i32 @__remill_read_memory_32(ptr noundef %1181, i32 noundef %1187) #2
  store i32 %1188, ptr %EDI, align 4
  store ptr %1181, ptr %MEMORY, align 4
  br label %1189

1189:                                             ; preds = %1178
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
  %1199 = call noundef i32 @__remill_read_memory_32(ptr noundef %1192, i32 noundef %1198) #2
  store i32 %1199, ptr %ESI, align 4
  store ptr %1192, ptr %MEMORY, align 4
  br label %1200

1200:                                             ; preds = %1189
  %1201 = load i32, ptr %NEXT_PC, align 4
  store i32 %1201, ptr %PC, align 4
  %1202 = add i32 %1201, 2
  store i32 %1202, ptr %NEXT_PC, align 4
  %1203 = load i32, ptr %EBP, align 4
  %1204 = load ptr, ptr %MEMORY, align 4
  store i32 %1203, ptr %ESP, align 4
  store ptr %1204, ptr %MEMORY, align 4
  br label %1205

1205:                                             ; preds = %1200
  %1206 = load i32, ptr %NEXT_PC, align 4
  store i32 %1206, ptr %PC, align 4
  %1207 = add i32 %1206, 1
  store i32 %1207, ptr %NEXT_PC, align 4
  %1208 = load ptr, ptr %MEMORY, align 4
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1210 = load i32, ptr %1209, align 8
  %1211 = add i32 %1210, 4
  store i32 %1211, ptr %1209, align 8
  %1212 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1213 = load i32, ptr %1212, align 8
  %1214 = add i32 %1213, %1210
  %1215 = call noundef i32 @__remill_read_memory_32(ptr noundef %1208, i32 noundef %1214) #2
  store i32 %1215, ptr %EBP, align 4
  store ptr %1208, ptr %MEMORY, align 4
  br label %1216

1216:                                             ; preds = %1205
  %1217 = load i32, ptr %NEXT_PC, align 4
  store i32 %1217, ptr %PC, align 4
  %1218 = add i32 %1217, 1
  store i32 %1218, ptr %NEXT_PC, align 4
  %1219 = load ptr, ptr %MEMORY, align 4
  %1220 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1221 = load i32, ptr %1220, align 8
  %1222 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1223 = load i32, ptr %1222, align 8
  %1224 = add i32 %1223, %1221
  %1225 = call noundef i32 @__remill_read_memory_32(ptr noundef %1219, i32 noundef %1224) #2
  %1226 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1225, ptr %1226, align 8
  store i32 %1225, ptr %NEXT_PC, align 4
  %1227 = load i32, ptr %1220, align 8
  %1228 = add i32 %1227, 4
  store i32 %1228, ptr %1220, align 8
  store ptr %1219, ptr %MEMORY, align 4
  %1229 = load i32, ptr %NEXT_PC, align 4
  store i32 %1229, ptr %PC, align 4
  %1230 = load ptr, ptr %MEMORY, align 4
  %1231 = load i32, ptr %PC, align 4
  %1232 = tail call ptr @__remill_function_return(ptr %state, i32 %1231, ptr %1230)
  ret ptr %1232

1233:                                             ; preds = %574
  %1234 = load i32, ptr %NEXT_PC, align 4
  store i32 %1234, ptr %PC, align 4
  %1235 = add i32 %1234, 5
  store i32 %1235, ptr %NEXT_PC, align 4
  %1236 = load i32, ptr %NEXT_PC, align 4
  %1237 = add i32 %1236, 1719201
  %1238 = load i32, ptr %NEXT_PC, align 4
  %1239 = load ptr, ptr %MEMORY, align 4
  %1240 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1241 = load i32, ptr %1240, align 8
  %1242 = add i32 %1241, -4
  %1243 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1244 = load i32, ptr %1243, align 8
  %1245 = add i32 %1242, %1244
  %1246 = call noundef ptr @__remill_write_memory_32(ptr noundef %1239, i32 noundef %1245, i32 noundef %1238) #2
  store i32 %1242, ptr %1240, align 8
  %1247 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1237, ptr %1247, align 8
  store i32 %1237, ptr %NEXT_PC, align 4
  store i32 %1238, ptr %RETURN_PC, align 4
  store ptr %1246, ptr %MEMORY, align 4
  %1248 = load ptr, ptr %MEMORY, align 4
  %1249 = load i32, ptr %PC, align 4
  %1250 = call ptr @sub_b10170(ptr %state, i32 %1249, ptr %1248)
  %1251 = load i32, ptr %RETURN_PC, align 4
  store i32 %1251, ptr %NEXT_PC, align 4
  br label %1252

1252:                                             ; preds = %1233
  %1253 = load i32, ptr %NEXT_PC, align 4
  store i32 %1253, ptr %PC, align 4
  %1254 = add i32 %1253, 3
  store i32 %1254, ptr %NEXT_PC, align 4
  %1255 = load i32, ptr %ESP, align 4
  %1256 = load ptr, ptr %MEMORY, align 4
  %1257 = add i32 4, %1255
  store i32 %1257, ptr %ESP, align 4
  %1258 = icmp ult i32 %1257, %1255
  %1259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1258, i32 noundef %1255, i32 noundef 4, i32 noundef %1257) #2
  %1260 = zext i1 %1259 to i8
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1260, ptr %1261, align 1
  %1262 = trunc i32 %1257 to i8
  %1263 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1262)
  %1264 = and i8 %1263, 1
  %1265 = xor i8 %1264, 1
  %1266 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1265, ptr %1266, align 1
  %1267 = xor i32 %1257, %1255
  %1268 = xor i32 %1267, 4
  %1269 = trunc i32 %1268 to i8
  %1270 = lshr i8 %1269, 4
  %1271 = and i8 %1270, 1
  %1272 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1271, ptr %1272, align 1
  %1273 = icmp eq i32 %1257, 0
  %1274 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1273, i32 noundef %1255, i32 noundef 4, i32 noundef %1257) #2
  %1275 = zext i1 %1274 to i8
  %1276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1275, ptr %1276, align 1
  %1277 = icmp slt i32 %1257, 0
  %1278 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1277, i32 noundef %1255, i32 noundef 4, i32 noundef %1257) #2
  %1279 = zext i1 %1278 to i8
  %1280 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1279, ptr %1280, align 1
  %1281 = lshr i32 %1267, 31
  %1282 = xor i32 %1257, 4
  %1283 = lshr i32 %1282, 31
  %1284 = add nuw nsw i32 %1281, %1283
  %1285 = icmp eq i32 %1284, 2
  %1286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1285, i32 noundef %1255, i32 noundef 4, i32 noundef %1257) #2
  %1287 = zext i1 %1286 to i8
  %1288 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1287, ptr %1288, align 1
  store ptr %1256, ptr %MEMORY, align 4
  br label %1289

1289:                                             ; preds = %1252
  %1290 = load i32, ptr %NEXT_PC, align 4
  store i32 %1290, ptr %PC, align 4
  %1291 = add i32 %1290, 7
  store i32 %1291, ptr %NEXT_PC, align 4
  %1292 = load i32, ptr %DSBASE, align 4
  %1293 = add i32 13345396, %1292
  %1294 = load ptr, ptr %MEMORY, align 4
  %1295 = call noundef i32 @__remill_read_memory_32(ptr noundef %1294, i32 noundef %1293) #2
  %1296 = sub i32 %1295, -1
  %1297 = icmp ult i32 %1295, -1
  %1298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1297, i32 noundef %1295, i32 noundef -1, i32 noundef %1296) #2
  %1299 = zext i1 %1298 to i8
  %1300 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1299, ptr %1300, align 1
  %1301 = trunc i32 %1296 to i8
  %1302 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1301)
  %1303 = and i8 %1302, 1
  %1304 = xor i8 %1303, 1
  %1305 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1304, ptr %1305, align 1
  %1306 = xor i32 %1296, %1295
  %1307 = xor i32 %1306, -1
  %1308 = trunc i32 %1307 to i8
  %1309 = lshr i8 %1308, 4
  %1310 = and i8 %1309, 1
  %1311 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1310, ptr %1311, align 1
  %1312 = icmp eq i32 %1295, -1
  %1313 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1312, i32 noundef %1295, i32 noundef -1, i32 noundef %1296) #2
  %1314 = zext i1 %1313 to i8
  %1315 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1314, ptr %1315, align 1
  %1316 = icmp slt i32 %1296, 0
  %1317 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1316, i32 noundef %1295, i32 noundef -1, i32 noundef %1296) #2
  %1318 = zext i1 %1317 to i8
  %1319 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1318, ptr %1319, align 1
  %1320 = xor i32 %1295, -1
  %1321 = lshr i32 %1320, 31
  %1322 = lshr i32 %1306, 31
  %1323 = add nuw nsw i32 %1322, %1321
  %1324 = icmp eq i32 %1323, 2
  %1325 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1324, i32 noundef %1295, i32 noundef -1, i32 noundef %1296) #2
  %1326 = zext i1 %1325 to i8
  %1327 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1326, ptr %1327, align 1
  store ptr %1294, ptr %MEMORY, align 4
  br label %1328

1328:                                             ; preds = %1289
  %1329 = load i32, ptr %NEXT_PC, align 4
  store i32 %1329, ptr %PC, align 4
  %1330 = add i32 %1329, 6
  store i32 %1330, ptr %NEXT_PC, align 4
  %1331 = load i32, ptr %NEXT_PC, align 4
  %1332 = sub i32 %1331, 153
  %1333 = load i32, ptr %NEXT_PC, align 4
  %1334 = load ptr, ptr %MEMORY, align 4
  %1335 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1336 = load i8, ptr %1335, align 1
  %1337 = icmp eq i8 %1336, 0
  %1338 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1337) #3
  %1339 = zext i1 %1338 to i8
  store i8 %1339, ptr %BRANCH_TAKEN, align 1
  %1340 = select i1 %1338, i32 %1332, i32 %1333
  store i32 %1340, ptr %NEXT_PC, align 4
  store ptr %1334, ptr %MEMORY, align 4
  %1341 = load i8, ptr %BRANCH_TAKEN, align 1
  %1342 = icmp eq i8 %1341, 1
  br i1 %1342, label %585, label %1343

1343:                                             ; preds = %1328
  %1344 = load i32, ptr %NEXT_PC, align 4
  store i32 %1344, ptr %PC, align 4
  %1345 = add i32 %1344, 8
  store i32 %1345, ptr %NEXT_PC, align 4
  %1346 = load i32, ptr %DSBASE, align 4
  %1347 = add i32 11796244, %1346
  %1348 = load ptr, ptr %MEMORY, align 4
  %1349 = call i64 @__remill_read_memory_64(ptr noundef %1348, i32 noundef %1347) #2
  store i64 %1349, ptr %XMM0, align 1
  %1350 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i64 0, ptr %1350, align 1
  store ptr %1348, ptr %MEMORY, align 4
  br label %1351

1351:                                             ; preds = %1343
  %1352 = load i32, ptr %NEXT_PC, align 4
  store i32 %1352, ptr %PC, align 4
  %1353 = add i32 %1352, 5
  store i32 %1353, ptr %NEXT_PC, align 4
  %1354 = load i32, ptr %DSBASE, align 4
  %1355 = add i32 11796252, %1354
  %1356 = load ptr, ptr %MEMORY, align 4
  %1357 = call noundef i32 @__remill_read_memory_32(ptr noundef %1356, i32 noundef %1355) #2
  store i32 %1357, ptr %EAX, align 4
  store ptr %1356, ptr %MEMORY, align 4
  br label %1358

1358:                                             ; preds = %1351
  %1359 = load i32, ptr %NEXT_PC, align 4
  store i32 %1359, ptr %PC, align 4
  %1360 = add i32 %1359, 5
  store i32 %1360, ptr %NEXT_PC, align 4
  %1361 = load ptr, ptr %MEMORY, align 4
  %1362 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1363 = load i32, ptr %1362, align 8
  %1364 = add i32 %1363, -4
  %1365 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1366 = load i32, ptr %1365, align 8
  %1367 = add i32 %1364, %1366
  %1368 = call noundef ptr @__remill_write_memory_32(ptr noundef %1361, i32 noundef %1367, i32 noundef 11770000) #2
  store i32 %1364, ptr %1362, align 8
  store ptr %1368, ptr %MEMORY, align 4
  br label %1369

1369:                                             ; preds = %1358
  %1370 = load i32, ptr %NEXT_PC, align 4
  store i32 %1370, ptr %PC, align 4
  %1371 = add i32 %1370, 8
  store i32 %1371, ptr %NEXT_PC, align 4
  %1372 = load i32, ptr %DSBASE, align 4
  %1373 = add i32 13131636, %1372
  %1374 = load ptr, ptr %MEMORY, align 4
  %1375 = load i64, ptr %XMM0, align 1
  %1376 = call noundef ptr @__remill_write_memory_64(ptr noundef %1374, i32 noundef %1373, i64 noundef %1375) #2
  store ptr %1376, ptr %MEMORY, align 4
  br label %1377

1377:                                             ; preds = %1369
  %1378 = load i32, ptr %NEXT_PC, align 4
  store i32 %1378, ptr %PC, align 4
  %1379 = add i32 %1378, 5
  store i32 %1379, ptr %NEXT_PC, align 4
  %1380 = load i32, ptr %DSBASE, align 4
  %1381 = add i32 13131644, %1380
  %1382 = load i32, ptr %EAX, align 4
  %1383 = load ptr, ptr %MEMORY, align 4
  %1384 = call noundef ptr @__remill_write_memory_32(ptr noundef %1383, i32 noundef %1381, i32 noundef %1382) #2
  store ptr %1384, ptr %MEMORY, align 4
  br label %1385

1385:                                             ; preds = %1377
  %1386 = load i32, ptr %NEXT_PC, align 4
  store i32 %1386, ptr %PC, align 4
  %1387 = add i32 %1386, 5
  store i32 %1387, ptr %NEXT_PC, align 4
  %1388 = load i32, ptr %NEXT_PC, align 4
  %1389 = add i32 %1388, 1719935
  %1390 = load i32, ptr %NEXT_PC, align 4
  %1391 = load ptr, ptr %MEMORY, align 4
  %1392 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1393 = load i32, ptr %1392, align 8
  %1394 = add i32 %1393, -4
  %1395 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1396 = load i32, ptr %1395, align 8
  %1397 = add i32 %1394, %1396
  %1398 = call noundef ptr @__remill_write_memory_32(ptr noundef %1391, i32 noundef %1397, i32 noundef %1390) #2
  store i32 %1394, ptr %1392, align 8
  %1399 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1389, ptr %1399, align 8
  store i32 %1389, ptr %NEXT_PC, align 4
  store i32 %1390, ptr %RETURN_PC, align 4
  store ptr %1398, ptr %MEMORY, align 4
  %1400 = load ptr, ptr %MEMORY, align 4
  %1401 = load i32, ptr %PC, align 4
  %1402 = call ptr @sub_b10482(ptr %state, i32 %1401, ptr %1400)
  %1403 = load i32, ptr %RETURN_PC, align 4
  store i32 %1403, ptr %NEXT_PC, align 4
  br label %1404

1404:                                             ; preds = %1385
  %1405 = load i32, ptr %NEXT_PC, align 4
  store i32 %1405, ptr %PC, align 4
  %1406 = add i32 %1405, 3
  store i32 %1406, ptr %NEXT_PC, align 4
  %1407 = load i32, ptr %ESP, align 4
  %1408 = load ptr, ptr %MEMORY, align 4
  %1409 = add i32 4, %1407
  store i32 %1409, ptr %ESP, align 4
  %1410 = icmp ult i32 %1409, %1407
  %1411 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1410, i32 noundef %1407, i32 noundef 4, i32 noundef %1409) #2
  %1412 = zext i1 %1411 to i8
  %1413 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1412, ptr %1413, align 1
  %1414 = trunc i32 %1409 to i8
  %1415 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1414)
  %1416 = and i8 %1415, 1
  %1417 = xor i8 %1416, 1
  %1418 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1417, ptr %1418, align 1
  %1419 = xor i32 %1409, %1407
  %1420 = xor i32 %1419, 4
  %1421 = trunc i32 %1420 to i8
  %1422 = lshr i8 %1421, 4
  %1423 = and i8 %1422, 1
  %1424 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1423, ptr %1424, align 1
  %1425 = icmp eq i32 %1409, 0
  %1426 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1425, i32 noundef %1407, i32 noundef 4, i32 noundef %1409) #2
  %1427 = zext i1 %1426 to i8
  %1428 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1427, ptr %1428, align 1
  %1429 = icmp slt i32 %1409, 0
  %1430 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1429, i32 noundef %1407, i32 noundef 4, i32 noundef %1409) #2
  %1431 = zext i1 %1430 to i8
  %1432 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1431, ptr %1432, align 1
  %1433 = lshr i32 %1419, 31
  %1434 = xor i32 %1409, 4
  %1435 = lshr i32 %1434, 31
  %1436 = add nuw nsw i32 %1433, %1435
  %1437 = icmp eq i32 %1436, 2
  %1438 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1437, i32 noundef %1407, i32 noundef 4, i32 noundef %1409) #2
  %1439 = zext i1 %1438 to i8
  %1440 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1439, ptr %1440, align 1
  store ptr %1408, ptr %MEMORY, align 4
  br label %1441

1441:                                             ; preds = %1404
  %1442 = load i32, ptr %NEXT_PC, align 4
  store i32 %1442, ptr %PC, align 4
  %1443 = add i32 %1442, 7
  store i32 %1443, ptr %NEXT_PC, align 4
  %1444 = load i32, ptr %EBP, align 4
  %1445 = load i32, ptr %SSBASE, align 4
  %1446 = sub i32 %1444, 4
  %1447 = add i32 %1446, %1445
  %1448 = load ptr, ptr %MEMORY, align 4
  %1449 = call noundef ptr @__remill_write_memory_32(ptr noundef %1448, i32 noundef %1447, i32 noundef -1) #2
  store ptr %1449, ptr %MEMORY, align 4
  br label %1450

1450:                                             ; preds = %1441
  %1451 = load i32, ptr %NEXT_PC, align 4
  store i32 %1451, ptr %PC, align 4
  %1452 = add i32 %1451, 5
  store i32 %1452, ptr %NEXT_PC, align 4
  %1453 = load ptr, ptr %MEMORY, align 4
  %1454 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1455 = load i32, ptr %1454, align 8
  %1456 = add i32 %1455, -4
  %1457 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1458 = load i32, ptr %1457, align 8
  %1459 = add i32 %1456, %1458
  %1460 = call noundef ptr @__remill_write_memory_32(ptr noundef %1453, i32 noundef %1459, i32 noundef 13345396) #2
  store i32 %1456, ptr %1454, align 8
  store ptr %1460, ptr %MEMORY, align 4
  br label %1461

1461:                                             ; preds = %1450
  %1462 = load i32, ptr %NEXT_PC, align 4
  store i32 %1462, ptr %PC, align 4
  %1463 = add i32 %1462, 5
  store i32 %1463, ptr %NEXT_PC, align 4
  %1464 = load i32, ptr %NEXT_PC, align 4
  %1465 = add i32 %1464, 1719055
  %1466 = load i32, ptr %NEXT_PC, align 4
  %1467 = load ptr, ptr %MEMORY, align 4
  %1468 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1469 = load i32, ptr %1468, align 8
  %1470 = add i32 %1469, -4
  %1471 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1472 = load i32, ptr %1471, align 8
  %1473 = add i32 %1470, %1472
  %1474 = call noundef ptr @__remill_write_memory_32(ptr noundef %1467, i32 noundef %1473, i32 noundef %1466) #2
  store i32 %1470, ptr %1468, align 8
  %1475 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1465, ptr %1475, align 8
  store i32 %1465, ptr %NEXT_PC, align 4
  store i32 %1466, ptr %RETURN_PC, align 4
  store ptr %1474, ptr %MEMORY, align 4
  %1476 = load ptr, ptr %MEMORY, align 4
  %1477 = load i32, ptr %PC, align 4
  %1478 = call ptr @sub_b10126(ptr %state, i32 %1477, ptr %1476)
  %1479 = load i32, ptr %RETURN_PC, align 4
  store i32 %1479, ptr %NEXT_PC, align 4
  br label %1480

1480:                                             ; preds = %1461
  %1481 = load i32, ptr %NEXT_PC, align 4
  store i32 %1481, ptr %PC, align 4
  %1482 = add i32 %1481, 3
  store i32 %1482, ptr %NEXT_PC, align 4
  %1483 = load i32, ptr %ESP, align 4
  %1484 = load ptr, ptr %MEMORY, align 4
  %1485 = add i32 4, %1483
  store i32 %1485, ptr %ESP, align 4
  %1486 = icmp ult i32 %1485, %1483
  %1487 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1486, i32 noundef %1483, i32 noundef 4, i32 noundef %1485) #2
  %1488 = zext i1 %1487 to i8
  %1489 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1488, ptr %1489, align 1
  %1490 = trunc i32 %1485 to i8
  %1491 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1490)
  %1492 = and i8 %1491, 1
  %1493 = xor i8 %1492, 1
  %1494 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1493, ptr %1494, align 1
  %1495 = xor i32 %1485, %1483
  %1496 = xor i32 %1495, 4
  %1497 = trunc i32 %1496 to i8
  %1498 = lshr i8 %1497, 4
  %1499 = and i8 %1498, 1
  %1500 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1499, ptr %1500, align 1
  %1501 = icmp eq i32 %1485, 0
  %1502 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1501, i32 noundef %1483, i32 noundef 4, i32 noundef %1485) #2
  %1503 = zext i1 %1502 to i8
  %1504 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1503, ptr %1504, align 1
  %1505 = icmp slt i32 %1485, 0
  %1506 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1505, i32 noundef %1483, i32 noundef 4, i32 noundef %1485) #2
  %1507 = zext i1 %1506 to i8
  %1508 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1507, ptr %1508, align 1
  %1509 = lshr i32 %1495, 31
  %1510 = xor i32 %1485, 4
  %1511 = lshr i32 %1510, 31
  %1512 = add nuw nsw i32 %1509, %1511
  %1513 = icmp eq i32 %1512, 2
  %1514 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1513, i32 noundef %1483, i32 noundef 4, i32 noundef %1485) #2
  %1515 = zext i1 %1514 to i8
  %1516 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1515, ptr %1516, align 1
  store ptr %1484, ptr %MEMORY, align 4
  br label %1517

1517:                                             ; preds = %1480
  %1518 = load i32, ptr %NEXT_PC, align 4
  store i32 %1518, ptr %PC, align 4
  %1519 = add i32 %1518, 5
  store i32 %1519, ptr %NEXT_PC, align 4
  %1520 = load i32, ptr %NEXT_PC, align 4
  %1521 = sub i32 %1520, 217
  %1522 = load ptr, ptr %MEMORY, align 4
  %1523 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1521, ptr %1523, align 8
  store i32 %1521, ptr %NEXT_PC, align 4
  store ptr %1522, ptr %MEMORY, align 4
  br label %585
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

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_42ab70(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sgt(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_async_hyper_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_b10170(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i64 @__remill_read_memory_64(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_64(ptr noundef, i32 noundef, i64 noundef) #0

declare ptr @sub_b10482(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10126(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nobuiltin nounwind "no-builtins" }
attributes #3 = { alwaysinline nobuiltin nounwind "no-builtins" }
