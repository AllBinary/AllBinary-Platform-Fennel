;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var GroupCommonFactory {})
(tset package.loaded "org.allbinary.game.identification.GroupCommonFactory" GroupCommonFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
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
(set GroupCommonFactory.__index GroupCommonFactory)
(set GroupCommonFactory.className "GroupCommonFactory")
(set GroupCommonFactory.javaClassName "org.allbinary.game.identification.GroupCommonFactory")
(fn GroupCommonFactory._init_fields [self]
  (set self.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 10))
  (set self.GROUP_NAME_LABEL "Group Name: ")
  (set self.ID_LABEL " Id: ")
  (set self.ADDING_LABEL "Adding: ")
  (set self.TO_LABEL " to: "))
(fn GroupCommonFactory._jinit [self]
  (GroupCommonFactory._init_fields self)
  self)
(fn GroupCommonFactory.new []
  (GroupCommonFactory._jinit (setmetatable {} GroupCommonFactory)))
(fn GroupCommonFactory.getInstance []
  (if (rawequal GroupCommonFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GroupCommonFactory.instance_f (GroupCommonFactory.new))))
  GroupCommonFactory.instance_f)
(set GroupCommonFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GroupCommonFactory

