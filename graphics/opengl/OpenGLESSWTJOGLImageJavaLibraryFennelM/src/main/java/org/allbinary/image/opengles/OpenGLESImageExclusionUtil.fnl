;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.image.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLESImageExclusionUtil {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImageExclusionUtil" OpenGLESImageExclusionUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set OpenGLESImageExclusionUtil.__index OpenGLESImageExclusionUtil)
(set OpenGLESImageExclusionUtil.className "OpenGLESImageExclusionUtil")
(set OpenGLESImageExclusionUtil.javaClassName "org.allbinary.image.opengles.OpenGLESImageExclusionUtil")
(fn OpenGLESImageExclusionUtil._init_fields [self]
  (set self.EXCLUSION "font")
  (tset self "list" (BasicArrayListD.new)))
(fn OpenGLESImageExclusionUtil.getInstance []
  OpenGLESImageExclusionUtil.instance_f)
(fn OpenGLESImageExclusionUtil._jinit [self]
  (OpenGLESImageExclusionUtil._init_fields self)
  self)
(fn OpenGLESImageExclusionUtil.new [...]
  (var self (setmetatable {} OpenGLESImageExclusionUtil))
  (OpenGLESImageExclusionUtil._jinit self ...)
  self)
(fn OpenGLESImageExclusionUtil.isCustomScaling [self image]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var imageName (image:getName))
  (var isNormalScaling (or (rawequal (: (. self "list") "size") 0) (= (string.sub imageName 1 (length self.EXCLUSION)) self.EXCLUSION)))
  (if isNormalScaling
    (do
      (set jf_ret_12 true) (set jf_val_12 false))
    (do
      (var size (: (. self "list") "size"))
      (var name nil)
      (for [index 0 (- size 1)]
        (set name (: (. self "list") "get" index))
        (if (= (string.sub imageName 1 (length name)) name)
          (do
            (set isNormalScaling true))))))
  (if jf_ret_12 jf_val_12
    (do
    (if isNormalScaling
      (do
        false)
      (do
        true)))))
(set OpenGLESImageExclusionUtil.instance_f (OpenGLESImageExclusionUtil.new))
OpenGLESImageExclusionUtil

