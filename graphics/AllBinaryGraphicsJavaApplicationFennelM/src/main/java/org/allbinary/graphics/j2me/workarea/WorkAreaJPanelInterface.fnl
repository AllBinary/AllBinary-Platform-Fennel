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
;; package org.allbinary.graphics.j2me.workarea
(var WorkAreaJPanelInterface {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface" WorkAreaJPanelInterface)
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
(var Document (java_lazy "org.w3c.dom.Document"))
(var KeyListener (java_lazy "java.awt.event.KeyListener"))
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
(set WorkAreaJPanelInterface.__index WorkAreaJPanelInterface)
(set WorkAreaJPanelInterface.className "WorkAreaJPanelInterface")
(set WorkAreaJPanelInterface.javaClassName "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface")
(setmetatable WorkAreaJPanelInterface {"__index" KeyListener})
(do
  (set WorkAreaJPanelInterface.java_interfaces (fn []
      [KeyListener])))
(fn WorkAreaJPanelInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn WorkAreaJPanelInterface.deselect [self]
  (error "abstract method deselect")
  (values))
(fn WorkAreaJPanelInterface.select [self]
  (error "abstract method select")
  (values))
(fn WorkAreaJPanelInterface.changeZoom [self factor]
  (error "abstract method changeZoom")
  (values))
(fn WorkAreaJPanelInterface.explodeAll [self]
  (error "abstract method explodeAll")
  (values))
(fn WorkAreaJPanelInterface.autoRotate [self increments totalAngle]
  (error "abstract method autoRotate")
  (values))
(fn WorkAreaJPanelInterface.autoExplode [self numberOfFrames explodeType]
  (error "abstract method autoExplode")
  (values))
(fn WorkAreaJPanelInterface.autoMirror [self]
  (error "abstract method autoMirror")
  (values))
(fn WorkAreaJPanelInterface.play [self]
  (error "abstract method play")
  (values))
(fn WorkAreaJPanelInterface.stop [self]
  (error "abstract method stop")
  (values))
(fn WorkAreaJPanelInterface.isPlaying [self]
  (error "abstract method isPlaying")
  (values))
(fn WorkAreaJPanelInterface.toDocument [self]
  (error "abstract method toDocument")
  (values))
WorkAreaJPanelInterface

