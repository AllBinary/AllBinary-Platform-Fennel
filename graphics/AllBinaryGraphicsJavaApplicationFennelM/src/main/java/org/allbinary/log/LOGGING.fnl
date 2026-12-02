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
;; package org.allbinary.log
(var LOGGING {})
(tset package.loaded "org.allbinary.log.LOGGING" LOGGING)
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
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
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
(set LOGGING.__index LOGGING)
(set LOGGING.className "LOGGING")
(set LOGGING.javaClassName "org.allbinary.log.LOGGING")
(fn LOGGING._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn LOGGING._jinit [self value]
  (LOGGING._init_fields self)
  (set self.name_f value)
  (LOGGING.logging:add value)
  self)
(fn LOGGING.new [...]
  (var self (setmetatable {} LOGGING))
  (LOGGING._jinit self ...)
  self)
(fn LOGGING.contains [logType]
  (LOGGING.logging:contains (tostring logType)))
(fn LOGGING.toString [self]
  self.name_f)
(do
  (set LOGGING.__tostring (fn [self]
      (self:toString))))
(set LOGGING.logging (BasicArrayListD.new))
(set LOGGING.GRAPHICSPAINT (LOGGING.new "Graphics Paint"))
(set LOGGING.GRAPHICSCREATION (LOGGING.new "Graphics Creation"))
(set LOGGING.GRAPHICSDELETION (LOGGING.new "Graphics Deletion"))
(set LOGGING.LOADINGERROR (LOGGING.new "Loading Error"))
(set LOGGING.MENUEVENT (LOGGING.new "Menu Action Event"))
(set LOGGING.MOUSEEVENT (LOGGING.new "Mouse Action Event"))
(set LOGGING.KEYEVENT (LOGGING.new "Keyboard Action Event"))
(set LOGGING.ACTIONEVENT (LOGGING.new "Action Event"))
(set LOGGING.ADJUSTMENTEVENT (LOGGING.new "Adjustment Action Event"))
(set LOGGING.COMPONENTEVENT (LOGGING.new "Component Action Event"))
(set LOGGING.CONTAINEREVENT (LOGGING.new "Container Action Event"))
(set LOGGING.FOCUSEVENT (LOGGING.new "Focus Action Event"))
(set LOGGING.HIERARCHYEVENT (LOGGING.new "Hierarchy Action Event"))
(set LOGGING.INPUTEVENT (LOGGING.new "Input Action Event"))
(set LOGGING.INVOCATIONEVENT (LOGGING.new "Invocation Action Event"))
(set LOGGING.ITEMEVENT (LOGGING.new "Item Action Event"))
(set LOGGING.PAINTEVENT (LOGGING.new "Paint Action Event"))
(set LOGGING.TEXTEVENT (LOGGING.new "Text Action Event"))
(set LOGGING.WINDOWEVENT (LOGGING.new "Window Action Event"))
LOGGING

