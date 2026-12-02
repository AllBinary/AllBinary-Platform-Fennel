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
;; package org.allbinary.game.combat.destroy.event
(var DestroyEventFactory {})
(tset package.loaded "org.allbinary.game.combat.destroy.event.DestroyEventFactory" DestroyEventFactory)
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
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var AllBinaryEventObjectFactoryInterface (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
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
(set DestroyEventFactory.__index DestroyEventFactory)
(set DestroyEventFactory.className "DestroyEventFactory")
(set DestroyEventFactory.javaClassName "org.allbinary.game.combat.destroy.event.DestroyEventFactory")
(set DestroyEventFactory.java_implements " AllBinaryEventObjectFactoryInterface ")
(do
  (set DestroyEventFactory.java_interfaces (fn []
      [AllBinaryEventObjectFactoryInterface])))
(fn DestroyEventFactory._init_fields [self]
  (if (= self.combatGameCanvas nil)
    (do
      (set self.combatGameCanvas nil))))
(fn DestroyEventFactory._jinit [self combatGameCanvas]
  (DestroyEventFactory._init_fields self)
  (set self.combatGameCanvas combatGameCanvas)
  self)
(fn DestroyEventFactory.new [...]
  (var self (setmetatable {} DestroyEventFactory))
  (DestroyEventFactory._jinit self ...)
  self)
(fn DestroyEventFactory.getInstance [self]
  (DestroyedEvent.new self.combatGameCanvas))
DestroyEventFactory

