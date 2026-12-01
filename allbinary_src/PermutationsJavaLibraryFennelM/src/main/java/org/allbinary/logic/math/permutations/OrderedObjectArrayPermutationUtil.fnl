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
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set OrderedObjectArrayPermutationUtil.__index OrderedObjectArrayPermutationUtil)
(set OrderedObjectArrayPermutationUtil.className "OrderedObjectArrayPermutationUtil")
(set OrderedObjectArrayPermutationUtil.javaClassName "org.allbinary.logic.math.permutations.OrderedObjectArrayPermutationUtil")
(fn OrderedObjectArrayPermutationUtil._init_fields [self]
  (set self.TOTAL_ITERATIONS_TABLE "Total Iterations: ")
  (set self.FINISHED "\nFINISHED"))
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
    (set i (- i 1)))
  (var j length_jf)
  (while (<= (tsUtil:hashCode (. data (+ (- j 1) 1))) (tsUtil:hashCode (. data (+ (- i 1) 1))))
    (set j (- j 1)))
  (self:swap data (- i 1) (- j 1))
  (set i (+ i 1))
  (set j length_jf)
  (while (< i j)
    (self:swap data (- i 1) (- j 1))
    (set i (+ i 1))
    (set j (- j 1))))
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
  (io.write (tostring self.TOTAL_ITERATIONS_TABLE))
  (print iterations)
  (for [count 0 (- (- iterations 1) 1)]
    (self:getNext data)
    (visitor:visit self))
  (print self.FINISHED)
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

