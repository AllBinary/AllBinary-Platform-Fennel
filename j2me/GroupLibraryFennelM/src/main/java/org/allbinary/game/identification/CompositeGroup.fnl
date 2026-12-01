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
;; package org.allbinary.game.identification
(var CompositeGroup {})
(tset package.loaded "org.allbinary.game.identification.CompositeGroup" CompositeGroup)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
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
(set CompositeGroup.__index CompositeGroup)
(set CompositeGroup.className "CompositeGroup")
(set CompositeGroup.javaClassName "org.allbinary.game.identification.CompositeGroup")
(fn CompositeGroup._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.groupInterface nil)
    (do
      (set self.groupInterface nil)))
  (tset self "list" (BasicArrayListD.new)))
(fn CompositeGroup._jinit [self groupInterface]
  (CompositeGroup._init_fields self)
  (set self.groupInterface groupInterface)
  self)
(fn CompositeGroup.new [...]
  (var self (setmetatable {} CompositeGroup))
  (CompositeGroup._jinit self ...)
  self)
(fn CompositeGroup.clear [self]
  (: (. self "list") "clear")
  (values))
(fn CompositeGroup.add [self groupInterface]
  (var commonStrings (CommonStrings.getInstance))
  (var groupCommonFactory (GroupCommonFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append groupCommonFactory.ADDING_LABEL)
  (stringBuffer:append (tostring groupInterface))
  (stringBuffer:append groupCommonFactory.TO_LABEL)
  (stringBuffer:append (: (StringUtil.getInstance) "toString" self.groupInterface))
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.ADD)
  (: (. self "list") "add" groupInterface)
  (values))
(fn CompositeGroup.isInGroup [self groupInterface]
  (if (: (. self "list") "contains" groupInterface)
    (do
      true)
    (do
      false)))
(fn CompositeGroup.getGroup [self]
  self.groupInterface)
CompositeGroup

