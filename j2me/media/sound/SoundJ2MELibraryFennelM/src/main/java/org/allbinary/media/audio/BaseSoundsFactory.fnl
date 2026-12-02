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
;; package org.allbinary.media.audio
(var BaseSoundsFactory {})
(tset package.loaded "org.allbinary.media.audio.BaseSoundsFactory" BaseSoundsFactory)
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
(var SoundsFactoryInterface (require "org.allbinary.media.audio.SoundsFactoryInterface"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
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
(set BaseSoundsFactory.__index BaseSoundsFactory)
(set BaseSoundsFactory.className "BaseSoundsFactory")
(set BaseSoundsFactory.javaClassName "org.allbinary.media.audio.BaseSoundsFactory")
(set BaseSoundsFactory.java_implements " SoundsFactoryInterface ")
(do
  (set BaseSoundsFactory.java_interfaces (fn []
      [SoundsFactoryInterface])))
(fn BaseSoundsFactory._init_fields [self]
  (if (= self.initialized nil)
    (do
      (set self.initialized false))))
(fn BaseSoundsFactory._jinit [self]
  (BaseSoundsFactory._init_fields self)
  self)
(fn BaseSoundsFactory.new []
  (BaseSoundsFactory._jinit (setmetatable {} BaseSoundsFactory)))
(fn BaseSoundsFactory.init [self] nil)
(fn BaseSoundsFactory.getSoundInterfaceArray [self]
  (java_new_array nil 0))
(fn BaseSoundsFactory.setInitialized [self initialized]
  (set self.initialized initialized))
(fn BaseSoundsFactory.isInitialized [self]
  self.initialized)
BaseSoundsFactory

