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
(var MyGraphicItemEventListener {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener" MyGraphicItemEventListener)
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
(var MyGraphicItemEvent (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"))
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
(set MyGraphicItemEventListener.__index MyGraphicItemEventListener)
(set MyGraphicItemEventListener.className "MyGraphicItemEventListener")
(set MyGraphicItemEventListener.javaClassName "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener")
(fn MyGraphicItemEventListener.delete [self evt]
  (error "abstract method delete")
  (values))
(fn MyGraphicItemEventListener.duplicate [self evt]
  (error "abstract method duplicate")
  (values))
(fn MyGraphicItemEventListener.rotate [self evt]
  (error "abstract method rotate")
  (values))
(fn MyGraphicItemEventListener.highlight [self evt]
  (error "abstract method highlight")
  (values))
(fn MyGraphicItemEventListener.deselect [self evt]
  (error "abstract method deselect")
  (values))
MyGraphicItemEventListener

