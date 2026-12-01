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
;; package org.allbinary.image.opengles
(var OpenGLImageSpecificFactory {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLImageSpecificFactory" OpenGLImageSpecificFactory)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var OpenGLImageFactory (java_lazy "org.allbinary.image.opengles.OpenGLImageFactory"))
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
(set OpenGLImageSpecificFactory.__index OpenGLImageSpecificFactory)
(set OpenGLImageSpecificFactory.className "OpenGLImageSpecificFactory")
(set OpenGLImageSpecificFactory.javaClassName "org.allbinary.image.opengles.OpenGLImageSpecificFactory")
(fn OpenGLImageSpecificFactory._init_fields [self]
  (set self.imageFactory OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY)
  (set self.updating false))
(fn OpenGLImageSpecificFactory._jinit [self]
  (OpenGLImageSpecificFactory._init_fields self)
  self)
(fn OpenGLImageSpecificFactory.new []
  (OpenGLImageSpecificFactory._jinit (setmetatable {} OpenGLImageSpecificFactory)))
(fn OpenGLImageSpecificFactory.getInstance []
  OpenGLImageSpecificFactory.instance_f)
(fn OpenGLImageSpecificFactory.setImageFactory [self imageFactory]
  (set self.imageFactory imageFactory)
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "Selected Image Factory: ") "append" (: (StringUtil.getInstance) "toString" self.imageFactory))) self "setImageFactory")
  (values))
(fn OpenGLImageSpecificFactory.getImageFactory [self]
  self.imageFactory)
(set OpenGLImageSpecificFactory.instance_f (OpenGLImageSpecificFactory.new))
OpenGLImageSpecificFactory

