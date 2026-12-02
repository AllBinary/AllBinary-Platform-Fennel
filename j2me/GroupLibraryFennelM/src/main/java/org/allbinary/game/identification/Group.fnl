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
(var Group {})
(tset package.loaded "org.allbinary.game.identification.Group" Group)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GroupInterface (require "org.allbinary.game.identification.GroupInterface"))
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
(set Group.__index Group)
(set Group.className "Group")
(set Group.javaClassName "org.allbinary.game.identification.Group")
(set Group.java_implements " GroupInterface ")
(do
  (set Group.java_interfaces (fn []
      [GroupInterface])))
(fn Group._init_fields [self]
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (= self.teamId nil)
    (do
      (set self.teamId 0)))
  (set self.string_ (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn Group._jinit [self teamName teamId]
  (Group._init_fields self)
  (set self.teamId teamId)
  (self:setName teamName)
  self)
(fn Group.new [...]
  (var self (setmetatable {} Group))
  (Group._jinit self ...)
  self)
(fn Group.getGroupName [self]
  self.name_f)
(fn Group.setName [self name]
  (set self.name_f name)
  (var groupCommonFactory (GroupCommonFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append groupCommonFactory.GROUP_NAME_LABEL)
  (stringBuffer:append self.name_f)
  (stringBuffer:append groupCommonFactory.ID_LABEL)
  (stringBuffer:appendshort self.teamId)
  (set self.string_ (tostring stringBuffer)))
(fn Group.getGroupId [self]
  self.teamId)
(fn Group.toString [self]
  self.string_)
(do
  (set Group.__tostring (fn [self]
      (self:toString))))
Group

