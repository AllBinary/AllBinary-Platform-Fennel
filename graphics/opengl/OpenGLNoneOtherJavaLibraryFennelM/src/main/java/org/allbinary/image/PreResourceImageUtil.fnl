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
(var PreResourceImageUtil {})
(tset package.loaded "org.allbinary.image.PreResourceImageUtil" PreResourceImageUtil)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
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
(set PreResourceImageUtil.__index PreResourceImageUtil)
(set PreResourceImageUtil.className "PreResourceImageUtil")
(set PreResourceImageUtil.javaClassName "org.allbinary.image.PreResourceImageUtil")
(fn PreResourceImageUtil._jinit [self]
  self)
(fn PreResourceImageUtil.new []
  (PreResourceImageUtil._jinit (setmetatable {} PreResourceImageUtil)))
(fn PreResourceImageUtil.getInstance []
  PreResourceImageUtil.instance_f)
(fn PreResourceImageUtil.encapsulate [self image]
  image)
(fn PreResourceImageUtil.updateGL [self gl image] nil)
(fn PreResourceImageUtil.update [self graphics image] nil)
(set PreResourceImageUtil.instance_f (PreResourceImageUtil.new))
PreResourceImageUtil

