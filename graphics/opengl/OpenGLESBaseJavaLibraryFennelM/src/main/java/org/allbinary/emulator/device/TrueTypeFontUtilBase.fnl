;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.emulator.device
(var TrueTypeFontUtilBase {})
(tset package.loaded "org.allbinary.emulator.device.TrueTypeFontUtilBase" TrueTypeFontUtilBase)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var AvianUtil (java_lazy "org.allbinary.AvianUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set TrueTypeFontUtilBase.__index TrueTypeFontUtilBase)
(set TrueTypeFontUtilBase.className "TrueTypeFontUtilBase")
(set TrueTypeFontUtilBase.javaClassName "org.allbinary.emulator.device.TrueTypeFontUtilBase")
(fn TrueTypeFontUtilBase._init_fields [self]
  (if (= self.shortPattern nil)
    (do
      (set self.shortPattern nil)))
  (set self.patternAsBytes_pTrueTypeFontUtilBase {"jt" "B" 1 32 2 48 3 49 4 50 5 51 6 52 7 53 8 54 9 55 10 56 11 57 12 65 13 66 14 32 15 32 16 32 17 67 18 68 19 69 20 70 21 71 22 72 23 73 24 74 25 75 26 76 27 77 28 78 29 79 30 32 31 32 32 32 33 80 34 81 35 82 36 83 37 84 38 85 39 86 40 87 41 88 42 89 43 90 44 97 45 98 46 32 47 32 48 32 49 99 50 100 51 101 52 102 53 103 54 104 55 105 56 106 57 107 58 108 59 109 60 110 61 111 62 32 63 32 64 32 65 112 66 113 67 114 68 115 69 116 70 117 71 118 72 119 73 120 74 121 75 122 76 46 77 63 78 32 79 32 80 32 81 33 82 36 83 37 84 96 85 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 86 (- (band (+ (- 84) 0x80) 0xFF) 0x80) 87 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 88 (- (band (+ (- 84) 0x80) 0xFF) 0x80) 89 34 90 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 91 (- (band (+ (- 93) 0x80) 0xFF) 0x80) 92 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 93 (- (band (+ (- 93) 0x80) 0xFF) 0x80) 94 94 95 38 96 42 97 40 98 32 99 32 100 32 101 41 102 95 103 43 104 45 105 61 106 91 107 93 108 123 109 125 110 59 111 39 112 35 113 58 114 32 115 32 116 32 117 64 118 126 119 44 120 47 121 60 122 62 123 92 124 124 125 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 126 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 127 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 128 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 129 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 130 (- (band (+ (- 87) 0x80) 0xFF) 0x80) 131 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 132 (- (band (+ (- 87) 0x80) 0xFF) 0x80)})
  (set self.pattern ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) self.patternAsBytes_pTrueTypeFontUtilBase))
  (set self.charArray {"jt" "S" 1 0x0 2 0x0 3 0x0 4 0x0 5 0x0 6 0x0 7 0x0 8 0x0 9 0x0 10 0x0 11 0x0 12 0x0 13 0x0 14 0x0 15 0x0 16 0x0 17 0x0 18 0x0 19 0x0 20 0x0 21 0x0 22 0x0 23 0x0 24 0x0 25 0x0 26 0x0 27 0x0 28 0x0 29 0x0 30 0x0 31 0x0 32 0x0 33 0x6f 34 0x50 35 0x56 36 0x6b 37 0x51 38 0x52 39 0x5a 40 0x6a 41 0x5c 42 0x60 43 0x5b 44 0x62 45 0x72 46 0x63 47 0x4b 48 0x73 49 0x1 50 0x2 51 0x3 52 0x4 53 0x5 54 0x6 55 0x7 56 0x8 57 0x9 58 0xa 59 0x6c 60 0x69 61 0x74 62 0x64 63 0x75 64 0x4c 65 0x70 66 0xb 67 0xc 68 0x10 69 0x11 70 0x12 71 0x13 72 0x14 73 0x15 74 0x16 75 0x17 76 0x18 77 0x19 78 0x1a 79 0x1b 80 0x1c 81 0x20 82 0x21 83 0x22 84 0x23 85 0x24 86 0x25 87 0x26 88 0x27 89 0x28 90 0x29 91 0x2a 92 0x65 93 0x76 94 0x66 95 0x59 96 0x61 97 0x53 98 0x2b 99 0x2c 100 0x30 101 0x31 102 0x32 103 0x33 104 0x34 105 0x35 106 0x36 107 0x37 108 0x38 109 0x39 110 0x3a 111 0x3b 112 0x3c 113 0x40 114 0x41 115 0x42 116 0x43 117 0x44 118 0x45 119 0x46 120 0x47 121 0x48 122 0x49 123 0x4a 124 0x67 125 0x77 126 0x68 127 0x71 128 0x0 129 0x0 130 0x0 131 0x0 132 0x0 133 0x0 134 0x0 135 0x0 136 0x0 137 0x0 138 0x0 139 0x0 140 0x0 141 0x0 142 0x0 143 0x0 144 0x0 145 0x0 146 0x0 147 0x0 148 0x0 149 0x0 150 0x0 151 0x0 152 0x0 153 0x0 154 0x0 155 0x0 156 0x0 157 0x0 158 0x0 159 0x0 160 0x0 161 0x0 162 0x0 163 0x0 164 0x58 165 0x0 166 0x0 167 0x0 168 0x0 169 0x0 170 0x7b 171 0x0 172 0x0 173 0x55 174 0x0 175 0x79 176 0x0 177 0x0 178 0x0 179 0x0 180 0x0 181 0x0 182 0x0 183 0x0 184 0x0 185 0x0 186 0x0 187 0x0 188 0x0 189 0x0 190 0x0 191 0x0 192 0x0 193 0x0 194 0x0 195 0x0 196 0x0 197 0x0 198 0x0 199 0x0 200 0x0 201 0x0 202 0x0 203 0x0 204 0x0 205 0x0 206 0x0 207 0x0 208 0x0 209 0x0 210 0x0 211 0x0 212 0x0 213 0x0 214 0x0 215 0x0 216 0x0 217 0x0 218 0x0 219 0x0 220 0x0 221 0x0 222 0x0 223 0x0 224 0x0 225 0x0 226 0x0 227 0x0 228 0x0 229 0x0 230 0x0 231 0x0 232 0x0 233 0x0 234 0x0 235 0x0 236 0x0 237 0x0 238 0x0 239 0x0 240 0x0 241 0x0 242 0x0 243 0x0 244 0x0 245 0x0 246 0x0 247 0x0 248 0x0 249 0x0 250 0x0 251 0x0 252 0x0 253 0x0 254 0x0 255 0x0})
  (set self._characterWidth (java_typed_array "I" (java_new_array 0 (length self.pattern))))
  (set self.characterArray (java_new_array "\0" 1))
  (set self.size_f (length self.pattern))
  (set self.lastCapIndex (- (or (string.find self.pattern "Z" 1 true) 0) 1))
  (set self.currentFont (Font.getDefaultFont))
  (if (= self.scale nil)
    (do
      (set self.scale 0)))
  (if (= self.CELLS_PER_ROW nil)
    (do
      (set self.CELLS_PER_ROW 0)))
  (if (= self.fontSize nil)
    (do
      (set self.fontSize 0)))
  (if (= self.baseCharWidth nil)
    (do
      (set self.baseCharWidth 0)))
  (if (= self.cellSize nil)
    (do
      (set self.cellSize 0)))
  (if (= self.textureSize nil)
    (do
      (set self.textureSize 0)))
  (if (= self.actualCellsPerRow nil)
    (do
      (set self.actualCellsPerRow 0))))
(fn TrueTypeFontUtilBase._jinit [self scale]
  (TrueTypeFontUtilBase._init_fields self)
  (var shortPattern (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (AvianUtil.isAvian)
    (do
      (var shortPatterAsByteArray {"jt" "B" 1 32 2 48 3 49 4 50 5 51 6 52 7 53 8 54 9 55 10 56 11 57 12 65 13 66 14 67 15 68 16 69 17 70 18 71 19 72 20 73 21 74 22 75 23 76 24 77 25 78 26 79 27 80 28 81 29 82 30 83 31 84 32 85 33 86 34 87 35 88 36 89 37 90 38 97 39 98 40 99 41 100 42 101 43 102 44 103 45 104 46 105 47 106 48 107 49 108 50 109 51 110 52 111 53 112 54 113 55 114 56 115 57 116 58 117 59 118 60 119 61 120 62 121 63 122 64 46 65 63 66 33 67 36 68 37 69 96 70 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 71 (- (band (+ (- 84) 0x80) 0xFF) 0x80) 72 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 73 (- (band (+ (- 84) 0x80) 0xFF) 0x80) 74 34 75 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 76 (- (band (+ (- 93) 0x80) 0xFF) 0x80) 77 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 78 (- (band (+ (- 93) 0x80) 0xFF) 0x80) 79 94 80 38 81 42 82 40 83 41 84 95 85 43 86 45 87 61 88 91 89 93 90 123 91 125 92 59 93 39 94 35 95 58 96 64 97 126 98 44 99 47 100 60 101 62 102 92 103 124 104 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 105 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 106 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 107 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 108 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 109 (- (band (+ (- 87) 0x80) 0xFF) 0x80) 110 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 111 (- (band (+ (- 87) 0x80) 0xFF) 0x80)})
      (set shortPattern ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) shortPatterAsByteArray)))
    (do
      (var shortPatterAsByteArray {"jt" "B" 1 32 2 48 3 49 4 50 5 51 6 52 7 53 8 54 9 55 10 56 11 57 12 65 13 66 14 67 15 68 16 69 17 70 18 71 19 72 20 73 21 74 22 75 23 76 24 77 25 78 26 79 27 80 28 81 29 82 30 83 31 84 32 85 33 86 34 87 35 88 36 89 37 90 38 97 39 98 40 99 41 100 42 101 43 102 44 103 45 104 46 105 47 106 48 107 49 108 50 109 51 110 52 111 53 112 54 113 55 114 56 115 57 116 58 117 59 118 60 119 61 120 62 121 63 122 64 46 65 63 66 33 67 36 68 37 69 96 70 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 71 (- (band (+ (- 84) 0x80) 0xFF) 0x80) 72 34 73 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 74 (- (band (+ (- 93) 0x80) 0xFF) 0x80) 75 94 76 38 77 42 78 40 79 41 80 95 81 43 82 45 83 61 84 91 85 93 86 123 87 125 88 59 89 39 90 35 91 58 92 64 93 126 94 44 95 47 96 60 97 62 98 92 99 124 100 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 101 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 102 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 103 (- (band (+ (- 87) 0x80) 0xFF) 0x80)})
      (set shortPattern ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) shortPatterAsByteArray))))
  (set self.shortPattern shortPattern)
  (set self.scale scale)
  (set self.CELLS_PER_ROW 16)
  (set self.fontSize (- (band (+ (* (+ 20 6) self.scale) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.baseCharWidth (- (band (+ (+ self.fontSize (* 6 self.scale)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.cellSize (- (band (+ (+ self.fontSize (* 6 self.scale)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.textureSize (self:getAsTextureSize (- (band (+ (* self.CELLS_PER_ROW self.cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.actualCellsPerRow (java_idiv self.textureSize self.cellSize))
  self)
(fn TrueTypeFontUtilBase.new [...]
  (var self (setmetatable {} TrueTypeFontUtilBase))
  (TrueTypeFontUtilBase._jinit self ...)
  self)
(fn TrueTypeFontUtilBase.getAsTextureSize [self textureSize]
  (var textureSize textureSize)
  (if (<= textureSize 64)
    (do
      (set textureSize 64)) (<= textureSize 128)
    (do
      (set textureSize 128)) (<= textureSize 256)
    (do
      (set textureSize 256)) (<= textureSize 512)
    (do
      (set textureSize 512)) (<= textureSize 1024)
    (do
      (set textureSize 1024)))
  textureSize)
(fn TrueTypeFontUtilBase.getCellSize [self cellSize]
  (var cellSize cellSize)
  (if (<= cellSize 16)
    (do
      (set cellSize 16)) (<= cellSize 32)
    (do
      (set cellSize 32)) (<= cellSize 64)
    (do
      (set cellSize 64)) (<= cellSize 128)
    (do
      (set cellSize 128)) (<= cellSize 256)
    (do
      (set cellSize 256)))
  cellSize)
(fn TrueTypeFontUtilBase.getYOffset [self]
  (- (band (+ (* (- self.scale 1) self.cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))
TrueTypeFontUtilBase

