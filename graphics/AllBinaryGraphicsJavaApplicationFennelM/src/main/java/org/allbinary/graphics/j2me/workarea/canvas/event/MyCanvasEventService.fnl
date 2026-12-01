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
(var MyCanvasEventService {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService" MyCanvasEventService)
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
(var EventListener (java_lazy "java.util.EventListener"))
(var EventListenerList (java_lazy "javax.swing.event.EventListenerList"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventListener (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener"))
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
(set MyCanvasEventService.__index MyCanvasEventService)
(set MyCanvasEventService.className "MyCanvasEventService")
(set MyCanvasEventService.javaClassName "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService")
(fn MyCanvasEventService._jinit [self]
  self)
(fn MyCanvasEventService.new [...]
  (var self (setmetatable {} MyCanvasEventService))
  (MyCanvasEventService._jinit self ...)
  self)
(fn MyCanvasEventService.addListener [listener]
  (MyCanvasEventService.listenerList:add (pick-values 1 (getmetatable listener)) listener)
  (values))
(fn MyCanvasEventService.removeListener [listener]
  (MyCanvasEventService.listenerList:remove (pick-values 1 (getmetatable listener)) listener)
  (values))
(fn MyCanvasEventService.fire [evt]
  (var listeners (MyCanvasEventService.listenerList:getListenerList))
  (for [i 0 (- (or listeners.n (length listeners)) 1) 2]
    (if (rawequal (. listeners (+ i 1)) (getmetatable (. listeners (+ (+ i 1) 1))))
      (do
        (if (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.DELETE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "delete" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.DUPLICATE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "duplicate" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.SELECT) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "select" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.ROTATE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "rotate" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.EXPLODE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "explode" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.AUTOEXPLODE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "autoExplode" evt)) (rawequal (: (evt:getCommand) "compareTo" MyCanvasEventService.CENTER) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "center" evt)))))))
(set MyCanvasEventService.listenerList (EventListenerList.new))
(set MyCanvasEventService.DELETE "delete")
(set MyCanvasEventService.DUPLICATE "duplicate")
(set MyCanvasEventService.SELECT "select")
(set MyCanvasEventService.ROTATE "rotate")
(set MyCanvasEventService.EXPLODE "explode")
(set MyCanvasEventService.AUTOEXPLODE "autoExplode")
(set MyCanvasEventService.CENTER "center")
MyCanvasEventService

