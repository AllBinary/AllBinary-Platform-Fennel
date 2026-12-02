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
;; package org.allbinary.input.motion.button
(var BaseTouchInput {})
(tset package.loaded "org.allbinary.input.motion.button.BaseTouchInput" BaseTouchInput)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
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
(set BaseTouchInput.__index BaseTouchInput)
(set BaseTouchInput.className "BaseTouchInput")
(set BaseTouchInput.javaClassName "org.allbinary.input.motion.button.BaseTouchInput")
(fn BaseTouchInput._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance)))
(fn BaseTouchInput._jinit [self]
  (BaseTouchInput._init_fields self)
  self)
(fn BaseTouchInput.new [...]
  (var self (setmetatable {} BaseTouchInput))
  (BaseTouchInput._jinit self ...)
  self)
(fn BaseTouchInput.getList [self]
  (self.basicArrayListUtil:getImmutableInstance))
(fn BaseTouchInput.toString [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(do
  (set BaseTouchInput.__tostring (fn [self]
      (self:toString))))
BaseTouchInput

