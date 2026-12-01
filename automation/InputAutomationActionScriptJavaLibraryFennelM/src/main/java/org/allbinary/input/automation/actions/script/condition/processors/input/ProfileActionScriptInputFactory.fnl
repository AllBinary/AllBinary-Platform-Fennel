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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var ProfileActionScriptInputFactory {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory" ProfileActionScriptInputFactory)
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
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var KeyboardActionScriptInput (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput"))
(var KeyboardActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData"))
(var MouseActionScriptInput (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput"))
(var MouseActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData"))
(var ProfileActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface"))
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
(set ProfileActionScriptInputFactory.__index ProfileActionScriptInputFactory)
(set ProfileActionScriptInputFactory.className "ProfileActionScriptInputFactory")
(set ProfileActionScriptInputFactory.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory")
(fn ProfileActionScriptInputFactory._jinit [self]
  self)
(fn ProfileActionScriptInputFactory.new [...]
  (var self (setmetatable {} ProfileActionScriptInputFactory))
  (ProfileActionScriptInputFactory._jinit self ...)
  self)
(fn ProfileActionScriptInputFactory.getInstance [node]
  (var profileActionScriptInputInterface nil)
  (if (not (rawequal (DomSearchHelper.getNodeNoThrow KeyboardActionScriptInputData.NAME (node:getChildNodes)) nil))
    (do
      (set profileActionScriptInputInterface (KeyboardActionScriptInput.new node))) (not (rawequal (DomSearchHelper.getNodeNoThrow MouseActionScriptInputData.NAME (node:getChildNodes)) nil))
    (do
      (set profileActionScriptInputInterface (MouseActionScriptInput.new node)))
    (do
      (error ((. (require "java.lang.Exception") "new") "No Such ActionScript Input") 0)))
  profileActionScriptInputInterface)
ProfileActionScriptInputFactory

