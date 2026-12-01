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
;; package org.allbinary.input.automation.module
(var DefaultListModelHelper {})
(tset package.loaded "org.allbinary.input.automation.module.DefaultListModelHelper" DefaultListModelHelper)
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
(var DefaultListModel (java_lazy "javax.swing.DefaultListModel"))
(var ListModel (java_lazy "javax.swing.ListModel"))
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
(set DefaultListModelHelper.__index DefaultListModelHelper)
(set DefaultListModelHelper.className "DefaultListModelHelper")
(set DefaultListModelHelper.javaClassName "org.allbinary.input.automation.module.DefaultListModelHelper")
(fn DefaultListModelHelper._init_fields [self]
  (if (= self.defaultListModel nil)
    (do
      (set self.defaultListModel nil)))
  (if (= self.vector nil)
    (do
      (set self.vector nil))))
(fn DefaultListModelHelper._jinit [self]
  (DefaultListModelHelper._init_fields self)
  (set self.vector (BasicArrayListD.new))
  (set self.defaultListModel (DefaultListModel.new))
  self)
(fn DefaultListModelHelper.new [...]
  (var self (setmetatable {} DefaultListModelHelper))
  (DefaultListModelHelper._jinit self ...)
  self)
(fn DefaultListModelHelper.initDefaultModelList [self]
  (set self.defaultListModel (DefaultListModel.new))
  (var size (self.vector:size))
  (for [index 0 (- size 1)]
    (var moduleName (self.vector:get index))
    (self.defaultListModel:addElement moduleName)))
(fn DefaultListModelHelper.getListModel [self]
  self.defaultListModel)
(fn DefaultListModelHelper.add [self string_]
  (self.vector:add string_)
  (values))
(fn DefaultListModelHelper.remove [self string_]
  (self.vector:remove string_)
  (values))
DefaultListModelHelper

