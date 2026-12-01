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
;; package org.allbinary.graphics.color
(var BasicColorUtil {})
(tset package.loaded "org.allbinary.graphics.color.BasicColorUtil" BasicColorUtil)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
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
(set BasicColorUtil.__index BasicColorUtil)
(set BasicColorUtil.className "BasicColorUtil")
(set BasicColorUtil.javaClassName "org.allbinary.graphics.color.BasicColorUtil")
(fn BasicColorUtil._init_fields [self]
  (set self.ZERO_ARRAY (java_new_array nil 0))
  (set self.ALPHA (- 0xFF000000 0x100000000))
  (set self.isAlpha true)
  (set self.ffOpaque true))
(fn BasicColorUtil._jinit [self]
  (BasicColorUtil._init_fields self)
  self)
(fn BasicColorUtil.new []
  (BasicColorUtil._jinit (setmetatable {} BasicColorUtil)))
(fn BasicColorUtil.getInstance []
  BasicColorUtil.instance_f)
(fn BasicColorUtil.getRGB [self red green blue]
  (var value 0)
  (if self.isAlpha
    (do
      (if self.ffOpaque
        (do
          (set value self.ALPHA)))))
  (set value (bor (- (band (+ (lshift red (band 16 31)) 0x80000000) 0xffffffff) 0x80000000) value))
  (set value (bor (- (band (+ (lshift green (band 8 31)) 0x80000000) 0xffffffff) 0x80000000) value))
  (set value (bor blue value))
  value)
(fn BasicColorUtil.getARGB [self alphaValue r g b]
  (+ (+ (+ (band (- (band (+ (lshift alphaValue (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) self.ALPHA) (band (- (band (+ (lshift r (band 16 31)) 0x80000000) 0xffffffff) 0x80000000) 0x00FF0000)) (band (- (band (+ (lshift g (band 8 31)) 0x80000000) 0xffffffff) 0x80000000) 0x0000FF00)) (band b 0x000000FF)))
(fn BasicColorUtil.get [self alphaValue color]
  (+ (band (- (band (+ (lshift alphaValue (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) self.ALPHA) color))
(fn BasicColorUtil.invert [self color]
  (bor (- 0xFFFFFF color) self.ALPHA))
(set BasicColorUtil.instance_f (BasicColorUtil.new))
BasicColorUtil

