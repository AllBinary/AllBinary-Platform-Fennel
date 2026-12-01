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
;; package org.allbinary.graphics.j2me.workarea.canvas.event
(var MyCanvasEventListener {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener" MyCanvasEventListener)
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
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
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
(set MyCanvasEventListener.__index MyCanvasEventListener)
(set MyCanvasEventListener.className "MyCanvasEventListener")
(set MyCanvasEventListener.javaClassName "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener")
(fn MyCanvasEventListener.delete [self evt]
  (error "abstract method delete")
  (values))
(fn MyCanvasEventListener.duplicate [self evt]
  (error "abstract method duplicate")
  (values))
(fn MyCanvasEventListener.select [self evt]
  (error "abstract method select")
  (values))
(fn MyCanvasEventListener.rotate [self evt]
  (error "abstract method rotate")
  (values))
(fn MyCanvasEventListener.explode [self evt]
  (error "abstract method explode")
  (values))
(fn MyCanvasEventListener.autoExplode [self evt]
  (error "abstract method autoExplode")
  (values))
(fn MyCanvasEventListener.center [self evt]
  (error "abstract method center")
  (values))
MyCanvasEventListener

