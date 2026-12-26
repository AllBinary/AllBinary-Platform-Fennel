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
;; package org.allbinary.animation
(var VectorMirrorGenerator {})
(tset package.loaded "org.allbinary.animation.VectorMirrorGenerator" VectorMirrorGenerator)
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
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicGraphicsPipeline (java_lazy "org.allbinary.graphics.pipeline.BasicGraphicsPipeline"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var VectorAnimationUtil (java_lazy "org.allbinary.animation.VectorAnimationUtil"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set VectorMirrorGenerator.__index VectorMirrorGenerator)
(set VectorMirrorGenerator.className "VectorMirrorGenerator")
(set VectorMirrorGenerator.javaClassName "org.allbinary.animation.VectorMirrorGenerator")
(fn VectorMirrorGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.vectorAnimationUtil_pVectorMirrorGenerator (VectorAnimationUtil.getInstance)))
(fn VectorMirrorGenerator.getInstance []
  VectorMirrorGenerator.instance_f)
(set VectorMirrorGenerator.getInstance__static VectorMirrorGenerator.getInstance)
(fn VectorMirrorGenerator._jinit [self]
  (VectorMirrorGenerator._init_fields self)
  self)
(fn VectorMirrorGenerator.new [...]
  (var self (setmetatable {} VectorMirrorGenerator))
  (VectorMirrorGenerator._jinit self ...)
  self)
(fn VectorMirrorGenerator.getInstance_j2_1 [self points width]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var pointFactory (PointFactory.getInstance))
      (var pointBasicArrayList nil)
      (var nextPoints nil)
      (var size2 0)
      (var size (or points.n (length points)))
      (var pointsBasicArrayList (BasicArrayListS.new size))
      (for [frame 0 (- size 1)]
        (set nextPoints (. points (+ frame 1)))
        (set size2 (or nextPoints.n (length nextPoints)))
        (set pointBasicArrayList (BasicArrayListS.new size2))
        (for [index 0 (- size2 1)]
          (pointBasicArrayList:add (pointFactory:createXY (. (. nextPoints (+ index 1)) 1) (. (. nextPoints (+ index 1)) 2))))
        (pointsBasicArrayList:add pointBasicArrayList))
      (for [index 0 (- (or points.n (length points)) 1)]
        (pointsBasicArrayList:add (self:getInstance (. pointsBasicArrayList.objectArray (+ index 1)) width)))
      (var newPoints (self.vectorAnimationUtil_pVectorMirrorGenerator:toAnimationArrayFromListOfPointList pointsBasicArrayList))
      (do
        (values "__jreturn" newPoints)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
          (set jf_ret_25 true) (set jf_val_25 (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))))))
  (if jf_ret_25 jf_val_25
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn VectorMirrorGenerator.getInstance_j2_2 [self pointBasicArrayList width]
  (var graphicsPipe (BasicGraphicsPipeline.new pointBasicArrayList))
  (graphicsPipe:createMatrix)
  (graphicsPipe:mirror width)
  (graphicsPipe:getMatrix))
(fn VectorMirrorGenerator.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:getInstance_j2 ...))
    (do
      (error (.. "No method getInstance takes " (.. count " arguments")))
      (values))))
(set VectorMirrorGenerator.getInstance__jdispatcher VectorMirrorGenerator.getInstance)
(fn VectorMirrorGenerator.getInstance_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (= (math.type java_a2) "integer"))
    (do
      (VectorMirrorGenerator.getInstance_j2_1 self ...))
    (do
      (VectorMirrorGenerator.getInstance_j2_2 self ...))))
(set VectorMirrorGenerator.getInstance__instance VectorMirrorGenerator.getInstance)
(fn VectorMirrorGenerator.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (VectorMirrorGenerator.getInstance__static))
    (do
      (VectorMirrorGenerator.getInstance__instance ...))))
(set VectorMirrorGenerator.instance_f (VectorMirrorGenerator.new))
VectorMirrorGenerator

