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
(var BasicGroupFactory {})
(tset package.loaded "org.allbinary.game.identification.BasicGroupFactory" BasicGroupFactory)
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
(var Group (java_lazy "org.allbinary.game.identification.Group"))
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
(set BasicGroupFactory.__index BasicGroupFactory)
(set BasicGroupFactory.className "BasicGroupFactory")
(set BasicGroupFactory.javaClassName "org.allbinary.game.identification.BasicGroupFactory")
(fn BasicGroupFactory._init_fields [self]
  (set self.NAME "GROUP_NAME")
  (set self.NO_SUCH_GROUP "No Such Group: ")
  (set self.GOOD (Group.new "Good Guys" 0))
  (set self.ENEMY (Group.new "Bad Guys" 1))
  (set self.ENEMY_ON_LEVEL (Group.new "Bad Guys on Level" 2))
  (set self.NONE (Group.new "Not On A Team" 3))
  (set self.GOOD_ARRAY [self.GOOD])
  (set self.ENEMY_ARRAY [self.ENEMY])
  (set self.ENEMY_ON_LEVEL_ARRAY [self.ENEMY self.ENEMY_ON_LEVEL])
  (set self.NONE_ARRAY [self.NONE]))
(fn BasicGroupFactory._jinit [self]
  (BasicGroupFactory._init_fields self)
  self)
(fn BasicGroupFactory.new []
  (BasicGroupFactory._jinit (setmetatable {} BasicGroupFactory)))
(fn BasicGroupFactory.getInstance []
  (if (rawequal BasicGroupFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set BasicGroupFactory.instance_f (BasicGroupFactory.new))))
  BasicGroupFactory.instance_f)
(set BasicGroupFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
BasicGroupFactory

