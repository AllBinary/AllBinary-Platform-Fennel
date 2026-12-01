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
(var TouchScreenTypeFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchScreenTypeFactory" TouchScreenTypeFactory)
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
(var Activity (java_lazy "android.app.Activity"))
(var Configuration (java_lazy "android.content.res.Configuration"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var TouchScreenFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenFactory"))
(var TouchScreenTypesFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenTypesFactory"))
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
(set TouchScreenTypeFactory.__index TouchScreenTypeFactory)
(set TouchScreenTypeFactory.className "TouchScreenTypeFactory")
(set TouchScreenTypeFactory.javaClassName "org.allbinary.input.motion.button.TouchScreenTypeFactory")
(fn TouchScreenTypeFactory._jinit [self]
  self)
(fn TouchScreenTypeFactory.new []
  (TouchScreenTypeFactory._jinit (setmetatable {} TouchScreenTypeFactory)))
(fn TouchScreenTypeFactory.getInstance []
  TouchScreenTypeFactory.instance_f)
(fn TouchScreenTypeFactory.update [self activity]
  (var commonStrings (CommonStrings.getInstance))
  (var touchScreenFactory (TouchScreenFactory.getInstance))
  (var touchScreenTypesFactory (TouchScreenTypesFactory.getInstance))
  (var configuration (: (activity:getResources) "getConfiguration"))
  (var touchScreen configuration.touchscreen)
  (if (rawequal touchScreen Configuration.TOUCHSCREEN_FINGER)
    (do
      (touchScreenFactory:setTouchScreenType touchScreenTypesFactory.FINGER)
      (if (not (pick-values 1 (touchScreenFactory:isTouch)))
        (do
          (PreLogUtil.put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" self commonStrings.PROCESS)
          (touchScreenFactory:setTouch true)))) (rawequal touchScreen Configuration.TOUCHSCREEN_STYLUS)
    (do
      (touchScreenFactory:setTouchScreenType touchScreenTypesFactory.STYLUS)
      (if (not (pick-values 1 (touchScreenFactory:isTouch)))
        (do
          (PreLogUtil.put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" self commonStrings.PROCESS)
          (touchScreenFactory:setTouch true)))) (rawequal touchScreen Configuration.TOUCHSCREEN_NOTOUCH)
    (do
      (touchScreenFactory:setTouchScreenType touchScreenTypesFactory.NOTOUCH)) (rawequal touchScreen Configuration.TOUCHSCREEN_UNDEFINED)
    (do
      (touchScreenFactory:setTouchScreenType touchScreenTypesFactory.UNDEFINED))))
(set TouchScreenTypeFactory.instance_f (TouchScreenTypeFactory.new))
TouchScreenTypeFactory

