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
;; package org.allbinary.graphics.j2me.workarea.tools.event
(var MyGraphicItemEventService {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService" MyGraphicItemEventService)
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
(var MyGraphicItemEvent (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"))
(var MyGraphicItemEventListener (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener"))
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
(set MyGraphicItemEventService.__index MyGraphicItemEventService)
(set MyGraphicItemEventService.className "MyGraphicItemEventService")
(set MyGraphicItemEventService.javaClassName "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService")
(fn MyGraphicItemEventService._jinit [self]
  self)
(fn MyGraphicItemEventService.new [...]
  (var self (setmetatable {} MyGraphicItemEventService))
  (MyGraphicItemEventService._jinit self ...)
  self)
(fn MyGraphicItemEventService.addListener [listener]
  (MyGraphicItemEventService.listenerList:add (pick-values 1 (getmetatable listener)) listener)
  (values))
(fn MyGraphicItemEventService.removeListener [listener]
  (MyGraphicItemEventService.listenerList:remove (pick-values 1 (getmetatable listener)) listener)
  (values))
(fn MyGraphicItemEventService.fire [evt]
  (var listeners (MyGraphicItemEventService.listenerList:getListenerList))
  (for [i 0 (- (or listeners.n (length listeners)) 1) 2]
    (if (rawequal (. listeners (+ i 1)) (getmetatable (. listeners (+ (+ i 1) 1))))
      (do
        (if (rawequal (: (evt:getCommand) "compareTo" MyGraphicItemEventService.SELECT) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "highlight" evt)) (rawequal (: (evt:getCommand) "compareTo" MyGraphicItemEventService.DESELECT) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "deselect" evt)) (rawequal (: (evt:getCommand) "compareTo" MyGraphicItemEventService.DELETE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "delete" evt)) (rawequal (: (evt:getCommand) "compareTo" MyGraphicItemEventService.DUPLICATE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "duplicate" evt)) (rawequal (: (evt:getCommand) "compareTo" MyGraphicItemEventService.ROTATE) 0)
          (do
            (: (. listeners (+ (+ i 1) 1)) "rotate" evt)))))))
(set MyGraphicItemEventService.listenerList (EventListenerList.new))
(set MyGraphicItemEventService.DELETE "delete")
(set MyGraphicItemEventService.DESELECT "deselect")
(set MyGraphicItemEventService.SELECT "select")
(set MyGraphicItemEventService.DUPLICATE "duplicate")
(set MyGraphicItemEventService.ROTATE "rotate")
MyGraphicItemEventService

