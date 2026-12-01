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
;; package org.allbinary.game.displayable
(var GameLevelDisplayChangeEventListenersFactory {})
(tset package.loaded "org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory" GameLevelDisplayChangeEventListenersFactory)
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
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var BasicEventHandler (java_lazy "org.allbinary.logic.util.event.handler.BasicEventHandler"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set GameLevelDisplayChangeEventListenersFactory.__index GameLevelDisplayChangeEventListenersFactory)
(set GameLevelDisplayChangeEventListenersFactory.className "GameLevelDisplayChangeEventListenersFactory")
(set GameLevelDisplayChangeEventListenersFactory.javaClassName "org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory")
(fn GameLevelDisplayChangeEventListenersFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn GameLevelDisplayChangeEventListenersFactory._jinit [self]
  (GameLevelDisplayChangeEventListenersFactory._init_fields self)
  self)
(fn GameLevelDisplayChangeEventListenersFactory.new []
  (GameLevelDisplayChangeEventListenersFactory._jinit (setmetatable {} GameLevelDisplayChangeEventListenersFactory)))
(fn GameLevelDisplayChangeEventListenersFactory.getInstance []
  GameLevelDisplayChangeEventListenersFactory.instance_f)
(fn GameLevelDisplayChangeEventListenersFactory.add [self displayChangeEventListener]
  (: (. self "list") "add" displayChangeEventListener)
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" displayChangeEventListener)
  (values))
(fn GameLevelDisplayChangeEventListenersFactory.clear [self]
  (var displayChangeEventHandler (DisplayChangeEventHandler.getInstance))
  (var displayChangeEventListener nil)
  (do
    (var index (: (. self "list") "size"))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set displayChangeEventListener (. (. (. self "list") "objectArray") (+ index 1)))
      (displayChangeEventHandler:removeListener displayChangeEventListener)))
  (: (. self "list") "clear")
  (values))
(set GameLevelDisplayChangeEventListenersFactory.instance_f (GameLevelDisplayChangeEventListenersFactory.new))
GameLevelDisplayChangeEventListenersFactory

