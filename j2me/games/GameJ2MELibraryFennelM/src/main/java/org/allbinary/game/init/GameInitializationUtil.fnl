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
;; package org.allbinary.game.init
(var GameInitializationUtil {})
(tset package.loaded "org.allbinary.game.init.GameInitializationUtil" GameInitializationUtil)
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
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var GameInitializedEvent (java_lazy "org.allbinary.game.configuration.event.GameInitializedEvent"))
(var GameInitializedEventHandler (java_lazy "org.allbinary.game.configuration.event.GameInitializedEventHandler"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var GameInitializationInterface (java_lazy "org.allbinary.game.init.GameInitializationInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set GameInitializationUtil.__index GameInitializationUtil)
(set GameInitializationUtil.className "GameInitializationUtil")
(set GameInitializationUtil.javaClassName "org.allbinary.game.init.GameInitializationUtil")
(fn GameInitializationUtil._init_fields [self]
  (set self.EVENT (GameInitializedEvent.new self)))
(fn GameInitializationUtil._jinit [self]
  (GameInitializationUtil._init_fields self)
  self)
(fn GameInitializationUtil.new []
  (GameInitializationUtil._jinit (setmetatable {} GameInitializationUtil)))
(fn GameInitializationUtil.initDemo [self abeClientInformation canvas gameInitializationInterfaceFactoryInterface]
  (var mainFeatureFactory (MainFeatureFactory.getInstance))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" mainFeatureFactory.STATIC)
    (do
      (var gameInitializationInterface (gameInitializationInterfaceFactoryInterface:getInstance))
      (var features (Features.getInstance))
      (if (features:isFeature mainFeatureFactory.LOAD_ALL)
        (do
          (self:initGame abeClientInformation canvas gameInitializationInterfaceFactoryInterface)) (features:isFeature mainFeatureFactory.LOAD_ONDEMAND)
        (do
          (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
          (gameInitializationInterface:init abeClientInformation (canvas:getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_EARLY:getLevel))
          (self.EVENT:setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_EARLY))
        (do
          (error ((. (require "java.lang.Exception") "new") "No Loading Feature Available") 0)))
      (: (GameInitializedEventHandler.getInstance) "fireEvent" self.EVENT))))
(fn GameInitializationUtil.initGame [self abeClientInformation canvas gameInitializationInterfaceFactoryInterface]
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (MainFeatureFactory.getInstance) "STATIC"))
    (do
      (var gameInitializationInterface (gameInitializationInterfaceFactoryInterface:getInstance))
      (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
      (gameInitializationInterface:init abeClientInformation (canvas:getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_ALL:getLevel))
      (self.EVENT:setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_ALL)
      (: (GameInitializedEventHandler.getInstance) "fireEvent" self.EVENT)
      (: (ChangedGameFeatureListener.getInstance) "remove" (. (MainFeatureFactory.getInstance) "STATIC")))))
(fn GameInitializationUtil.getInstance []
  GameInitializationUtil.instance_f)
(set GameInitializationUtil.instance_f (GameInitializationUtil.new))
GameInitializationUtil

