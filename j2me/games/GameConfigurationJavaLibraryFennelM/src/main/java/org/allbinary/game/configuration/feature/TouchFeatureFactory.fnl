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
;; package org.allbinary.game.configuration.feature
(var TouchFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.TouchFeatureFactory" TouchFeatureFactory)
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
(var TouchFeature (java_lazy "org.allbinary.game.configuration.feature.TouchFeature"))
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
(set TouchFeatureFactory.__index TouchFeatureFactory)
(set TouchFeatureFactory.className "TouchFeatureFactory")
(set TouchFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.TouchFeatureFactory")
(fn TouchFeatureFactory._init_fields [self]
  (set self.TOUCH_ENABLED (TouchFeature.new "Touch Enabled"))
  (set self.SHOW_SCREEN_BUTTONS (TouchFeature.new "Show"))
  (set self.AUTO_HIDE_SHOW_SCREEN_BUTTONS (TouchFeature.new "Auto Hide (One Level)"))
  (set self.HIDE_SCREEN_BUTTONS (TouchFeature.new "Hide")))
(fn TouchFeatureFactory.getInstance []
  TouchFeatureFactory.instance_f)
(fn TouchFeatureFactory._jinit [self]
  (TouchFeatureFactory._init_fields self)
  self)
(fn TouchFeatureFactory.new [...]
  (var self (setmetatable {} TouchFeatureFactory))
  (TouchFeatureFactory._jinit self ...)
  self)
(set TouchFeatureFactory.instance_f (TouchFeatureFactory.new))
TouchFeatureFactory

