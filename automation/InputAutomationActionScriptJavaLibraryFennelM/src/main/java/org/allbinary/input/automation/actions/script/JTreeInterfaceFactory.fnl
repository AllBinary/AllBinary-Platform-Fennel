;; 
;; To change this license header, choose License Headers in Project Properties.
;; To change this template file, choose Tools | Templates
;; and open the template in the editor.
;; Generated Code Do Not Modify
;; package org.allbinary.input.automation.actions.script
(var JTreeInterfaceFactory {})
(tset package.loaded "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory" JTreeInterfaceFactory)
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
(var JTreeInterface (java_lazy "org.allbinary.input.automation.actions.script.JTreeInterface"))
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
(set JTreeInterfaceFactory.__index JTreeInterfaceFactory)
(set JTreeInterfaceFactory.className "JTreeInterfaceFactory")
(set JTreeInterfaceFactory.javaClassName "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory")
(fn JTreeInterfaceFactory._init_fields [self]
  (if (= self.jTreeInterface nil)
    (do
      (set self.jTreeInterface nil))))
(fn JTreeInterfaceFactory._jinit [self]
  (JTreeInterfaceFactory._init_fields self)
  self)
(fn JTreeInterfaceFactory.new []
  (JTreeInterfaceFactory._jinit (setmetatable {} JTreeInterfaceFactory)))
(fn JTreeInterfaceFactory.getInstance []
  JTreeInterfaceFactory.instance_f)
(tset JTreeInterfaceFactory "set" (fn [self jTreeInterface]
  (set self.jTreeInterface jTreeInterface)))
(fn JTreeInterfaceFactory.getJTreeInterface [self]
  self.jTreeInterface)
(set JTreeInterfaceFactory.instance_f (JTreeInterfaceFactory.new))
JTreeInterfaceFactory

