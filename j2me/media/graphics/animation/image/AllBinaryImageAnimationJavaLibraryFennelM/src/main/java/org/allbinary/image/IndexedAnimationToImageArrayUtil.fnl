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
(var IndexedAnimationToImageArrayUtil {})
(tset package.loaded "org.allbinary.image.IndexedAnimationToImageArrayUtil" IndexedAnimationToImageArrayUtil)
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
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var AnimationFrameToImageUtil (java_lazy "org.allbinary.image.AnimationFrameToImageUtil"))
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
(set IndexedAnimationToImageArrayUtil.__index IndexedAnimationToImageArrayUtil)
(set IndexedAnimationToImageArrayUtil.className "IndexedAnimationToImageArrayUtil")
(set IndexedAnimationToImageArrayUtil.javaClassName "org.allbinary.image.IndexedAnimationToImageArrayUtil")
(fn IndexedAnimationToImageArrayUtil._jinit [self]
  self)
(fn IndexedAnimationToImageArrayUtil.new []
  (IndexedAnimationToImageArrayUtil._jinit (setmetatable {} IndexedAnimationToImageArrayUtil)))
(fn IndexedAnimationToImageArrayUtil.getInstance [width height sequentialAnimationInterface]
  (var size (sequentialAnimationInterface:getAnimationSize))
  (var imageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (sequentialAnimationInterface:setFrame index)
    (tset imageArray (+ index 1) (: (AnimationFrameToImageUtil.getInstance) "getInstanceWH" width height sequentialAnimationInterface)))
  imageArray)
IndexedAnimationToImageArrayUtil

