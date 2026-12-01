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
;; package org.allbinary.game.input
(var InputFactory {})
(tset package.loaded "org.allbinary.game.input.InputFactory" InputFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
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
(set InputFactory.__index InputFactory)
(set InputFactory.className "InputFactory")
(set InputFactory.javaClassName "org.allbinary.game.input.InputFactory")
(fn InputFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.KEY_CODE_LABEL "KeyCode: ")
  (set self.DEVICE_ID_LABEL "DeviceId: ")
  (set self.MAX (: (SmallIntegerSingletonFactory.getInstance) "getMin"))
  (set self.inputIntegerArray (java_new_array nil self.MAX))
  (set self.NO_INPUT (Input.new 0 self.commonStrings.UNKNOWN)))
(fn InputFactory.getInstance []
  (if (rawequal InputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set InputFactory.instance_f (InputFactory.new))))
  InputFactory.instance_f)
(fn InputFactory._jinit [self]
  (InputFactory._init_fields self)
  (var size (or self.inputIntegerArray.n (length self.inputIntegerArray)))
  (for [index 0 (- size 1)]
    (tset self.inputIntegerArray (+ index 1) self.NO_INPUT))
  self)
(fn InputFactory.new [...]
  (var self (setmetatable {} InputFactory))
  (InputFactory._jinit self ...)
  self)
(fn InputFactory.add [self id input]
  (tset self.inputIntegerArray (+ id 1) input))
(fn InputFactory.getInstanceById [self id]
  (var id id)
  (if (< id 0)
    (do
      (set id (- id))))
  (if (> id (or self.inputIntegerArray.n (length self.inputIntegerArray)))
    (do
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Warning id: ") "appendint" id)) self self.commonStrings.GET_INSTANCE)
      self.NO_INPUT)
    (do
      (. self.inputIntegerArray (+ id 1)))))
(set InputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
InputFactory

