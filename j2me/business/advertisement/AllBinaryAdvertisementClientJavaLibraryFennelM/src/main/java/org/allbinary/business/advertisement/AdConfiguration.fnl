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
;; package org.allbinary.business.advertisement
(var AdConfiguration {})
(tset package.loaded "org.allbinary.business.advertisement.AdConfiguration" AdConfiguration)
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
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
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
(set AdConfiguration.__index AdConfiguration)
(set AdConfiguration.className "AdConfiguration")
(set AdConfiguration.javaClassName "org.allbinary.business.advertisement.AdConfiguration")
(fn AdConfiguration._init_fields [self]
  (if (= self.INNERACTIVE nil)
    (do
      (set self.INNERACTIVE nil)))
  (if (= self.LEADBOLT nil)
    (do
      (set self.LEADBOLT nil)))
  (if (= self.ADMOB nil)
    (do
      (set self.ADMOB nil))))
(fn AdConfiguration._jinit [self advertIdArray]
  (AdConfiguration._init_fields self)
  (set self.INNERACTIVE (. advertIdArray 1))
  (set self.ADMOB (. advertIdArray 2))
  (set self.LEADBOLT (. advertIdArray 3))
  self)
(fn AdConfiguration.new [...]
  (var self (setmetatable {} AdConfiguration))
  (AdConfiguration._jinit self ...)
  self)
(fn AdConfiguration.getValidAdSpots [self]
  (java_new_array nil 0))
(fn AdConfiguration.process [self gameState] nil)
(fn AdConfiguration.processDemo [self state] nil)
(fn AdConfiguration.setShowAds [self] nil)
(fn AdConfiguration.setToggleAds [self showAds] nil)
(fn AdConfiguration.isShowAds [self]
  true)
AdConfiguration

