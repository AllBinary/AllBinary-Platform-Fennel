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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicEventHandlerInterface (require "org.allbinary.logic.util.event.handler.BasicEventHandlerInterface"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set BasicEventHandler.__index BasicEventHandler)
(set BasicEventHandler.className "BasicEventHandler")
(set BasicEventHandler.javaClassName "org.allbinary.logic.util.event.handler.BasicEventHandler")
(set BasicEventHandler.java_implements " BasicEventHandlerInterface ")
(do
  (set BasicEventHandler.java_interfaces (fn []
      [BasicEventHandlerInterface])))
(fn BasicEventHandler._init_fields [self]
  (set self.lockObject {})
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.eventListenerInterfaceList_pBasicEventHandler nil)
    (do
      (set self.eventListenerInterfaceList_pBasicEventHandler nil))))
(fn BasicEventHandler._jinit [self]
  (BasicEventHandler._init_fields self)
  (set self.eventListenerInterfaceList_pBasicEventHandler (BasicArrayListD.new))
  self)
(fn BasicEventHandler.new [...]
  (var self (setmetatable {} BasicEventHandler))
  (BasicEventHandler._jinit self ...)
  self)
(fn BasicEventHandler.toString [self]
  (var stringBuffer (StringMaker.new))
  (var LISTENER " Listener: ")
  (stringBuffer:append "Total Listeners: ")
  (stringBuffer:appendint (self.eventListenerInterfaceList_pBasicEventHandler:size))
  (var eventListenerInterface nil)
  (var index 0)
  (while (< index (self.eventListenerInterfaceList_pBasicEventHandler:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (. self.eventListenerInterfaceList_pBasicEventHandler.objectArray (+ index 1)))
      (stringBuffer:append LISTENER)
      (stringBuffer:append (: (StringUtil.getInstance) "toString" eventListenerInterface))
      (values))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (var commonStrings (CommonStrings.getInstance))
            (self.logUtil:put commonStrings.EXCEPTION self commonStrings.TOSTRING e)))))
    (if (not try_ok)
      (do
        (error try_error 0)))
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set BasicEventHandler.__tostring (fn [self]
      (self:toString))))
(fn BasicEventHandler.removeAllListeners [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.eventListenerInterfaceList_pBasicEventHandler (BasicArrayListD.new))))
(fn BasicEventHandler.addListenerSingleThreaded [self eventListenerInterface]
  (if (not (pick-values 1 (self.eventListenerInterfaceList_pBasicEventHandler:contains eventListenerInterface)))
    (do
      (self.eventListenerInterfaceList_pBasicEventHandler:add eventListenerInterface))))
(fn BasicEventHandler.addListenerInterface [self eventListenerInterface]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (self.eventListenerInterfaceList_pBasicEventHandler:contains eventListenerInterface)))
      (do
        (self.eventListenerInterfaceList_pBasicEventHandler:add eventListenerInterface)))))
(fn BasicEventHandler.removeListenerSingleThreaded [self eventListenerInterface]
  (self.eventListenerInterfaceList_pBasicEventHandler:remove eventListenerInterface)
  (values))
(fn BasicEventHandler.removeListener [self eventListenerInterface]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.eventListenerInterfaceList_pBasicEventHandler:remove eventListenerInterface)))
(fn BasicEventHandler.fireEvent [self eventObject]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var index 0)
    (var eventListenerInterface nil)
    (while (< index (self.eventListenerInterfaceList_pBasicEventHandler:size))
      (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (. self.eventListenerInterfaceList_pBasicEventHandler.objectArray (+ index 1)))
      (self:process eventObject eventListenerInterface)
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self (. (EventStrings.getInstance) "FIRE_EVENT") e)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(fn BasicEventHandler.process [self eventObject eventListenerInterface]
  (eventListenerInterface:onEvent eventObject)
  (values))
(fn BasicEventHandler.getEventListenerInterfaceListP [self]
  self.eventListenerInterfaceList_pBasicEventHandler)
(set BasicEventHandler.PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization")
BasicEventHandler

