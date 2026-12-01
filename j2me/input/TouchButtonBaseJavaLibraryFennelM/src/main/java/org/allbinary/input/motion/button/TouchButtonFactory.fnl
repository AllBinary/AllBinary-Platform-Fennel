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
;; package org.allbinary.input.motion.button
(var TouchButtonFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonFactory" TouchButtonFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set TouchButtonFactory.__index TouchButtonFactory)
(set TouchButtonFactory.className "TouchButtonFactory")
(set TouchButtonFactory.javaClassName "org.allbinary.input.motion.button.TouchButtonFactory")
(fn TouchButtonFactory._init_fields [self]
  (set self.LIST (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (tset self "list" self.LIST)
  (set self.savedList self.LIST)
  (set self.saved false))
(fn TouchButtonFactory.getInstance []
  TouchButtonFactory.SINGLETON)
(fn TouchButtonFactory._jinit [self]
  (TouchButtonFactory._init_fields self)
  self)
(fn TouchButtonFactory.new [...]
  (var self (setmetatable {} TouchButtonFactory))
  (TouchButtonFactory._jinit self ...)
  self)
(fn TouchButtonFactory.defaultList [self]
  (tset self "list" self.LIST)
  (self:toggle false self.LIST)
  (values))
(fn TouchButtonFactory.toggle [self save list_jf]
  (if (not (rawequal list_jf (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
    (do
      (set self.savedList list_jf)
      (if (not self.saved)
        (do
          (tset self "list" self.savedList))))
    (do
      (if save
        (do
          (if (not self.saved)
            (do
              (set self.saved true)
              (set self.savedList (. self "list"))
              (tset self "list" self.LIST))))
        (do
          (tset self "list" self.savedList)
          (set self.saved false))))))
(fn TouchButtonFactory.setList [self list_jf]
  (if (rawequal list_jf nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Null List") 0)))
  (tset self "list" list_jf))
(fn TouchButtonFactory.getList [self]
  (. self "list"))
(set TouchButtonFactory.SINGLETON (TouchButtonFactory.new))
TouchButtonFactory

