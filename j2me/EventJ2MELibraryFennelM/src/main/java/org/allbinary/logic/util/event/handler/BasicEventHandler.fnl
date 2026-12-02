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
(var BasicEventHandler {})
(tset package.loaded "org.allbinary.logic.util.event.handler.BasicEventHandler" BasicEventHandler)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var BasicEventHandlerInterface (require "org.allbinary.logic.util.event.handler.BasicEventHandlerInterface"))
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
(set BasicEventHandler.__index BasicEventHandler)
(set BasicEventHandler.className "BasicEventHandler")
(set BasicEventHandler.javaClassName "org.allbinary.logic.util.event.handler.BasicEventHandler")
(set BasicEventHandler.java_implements " BasicEventHandlerInterface ")
(do
  (set BasicEventHandler.java_interfaces (fn []
      [BasicEventHandlerInterface])))
(fn BasicEventHandler._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.eventStrings (EventStrings.getInstance))
  (if (= self.eventListenerInterfaceList nil)
    (do
      (set self.eventListenerInterfaceList nil))))
(fn BasicEventHandler._jinit [self]
  (BasicEventHandler._init_fields self)
  (set self.eventListenerInterfaceList (BasicArrayListD.new))
  self)
(fn BasicEventHandler.new [...]
  (var self (setmetatable {} BasicEventHandler))
  (BasicEventHandler._jinit self ...)
  self)
(fn BasicEventHandler.removeAllListeners [self]
  (set self.eventListenerInterfaceList (BasicArrayListD.new)))
(fn BasicEventHandler.addListeners [self vector]
  (var eventListenerInterface nil)
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (set eventListenerInterface (vector:get index))
    (self:addListenerInterface eventListenerInterface)))
(fn BasicEventHandler.removeListeners [self vector]
  (var eventListenerInterface nil)
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (set eventListenerInterface (vector:get index))
    (self:removeListener eventListenerInterface)))
(fn BasicEventHandler.addListenerSingleThreaded [self eventListenerInterface]
  (if (not (pick-values 1 (self.eventListenerInterfaceList:contains eventListenerInterface)))
    (do
      (self.eventListenerInterfaceList:add eventListenerInterface))))
(fn BasicEventHandler.addListenerInterface [self eventListenerInterface]
  (if (not (pick-values 1 (self.eventListenerInterfaceList:contains eventListenerInterface)))
    (do
      (self.eventListenerInterfaceList:add eventListenerInterface))))
(fn BasicEventHandler.removeListenerSingleThreaded [self eventListenerInterface]
  (self.eventListenerInterfaceList:remove eventListenerInterface)
  (values))
(fn BasicEventHandler.removeListener [self eventListenerInterface]
  (self.eventListenerInterfaceList:remove eventListenerInterface)
  (values))
(fn BasicEventHandler.fireEvent [self eventObject]
  (var eventListenerInterface nil)
  (var index 0)
  (while (< index (self.eventListenerInterfaceList:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (self.eventListenerInterfaceList:get index))
      (self:process eventObject eventListenerInterface)
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.eventStrings.FIRE_EVENT e)))
    (set index (+ index 1))))
(fn BasicEventHandler.process [self eventObject eventListenerInterface]
  (eventListenerInterface:onEvent eventObject)
  (values))
(fn BasicEventHandler.getEventListenerInterfaceListP [self]
  self.eventListenerInterfaceList)
(fn BasicEventHandler.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.eventStrings.TOTAL_LISTENERS)
  (stringBuffer:appendint (self.eventListenerInterfaceList:size))
  (var eventListenerInterface nil)
  (var index 0)
  (while (< index (self.eventListenerInterfaceList:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (self.eventListenerInterfaceList:get index))
      (stringBuffer:append self.eventStrings.LISTENER_LABEL)
      (stringBuffer:append (tostring eventListenerInterface))
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.TOSTRING e)))
    (set index (+ index 1)))
  (tostring stringBuffer))
(do
  (set BasicEventHandler.__tostring (fn [self]
      (self:toString))))
BasicEventHandler

