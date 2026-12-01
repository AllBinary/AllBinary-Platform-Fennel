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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var VectorExplosionGenerator {})
(tset package.loaded "org.allbinary.animation.VectorExplosionGenerator" VectorExplosionGenerator)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var RandomRotationFactory (java_lazy "org.allbinary.graphics.pipeline.RandomRotationFactory"))
(var RandomTranslation (java_lazy "org.allbinary.graphics.pipeline.RandomTranslation"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var VectorAnimationUtil (java_lazy "org.allbinary.animation.VectorAnimationUtil"))
(var VectorExplosionType (java_lazy "org.allbinary.animation.VectorExplosionType"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set VectorExplosionGenerator.__index VectorExplosionGenerator)
(set VectorExplosionGenerator.className "VectorExplosionGenerator")
(set VectorExplosionGenerator.javaClassName "org.allbinary.animation.VectorExplosionGenerator")
(fn VectorExplosionGenerator._init_fields [self]
  (set self.RANDOM (VectorExplosionType.new))
  (set self.ROTATION (VectorExplosionType.new))
  (set self.vectorAnimationUtil (VectorAnimationUtil.getInstance))
  (set self.randomRotationFactory (RandomRotationFactory.getInstance)))
(fn VectorExplosionGenerator.getInstance []
  VectorExplosionGenerator.instance_f)
(set VectorExplosionGenerator.getInstance__static VectorExplosionGenerator.getInstance)
(fn VectorExplosionGenerator._jinit [self]
  (VectorExplosionGenerator._init_fields self)
  self)
(fn VectorExplosionGenerator.new [...]
  (var self (setmetatable {} VectorExplosionGenerator))
  (VectorExplosionGenerator._jinit self ...)
  self)
(fn VectorExplosionGenerator.createList [self list_jf howMuch type]
  (var point nil)
  (var size (list_jf:size))
  (var points (java_new_array 0 size 2))
  (for [index 0 (- size 1)]
    (set point (. list_jf.objectArray (+ index 1)))
    (tset (. points (+ index 1)) 1 (point:getX))
    (tset (. points (+ index 1)) 2 (point:getY)))
  (self:createListFromPoints list_jf points howMuch type))
(fn VectorExplosionGenerator.getInstance [self points howMuch type]
  (var pointsBasicArrayList (self:getInstanceStartFrame points howMuch type true))
  (var tempBasicArrayList (. pointsBasicArrayList.objectArray 1))
  (var newPoints (self.vectorAnimationUtil:toAnimationArrayFromListOfPointListWithPointsPerFrame pointsBasicArrayList (tempBasicArrayList:size)))
  newPoints)
(set VectorExplosionGenerator.getInstance__instance VectorExplosionGenerator.getInstance)
(fn VectorExplosionGenerator.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (VectorExplosionGenerator.getInstance__static))
    (do
      (VectorExplosionGenerator.getInstance__instance ...))))
(fn VectorExplosionGenerator.getInstanceStartFrame [self points howMuch type startFrame]
  (var (try_ok try_error try_value) (pcall (fn []
      (var pointsBasicArrayList (BasicArrayListS.new howMuch))
      (pointsBasicArrayList:add (self:createPointsBasicArrayList points))
      (var frameIndex 0)
      (var tempBasicArrayList nil)
      (var pointBasicArrayList nil)
      (while (< frameIndex howMuch)
        (set tempBasicArrayList (. pointsBasicArrayList.objectArray (+ frameIndex 1)))
        (set pointBasicArrayList (self:createListFromPoints tempBasicArrayList points howMuch type))
        (pointsBasicArrayList:add pointBasicArrayList)
        (set frameIndex (+ frameIndex 1)))
      (if (not startFrame)
        (do
          (pointsBasicArrayList:removeAt 0)))
      (do
        (values "__jreturn" pointsBasicArrayList)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn VectorExplosionGenerator.createListFromPoints [self tempBasicArrayList points howMuch type]
  (var index 0)
  (var pointBasicArrayList (BasicArrayListD.new))
  (var sectionBasicArrayList nil)
  (var jf_brk_34 false)
  (while (and (not jf_brk_34) (< index (or points.n (length points))))
    (set sectionBasicArrayList (BasicArrayListD.new))
    (var jf_brk_35 false)
    (while (and (not jf_brk_35) (not (rawequal (. (. points (+ index 1)) 1) 1000)))
      (sectionBasicArrayList:add (. tempBasicArrayList.objectArray (+ index 1)))
      (set index (+ index 1))
      (if (>= index (or points.n (length points)))
        (do
          (set jf_brk_35 true))))
    (set sectionBasicArrayList (RandomTranslation.getInstance sectionBasicArrayList howMuch))
    (if (rawequal type self.ROTATION)
      (do
        (set sectionBasicArrayList (self.randomRotationFactory:getInstanceList sectionBasicArrayList howMuch))))
    (var size (sectionBasicArrayList:size))
    (for [index2 0 (- size 1)]
      (pointBasicArrayList:add (. sectionBasicArrayList.objectArray (+ index2 1))))
    (if (>= index (or points.n (length points)))
      (do
        (set jf_brk_34 true)) (rawequal (. (. points (+ index 1)) 1) 1000)
      (do
        (pointBasicArrayList:add (. tempBasicArrayList.objectArray (+ index 1)))
        (set index (+ index 1)))))
  pointBasicArrayList)
(fn VectorExplosionGenerator.createPointsBasicArrayList [self points]
  (if (rawequal (or points.n (length points)) 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Points Provided") 0)))
  (var firstPointBasicArrayList (BasicArrayListS.new (or points.n (length points))))
  (var pointFactory (PointFactory.getInstance))
  (for [index 0 (- (or points.n (length points)) 1)]
    (firstPointBasicArrayList:add (pointFactory:createXY (. (. points (+ index 1)) 1) (. (. points (+ index 1)) 2))))
  firstPointBasicArrayList)
(set VectorExplosionGenerator.instance_f (VectorExplosionGenerator.new))
VectorExplosionGenerator

