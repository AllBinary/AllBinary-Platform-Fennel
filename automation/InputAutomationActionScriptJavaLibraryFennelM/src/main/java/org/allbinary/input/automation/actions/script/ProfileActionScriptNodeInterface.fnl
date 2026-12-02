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
;; package org.allbinary.input.automation.actions.script
(var ProfileActionScriptNodeInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface" ProfileActionScriptNodeInterface)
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
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var DomNodeInterface (require "org.allbinary.data.tree.dom.DomNodeInterface"))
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
(set ProfileActionScriptNodeInterface.__index ProfileActionScriptNodeInterface)
(set ProfileActionScriptNodeInterface.className "ProfileActionScriptNodeInterface")
(set ProfileActionScriptNodeInterface.javaClassName "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface")
(setmetatable ProfileActionScriptNodeInterface {"__index" DomNodeInterface})
(do
  (set ProfileActionScriptNodeInterface.java_interfaces (fn []
      [DomNodeInterface MutableTreeNode])))
(fn ProfileActionScriptNodeInterface.addCondition [self profileActionConditionInterface]
  (error "abstract method addCondition")
  (values))
(fn ProfileActionScriptNodeInterface.removeCondition [self profileActionConditionInterface]
  (error "abstract method removeCondition")
  (values))
ProfileActionScriptNodeInterface

