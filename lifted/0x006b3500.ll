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

define ptr @sub_6b3500(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %BL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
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
  %20 = add i32 %19, 3
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ESP, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = and i32 -8, %21
  store i32 %23, ptr %ESP, align 4
  %24 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %24, align 1
  %25 = trunc i32 %23 to i8
  %26 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %25)
  %27 = and i8 %26, 1
  %28 = xor i8 %27, 1
  %29 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %28, ptr %29, align 1
  %30 = icmp eq i32 %23, 0
  %31 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %30, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %32 = zext i1 %31 to i8
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %32, ptr %33, align 1
  %34 = icmp slt i32 %23, 0
  %35 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %34, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %36 = zext i1 %35 to i8
  %37 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %36, ptr %37, align 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %38, align 1
  %39 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %39, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %40

40:                                               ; preds = %18
  %41 = load i32, ptr %NEXT_PC, align 4
  store i32 %41, ptr %PC, align 4
  %42 = add i32 %41, 1
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %ECX, align 4
  %44 = load ptr, ptr %MEMORY, align 4
  %45 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %46 = load i32, ptr %45, align 8
  %47 = add i32 %46, -4
  %48 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %49 = load i32, ptr %48, align 8
  %50 = add i32 %47, %49
  %51 = call noundef ptr @__remill_write_memory_32(ptr noundef %44, i32 noundef %50, i32 noundef %43) #3
  store i32 %47, ptr %45, align 8
  store ptr %51, ptr %MEMORY, align 4
  br label %52

52:                                               ; preds = %40
  %53 = load i32, ptr %NEXT_PC, align 4
  store i32 %53, ptr %PC, align 4
  %54 = add i32 %53, 5
  store i32 %54, ptr %NEXT_PC, align 4
  %55 = load i32, ptr %DSBASE, align 4
  %56 = add i32 13215224, %55
  %57 = load ptr, ptr %MEMORY, align 4
  %58 = call noundef i32 @__remill_read_memory_32(ptr noundef %57, i32 noundef %56) #3
  store i32 %58, ptr %EAX, align 4
  store ptr %57, ptr %MEMORY, align 4
  br label %59

59:                                               ; preds = %52
  %60 = load i32, ptr %NEXT_PC, align 4
  store i32 %60, ptr %PC, align 4
  %61 = add i32 %60, 1
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %EBX, align 4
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
  %74 = load i32, ptr %ESI, align 4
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
  %86 = load i32, ptr %EDI, align 4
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
  %97 = add i32 %96, 7
  store i32 %97, ptr %NEXT_PC, align 4
  %98 = load i32, ptr %EAX, align 4
  %99 = load i32, ptr %DSBASE, align 4
  %100 = add i32 %98, 157224
  %101 = add i32 %100, %99
  %102 = load ptr, ptr %MEMORY, align 4
  %103 = call noundef i32 @__remill_read_memory_32(ptr noundef %102, i32 noundef %101) #3
  %104 = sub i32 %103, 2
  %105 = icmp ult i32 %103, 2
  %106 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %105, i32 noundef %103, i32 noundef 2, i32 noundef %104) #3
  %107 = zext i1 %106 to i8
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %107, ptr %108, align 1
  %109 = trunc i32 %104 to i8
  %110 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %109)
  %111 = and i8 %110, 1
  %112 = xor i8 %111, 1
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %112, ptr %113, align 1
  %114 = xor i32 %104, %103
  %115 = xor i32 %114, 2
  %116 = trunc i32 %115 to i8
  %117 = lshr i8 %116, 4
  %118 = and i8 %117, 1
  %119 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %118, ptr %119, align 1
  %120 = icmp eq i32 %103, 2
  %121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %120, i32 noundef %103, i32 noundef 2, i32 noundef %104) #3
  %122 = zext i1 %121 to i8
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %122, ptr %123, align 1
  %124 = icmp slt i32 %104, 0
  %125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %124, i32 noundef %103, i32 noundef 2, i32 noundef %104) #3
  %126 = zext i1 %125 to i8
  %127 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %126, ptr %127, align 1
  %128 = xor i32 %103, 2
  %129 = lshr i32 %128, 31
  %130 = lshr i32 %114, 31
  %131 = add nuw nsw i32 %130, %129
  %132 = icmp eq i32 %131, 2
  %133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %132, i32 noundef %103, i32 noundef 2, i32 noundef %104) #3
  %134 = zext i1 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %134, ptr %135, align 1
  store ptr %102, ptr %MEMORY, align 4
  br label %136

136:                                              ; preds = %95
  %137 = load i32, ptr %NEXT_PC, align 4
  store i32 %137, ptr %PC, align 4
  %138 = add i32 %137, 2
  store i32 %138, ptr %NEXT_PC, align 4
  %139 = load i32, ptr %ECX, align 4
  %140 = load ptr, ptr %MEMORY, align 4
  store i32 %139, ptr %ESI, align 4
  store ptr %140, ptr %MEMORY, align 4
  br label %141

141:                                              ; preds = %136
  %142 = load i32, ptr %NEXT_PC, align 4
  store i32 %142, ptr %PC, align 4
  %143 = add i32 %142, 3
  store i32 %143, ptr %NEXT_PC, align 4
  %144 = load i32, ptr %EBP, align 4
  %145 = load i32, ptr %SSBASE, align 4
  %146 = add i32 %144, 8
  %147 = add i32 %146, %145
  %148 = load ptr, ptr %MEMORY, align 4
  %149 = call noundef i32 @__remill_read_memory_32(ptr noundef %148, i32 noundef %147) #3
  store i32 %149, ptr %EDI, align 4
  store ptr %148, ptr %MEMORY, align 4
  br label %150

150:                                              ; preds = %141
  %151 = load i32, ptr %NEXT_PC, align 4
  store i32 %151, ptr %PC, align 4
  %152 = add i32 %151, 2
  store i32 %152, ptr %NEXT_PC, align 4
  %153 = load i32, ptr %NEXT_PC, align 4
  %154 = add i32 %153, 51
  %155 = load i32, ptr %NEXT_PC, align 4
  %156 = load ptr, ptr %MEMORY, align 4
  %157 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %158 = load i8, ptr %157, align 1
  %159 = icmp ne i8 %158, 0
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %161 = load i8, ptr %160, align 1
  %162 = icmp ne i8 %161, 0
  %163 = xor i1 %159, %162
  %164 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %163) #4
  %165 = zext i1 %164 to i8
  store i8 %165, ptr %BRANCH_TAKEN, align 1
  %166 = select i1 %164, i32 %154, i32 %155
  store i32 %166, ptr %NEXT_PC, align 4
  store ptr %156, ptr %MEMORY, align 4
  %167 = load i8, ptr %BRANCH_TAKEN, align 1
  %168 = icmp eq i8 %167, 1
  br i1 %168, label %169, label %178

169:                                              ; preds = %484, %424, %150
  %170 = load i32, ptr %NEXT_PC, align 4
  store i32 %170, ptr %PC, align 4
  %171 = add i32 %170, 3
  store i32 %171, ptr %NEXT_PC, align 4
  %172 = load i32, ptr %ESI, align 4
  %173 = load i32, ptr %DSBASE, align 4
  %174 = add i32 %172, 40
  %175 = add i32 %174, %173
  %176 = load ptr, ptr %MEMORY, align 4
  %177 = call noundef i32 @__remill_read_memory_32(ptr noundef %176, i32 noundef %175) #3
  store i32 %177, ptr %EBX, align 4
  store ptr %176, ptr %MEMORY, align 4
  br label %519

178:                                              ; preds = %150
  %179 = load i32, ptr %NEXT_PC, align 4
  store i32 %179, ptr %PC, align 4
  %180 = add i32 %179, 2
  store i32 %180, ptr %NEXT_PC, align 4
  %181 = load i32, ptr %EDI, align 4
  %182 = load i32, ptr %EDI, align 4
  %183 = load ptr, ptr %MEMORY, align 4
  %184 = and i32 %182, %181
  %185 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %185, align 1
  %186 = trunc i32 %184 to i8
  %187 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %186)
  %188 = and i8 %187, 1
  %189 = xor i8 %188, 1
  %190 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %189, ptr %190, align 1
  %191 = icmp eq i32 %184, 0
  %192 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %191, i32 noundef %181, i32 noundef %182, i32 noundef %184) #3
  %193 = zext i1 %192 to i8
  %194 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %193, ptr %194, align 1
  %195 = icmp slt i32 %184, 0
  %196 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %195, i32 noundef %181, i32 noundef %182, i32 noundef %184) #3
  %197 = zext i1 %196 to i8
  %198 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %197, ptr %198, align 1
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %199, align 1
  %200 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %200, align 1
  %201 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %201, ptr %200, align 1
  store ptr %183, ptr %MEMORY, align 4
  br label %202

202:                                              ; preds = %178
  %203 = load i32, ptr %NEXT_PC, align 4
  store i32 %203, ptr %PC, align 4
  %204 = add i32 %203, 2
  store i32 %204, ptr %NEXT_PC, align 4
  %205 = load i32, ptr %NEXT_PC, align 4
  %206 = add i32 %205, 25
  %207 = load i32, ptr %NEXT_PC, align 4
  %208 = load ptr, ptr %MEMORY, align 4
  %209 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %210 = load i8, ptr %209, align 1
  %211 = icmp ne i8 %210, 0
  %212 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %211) #4
  %213 = zext i1 %212 to i8
  store i8 %213, ptr %BRANCH_TAKEN, align 1
  %214 = select i1 %212, i32 %206, i32 %207
  store i32 %214, ptr %NEXT_PC, align 4
  store ptr %208, ptr %MEMORY, align 4
  %215 = load i8, ptr %BRANCH_TAKEN, align 1
  %216 = icmp eq i8 %215, 1
  br i1 %216, label %217, label %258

217:                                              ; preds = %417, %299, %202
  %218 = load i32, ptr %NEXT_PC, align 4
  store i32 %218, ptr %PC, align 4
  %219 = add i32 %218, 7
  store i32 %219, ptr %NEXT_PC, align 4
  %220 = load i32, ptr %EAX, align 4
  %221 = load i32, ptr %DSBASE, align 4
  %222 = add i32 %220, 157224
  %223 = add i32 %222, %221
  %224 = load ptr, ptr %MEMORY, align 4
  %225 = call noundef i32 @__remill_read_memory_32(ptr noundef %224, i32 noundef %223) #3
  %226 = sub i32 %225, 2
  %227 = icmp ult i32 %225, 2
  %228 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %227, i32 noundef %225, i32 noundef 2, i32 noundef %226) #3
  %229 = zext i1 %228 to i8
  %230 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %229, ptr %230, align 1
  %231 = trunc i32 %226 to i8
  %232 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %231)
  %233 = and i8 %232, 1
  %234 = xor i8 %233, 1
  %235 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %234, ptr %235, align 1
  %236 = xor i32 %226, %225
  %237 = xor i32 %236, 2
  %238 = trunc i32 %237 to i8
  %239 = lshr i8 %238, 4
  %240 = and i8 %239, 1
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %240, ptr %241, align 1
  %242 = icmp eq i32 %225, 2
  %243 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %242, i32 noundef %225, i32 noundef 2, i32 noundef %226) #3
  %244 = zext i1 %243 to i8
  %245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %244, ptr %245, align 1
  %246 = icmp slt i32 %226, 0
  %247 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %246, i32 noundef %225, i32 noundef 2, i32 noundef %226) #3
  %248 = zext i1 %247 to i8
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %248, ptr %249, align 1
  %250 = xor i32 %225, 2
  %251 = lshr i32 %250, 31
  %252 = lshr i32 %236, 31
  %253 = add nuw nsw i32 %252, %251
  %254 = icmp eq i32 %253, 2
  %255 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %254, i32 noundef %225, i32 noundef 2, i32 noundef %226) #3
  %256 = zext i1 %255 to i8
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %256, ptr %257, align 1
  store ptr %224, ptr %MEMORY, align 4
  br label %424

258:                                              ; preds = %202
  %259 = load i32, ptr %NEXT_PC, align 4
  store i32 %259, ptr %PC, align 4
  %260 = add i32 %259, 4
  store i32 %260, ptr %NEXT_PC, align 4
  %261 = load i32, ptr %EDI, align 4
  %262 = load i32, ptr %DSBASE, align 4
  %263 = add i32 %261, 40
  %264 = add i32 %263, %262
  %265 = load ptr, ptr %MEMORY, align 4
  %266 = call noundef i32 @__remill_read_memory_32(ptr noundef %265, i32 noundef %264) #3
  %267 = sub i32 %266, 1
  %268 = icmp ult i32 %266, 1
  %269 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %268, i32 noundef %266, i32 noundef 1, i32 noundef %267) #3
  %270 = zext i1 %269 to i8
  %271 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %270, ptr %271, align 1
  %272 = trunc i32 %267 to i8
  %273 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %272)
  %274 = and i8 %273, 1
  %275 = xor i8 %274, 1
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %275, ptr %276, align 1
  %277 = xor i32 %267, %266
  %278 = xor i32 %277, 1
  %279 = trunc i32 %278 to i8
  %280 = lshr i8 %279, 4
  %281 = and i8 %280, 1
  %282 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %281, ptr %282, align 1
  %283 = icmp eq i32 %266, 1
  %284 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %283, i32 noundef %266, i32 noundef 1, i32 noundef %267) #3
  %285 = zext i1 %284 to i8
  %286 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %285, ptr %286, align 1
  %287 = icmp slt i32 %267, 0
  %288 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %287, i32 noundef %266, i32 noundef 1, i32 noundef %267) #3
  %289 = zext i1 %288 to i8
  %290 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %289, ptr %290, align 1
  %291 = xor i32 %266, 1
  %292 = lshr i32 %291, 31
  %293 = lshr i32 %277, 31
  %294 = add nuw nsw i32 %293, %292
  %295 = icmp eq i32 %294, 2
  %296 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %295, i32 noundef %266, i32 noundef 1, i32 noundef %267) #3
  %297 = zext i1 %296 to i8
  %298 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %297, ptr %298, align 1
  store ptr %265, ptr %MEMORY, align 4
  br label %299

299:                                              ; preds = %258
  %300 = load i32, ptr %NEXT_PC, align 4
  store i32 %300, ptr %PC, align 4
  %301 = add i32 %300, 2
  store i32 %301, ptr %NEXT_PC, align 4
  %302 = load i32, ptr %NEXT_PC, align 4
  %303 = add i32 %302, 19
  %304 = load i32, ptr %NEXT_PC, align 4
  %305 = load ptr, ptr %MEMORY, align 4
  %306 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %307 = load i8, ptr %306, align 1
  %308 = icmp eq i8 %307, 0
  %309 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %308) #4
  %310 = zext i1 %309 to i8
  store i8 %310, ptr %BRANCH_TAKEN, align 1
  %311 = select i1 %309, i32 %303, i32 %304
  store i32 %311, ptr %NEXT_PC, align 4
  store ptr %305, ptr %MEMORY, align 4
  %312 = load i8, ptr %BRANCH_TAKEN, align 1
  %313 = icmp eq i8 %312, 1
  br i1 %313, label %217, label %314

314:                                              ; preds = %299
  %315 = load i32, ptr %NEXT_PC, align 4
  store i32 %315, ptr %PC, align 4
  %316 = add i32 %315, 1
  store i32 %316, ptr %NEXT_PC, align 4
  %317 = load i32, ptr %EDI, align 4
  %318 = load ptr, ptr %MEMORY, align 4
  %319 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %320 = load i32, ptr %319, align 8
  %321 = add i32 %320, -4
  %322 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %323 = load i32, ptr %322, align 8
  %324 = add i32 %321, %323
  %325 = call noundef ptr @__remill_write_memory_32(ptr noundef %318, i32 noundef %324, i32 noundef %317) #3
  store i32 %321, ptr %319, align 8
  store ptr %325, ptr %MEMORY, align 4
  br label %326

326:                                              ; preds = %314
  %327 = load i32, ptr %NEXT_PC, align 4
  store i32 %327, ptr %PC, align 4
  %328 = add i32 %327, 5
  store i32 %328, ptr %NEXT_PC, align 4
  %329 = load i32, ptr %NEXT_PC, align 4
  %330 = sub i32 %329, 14125
  %331 = load i32, ptr %NEXT_PC, align 4
  %332 = load ptr, ptr %MEMORY, align 4
  %333 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %334 = load i32, ptr %333, align 8
  %335 = add i32 %334, -4
  %336 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %337 = load i32, ptr %336, align 8
  %338 = add i32 %335, %337
  %339 = call noundef ptr @__remill_write_memory_32(ptr noundef %332, i32 noundef %338, i32 noundef %331) #3
  store i32 %335, ptr %333, align 8
  %340 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %330, ptr %340, align 8
  store i32 %330, ptr %NEXT_PC, align 4
  store i32 %331, ptr %RETURN_PC, align 4
  store ptr %339, ptr %MEMORY, align 4
  %341 = load ptr, ptr %MEMORY, align 4
  %342 = load i32, ptr %PC, align 4
  %343 = call ptr @sub_6afe00(ptr %state, i32 %342, ptr %341)
  %344 = load i32, ptr %RETURN_PC, align 4
  store i32 %344, ptr %NEXT_PC, align 4
  br label %345

345:                                              ; preds = %326
  %346 = load i32, ptr %NEXT_PC, align 4
  store i32 %346, ptr %PC, align 4
  %347 = add i32 %346, 2
  store i32 %347, ptr %NEXT_PC, align 4
  %348 = load i8, ptr %AL, align 1
  %349 = zext i8 %348 to i32
  %350 = load i8, ptr %AL, align 1
  %351 = zext i8 %350 to i32
  %352 = load ptr, ptr %MEMORY, align 4
  %353 = and i32 %351, %349
  %354 = trunc i32 %353 to i8
  %355 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %355, align 1
  %356 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %354)
  %357 = and i8 %356, 1
  %358 = xor i8 %357, 1
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %358, ptr %359, align 1
  %360 = and i32 %353, 255
  %361 = icmp eq i8 %354, 0
  %362 = and i32 %349, 255
  %363 = and i32 %351, 255
  %364 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %361, i32 noundef %362, i32 noundef %363, i32 noundef %360) #3
  %365 = zext i1 %364 to i8
  %366 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %365, ptr %366, align 1
  %367 = icmp slt i8 %354, 0
  %368 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %367, i32 noundef %362, i32 noundef %363, i32 noundef %360) #3
  %369 = zext i1 %368 to i8
  %370 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %369, ptr %370, align 1
  %371 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %371, align 1
  %372 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %372, align 1
  %373 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %373, ptr %372, align 1
  store ptr %352, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %345
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 6
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load i32, ptr %NEXT_PC, align 4
  %378 = add i32 %377, 168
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
  br i1 %388, label %389, label %417

389:                                              ; preds = %1298, %1246, %1185, %374
  %390 = load i32, ptr %NEXT_PC, align 4
  store i32 %390, ptr %PC, align 4
  %391 = add i32 %390, 2
  store i32 %391, ptr %NEXT_PC, align 4
  %392 = load i8, ptr %AL, align 1
  %393 = zext i8 %392 to i32
  %394 = load i8, ptr %AL, align 1
  %395 = zext i8 %394 to i32
  %396 = load ptr, ptr %MEMORY, align 4
  %397 = xor i8 %394, %392
  store i8 %397, ptr %AL, align 1
  %398 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %398, align 1
  %399 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %397)
  %400 = and i8 %399, 1
  %401 = xor i8 %400, 1
  %402 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %401, ptr %402, align 1
  %403 = zext i8 %397 to i32
  %404 = icmp eq i8 %392, %394
  %405 = and i32 %393, 255
  %406 = and i32 %395, 255
  %407 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %404, i32 noundef %405, i32 noundef %406, i32 noundef %403) #3
  %408 = zext i1 %407 to i8
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %408, ptr %409, align 1
  %410 = icmp slt i8 %397, 0
  %411 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %410, i32 noundef %405, i32 noundef %406, i32 noundef %403) #3
  %412 = zext i1 %411 to i8
  %413 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %412, ptr %413, align 1
  %414 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %414, align 1
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %415, align 1
  %416 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %416, ptr %415, align 1
  store ptr %396, ptr %MEMORY, align 4
  br label %1313

417:                                              ; preds = %374
  %418 = load i32, ptr %NEXT_PC, align 4
  store i32 %418, ptr %PC, align 4
  %419 = add i32 %418, 5
  store i32 %419, ptr %NEXT_PC, align 4
  %420 = load i32, ptr %DSBASE, align 4
  %421 = add i32 13215224, %420
  %422 = load ptr, ptr %MEMORY, align 4
  %423 = call noundef i32 @__remill_read_memory_32(ptr noundef %422, i32 noundef %421) #3
  store i32 %423, ptr %EAX, align 4
  store ptr %422, ptr %MEMORY, align 4
  br label %217

424:                                              ; preds = %217
  %425 = load i32, ptr %NEXT_PC, align 4
  store i32 %425, ptr %PC, align 4
  %426 = add i32 %425, 2
  store i32 %426, ptr %NEXT_PC, align 4
  %427 = load i32, ptr %NEXT_PC, align 4
  %428 = add i32 %427, 13
  %429 = load i32, ptr %NEXT_PC, align 4
  %430 = load ptr, ptr %MEMORY, align 4
  %431 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %432 = load i8, ptr %431, align 1
  %433 = icmp ne i8 %432, 0
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %435 = load i8, ptr %434, align 1
  %436 = icmp ne i8 %435, 0
  %437 = xor i1 %433, %436
  %438 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %437) #4
  %439 = zext i1 %438 to i8
  store i8 %439, ptr %BRANCH_TAKEN, align 1
  %440 = select i1 %438, i32 %428, i32 %429
  store i32 %440, ptr %NEXT_PC, align 4
  store ptr %430, ptr %MEMORY, align 4
  %441 = load i8, ptr %BRANCH_TAKEN, align 1
  %442 = icmp eq i8 %441, 1
  br i1 %442, label %169, label %443

443:                                              ; preds = %424
  %444 = load i32, ptr %NEXT_PC, align 4
  store i32 %444, ptr %PC, align 4
  %445 = add i32 %444, 4
  store i32 %445, ptr %NEXT_PC, align 4
  %446 = load i32, ptr %ESI, align 4
  %447 = load i32, ptr %DSBASE, align 4
  %448 = add i32 %446, 40
  %449 = add i32 %448, %447
  %450 = load ptr, ptr %MEMORY, align 4
  %451 = call noundef i32 @__remill_read_memory_32(ptr noundef %450, i32 noundef %449) #3
  %452 = sub i32 %451, 1
  %453 = icmp ult i32 %451, 1
  %454 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %453, i32 noundef %451, i32 noundef 1, i32 noundef %452) #3
  %455 = zext i1 %454 to i8
  %456 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %455, ptr %456, align 1
  %457 = trunc i32 %452 to i8
  %458 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %457)
  %459 = and i8 %458, 1
  %460 = xor i8 %459, 1
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %460, ptr %461, align 1
  %462 = xor i32 %452, %451
  %463 = xor i32 %462, 1
  %464 = trunc i32 %463 to i8
  %465 = lshr i8 %464, 4
  %466 = and i8 %465, 1
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %466, ptr %467, align 1
  %468 = icmp eq i32 %451, 1
  %469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %468, i32 noundef %451, i32 noundef 1, i32 noundef %452) #3
  %470 = zext i1 %469 to i8
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %470, ptr %471, align 1
  %472 = icmp slt i32 %452, 0
  %473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %472, i32 noundef %451, i32 noundef 1, i32 noundef %452) #3
  %474 = zext i1 %473 to i8
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %474, ptr %475, align 1
  %476 = xor i32 %451, 1
  %477 = lshr i32 %476, 31
  %478 = lshr i32 %462, 31
  %479 = add nuw nsw i32 %478, %477
  %480 = icmp eq i32 %479, 2
  %481 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %480, i32 noundef %451, i32 noundef 1, i32 noundef %452) #3
  %482 = zext i1 %481 to i8
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %482, ptr %483, align 1
  store ptr %450, ptr %MEMORY, align 4
  br label %484

484:                                              ; preds = %443
  %485 = load i32, ptr %NEXT_PC, align 4
  store i32 %485, ptr %PC, align 4
  %486 = add i32 %485, 2
  store i32 %486, ptr %NEXT_PC, align 4
  %487 = load i32, ptr %NEXT_PC, align 4
  %488 = add i32 %487, 7
  %489 = load i32, ptr %NEXT_PC, align 4
  %490 = load ptr, ptr %MEMORY, align 4
  %491 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %492 = load i8, ptr %491, align 1
  %493 = icmp eq i8 %492, 0
  %494 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %493) #4
  %495 = zext i1 %494 to i8
  store i8 %495, ptr %BRANCH_TAKEN, align 1
  %496 = select i1 %494, i32 %488, i32 %489
  store i32 %496, ptr %NEXT_PC, align 4
  store ptr %490, ptr %MEMORY, align 4
  %497 = load i8, ptr %BRANCH_TAKEN, align 1
  %498 = icmp eq i8 %497, 1
  br i1 %498, label %169, label %499

499:                                              ; preds = %484
  %500 = load i32, ptr %NEXT_PC, align 4
  store i32 %500, ptr %PC, align 4
  %501 = add i32 %500, 5
  store i32 %501, ptr %NEXT_PC, align 4
  %502 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EBX, align 4
  store ptr %502, ptr %MEMORY, align 4
  br label %503

503:                                              ; preds = %499
  %504 = load i32, ptr %NEXT_PC, align 4
  store i32 %504, ptr %PC, align 4
  %505 = add i32 %504, 2
  store i32 %505, ptr %NEXT_PC, align 4
  %506 = load i32, ptr %NEXT_PC, align 4
  %507 = add i32 %506, 17
  %508 = load ptr, ptr %MEMORY, align 4
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %507, ptr %509, align 8
  store i32 %507, ptr %NEXT_PC, align 4
  store ptr %508, ptr %MEMORY, align 4
  br label %510

510:                                              ; preds = %562, %503
  %511 = load i32, ptr %NEXT_PC, align 4
  store i32 %511, ptr %PC, align 4
  %512 = add i32 %511, 6
  store i32 %512, ptr %NEXT_PC, align 4
  %513 = load i32, ptr %ESI, align 4
  %514 = load i32, ptr %DSBASE, align 4
  %515 = add i32 %513, 392
  %516 = add i32 %515, %514
  %517 = load ptr, ptr %MEMORY, align 4
  %518 = call noundef i32 @__remill_read_memory_32(ptr noundef %517, i32 noundef %516) #3
  store i32 %518, ptr %EAX, align 4
  store ptr %517, ptr %MEMORY, align 4
  br label %608

519:                                              ; preds = %169
  %520 = load i32, ptr %NEXT_PC, align 4
  store i32 %520, ptr %PC, align 4
  %521 = add i32 %520, 3
  store i32 %521, ptr %NEXT_PC, align 4
  %522 = load i32, ptr %EBX, align 4
  %523 = sub i32 %522, 10
  %524 = load ptr, ptr %MEMORY, align 4
  store i32 %523, ptr %EAX, align 4
  store ptr %524, ptr %MEMORY, align 4
  br label %525

525:                                              ; preds = %519
  %526 = load i32, ptr %NEXT_PC, align 4
  store i32 %526, ptr %PC, align 4
  %527 = add i32 %526, 5
  store i32 %527, ptr %NEXT_PC, align 4
  %528 = load i32, ptr %EAX, align 4
  %529 = load ptr, ptr %MEMORY, align 4
  %530 = sub i32 %528, 989
  %531 = icmp ult i32 %528, 989
  %532 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %531, i32 noundef %528, i32 noundef 989, i32 noundef %530) #3
  %533 = zext i1 %532 to i8
  %534 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %533, ptr %534, align 1
  %535 = trunc i32 %530 to i8
  %536 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %535)
  %537 = and i8 %536, 1
  %538 = xor i8 %537, 1
  %539 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %538, ptr %539, align 1
  %540 = xor i32 %530, %528
  %541 = xor i32 %540, 989
  %542 = trunc i32 %541 to i8
  %543 = lshr i8 %542, 4
  %544 = and i8 %543, 1
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %544, ptr %545, align 1
  %546 = icmp eq i32 %528, 989
  %547 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %546, i32 noundef %528, i32 noundef 989, i32 noundef %530) #3
  %548 = zext i1 %547 to i8
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %548, ptr %549, align 1
  %550 = icmp slt i32 %530, 0
  %551 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %550, i32 noundef %528, i32 noundef 989, i32 noundef %530) #3
  %552 = zext i1 %551 to i8
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %552, ptr %553, align 1
  %554 = xor i32 989, %528
  %555 = lshr i32 %554, 31
  %556 = lshr i32 %540, 31
  %557 = add nuw nsw i32 %556, %555
  %558 = icmp eq i32 %557, 2
  %559 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %558, i32 noundef %528, i32 noundef 989, i32 noundef %530) #3
  %560 = zext i1 %559 to i8
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %560, ptr %561, align 1
  store ptr %529, ptr %MEMORY, align 4
  br label %562

562:                                              ; preds = %525
  %563 = load i32, ptr %NEXT_PC, align 4
  store i32 %563, ptr %PC, align 4
  %564 = add i32 %563, 6
  store i32 %564, ptr %NEXT_PC, align 4
  %565 = load i32, ptr %NEXT_PC, align 4
  %566 = add i32 %565, 135
  %567 = load i32, ptr %NEXT_PC, align 4
  %568 = load ptr, ptr %MEMORY, align 4
  %569 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %570 = load i8, ptr %569, align 1
  %571 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %572 = load i8, ptr %571, align 1
  %573 = or i8 %572, %570
  %574 = icmp eq i8 %573, 0
  %575 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %574) #4
  %576 = zext i1 %575 to i8
  store i8 %576, ptr %BRANCH_TAKEN, align 1
  %577 = select i1 %575, i32 %566, i32 %567
  store i32 %577, ptr %NEXT_PC, align 4
  store ptr %568, ptr %MEMORY, align 4
  %578 = load i8, ptr %BRANCH_TAKEN, align 1
  %579 = icmp eq i8 %578, 1
  br i1 %579, label %580, label %510

580:                                              ; preds = %974, %776, %730, %684, %645, %562
  %581 = load i32, ptr %NEXT_PC, align 4
  store i32 %581, ptr %PC, align 4
  %582 = add i32 %581, 2
  store i32 %582, ptr %NEXT_PC, align 4
  %583 = load i8, ptr %BL, align 1
  %584 = zext i8 %583 to i32
  %585 = load i8, ptr %BL, align 1
  %586 = zext i8 %585 to i32
  %587 = load ptr, ptr %MEMORY, align 4
  %588 = xor i8 %585, %583
  store i8 %588, ptr %BL, align 1
  %589 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %589, align 1
  %590 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %588)
  %591 = and i8 %590, 1
  %592 = xor i8 %591, 1
  %593 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %592, ptr %593, align 1
  %594 = zext i8 %588 to i32
  %595 = icmp eq i8 %583, %585
  %596 = and i32 %584, 255
  %597 = and i32 %586, 255
  %598 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %595, i32 noundef %596, i32 noundef %597, i32 noundef %594) #3
  %599 = zext i1 %598 to i8
  %600 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %599, ptr %600, align 1
  %601 = icmp slt i8 %588, 0
  %602 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %601, i32 noundef %596, i32 noundef %597, i32 noundef %594) #3
  %603 = zext i1 %602 to i8
  %604 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %603, ptr %604, align 1
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %605, align 1
  %606 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %606, align 1
  %607 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %607, ptr %606, align 1
  store ptr %587, ptr %MEMORY, align 4
  br label %1028

608:                                              ; preds = %510
  %609 = load i32, ptr %NEXT_PC, align 4
  store i32 %609, ptr %PC, align 4
  %610 = add i32 %609, 3
  store i32 %610, ptr %NEXT_PC, align 4
  %611 = load i32, ptr %EAX, align 4
  %612 = load ptr, ptr %MEMORY, align 4
  %613 = sub i32 %611, 1
  %614 = icmp ult i32 %611, 1
  %615 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %614, i32 noundef %611, i32 noundef 1, i32 noundef %613) #3
  %616 = zext i1 %615 to i8
  %617 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %616, ptr %617, align 1
  %618 = trunc i32 %613 to i8
  %619 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %618)
  %620 = and i8 %619, 1
  %621 = xor i8 %620, 1
  %622 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %621, ptr %622, align 1
  %623 = xor i32 %613, %611
  %624 = xor i32 %623, 1
  %625 = trunc i32 %624 to i8
  %626 = lshr i8 %625, 4
  %627 = and i8 %626, 1
  %628 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %627, ptr %628, align 1
  %629 = icmp eq i32 %611, 1
  %630 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %629, i32 noundef %611, i32 noundef 1, i32 noundef %613) #3
  %631 = zext i1 %630 to i8
  %632 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %631, ptr %632, align 1
  %633 = icmp slt i32 %613, 0
  %634 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %633, i32 noundef %611, i32 noundef 1, i32 noundef %613) #3
  %635 = zext i1 %634 to i8
  %636 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %635, ptr %636, align 1
  %637 = xor i32 1, %611
  %638 = lshr i32 %637, 31
  %639 = lshr i32 %623, 31
  %640 = add nuw nsw i32 %639, %638
  %641 = icmp eq i32 %640, 2
  %642 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %641, i32 noundef %611, i32 noundef 1, i32 noundef %613) #3
  %643 = zext i1 %642 to i8
  %644 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %643, ptr %644, align 1
  store ptr %612, ptr %MEMORY, align 4
  br label %645

645:                                              ; preds = %608
  %646 = load i32, ptr %NEXT_PC, align 4
  store i32 %646, ptr %PC, align 4
  %647 = add i32 %646, 2
  store i32 %647, ptr %NEXT_PC, align 4
  %648 = load i32, ptr %NEXT_PC, align 4
  %649 = add i32 %648, 124
  %650 = load i32, ptr %NEXT_PC, align 4
  %651 = load ptr, ptr %MEMORY, align 4
  %652 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %653 = load i8, ptr %652, align 1
  %654 = icmp ne i8 %653, 0
  %655 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %654) #4
  %656 = zext i1 %655 to i8
  store i8 %656, ptr %BRANCH_TAKEN, align 1
  %657 = select i1 %655, i32 %649, i32 %650
  store i32 %657, ptr %NEXT_PC, align 4
  store ptr %651, ptr %MEMORY, align 4
  %658 = load i8, ptr %BRANCH_TAKEN, align 1
  %659 = icmp eq i8 %658, 1
  br i1 %659, label %580, label %660

660:                                              ; preds = %645
  %661 = load i32, ptr %NEXT_PC, align 4
  store i32 %661, ptr %PC, align 4
  %662 = add i32 %661, 2
  store i32 %662, ptr %NEXT_PC, align 4
  %663 = load i32, ptr %EAX, align 4
  %664 = load i32, ptr %EAX, align 4
  %665 = load ptr, ptr %MEMORY, align 4
  %666 = and i32 %664, %663
  %667 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %667, align 1
  %668 = trunc i32 %666 to i8
  %669 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %668)
  %670 = and i8 %669, 1
  %671 = xor i8 %670, 1
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %671, ptr %672, align 1
  %673 = icmp eq i32 %666, 0
  %674 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %673, i32 noundef %663, i32 noundef %664, i32 noundef %666) #3
  %675 = zext i1 %674 to i8
  %676 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %675, ptr %676, align 1
  %677 = icmp slt i32 %666, 0
  %678 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %677, i32 noundef %663, i32 noundef %664, i32 noundef %666) #3
  %679 = zext i1 %678 to i8
  %680 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %679, ptr %680, align 1
  %681 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %681, align 1
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %682, align 1
  %683 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %683, ptr %682, align 1
  store ptr %665, ptr %MEMORY, align 4
  br label %684

684:                                              ; preds = %660
  %685 = load i32, ptr %NEXT_PC, align 4
  store i32 %685, ptr %PC, align 4
  %686 = add i32 %685, 2
  store i32 %686, ptr %NEXT_PC, align 4
  %687 = load i32, ptr %NEXT_PC, align 4
  %688 = add i32 %687, 120
  %689 = load i32, ptr %NEXT_PC, align 4
  %690 = load ptr, ptr %MEMORY, align 4
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %692 = load i8, ptr %691, align 1
  %693 = icmp ne i8 %692, 0
  %694 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %693) #4
  %695 = zext i1 %694 to i8
  store i8 %695, ptr %BRANCH_TAKEN, align 1
  %696 = select i1 %694, i32 %688, i32 %689
  store i32 %696, ptr %NEXT_PC, align 4
  store ptr %690, ptr %MEMORY, align 4
  %697 = load i8, ptr %BRANCH_TAKEN, align 1
  %698 = icmp eq i8 %697, 1
  br i1 %698, label %580, label %699

699:                                              ; preds = %684
  %700 = load i32, ptr %NEXT_PC, align 4
  store i32 %700, ptr %PC, align 4
  %701 = add i32 %700, 7
  store i32 %701, ptr %NEXT_PC, align 4
  %702 = load i32, ptr %ESI, align 4
  %703 = load i32, ptr %DSBASE, align 4
  %704 = add i32 %702, 944
  %705 = add i32 %704, %703
  %706 = load ptr, ptr %MEMORY, align 4
  %707 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %706, i32 noundef %705) #3
  %708 = zext i8 %707 to i32
  %709 = zext i8 %707 to i32
  %710 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %708, i32 noundef 0, i32 noundef %709) #3
  %711 = zext i1 %710 to i8
  %712 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %711, ptr %712, align 1
  %713 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %707)
  %714 = and i8 %713, 1
  %715 = xor i8 %714, 1
  %716 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %715, ptr %716, align 1
  %717 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %717, align 1
  %718 = icmp eq i8 %707, 0
  %719 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %718, i32 noundef %708, i32 noundef 0, i32 noundef %709) #3
  %720 = zext i1 %719 to i8
  %721 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %720, ptr %721, align 1
  %722 = icmp slt i8 %707, 0
  %723 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %722, i32 noundef %708, i32 noundef 0, i32 noundef %709) #3
  %724 = zext i1 %723 to i8
  %725 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %724, ptr %725, align 1
  %726 = lshr i8 %707, 7
  %727 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %708, i32 noundef 0, i32 noundef %709) #3
  %728 = zext i1 %727 to i8
  %729 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %728, ptr %729, align 1
  store ptr %706, ptr %MEMORY, align 4
  br label %730

730:                                              ; preds = %699
  %731 = load i32, ptr %NEXT_PC, align 4
  store i32 %731, ptr %PC, align 4
  %732 = add i32 %731, 2
  store i32 %732, ptr %NEXT_PC, align 4
  %733 = load i32, ptr %NEXT_PC, align 4
  %734 = add i32 %733, 111
  %735 = load i32, ptr %NEXT_PC, align 4
  %736 = load ptr, ptr %MEMORY, align 4
  %737 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %738 = load i8, ptr %737, align 1
  %739 = icmp eq i8 %738, 0
  %740 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %739) #4
  %741 = zext i1 %740 to i8
  store i8 %741, ptr %BRANCH_TAKEN, align 1
  %742 = select i1 %740, i32 %734, i32 %735
  store i32 %742, ptr %NEXT_PC, align 4
  store ptr %736, ptr %MEMORY, align 4
  %743 = load i8, ptr %BRANCH_TAKEN, align 1
  %744 = icmp eq i8 %743, 1
  br i1 %744, label %580, label %745

745:                                              ; preds = %730
  %746 = load i32, ptr %NEXT_PC, align 4
  store i32 %746, ptr %PC, align 4
  %747 = add i32 %746, 7
  store i32 %747, ptr %NEXT_PC, align 4
  %748 = load i32, ptr %ESI, align 4
  %749 = load i32, ptr %DSBASE, align 4
  %750 = add i32 %748, 371
  %751 = add i32 %750, %749
  %752 = load ptr, ptr %MEMORY, align 4
  %753 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %752, i32 noundef %751) #3
  %754 = zext i8 %753 to i32
  %755 = zext i8 %753 to i32
  %756 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %754, i32 noundef 0, i32 noundef %755) #3
  %757 = zext i1 %756 to i8
  %758 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %757, ptr %758, align 1
  %759 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %753)
  %760 = and i8 %759, 1
  %761 = xor i8 %760, 1
  %762 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %761, ptr %762, align 1
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %763, align 1
  %764 = icmp eq i8 %753, 0
  %765 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %764, i32 noundef %754, i32 noundef 0, i32 noundef %755) #3
  %766 = zext i1 %765 to i8
  %767 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %766, ptr %767, align 1
  %768 = icmp slt i8 %753, 0
  %769 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %768, i32 noundef %754, i32 noundef 0, i32 noundef %755) #3
  %770 = zext i1 %769 to i8
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %770, ptr %771, align 1
  %772 = lshr i8 %753, 7
  %773 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %754, i32 noundef 0, i32 noundef %755) #3
  %774 = zext i1 %773 to i8
  %775 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %774, ptr %775, align 1
  store ptr %752, ptr %MEMORY, align 4
  br label %776

776:                                              ; preds = %745
  %777 = load i32, ptr %NEXT_PC, align 4
  store i32 %777, ptr %PC, align 4
  %778 = add i32 %777, 2
  store i32 %778, ptr %NEXT_PC, align 4
  %779 = load i32, ptr %NEXT_PC, align 4
  %780 = add i32 %779, 102
  %781 = load i32, ptr %NEXT_PC, align 4
  %782 = load ptr, ptr %MEMORY, align 4
  %783 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %784 = load i8, ptr %783, align 1
  %785 = icmp eq i8 %784, 0
  %786 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %785) #4
  %787 = zext i1 %786 to i8
  store i8 %787, ptr %BRANCH_TAKEN, align 1
  %788 = select i1 %786, i32 %780, i32 %781
  store i32 %788, ptr %NEXT_PC, align 4
  store ptr %782, ptr %MEMORY, align 4
  %789 = load i8, ptr %BRANCH_TAKEN, align 1
  %790 = icmp eq i8 %789, 1
  br i1 %790, label %580, label %791

791:                                              ; preds = %776
  %792 = load i32, ptr %NEXT_PC, align 4
  store i32 %792, ptr %PC, align 4
  %793 = add i32 %792, 2
  store i32 %793, ptr %NEXT_PC, align 4
  %794 = load ptr, ptr %MEMORY, align 4
  %795 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %796 = load i32, ptr %795, align 8
  %797 = add i32 %796, -4
  %798 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %799 = load i32, ptr %798, align 8
  %800 = add i32 %797, %799
  %801 = call noundef ptr @__remill_write_memory_32(ptr noundef %794, i32 noundef %800, i32 noundef 0) #3
  store i32 %797, ptr %795, align 8
  store ptr %801, ptr %MEMORY, align 4
  br label %802

802:                                              ; preds = %791
  %803 = load i32, ptr %NEXT_PC, align 4
  store i32 %803, ptr %PC, align 4
  %804 = add i32 %803, 2
  store i32 %804, ptr %NEXT_PC, align 4
  %805 = load ptr, ptr %MEMORY, align 4
  %806 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %807 = load i32, ptr %806, align 8
  %808 = add i32 %807, -4
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %810 = load i32, ptr %809, align 8
  %811 = add i32 %808, %810
  %812 = call noundef ptr @__remill_write_memory_32(ptr noundef %805, i32 noundef %811, i32 noundef 16) #3
  store i32 %808, ptr %806, align 8
  store ptr %812, ptr %MEMORY, align 4
  br label %813

813:                                              ; preds = %802
  %814 = load i32, ptr %NEXT_PC, align 4
  store i32 %814, ptr %PC, align 4
  %815 = add i32 %814, 2
  store i32 %815, ptr %NEXT_PC, align 4
  %816 = load i32, ptr %ESI, align 4
  %817 = load ptr, ptr %MEMORY, align 4
  store i32 %816, ptr %ECX, align 4
  store ptr %817, ptr %MEMORY, align 4
  br label %818

818:                                              ; preds = %813
  %819 = load i32, ptr %NEXT_PC, align 4
  store i32 %819, ptr %PC, align 4
  %820 = add i32 %819, 5
  store i32 %820, ptr %NEXT_PC, align 4
  %821 = load i32, ptr %NEXT_PC, align 4
  %822 = sub i32 %821, 2731085
  %823 = load i32, ptr %NEXT_PC, align 4
  %824 = load ptr, ptr %MEMORY, align 4
  %825 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %826 = load i32, ptr %825, align 8
  %827 = add i32 %826, -4
  %828 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %829 = load i32, ptr %828, align 8
  %830 = add i32 %827, %829
  %831 = call noundef ptr @__remill_write_memory_32(ptr noundef %824, i32 noundef %830, i32 noundef %823) #3
  store i32 %827, ptr %825, align 8
  %832 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %822, ptr %832, align 8
  store i32 %822, ptr %NEXT_PC, align 4
  store i32 %823, ptr %RETURN_PC, align 4
  store ptr %831, ptr %MEMORY, align 4
  %833 = load ptr, ptr %MEMORY, align 4
  %834 = load i32, ptr %PC, align 4
  %835 = call ptr @sub_418940(ptr %state, i32 %834, ptr %833)
  %836 = load i32, ptr %RETURN_PC, align 4
  store i32 %836, ptr %NEXT_PC, align 4
  br label %837

837:                                              ; preds = %818
  %838 = load i32, ptr %NEXT_PC, align 4
  store i32 %838, ptr %PC, align 4
  %839 = add i32 %838, 2
  store i32 %839, ptr %NEXT_PC, align 4
  %840 = load i8, ptr %AL, align 1
  %841 = zext i8 %840 to i32
  %842 = load i8, ptr %AL, align 1
  %843 = zext i8 %842 to i32
  %844 = load ptr, ptr %MEMORY, align 4
  %845 = and i32 %843, %841
  %846 = trunc i32 %845 to i8
  %847 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %847, align 1
  %848 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %846)
  %849 = and i8 %848, 1
  %850 = xor i8 %849, 1
  %851 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %850, ptr %851, align 1
  %852 = and i32 %845, 255
  %853 = icmp eq i8 %846, 0
  %854 = and i32 %841, 255
  %855 = and i32 %843, 255
  %856 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %853, i32 noundef %854, i32 noundef %855, i32 noundef %852) #3
  %857 = zext i1 %856 to i8
  %858 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %857, ptr %858, align 1
  %859 = icmp slt i8 %846, 0
  %860 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %859, i32 noundef %854, i32 noundef %855, i32 noundef %852) #3
  %861 = zext i1 %860 to i8
  %862 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %861, ptr %862, align 1
  %863 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %863, align 1
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %864, align 1
  %865 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %865, ptr %864, align 1
  store ptr %844, ptr %MEMORY, align 4
  br label %866

866:                                              ; preds = %837
  %867 = load i32, ptr %NEXT_PC, align 4
  store i32 %867, ptr %PC, align 4
  %868 = add i32 %867, 2
  store i32 %868, ptr %NEXT_PC, align 4
  %869 = load i32, ptr %NEXT_PC, align 4
  %870 = add i32 %869, 16
  %871 = load i32, ptr %NEXT_PC, align 4
  %872 = load ptr, ptr %MEMORY, align 4
  %873 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %874 = load i8, ptr %873, align 1
  %875 = icmp ne i8 %874, 0
  %876 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %875) #4
  %877 = zext i1 %876 to i8
  store i8 %877, ptr %BRANCH_TAKEN, align 1
  %878 = select i1 %876, i32 %870, i32 %871
  store i32 %878, ptr %NEXT_PC, align 4
  store ptr %872, ptr %MEMORY, align 4
  %879 = load i8, ptr %BRANCH_TAKEN, align 1
  %880 = icmp eq i8 %879, 1
  br i1 %880, label %881, label %885

881:                                              ; preds = %974, %922, %866
  %882 = load i32, ptr %NEXT_PC, align 4
  store i32 %882, ptr %PC, align 4
  %883 = add i32 %882, 2
  store i32 %883, ptr %NEXT_PC, align 4
  %884 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %BL, align 1
  store ptr %884, ptr %MEMORY, align 4
  br label %989

885:                                              ; preds = %866
  %886 = load i32, ptr %NEXT_PC, align 4
  store i32 %886, ptr %PC, align 4
  %887 = add i32 %886, 6
  store i32 %887, ptr %NEXT_PC, align 4
  %888 = load i32, ptr %EBX, align 4
  %889 = load ptr, ptr %MEMORY, align 4
  %890 = sub i32 %888, 802
  %891 = icmp ult i32 %888, 802
  %892 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %891, i32 noundef %888, i32 noundef 802, i32 noundef %890) #3
  %893 = zext i1 %892 to i8
  %894 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %893, ptr %894, align 1
  %895 = trunc i32 %890 to i8
  %896 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %895)
  %897 = and i8 %896, 1
  %898 = xor i8 %897, 1
  %899 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %898, ptr %899, align 1
  %900 = xor i32 %890, %888
  %901 = xor i32 %900, 802
  %902 = trunc i32 %901 to i8
  %903 = lshr i8 %902, 4
  %904 = and i8 %903, 1
  %905 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %904, ptr %905, align 1
  %906 = icmp eq i32 %888, 802
  %907 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %906, i32 noundef %888, i32 noundef 802, i32 noundef %890) #3
  %908 = zext i1 %907 to i8
  %909 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %908, ptr %909, align 1
  %910 = icmp slt i32 %890, 0
  %911 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %910, i32 noundef %888, i32 noundef 802, i32 noundef %890) #3
  %912 = zext i1 %911 to i8
  %913 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %912, ptr %913, align 1
  %914 = xor i32 802, %888
  %915 = lshr i32 %914, 31
  %916 = lshr i32 %900, 31
  %917 = add nuw nsw i32 %916, %915
  %918 = icmp eq i32 %917, 2
  %919 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %918, i32 noundef %888, i32 noundef 802, i32 noundef %890) #3
  %920 = zext i1 %919 to i8
  %921 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %920, ptr %921, align 1
  store ptr %889, ptr %MEMORY, align 4
  br label %922

922:                                              ; preds = %885
  %923 = load i32, ptr %NEXT_PC, align 4
  store i32 %923, ptr %PC, align 4
  %924 = add i32 %923, 2
  store i32 %924, ptr %NEXT_PC, align 4
  %925 = load i32, ptr %NEXT_PC, align 4
  %926 = add i32 %925, 8
  %927 = load i32, ptr %NEXT_PC, align 4
  %928 = load ptr, ptr %MEMORY, align 4
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %930 = load i8, ptr %929, align 1
  %931 = icmp ne i8 %930, 0
  %932 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %931) #4
  %933 = zext i1 %932 to i8
  store i8 %933, ptr %BRANCH_TAKEN, align 1
  %934 = select i1 %932, i32 %926, i32 %927
  store i32 %934, ptr %NEXT_PC, align 4
  store ptr %928, ptr %MEMORY, align 4
  %935 = load i8, ptr %BRANCH_TAKEN, align 1
  %936 = icmp eq i8 %935, 1
  br i1 %936, label %881, label %937

937:                                              ; preds = %922
  %938 = load i32, ptr %NEXT_PC, align 4
  store i32 %938, ptr %PC, align 4
  %939 = add i32 %938, 6
  store i32 %939, ptr %NEXT_PC, align 4
  %940 = load i32, ptr %EBX, align 4
  %941 = load ptr, ptr %MEMORY, align 4
  %942 = sub i32 %940, 866
  %943 = icmp ult i32 %940, 866
  %944 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %943, i32 noundef %940, i32 noundef 866, i32 noundef %942) #3
  %945 = zext i1 %944 to i8
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %945, ptr %946, align 1
  %947 = trunc i32 %942 to i8
  %948 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %947)
  %949 = and i8 %948, 1
  %950 = xor i8 %949, 1
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %950, ptr %951, align 1
  %952 = xor i32 %942, %940
  %953 = xor i32 %952, 866
  %954 = trunc i32 %953 to i8
  %955 = lshr i8 %954, 4
  %956 = and i8 %955, 1
  %957 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %956, ptr %957, align 1
  %958 = icmp eq i32 %940, 866
  %959 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %958, i32 noundef %940, i32 noundef 866, i32 noundef %942) #3
  %960 = zext i1 %959 to i8
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %960, ptr %961, align 1
  %962 = icmp slt i32 %942, 0
  %963 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %962, i32 noundef %940, i32 noundef 866, i32 noundef %942) #3
  %964 = zext i1 %963 to i8
  %965 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %964, ptr %965, align 1
  %966 = xor i32 866, %940
  %967 = lshr i32 %966, 31
  %968 = lshr i32 %952, 31
  %969 = add nuw nsw i32 %968, %967
  %970 = icmp eq i32 %969, 2
  %971 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %970, i32 noundef %940, i32 noundef 866, i32 noundef %942) #3
  %972 = zext i1 %971 to i8
  %973 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %972, ptr %973, align 1
  store ptr %941, ptr %MEMORY, align 4
  br label %974

974:                                              ; preds = %937
  %975 = load i32, ptr %NEXT_PC, align 4
  store i32 %975, ptr %PC, align 4
  %976 = add i32 %975, 2
  store i32 %976, ptr %NEXT_PC, align 4
  %977 = load i32, ptr %NEXT_PC, align 4
  %978 = add i32 %977, 71
  %979 = load i32, ptr %NEXT_PC, align 4
  %980 = load ptr, ptr %MEMORY, align 4
  %981 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %982 = load i8, ptr %981, align 1
  %983 = icmp eq i8 %982, 0
  %984 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %983) #4
  %985 = zext i1 %984 to i8
  store i8 %985, ptr %BRANCH_TAKEN, align 1
  %986 = select i1 %984, i32 %978, i32 %979
  store i32 %986, ptr %NEXT_PC, align 4
  store ptr %980, ptr %MEMORY, align 4
  %987 = load i8, ptr %BRANCH_TAKEN, align 1
  %988 = icmp eq i8 %987, 1
  br i1 %988, label %580, label %881

989:                                              ; preds = %881
  %990 = load i32, ptr %NEXT_PC, align 4
  store i32 %990, ptr %PC, align 4
  %991 = add i32 %990, 2
  store i32 %991, ptr %NEXT_PC, align 4
  %992 = load i32, ptr %EDI, align 4
  %993 = load i32, ptr %EDI, align 4
  %994 = load ptr, ptr %MEMORY, align 4
  %995 = and i32 %993, %992
  %996 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %996, align 1
  %997 = trunc i32 %995 to i8
  %998 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %997)
  %999 = and i8 %998, 1
  %1000 = xor i8 %999, 1
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1000, ptr %1001, align 1
  %1002 = icmp eq i32 %995, 0
  %1003 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1002, i32 noundef %992, i32 noundef %993, i32 noundef %995) #3
  %1004 = zext i1 %1003 to i8
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1004, ptr %1005, align 1
  %1006 = icmp slt i32 %995, 0
  %1007 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1006, i32 noundef %992, i32 noundef %993, i32 noundef %995) #3
  %1008 = zext i1 %1007 to i8
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1008, ptr %1009, align 1
  %1010 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1010, align 1
  %1011 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1011, align 1
  %1012 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1012, ptr %1011, align 1
  store ptr %994, ptr %MEMORY, align 4
  br label %1013

1013:                                             ; preds = %989
  %1014 = load i32, ptr %NEXT_PC, align 4
  store i32 %1014, ptr %PC, align 4
  %1015 = add i32 %1014, 2
  store i32 %1015, ptr %NEXT_PC, align 4
  %1016 = load i32, ptr %NEXT_PC, align 4
  %1017 = add i32 %1016, 67
  %1018 = load i32, ptr %NEXT_PC, align 4
  %1019 = load ptr, ptr %MEMORY, align 4
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1021 = load i8, ptr %1020, align 1
  %1022 = icmp ne i8 %1021, 0
  %1023 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1022) #4
  %1024 = zext i1 %1023 to i8
  store i8 %1024, ptr %BRANCH_TAKEN, align 1
  %1025 = select i1 %1023, i32 %1017, i32 %1018
  store i32 %1025, ptr %NEXT_PC, align 4
  store ptr %1019, ptr %MEMORY, align 4
  %1026 = load i8, ptr %BRANCH_TAKEN, align 1
  %1027 = icmp eq i8 %1026, 1
  br i1 %1027, label %1028, label %1039

1028:                                             ; preds = %1298, %1090, %1013, %580
  %1029 = load i32, ptr %NEXT_PC, align 4
  store i32 %1029, ptr %PC, align 4
  %1030 = add i32 %1029, 1
  store i32 %1030, ptr %NEXT_PC, align 4
  %1031 = load ptr, ptr %MEMORY, align 4
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1033 = load i32, ptr %1032, align 8
  %1034 = add i32 %1033, 4
  store i32 %1034, ptr %1032, align 8
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1036 = load i32, ptr %1035, align 8
  %1037 = add i32 %1036, %1033
  %1038 = call noundef i32 @__remill_read_memory_32(ptr noundef %1031, i32 noundef %1037) #3
  store i32 %1038, ptr %EDI, align 4
  store ptr %1031, ptr %MEMORY, align 4
  br label %1379

1039:                                             ; preds = %1013
  %1040 = load i32, ptr %NEXT_PC, align 4
  store i32 %1040, ptr %PC, align 4
  %1041 = add i32 %1040, 6
  store i32 %1041, ptr %NEXT_PC, align 4
  %1042 = load i32, ptr %ESI, align 4
  %1043 = load i32, ptr %DSBASE, align 4
  %1044 = add i32 %1042, 360
  %1045 = add i32 %1044, %1043
  %1046 = load ptr, ptr %MEMORY, align 4
  %1047 = call noundef i32 @__remill_read_memory_32(ptr noundef %1046, i32 noundef %1045) #3
  store i32 %1047, ptr %EAX, align 4
  store ptr %1046, ptr %MEMORY, align 4
  br label %1048

1048:                                             ; preds = %1039
  %1049 = load i32, ptr %NEXT_PC, align 4
  store i32 %1049, ptr %PC, align 4
  %1050 = add i32 %1049, 5
  store i32 %1050, ptr %NEXT_PC, align 4
  %1051 = load i32, ptr %EAX, align 4
  %1052 = load ptr, ptr %MEMORY, align 4
  %1053 = and i32 536870912, %1051
  store i32 %1053, ptr %EAX, align 4
  %1054 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1054, align 1
  %1055 = trunc i32 %1053 to i8
  %1056 = and i8 %1055, 1
  %1057 = xor i8 %1056, 1
  %1058 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1057, ptr %1058, align 1
  %1059 = icmp eq i32 %1053, 0
  %1060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1059, i32 noundef %1051, i32 noundef 536870912, i32 noundef %1053) #3
  %1061 = zext i1 %1060 to i8
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1061, ptr %1062, align 1
  %1063 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1051, i32 noundef 536870912, i32 noundef %1053) #3
  %1064 = zext i1 %1063 to i8
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1064, ptr %1065, align 1
  %1066 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1066, align 1
  %1067 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1067, align 1
  store ptr %1052, ptr %MEMORY, align 4
  br label %1068

1068:                                             ; preds = %1048
  %1069 = load i32, ptr %NEXT_PC, align 4
  store i32 %1069, ptr %PC, align 4
  %1070 = add i32 %1069, 3
  store i32 %1070, ptr %NEXT_PC, align 4
  %1071 = load i32, ptr %EAX, align 4
  %1072 = load ptr, ptr %MEMORY, align 4
  store i32 %1071, ptr %EAX, align 4
  %1073 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1073, align 1
  %1074 = trunc i32 %1071 to i8
  %1075 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1074)
  %1076 = and i8 %1075, 1
  %1077 = xor i8 %1076, 1
  %1078 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1077, ptr %1078, align 1
  %1079 = icmp eq i32 %1071, 0
  %1080 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1079, i32 noundef %1071, i32 noundef 0, i32 noundef %1071) #3
  %1081 = zext i1 %1080 to i8
  %1082 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1081, ptr %1082, align 1
  %1083 = icmp slt i32 %1071, 0
  %1084 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1083, i32 noundef %1071, i32 noundef 0, i32 noundef %1071) #3
  %1085 = zext i1 %1084 to i8
  %1086 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1085, ptr %1086, align 1
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1087, align 1
  %1088 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1088, align 1
  %1089 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1089, ptr %1088, align 1
  store ptr %1072, ptr %MEMORY, align 4
  br label %1090

1090:                                             ; preds = %1068
  %1091 = load i32, ptr %NEXT_PC, align 4
  store i32 %1091, ptr %PC, align 4
  %1092 = add i32 %1091, 2
  store i32 %1092, ptr %NEXT_PC, align 4
  %1093 = load i32, ptr %NEXT_PC, align 4
  %1094 = add i32 %1093, 51
  %1095 = load i32, ptr %NEXT_PC, align 4
  %1096 = load ptr, ptr %MEMORY, align 4
  %1097 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1098 = load i8, ptr %1097, align 1
  %1099 = icmp ne i8 %1098, 0
  %1100 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1099) #4
  %1101 = zext i1 %1100 to i8
  store i8 %1101, ptr %BRANCH_TAKEN, align 1
  %1102 = select i1 %1100, i32 %1094, i32 %1095
  store i32 %1102, ptr %NEXT_PC, align 4
  store ptr %1096, ptr %MEMORY, align 4
  %1103 = load i8, ptr %BRANCH_TAKEN, align 1
  %1104 = icmp eq i8 %1103, 1
  br i1 %1104, label %1028, label %1105

1105:                                             ; preds = %1090
  %1106 = load i32, ptr %NEXT_PC, align 4
  store i32 %1106, ptr %PC, align 4
  %1107 = add i32 %1106, 2
  store i32 %1107, ptr %NEXT_PC, align 4
  %1108 = load i32, ptr %EDI, align 4
  %1109 = load ptr, ptr %MEMORY, align 4
  store i32 %1108, ptr %ECX, align 4
  store ptr %1109, ptr %MEMORY, align 4
  br label %1110

1110:                                             ; preds = %1105
  %1111 = load i32, ptr %NEXT_PC, align 4
  store i32 %1111, ptr %PC, align 4
  %1112 = add i32 %1111, 5
  store i32 %1112, ptr %NEXT_PC, align 4
  %1113 = load i32, ptr %NEXT_PC, align 4
  %1114 = sub i32 %1113, 15822
  %1115 = load i32, ptr %NEXT_PC, align 4
  %1116 = load ptr, ptr %MEMORY, align 4
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1118 = load i32, ptr %1117, align 8
  %1119 = add i32 %1118, -4
  %1120 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1121 = load i32, ptr %1120, align 8
  %1122 = add i32 %1119, %1121
  %1123 = call noundef ptr @__remill_write_memory_32(ptr noundef %1116, i32 noundef %1122, i32 noundef %1115) #3
  store i32 %1119, ptr %1117, align 8
  %1124 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1114, ptr %1124, align 8
  store i32 %1114, ptr %NEXT_PC, align 4
  store i32 %1115, ptr %RETURN_PC, align 4
  store ptr %1123, ptr %MEMORY, align 4
  %1125 = load ptr, ptr %MEMORY, align 4
  %1126 = load i32, ptr %PC, align 4
  %1127 = call ptr @sub_6af7f0(ptr %state, i32 %1126, ptr %1125)
  %1128 = load i32, ptr %RETURN_PC, align 4
  store i32 %1128, ptr %NEXT_PC, align 4
  br label %1129

1129:                                             ; preds = %1110
  %1130 = load i32, ptr %NEXT_PC, align 4
  store i32 %1130, ptr %PC, align 4
  %1131 = add i32 %1130, 2
  store i32 %1131, ptr %NEXT_PC, align 4
  %1132 = load i32, ptr %EAX, align 4
  %1133 = load ptr, ptr %MEMORY, align 4
  store i32 %1132, ptr %ECX, align 4
  store ptr %1133, ptr %MEMORY, align 4
  br label %1134

1134:                                             ; preds = %1129
  %1135 = load i32, ptr %NEXT_PC, align 4
  store i32 %1135, ptr %PC, align 4
  %1136 = add i32 %1135, 6
  store i32 %1136, ptr %NEXT_PC, align 4
  %1137 = load i32, ptr %ECX, align 4
  %1138 = load i32, ptr %DSBASE, align 4
  %1139 = add i32 %1137, 360
  %1140 = add i32 %1139, %1138
  %1141 = load ptr, ptr %MEMORY, align 4
  %1142 = call noundef i32 @__remill_read_memory_32(ptr noundef %1141, i32 noundef %1140) #3
  store i32 %1142, ptr %EAX, align 4
  store ptr %1141, ptr %MEMORY, align 4
  br label %1143

1143:                                             ; preds = %1134
  %1144 = load i32, ptr %NEXT_PC, align 4
  store i32 %1144, ptr %PC, align 4
  %1145 = add i32 %1144, 5
  store i32 %1145, ptr %NEXT_PC, align 4
  %1146 = load i32, ptr %EAX, align 4
  %1147 = load ptr, ptr %MEMORY, align 4
  %1148 = and i32 536870912, %1146
  store i32 %1148, ptr %EAX, align 4
  %1149 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1149, align 1
  %1150 = trunc i32 %1148 to i8
  %1151 = and i8 %1150, 1
  %1152 = xor i8 %1151, 1
  %1153 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1152, ptr %1153, align 1
  %1154 = icmp eq i32 %1148, 0
  %1155 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1154, i32 noundef %1146, i32 noundef 536870912, i32 noundef %1148) #3
  %1156 = zext i1 %1155 to i8
  %1157 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1156, ptr %1157, align 1
  %1158 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1146, i32 noundef 536870912, i32 noundef %1148) #3
  %1159 = zext i1 %1158 to i8
  %1160 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1159, ptr %1160, align 1
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1161, align 1
  %1162 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1162, align 1
  store ptr %1147, ptr %MEMORY, align 4
  br label %1163

1163:                                             ; preds = %1143
  %1164 = load i32, ptr %NEXT_PC, align 4
  store i32 %1164, ptr %PC, align 4
  %1165 = add i32 %1164, 3
  store i32 %1165, ptr %NEXT_PC, align 4
  %1166 = load i32, ptr %EAX, align 4
  %1167 = load ptr, ptr %MEMORY, align 4
  store i32 %1166, ptr %EAX, align 4
  %1168 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1168, align 1
  %1169 = trunc i32 %1166 to i8
  %1170 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1169)
  %1171 = and i8 %1170, 1
  %1172 = xor i8 %1171, 1
  %1173 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1172, ptr %1173, align 1
  %1174 = icmp eq i32 %1166, 0
  %1175 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1174, i32 noundef %1166, i32 noundef 0, i32 noundef %1166) #3
  %1176 = zext i1 %1175 to i8
  %1177 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1176, ptr %1177, align 1
  %1178 = icmp slt i32 %1166, 0
  %1179 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1178, i32 noundef %1166, i32 noundef 0, i32 noundef %1166) #3
  %1180 = zext i1 %1179 to i8
  %1181 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1180, ptr %1181, align 1
  %1182 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1182, align 1
  %1183 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1183, align 1
  %1184 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1184, ptr %1183, align 1
  store ptr %1167, ptr %MEMORY, align 4
  br label %1185

1185:                                             ; preds = %1163
  %1186 = load i32, ptr %NEXT_PC, align 4
  store i32 %1186, ptr %PC, align 4
  %1187 = add i32 %1186, 2
  store i32 %1187, ptr %NEXT_PC, align 4
  %1188 = load i32, ptr %NEXT_PC, align 4
  %1189 = add i32 %1188, 13
  %1190 = load i32, ptr %NEXT_PC, align 4
  %1191 = load ptr, ptr %MEMORY, align 4
  %1192 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1193 = load i8, ptr %1192, align 1
  %1194 = icmp eq i8 %1193, 0
  %1195 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1194) #4
  %1196 = zext i1 %1195 to i8
  store i8 %1196, ptr %BRANCH_TAKEN, align 1
  %1197 = select i1 %1195, i32 %1189, i32 %1190
  store i32 %1197, ptr %NEXT_PC, align 4
  store ptr %1191, ptr %MEMORY, align 4
  %1198 = load i8, ptr %BRANCH_TAKEN, align 1
  %1199 = icmp eq i8 %1198, 1
  br i1 %1199, label %389, label %1200

1200:                                             ; preds = %1185
  %1201 = load i32, ptr %NEXT_PC, align 4
  store i32 %1201, ptr %PC, align 4
  %1202 = add i32 %1201, 3
  store i32 %1202, ptr %NEXT_PC, align 4
  %1203 = load i32, ptr %ECX, align 4
  %1204 = load i32, ptr %DSBASE, align 4
  %1205 = add i32 %1203, 40
  %1206 = add i32 %1205, %1204
  %1207 = load ptr, ptr %MEMORY, align 4
  %1208 = call noundef i32 @__remill_read_memory_32(ptr noundef %1207, i32 noundef %1206) #3
  store i32 %1208, ptr %EAX, align 4
  store ptr %1207, ptr %MEMORY, align 4
  br label %1209

1209:                                             ; preds = %1200
  %1210 = load i32, ptr %NEXT_PC, align 4
  store i32 %1210, ptr %PC, align 4
  %1211 = add i32 %1210, 3
  store i32 %1211, ptr %NEXT_PC, align 4
  %1212 = load i32, ptr %EAX, align 4
  %1213 = load ptr, ptr %MEMORY, align 4
  %1214 = sub i32 %1212, 1
  %1215 = icmp ult i32 %1212, 1
  %1216 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1215, i32 noundef %1212, i32 noundef 1, i32 noundef %1214) #3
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
  %1225 = xor i32 %1224, 1
  %1226 = trunc i32 %1225 to i8
  %1227 = lshr i8 %1226, 4
  %1228 = and i8 %1227, 1
  %1229 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1228, ptr %1229, align 1
  %1230 = icmp eq i32 %1212, 1
  %1231 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1230, i32 noundef %1212, i32 noundef 1, i32 noundef %1214) #3
  %1232 = zext i1 %1231 to i8
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1232, ptr %1233, align 1
  %1234 = icmp slt i32 %1214, 0
  %1235 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1234, i32 noundef %1212, i32 noundef 1, i32 noundef %1214) #3
  %1236 = zext i1 %1235 to i8
  %1237 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1236, ptr %1237, align 1
  %1238 = xor i32 1, %1212
  %1239 = lshr i32 %1238, 31
  %1240 = lshr i32 %1224, 31
  %1241 = add nuw nsw i32 %1240, %1239
  %1242 = icmp eq i32 %1241, 2
  %1243 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1242, i32 noundef %1212, i32 noundef 1, i32 noundef %1214) #3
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
  %1249 = load i32, ptr %NEXT_PC, align 4
  %1250 = add i32 %1249, 5
  %1251 = load i32, ptr %NEXT_PC, align 4
  %1252 = load ptr, ptr %MEMORY, align 4
  %1253 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1254 = load i8, ptr %1253, align 1
  %1255 = icmp ne i8 %1254, 0
  %1256 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1255) #4
  %1257 = zext i1 %1256 to i8
  store i8 %1257, ptr %BRANCH_TAKEN, align 1
  %1258 = select i1 %1256, i32 %1250, i32 %1251
  store i32 %1258, ptr %NEXT_PC, align 4
  store ptr %1252, ptr %MEMORY, align 4
  %1259 = load i8, ptr %BRANCH_TAKEN, align 1
  %1260 = icmp eq i8 %1259, 1
  br i1 %1260, label %389, label %1261

1261:                                             ; preds = %1246
  %1262 = load i32, ptr %NEXT_PC, align 4
  store i32 %1262, ptr %PC, align 4
  %1263 = add i32 %1262, 3
  store i32 %1263, ptr %NEXT_PC, align 4
  %1264 = load i32, ptr %EAX, align 4
  %1265 = load ptr, ptr %MEMORY, align 4
  %1266 = sub i32 %1264, 3
  %1267 = icmp ult i32 %1264, 3
  %1268 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1267, i32 noundef %1264, i32 noundef 3, i32 noundef %1266) #3
  %1269 = zext i1 %1268 to i8
  %1270 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1269, ptr %1270, align 1
  %1271 = trunc i32 %1266 to i8
  %1272 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1271)
  %1273 = and i8 %1272, 1
  %1274 = xor i8 %1273, 1
  %1275 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1274, ptr %1275, align 1
  %1276 = xor i32 %1266, %1264
  %1277 = xor i32 %1276, 3
  %1278 = trunc i32 %1277 to i8
  %1279 = lshr i8 %1278, 4
  %1280 = and i8 %1279, 1
  %1281 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1280, ptr %1281, align 1
  %1282 = icmp eq i32 %1264, 3
  %1283 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1282, i32 noundef %1264, i32 noundef 3, i32 noundef %1266) #3
  %1284 = zext i1 %1283 to i8
  %1285 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1284, ptr %1285, align 1
  %1286 = icmp slt i32 %1266, 0
  %1287 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1286, i32 noundef %1264, i32 noundef 3, i32 noundef %1266) #3
  %1288 = zext i1 %1287 to i8
  %1289 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1288, ptr %1289, align 1
  %1290 = xor i32 3, %1264
  %1291 = lshr i32 %1290, 31
  %1292 = lshr i32 %1276, 31
  %1293 = add nuw nsw i32 %1292, %1291
  %1294 = icmp eq i32 %1293, 2
  %1295 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1294, i32 noundef %1264, i32 noundef 3, i32 noundef %1266) #3
  %1296 = zext i1 %1295 to i8
  %1297 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1296, ptr %1297, align 1
  store ptr %1265, ptr %MEMORY, align 4
  br label %1298

1298:                                             ; preds = %1261
  %1299 = load i32, ptr %NEXT_PC, align 4
  store i32 %1299, ptr %PC, align 4
  %1300 = add i32 %1299, 2
  store i32 %1300, ptr %NEXT_PC, align 4
  %1301 = load i32, ptr %NEXT_PC, align 4
  %1302 = add i32 %1301, 13
  %1303 = load i32, ptr %NEXT_PC, align 4
  %1304 = load ptr, ptr %MEMORY, align 4
  %1305 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1306 = load i8, ptr %1305, align 1
  %1307 = icmp eq i8 %1306, 0
  %1308 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1307) #4
  %1309 = zext i1 %1308 to i8
  store i8 %1309, ptr %BRANCH_TAKEN, align 1
  %1310 = select i1 %1308, i32 %1302, i32 %1303
  store i32 %1310, ptr %NEXT_PC, align 4
  store ptr %1304, ptr %MEMORY, align 4
  %1311 = load i8, ptr %BRANCH_TAKEN, align 1
  %1312 = icmp eq i8 %1311, 1
  br i1 %1312, label %1028, label %389

1313:                                             ; preds = %389
  %1314 = load i32, ptr %NEXT_PC, align 4
  store i32 %1314, ptr %PC, align 4
  %1315 = add i32 %1314, 1
  store i32 %1315, ptr %NEXT_PC, align 4
  %1316 = load ptr, ptr %MEMORY, align 4
  %1317 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1318 = load i32, ptr %1317, align 8
  %1319 = add i32 %1318, 4
  store i32 %1319, ptr %1317, align 8
  %1320 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1321 = load i32, ptr %1320, align 8
  %1322 = add i32 %1321, %1318
  %1323 = call noundef i32 @__remill_read_memory_32(ptr noundef %1316, i32 noundef %1322) #3
  store i32 %1323, ptr %EDI, align 4
  store ptr %1316, ptr %MEMORY, align 4
  br label %1324

1324:                                             ; preds = %1313
  %1325 = load i32, ptr %NEXT_PC, align 4
  store i32 %1325, ptr %PC, align 4
  %1326 = add i32 %1325, 1
  store i32 %1326, ptr %NEXT_PC, align 4
  %1327 = load ptr, ptr %MEMORY, align 4
  %1328 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1329 = load i32, ptr %1328, align 8
  %1330 = add i32 %1329, 4
  store i32 %1330, ptr %1328, align 8
  %1331 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1332 = load i32, ptr %1331, align 8
  %1333 = add i32 %1332, %1329
  %1334 = call noundef i32 @__remill_read_memory_32(ptr noundef %1327, i32 noundef %1333) #3
  store i32 %1334, ptr %ESI, align 4
  store ptr %1327, ptr %MEMORY, align 4
  br label %1335

1335:                                             ; preds = %1324
  %1336 = load i32, ptr %NEXT_PC, align 4
  store i32 %1336, ptr %PC, align 4
  %1337 = add i32 %1336, 1
  store i32 %1337, ptr %NEXT_PC, align 4
  %1338 = load ptr, ptr %MEMORY, align 4
  %1339 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1340 = load i32, ptr %1339, align 8
  %1341 = add i32 %1340, 4
  store i32 %1341, ptr %1339, align 8
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1343 = load i32, ptr %1342, align 8
  %1344 = add i32 %1343, %1340
  %1345 = call noundef i32 @__remill_read_memory_32(ptr noundef %1338, i32 noundef %1344) #3
  store i32 %1345, ptr %EBX, align 4
  store ptr %1338, ptr %MEMORY, align 4
  br label %1346

1346:                                             ; preds = %1335
  %1347 = load i32, ptr %NEXT_PC, align 4
  store i32 %1347, ptr %PC, align 4
  %1348 = add i32 %1347, 2
  store i32 %1348, ptr %NEXT_PC, align 4
  %1349 = load i32, ptr %EBP, align 4
  %1350 = load ptr, ptr %MEMORY, align 4
  store i32 %1349, ptr %ESP, align 4
  store ptr %1350, ptr %MEMORY, align 4
  br label %1351

1351:                                             ; preds = %1346
  %1352 = load i32, ptr %NEXT_PC, align 4
  store i32 %1352, ptr %PC, align 4
  %1353 = add i32 %1352, 1
  store i32 %1353, ptr %NEXT_PC, align 4
  %1354 = load ptr, ptr %MEMORY, align 4
  %1355 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1356 = load i32, ptr %1355, align 8
  %1357 = add i32 %1356, 4
  store i32 %1357, ptr %1355, align 8
  %1358 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1359 = load i32, ptr %1358, align 8
  %1360 = add i32 %1359, %1356
  %1361 = call noundef i32 @__remill_read_memory_32(ptr noundef %1354, i32 noundef %1360) #3
  store i32 %1361, ptr %EBP, align 4
  store ptr %1354, ptr %MEMORY, align 4
  br label %1362

1362:                                             ; preds = %1351
  %1363 = load i32, ptr %NEXT_PC, align 4
  store i32 %1363, ptr %PC, align 4
  %1364 = add i32 %1363, 3
  store i32 %1364, ptr %NEXT_PC, align 4
  %1365 = load ptr, ptr %MEMORY, align 4
  %1366 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1367 = load i32, ptr %1366, align 8
  %1368 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1369 = load i32, ptr %1368, align 8
  %1370 = add i32 %1369, %1367
  %1371 = call noundef i32 @__remill_read_memory_32(ptr noundef %1365, i32 noundef %1370) #3
  %1372 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1371, ptr %1372, align 8
  store i32 %1371, ptr %NEXT_PC, align 4
  %1373 = load i32, ptr %1366, align 8
  %1374 = add i32 8, %1373
  store i32 %1374, ptr %1366, align 8
  store ptr %1365, ptr %MEMORY, align 4
  %1375 = load i32, ptr %NEXT_PC, align 4
  store i32 %1375, ptr %PC, align 4
  %1376 = load ptr, ptr %MEMORY, align 4
  %1377 = load i32, ptr %PC, align 4
  %1378 = tail call ptr @__remill_function_return(ptr %state, i32 %1377, ptr %1376)
  ret ptr %1378

1379:                                             ; preds = %1028
  %1380 = load i32, ptr %NEXT_PC, align 4
  store i32 %1380, ptr %PC, align 4
  %1381 = add i32 %1380, 1
  store i32 %1381, ptr %NEXT_PC, align 4
  %1382 = load ptr, ptr %MEMORY, align 4
  %1383 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1384 = load i32, ptr %1383, align 8
  %1385 = add i32 %1384, 4
  store i32 %1385, ptr %1383, align 8
  %1386 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1387 = load i32, ptr %1386, align 8
  %1388 = add i32 %1387, %1384
  %1389 = call noundef i32 @__remill_read_memory_32(ptr noundef %1382, i32 noundef %1388) #3
  store i32 %1389, ptr %ESI, align 4
  store ptr %1382, ptr %MEMORY, align 4
  br label %1390

1390:                                             ; preds = %1379
  %1391 = load i32, ptr %NEXT_PC, align 4
  store i32 %1391, ptr %PC, align 4
  %1392 = add i32 %1391, 2
  store i32 %1392, ptr %NEXT_PC, align 4
  %1393 = load i8, ptr %BL, align 1
  %1394 = zext i8 %1393 to i32
  %1395 = load ptr, ptr %MEMORY, align 4
  store i8 %1393, ptr %AL, align 1
  store ptr %1395, ptr %MEMORY, align 4
  br label %1396

1396:                                             ; preds = %1390
  %1397 = load i32, ptr %NEXT_PC, align 4
  store i32 %1397, ptr %PC, align 4
  %1398 = add i32 %1397, 1
  store i32 %1398, ptr %NEXT_PC, align 4
  %1399 = load ptr, ptr %MEMORY, align 4
  %1400 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1401 = load i32, ptr %1400, align 8
  %1402 = add i32 %1401, 4
  store i32 %1402, ptr %1400, align 8
  %1403 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1404 = load i32, ptr %1403, align 8
  %1405 = add i32 %1404, %1401
  %1406 = call noundef i32 @__remill_read_memory_32(ptr noundef %1399, i32 noundef %1405) #3
  store i32 %1406, ptr %EBX, align 4
  store ptr %1399, ptr %MEMORY, align 4
  br label %1407

1407:                                             ; preds = %1396
  %1408 = load i32, ptr %NEXT_PC, align 4
  store i32 %1408, ptr %PC, align 4
  %1409 = add i32 %1408, 2
  store i32 %1409, ptr %NEXT_PC, align 4
  %1410 = load i32, ptr %EBP, align 4
  %1411 = load ptr, ptr %MEMORY, align 4
  store i32 %1410, ptr %ESP, align 4
  store ptr %1411, ptr %MEMORY, align 4
  br label %1412

1412:                                             ; preds = %1407
  %1413 = load i32, ptr %NEXT_PC, align 4
  store i32 %1413, ptr %PC, align 4
  %1414 = add i32 %1413, 1
  store i32 %1414, ptr %NEXT_PC, align 4
  %1415 = load ptr, ptr %MEMORY, align 4
  %1416 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1417 = load i32, ptr %1416, align 8
  %1418 = add i32 %1417, 4
  store i32 %1418, ptr %1416, align 8
  %1419 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1420 = load i32, ptr %1419, align 8
  %1421 = add i32 %1420, %1417
  %1422 = call noundef i32 @__remill_read_memory_32(ptr noundef %1415, i32 noundef %1421) #3
  store i32 %1422, ptr %EBP, align 4
  store ptr %1415, ptr %MEMORY, align 4
  br label %1423

1423:                                             ; preds = %1412
  %1424 = load i32, ptr %NEXT_PC, align 4
  store i32 %1424, ptr %PC, align 4
  %1425 = add i32 %1424, 3
  store i32 %1425, ptr %NEXT_PC, align 4
  %1426 = load ptr, ptr %MEMORY, align 4
  %1427 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1428 = load i32, ptr %1427, align 8
  %1429 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1430 = load i32, ptr %1429, align 8
  %1431 = add i32 %1430, %1428
  %1432 = call noundef i32 @__remill_read_memory_32(ptr noundef %1426, i32 noundef %1431) #3
  %1433 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1432, ptr %1433, align 8
  store i32 %1432, ptr %NEXT_PC, align 4
  %1434 = load i32, ptr %1427, align 8
  %1435 = add i32 8, %1434
  store i32 %1435, ptr %1427, align 8
  store ptr %1426, ptr %MEMORY, align 4
  %1436 = load i32, ptr %NEXT_PC, align 4
  store i32 %1436, ptr %PC, align 4
  %1437 = load ptr, ptr %MEMORY, align 4
  %1438 = load i32, ptr %PC, align 4
  %1439 = tail call ptr @__remill_function_return(ptr %state, i32 %1438, ptr %1437)
  ret ptr %1439
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_6afe00(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare ptr @sub_418940(ptr noalias, i32, ptr noalias)

declare ptr @sub_6af7f0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
