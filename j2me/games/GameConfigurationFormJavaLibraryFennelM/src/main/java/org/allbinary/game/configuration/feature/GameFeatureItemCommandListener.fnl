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
(var GameFeatureItemCommandListener {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureItemCommandListener" GameFeatureItemCommandListener)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var ItemCommandListener (java_lazy "javax.microedition.lcdui.ItemCommandListener"))
(var GameConfigurationGauge (java_lazy "org.allbinary.game.configuration.GameConfigurationGauge"))
(var GameConfigurationUtil (java_lazy "org.allbinary.game.configuration.GameConfigurationUtil"))
(var GameOptionsForm (java_lazy "org.allbinary.game.configuration.GameOptionsForm"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var MidletStrings (java_lazy "org.allbinary.midlet.MidletStrings"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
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
(set GameFeatureItemCommandListener.__index GameFeatureItemCommandListener)
(set GameFeatureItemCommandListener.className "GameFeatureItemCommandListener")
(set GameFeatureItemCommandListener.javaClassName "org.allbinary.game.configuration.feature.GameFeatureItemCommandListener")
(set GameFeatureItemCommandListener.java_implements " ItemCommandListener ")
(do
  (set GameFeatureItemCommandListener.java_interfaces (fn []
      [ItemCommandListener])))
(fn GameFeatureItemCommandListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.gameOptionsForm nil)
    (do
      (set self.gameOptionsForm nil))))
(fn GameFeatureItemCommandListener._jinit [self gameOptionsForm]
  (GameFeatureItemCommandListener._init_fields self)
  (set self.gameOptionsForm gameOptionsForm)
  self)
(fn GameFeatureItemCommandListener.new [...]
  (var self (setmetatable {} GameFeatureItemCommandListener))
  (GameFeatureItemCommandListener._jinit self ...)
  self)
(fn GameFeatureItemCommandListener.commandAction [self command item]
  (var (try_ok try_error try_value) (pcall (fn []
      (var itemLabel (item:getLabel))
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "ITEM_LABEL")) "append" itemLabel)) self (. (MidletStrings.getInstance) "COMMAND_ACTION"))
      (if (java_instanceof item GameConfigurationGauge)
        (do
          (: (GameConfigurationUtil.getInstance) "change" self.gameOptionsForm item))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self (. (MidletStrings.getInstance) "COMMAND_ACTION") e))))
GameFeatureItemCommandListener

