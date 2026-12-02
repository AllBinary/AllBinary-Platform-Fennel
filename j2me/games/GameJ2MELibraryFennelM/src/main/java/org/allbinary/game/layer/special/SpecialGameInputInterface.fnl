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
;; package org.allbinary.game.layer.special
(var SpecialGameInputInterface {})
(tset package.loaded "org.allbinary.game.layer.special.SpecialGameInputInterface" SpecialGameInputInterface)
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
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var PaintableInterface (require "org.allbinary.graphics.paint.PaintableInterface"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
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
(set SpecialGameInputInterface.__index SpecialGameInputInterface)
(set SpecialGameInputInterface.className "SpecialGameInputInterface")
(set SpecialGameInputInterface.javaClassName "org.allbinary.game.layer.special.SpecialGameInputInterface")
(setmetatable SpecialGameInputInterface {"__index" PaintableInterface})
(do
  (set SpecialGameInputInterface.java_interfaces (fn []
      [PaintableInterface])))
(fn SpecialGameInputInterface.up [self]
  (error "abstract method up")
  (values))
(fn SpecialGameInputInterface.down [self]
  (error "abstract method down")
  (values))
(fn SpecialGameInputInterface.right [self]
  (error "abstract method right")
  (values))
(fn SpecialGameInputInterface.left [self]
  (error "abstract method left")
  (values))
(fn SpecialGameInputInterface.strafeLeft [self]
  (error "abstract method strafeLeft")
  (values))
(fn SpecialGameInputInterface.strafeRight [self]
  (error "abstract method strafeRight")
  (values))
(fn SpecialGameInputInterface.fire [self layerManager gameKeyEvent]
  (error "abstract method fire")
  (values))
(fn SpecialGameInputInterface.special1 [self layerManager gameKeyEvent]
  (error "abstract method special1")
  (values))
(fn SpecialGameInputInterface.special2 [self layerManager gameKeyEvent]
  (error "abstract method special2")
  (values))
(fn SpecialGameInputInterface.special3 [self layerManager gameKeyEvent]
  (error "abstract method special3")
  (values))
(fn SpecialGameInputInterface.special4 [self layerManager gameKeyEvent]
  (error "abstract method special4")
  (values))
(fn SpecialGameInputInterface.special5 [self layerManager gameKeyEvent]
  (error "abstract method special5")
  (values))
SpecialGameInputInterface

