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
;; package org.allbinary.image
(var ChoiceGroupImageUtil {})
(tset package.loaded "org.allbinary.image.ChoiceGroupImageUtil" ChoiceGroupImageUtil)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var ChoiceGroupImageFactory (java_lazy "javax.microedition.lcdui.ChoiceGroupImageFactory"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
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
(set ChoiceGroupImageUtil.__index ChoiceGroupImageUtil)
(set ChoiceGroupImageUtil.className "ChoiceGroupImageUtil")
(set ChoiceGroupImageUtil.javaClassName "org.allbinary.image.ChoiceGroupImageUtil")
(fn ChoiceGroupImageUtil._jinit [self]
  self)
(fn ChoiceGroupImageUtil.new []
  (ChoiceGroupImageUtil._jinit (setmetatable {} ChoiceGroupImageUtil)))
(fn ChoiceGroupImageUtil.getInstance []
  ChoiceGroupImageUtil.instance_f)
(fn ChoiceGroupImageUtil.init [self]
  (var features (Features.getInstance))
  (var choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
  (var imageArray (choiceGroupFactory:getImageArray))
  (if (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (var preResourceImageUtil (PreResourceImageUtil.getInstance))
      (var size (or imageArray.n (length imageArray)))
      (for [index 0 (- size 1)]
        (tset imageArray (+ index 1) (preResourceImageUtil:encapsulate (. imageArray (+ index 1)))))
      (choiceGroupFactory:init imageArray))))
(fn ChoiceGroupImageUtil.update_j1_1 [self gl]
  (var features (Features.getInstance))
  (var choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
  (var imageArray (choiceGroupFactory:getImageArray))
  (if (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (var preResourceImageUtil (PreResourceImageUtil.getInstance))
      (var size (or imageArray.n (length imageArray)))
      (for [index 0 (- size 1)]
        (preResourceImageUtil:updateGL gl (. imageArray (+ index 1))))))
  (choiceGroupFactory:init imageArray)
  (values))
(fn ChoiceGroupImageUtil.update_j1_2 [self graphics]
  (var features (Features.getInstance))
  (var choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
  (var imageArray (choiceGroupFactory:getImageArray))
  (if (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (var preResourceImageUtil (PreResourceImageUtil.getInstance))
      (var size (or imageArray.n (length imageArray)))
      (for [index 0 (- size 1)]
        (preResourceImageUtil:update graphics (. imageArray (+ index 1))))))
  (choiceGroupFactory:init imageArray)
  (values))
(fn ChoiceGroupImageUtil.update [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:update_j1 ...))
    (do
      (error (.. "No method update takes " (.. count " arguments")))
      (values))))
(set ChoiceGroupImageUtil.update__jdispatcher ChoiceGroupImageUtil.update)
(fn ChoiceGroupImageUtil.update_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "GL")))
    (do
      (ChoiceGroupImageUtil.update_j1_1 self ...))
    (do
      (ChoiceGroupImageUtil.update_j1_2 self ...))))
(set ChoiceGroupImageUtil.instance_f (ChoiceGroupImageUtil.new))
ChoiceGroupImageUtil

