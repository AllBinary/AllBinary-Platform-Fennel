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
;; package org.allbinary.animation.image
(var AnimationFactoryInitializationVisitor {})
(tset package.loaded "org.allbinary.animation.image.AnimationFactoryInitializationVisitor" AnimationFactoryInitializationVisitor)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set AnimationFactoryInitializationVisitor.__index AnimationFactoryInitializationVisitor)
(set AnimationFactoryInitializationVisitor.className "AnimationFactoryInitializationVisitor")
(set AnimationFactoryInitializationVisitor.javaClassName "org.allbinary.animation.image.AnimationFactoryInitializationVisitor")
(fn AnimationFactoryInitializationVisitor._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (if (= self.dx nil)
    (do
      (set self.dx 0)))
  (if (= self.dy nil)
    (do
      (set self.dy 0)))
  (if (= self.originalDx nil)
    (do
      (set self.originalDx 0)))
  (if (= self.originalDy nil)
    (do
      (set self.originalDy 0))))
(fn AnimationFactoryInitializationVisitor._jinit [self]
  (AnimationFactoryInitializationVisitor._init_fields self)
  self)
(fn AnimationFactoryInitializationVisitor.new []
  (AnimationFactoryInitializationVisitor._jinit (setmetatable {} AnimationFactoryInitializationVisitor)))
(fn AnimationFactoryInitializationVisitor.visit [self] nil)
(fn AnimationFactoryInitializationVisitor.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (: (stringBuffer:append (. (PositionStrings.getInstance) "DX_LABEL")) "appendfloat" (+ self.dx 0.0))
  (: (stringBuffer:append (. (PositionStrings.getInstance) "DY_LABEL")) "appendfloat" (+ self.dy 0.0))
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint self.width)
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint self.height)
  (tostring stringBuffer))
(do
  (set AnimationFactoryInitializationVisitor.__tostring (fn [self]
      (self:toString))))
AnimationFactoryInitializationVisitor

