;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.logic.math.permutations
(var OrderedObjectArrayPermutationUtil {})
(tset package.loaded "org.allbinary.logic.math.permutations.OrderedObjectArrayPermutationUtil" OrderedObjectArrayPermutationUtil)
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
(var Arrays (java_lazy "java.util.Arrays"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var ComparableObject (java_lazy "org.allbinary.logic.math.permutations.ComparableObject"))
(var ObjectPermutationVisitor (java_lazy "org.allbinary.logic.math.permutations.ObjectPermutationVisitor"))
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
(set OrderedObjectArrayPermutationUtil.__index OrderedObjectArrayPermutationUtil)
(set OrderedObjectArrayPermutationUtil.className "OrderedObjectArrayPermutationUtil")
(set OrderedObjectArrayPermutationUtil.javaClassName "org.allbinary.logic.math.permutations.OrderedObjectArrayPermutationUtil")
(fn OrderedObjectArrayPermutationUtil._init_fields [self]
  (set self.TOTAL_ITERATIONS_TABLE_pOrderedObjectArrayPermutationUtil "Total Iterations: ")
  (set self.FINISHED_pOrderedObjectArrayPermutationUtil "\nFINISHED"))
(fn OrderedObjectArrayPermutationUtil.getInstance []
  OrderedObjectArrayPermutationUtil.instance_f)
(fn OrderedObjectArrayPermutationUtil._jinit [self]
  (OrderedObjectArrayPermutationUtil._init_fields self)
  self)
(fn OrderedObjectArrayPermutationUtil.new [...]
  (var self (setmetatable {} OrderedObjectArrayPermutationUtil))
  (OrderedObjectArrayPermutationUtil._jinit self ...)
  self)
(fn OrderedObjectArrayPermutationUtil.getNext [self data]
  (var length_jf (or data.n (length data)))
  (var i (- length_jf 1))
  (var tsUtil (TsUtil.getInstance))
  (while (>= (tsUtil:hashCode (. data (+ (- i 1) 1))) (tsUtil:hashCode (. data (+ i 1))))
    (set i (- (band (+ (- i 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var j length_jf)
  (while (<= (tsUtil:hashCode (. data (+ (- j 1) 1))) (tsUtil:hashCode (. data (+ (- i 1) 1))))
    (set j (- (band (+ (- j 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (self:swap data (- (band (+ (- i 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- j 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set i (- (band (+ (+ i 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set j length_jf)
  (while (< i j)
    (self:swap data (- (band (+ (- i 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- j 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set i (- (band (+ (+ i 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set j (- (band (+ (- j 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(fn OrderedObjectArrayPermutationUtil.swap [self data a b]
  (var temp (. data (+ a 1)))
  (tset data (+ a 1) (. data (+ b 1)))
  (tset data (+ b 1) temp))
(fn OrderedObjectArrayPermutationUtil.factorial [self dataLength]
  (var temp 1)
  (if (> dataLength 1)
    (do
      (for [i 1 dataLength]
        (set temp (* temp i)))))
  temp)
(fn OrderedObjectArrayPermutationUtil.generate [self data visitor]
  (var iterations (self:factorial (or data.n (length data))))
  (io.write (tostring self.TOTAL_ITERATIONS_TABLE_pOrderedObjectArrayPermutationUtil))
  (print iterations)
  (for [count 0 (- (- iterations 1) 1)]
    (self:getNext data)
    (visitor:visit self))
  (print self.FINISHED_pOrderedObjectArrayPermutationUtil)
  (values))
(fn OrderedObjectArrayPermutationUtil.main [args]
  (var TOTAL 7)
  (var data (java_new_array nil TOTAL))
  (for [i 0 (- TOTAL 1)]
    (tset data (+ i 1) (ComparableObject.new)))
  (Arrays.sort data)
  (var permutationVisitor (ObjectPermutationVisitor.new data))
  (var ORIGINAL_DATA_LABEL "Original Data: ")
  (io.write (tostring ORIGINAL_DATA_LABEL))
  (permutationVisitor:visit data)
  (: (OrderedObjectArrayPermutationUtil.getInstance) "generate" data permutationVisitor)
  (values))
(set OrderedObjectArrayPermutationUtil.instance_f (OrderedObjectArrayPermutationUtil.new))
OrderedObjectArrayPermutationUtil

