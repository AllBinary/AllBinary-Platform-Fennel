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
;; package org.allbinary.vector
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PointsUtil {})
(tset package.loaded "org.allbinary.vector.PointsUtil" PointsUtil)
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
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set PointsUtil.__index PointsUtil)
(set PointsUtil.className "PointsUtil")
(set PointsUtil.javaClassName "org.allbinary.vector.PointsUtil")
(fn PointsUtil._jinit [self]
  self)
(fn PointsUtil.new []
  (PointsUtil._jinit (setmetatable {} PointsUtil)))
(fn PointsUtil.getInstance []
  PointsUtil.instance_f)
(fn PointsUtil.adjustXY [self points x y]
  (var size (or points.n (length points)))
  (var newPoints (java_new_array 0 size 0 0))
  (for [index 0 (- size 1)]
    (var size2 (or (. (. points (+ index 1)) "n") (length (. points (+ index 1)))))
    (tset newPoints (+ index 1) (java_new_array 0 size2 2))
    (for [index2 0 (- size2 1)]
      (if (not (rawequal (. (. (. points (+ index 1)) (+ index2 1)) 1) 1000))
        (do
          (tset (. (. newPoints (+ index 1)) (+ index2 1)) 1 (+ (. (. (. points (+ index 1)) (+ index2 1)) 1) x))
          (tset (. (. newPoints (+ index 1)) (+ index2 1)) 2 (+ (. (. (. points (+ index 1)) (+ index2 1)) 2) y)))
        (do
          (tset (. (. newPoints (+ index 1)) (+ index2 1)) 1 1000)
          (tset (. (. newPoints (+ index 1)) (+ index2 1)) 2 1000)))))
  newPoints)
(fn PointsUtil.adjust_j2 [self points both]
  (self:adjust points both both))
(fn PointsUtil.adjust_j3 [self points x y]
  (var newPoints (java_new_array 0 (or points.n (length points)) 2))
  (for [index2 0 (- (or points.n (length points)) 1)]
    (if (not (rawequal (. (. points (+ index2 1)) 1) 1000))
      (do
        (tset (. newPoints (+ index2 1)) 1 (+ (. (. points (+ index2 1)) 1) x))
        (tset (. newPoints (+ index2 1)) 2 (+ (. (. points (+ index2 1)) 2) y)))
      (do
        (tset (. newPoints (+ index2 1)) 1 1000)
        (tset (. newPoints (+ index2 1)) 2 1000))))
  newPoints)
(fn PointsUtil.adjust [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:adjust_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:adjust_j3 ...))
        (do
          (error (.. "No method adjust takes " (.. count " arguments")))
          (values))))))
(set PointsUtil.adjust__jdispatcher PointsUtil.adjust)
(set PointsUtil.instance_f (PointsUtil.new))
PointsUtil

