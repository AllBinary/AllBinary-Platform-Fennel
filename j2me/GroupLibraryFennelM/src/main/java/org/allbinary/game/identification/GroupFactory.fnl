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
(var GroupFactory {})
(tset package.loaded "org.allbinary.game.identification.GroupFactory" GroupFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set GroupFactory.__index GroupFactory)
(set GroupFactory.className "GroupFactory")
(set GroupFactory.javaClassName "org.allbinary.game.identification.GroupFactory")
(fn GroupFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NULL_GROUP_ARRAY (java_new_array nil 0))
  (tset self "list" (BasicArrayListD.new))
  (set self.index 0))
(fn GroupFactory._jinit [self]
  (GroupFactory._init_fields self)
  self)
(fn GroupFactory.new []
  (GroupFactory._jinit (setmetatable {} GroupFactory)))
(fn GroupFactory.getInstance []
  GroupFactory.instance_f)
(fn GroupFactory.getNextGroup [self]
  (var group (. (. (. self "list") "objectArray") (+ self.index 1)))
  (set self.index (+ self.index 1))
  group)
(fn GroupFactory.getNextGroupByName [self name]
  (var group (self:getNextGroup))
  (group:setName name)
  group)
(fn GroupFactory.init [self groups nameArray]
  (var stringMaker (StringMaker.new))
  (var stringUtil (StringUtil.getInstance))
  (var TEAM "Team ")
  (: (. self "list") "clear")
  (set self.index 0)
  (var size (: (. self "list") "size"))
  (var name nil)
  (while (< size groups)
    (set name stringUtil.EMPTY_STRING)
    (if (< size (or nameArray.n (length nameArray)))
      (do
        (set name (. nameArray (+ size 1))))
      (do
        (stringMaker:delete 0 (: stringMaker "length"))
        (set name (tostring (: (stringMaker:append TEAM) "appendint" size)))))
    (: (. self "list") "add" (Group.new name (+ size 3)))
    (set size (+ size 1))))
(set GroupFactory.instance_f (GroupFactory.new))
GroupFactory

