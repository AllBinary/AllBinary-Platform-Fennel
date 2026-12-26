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
(var Features {})
(tset package.loaded "org.allbinary.game.configuration.feature.Features" Features)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var GameFeatureEvent (java_lazy "org.allbinary.game.configuration.event.GameFeatureEvent"))
(var GameFeatureEventHandler (java_lazy "org.allbinary.game.configuration.event.GameFeatureEventHandler"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var SensorFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.SensorFeatureFactory"))
(var TouchFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.TouchFeatureFactory"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set Features.__index Features)
(set Features.className "Features")
(set Features.javaClassName "org.allbinary.game.configuration.feature.Features")
(fn Features._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pFeatures (CommonStrings.getInstance))
  (if (= self.list_pFeatures nil)
    (do
      (set self.list_pFeatures nil)))
  (if (= self.defaultList_pFeatures nil)
    (do
      (set self.defaultList_pFeatures nil))))
(fn Features.getInstance []
  (if (rawequal Features.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set Features.SINGLETON (Features.new))))
  Features.SINGLETON)
(fn Features._jinit [self]
  (Features._init_fields self)
  (set self.list_pFeatures (BasicArrayListD.new))
  (set self.defaultList_pFeatures (BasicArrayListD.new))
  (self:init)
  self)
(fn Features.new [...]
  (var self (setmetatable {} Features))
  (Features._jinit self ...)
  self)
(fn Features.addDefault [self gameFeature]
  (self:add gameFeature)
  (if (not (pick-values 1 (self.defaultList_pFeatures:contains gameFeature)))
    (do
      (self.defaultList_pFeatures:add gameFeature))))
(fn Features.add [self gameFeature]
  (if (not (pick-values 1 (self.list_pFeatures:contains gameFeature)))
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" ((. (require "allbinary_java") "to_string") gameFeature))) self self.commonStrings_pFeatures.ADD)
      (self.list_pFeatures:add gameFeature)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new gameFeature ((. (require "allbinary_java") "to_string") gameFeature))))))
(fn Features.removeDefault [self gameFeature]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" ((. (require "allbinary_java") "to_string") gameFeature))) self "removeDefault")
  (self:remove gameFeature)
  (self.defaultList_pFeatures:remove gameFeature)
  (values))
(fn Features.remove [self gameFeature]
  (if (self.list_pFeatures:contains gameFeature)
    (do
      (self.logUtil:putF self.commonStrings_pFeatures.START self self.commonStrings_pFeatures.REMOVE)
      (self.list_pFeatures:remove gameFeature)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new gameFeature ((. (require "allbinary_java") "to_string") gameFeature))))))
(fn Features.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameFeatureFactory (GameFeatureFactory.getInstance))
      (var inputFeatureFactory (InputFeatureFactory.getInstance))
      (var sensorFeatureFactory (SensorFeatureFactory.getInstance))
      (var touchFeatureFactory (TouchFeatureFactory.getInstance))
      (self:addDefault gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
      (self:addDefault gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
      (self:addDefault gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
      (self:addDefault gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
      (self:addDefault inputFeatureFactory.MULTI_KEY_PRESS)
      (self:addDefault inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
      (self:addDefault gameFeatureFactory.SCREEN_SHAKE)
      (self:addDefault gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
      (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
      (if (operatingSystemInterface:isOverScan)
        (do
          (self:addDefault sensorFeatureFactory.NO_ORIENTATION)
          (self:addDefault touchFeatureFactory.HIDE_SCREEN_BUTTONS))
        (do
          (self:addDefault sensorFeatureFactory.ORIENTATION_SENSORS)
          (self:addDefault touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)))
      (self:addDefault touchFeatureFactory.TOUCH_ENABLED)
      (self:addDefault (. (MainFeatureFactory.getInstance) "FULL_SCREEN"))
      (self:addDefault (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings_pFeatures.EXCEPTION self self.commonStrings_pFeatures.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn Features.isDefault [self gameFeature]
  (self.defaultList_pFeatures:contains gameFeature))
(fn Features.isFeature [self gameFeature]
  (self.list_pFeatures:contains gameFeature))
(fn Features.toggle [self gameFeature]
  (if (self:isFeature gameFeature)
    (do
      (self:remove gameFeature))
    (do
      (self:add gameFeature))))
(set Features.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
Features

