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
(var EventListener (java_lazy "java.util.EventListener"))
(var EventListenerList (java_lazy "javax.swing.event.EventListenerList"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventListener (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener"))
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
  (do
    (if (= MyCanvasEventService.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (MyCanvasEventService.listenerList:add (pick-values 1 ((. (require "allbinary_java") "get_class") listener)) listener)))
(fn MyCanvasEventService.removeListener [listener]
  (do
    (if (= MyCanvasEventService.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (MyCanvasEventService.listenerList:remove (pick-values 1 ((. (require "allbinary_java") "get_class") listener)) listener)))
(fn MyCanvasEventService.fire [evt]
  (do
    (if (= MyCanvasEventService.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var listeners (MyCanvasEventService.listenerList:getListenerList))
    (for [i 0 (- (or listeners.n (length listeners)) 1) 2]
      (if (rawequal (. listeners (+ i 1)) ((. (require "allbinary_java") "get_class") (. listeners (+ (+ i 1) 1))))
        (do
          (if (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.DELETE) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.DELETE) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "delete" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.DUPLICATE) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.DUPLICATE) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "duplicate" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.SELECT) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.SELECT) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "select" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.ROTATE) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.ROTATE) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "rotate" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.EXPLODE) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.EXPLODE) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "explode" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.AUTOEXPLODE) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.AUTOEXPLODE) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "autoExplode" evt)) (rawequal (or (or (and (< (evt:getCommand) MyCanvasEventService.CENTER) (- 1)) (and (> (evt:getCommand) MyCanvasEventService.CENTER) 1)) 0) 0)
            (do
              (: (. listeners (+ (+ i 1) 1)) "center" evt))))))))
(set MyCanvasEventService.CLASS_LOCK_OBJECT (SynchObject.new))
(set MyCanvasEventService.listenerList (EventListenerList.new))
(set MyCanvasEventService.DELETE "delete")
(set MyCanvasEventService.DUPLICATE "duplicate")
(set MyCanvasEventService.SELECT "select")
(set MyCanvasEventService.ROTATE "rotate")
(set MyCanvasEventService.EXPLODE "explode")
(set MyCanvasEventService.AUTOEXPLODE "autoExplode")
(set MyCanvasEventService.CENTER "center")
MyCanvasEventService

