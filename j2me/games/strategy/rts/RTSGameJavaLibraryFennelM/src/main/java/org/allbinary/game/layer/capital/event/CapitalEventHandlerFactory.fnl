;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer.capital.event
(var CapitalEventHandlerFactory {})
(tset package.loaded "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory" CapitalEventHandlerFactory)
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
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var CapitalEventHandler (java_lazy "org.allbinary.game.layer.capital.event.CapitalEventHandler"))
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
(set CapitalEventHandlerFactory.__index CapitalEventHandlerFactory)
(set CapitalEventHandlerFactory.className "CapitalEventHandlerFactory")
(set CapitalEventHandlerFactory.javaClassName "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory")
(fn CapitalEventHandlerFactory._jinit [self]
  self)
(fn CapitalEventHandlerFactory.new []
  (CapitalEventHandlerFactory._jinit (setmetatable {} CapitalEventHandlerFactory)))
(fn CapitalEventHandlerFactory.getInstance [groupInterface]
  (var groupId (java_int (groupInterface:getGroupId)))
  (. CapitalEventHandlerFactory.capitalEventHandlerArray (+ groupId 1)))
(fn CapitalEventHandlerFactory.removeAll []
  (for [index (- (or CapitalEventHandlerFactory.capitalEventHandlerArray.n (length CapitalEventHandlerFactory.capitalEventHandlerArray)) 1) 0 (- 1)]
    (: (. CapitalEventHandlerFactory.capitalEventHandlerArray (+ index 1)) "removeAllListeners")))
(set CapitalEventHandlerFactory.capitalEventHandlerArray (java_new_array nil 10))
(do
  (for [index (- (or CapitalEventHandlerFactory.capitalEventHandlerArray.n (length CapitalEventHandlerFactory.capitalEventHandlerArray)) 1) 0 (- 1)]
    (tset CapitalEventHandlerFactory.capitalEventHandlerArray (+ index 1) (CapitalEventHandler.new))))
CapitalEventHandlerFactory

