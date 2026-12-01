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
;; package org.allbinary.logic.util.event.handler
(var BasicEventHandlerInterface {})
(tset package.loaded "org.allbinary.logic.util.event.handler.BasicEventHandlerInterface" BasicEventHandlerInterface)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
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
(set BasicEventHandlerInterface.__index BasicEventHandlerInterface)
(set BasicEventHandlerInterface.className "BasicEventHandlerInterface")
(set BasicEventHandlerInterface.javaClassName "org.allbinary.logic.util.event.handler.BasicEventHandlerInterface")
(fn BasicEventHandlerInterface.addListenerInterface [self eventListenerInterface]
  (error "abstract method addListenerInterface")
  (values))
(fn BasicEventHandlerInterface.addListeners [self basicArrayList]
  (error "abstract method addListeners")
  (values))
(fn BasicEventHandlerInterface.fireEvent [self eventObject]
  (error "abstract method fireEvent")
  (values))
(fn BasicEventHandlerInterface.removeAllListeners [self]
  (error "abstract method removeAllListeners")
  (values))
(fn BasicEventHandlerInterface.removeListener [self eventListenerInterface]
  (error "abstract method removeListener")
  (values))
BasicEventHandlerInterface

