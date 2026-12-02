;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.game.layer
(var RTSLayer2SelectedLogHelper {})
(tset package.loaded "org.allbinary.game.layer.RTSLayer2SelectedLogHelper" RTSLayer2SelectedLogHelper)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var RTSLayer2LogHelper (require "org.allbinary.game.layer.RTSLayer2LogHelper"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set RTSLayer2SelectedLogHelper.__index RTSLayer2SelectedLogHelper)
(set RTSLayer2SelectedLogHelper.className "RTSLayer2SelectedLogHelper")
(set RTSLayer2SelectedLogHelper.javaClassName "org.allbinary.game.layer.RTSLayer2SelectedLogHelper")
(setmetatable RTSLayer2SelectedLogHelper {"__index" RTSLayer2LogHelper})
(fn RTSLayer2SelectedLogHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.TRACK_TO_FIRE_OR_MOVE "trackTo:fireOrMove")
  (set self.BUILDING_CHASE "buildingChase"))
(fn RTSLayer2SelectedLogHelper._jinit [self]
  (java_super_init RTSLayer2LogHelper self)
  (RTSLayer2SelectedLogHelper._init_fields self)
  self)
(fn RTSLayer2SelectedLogHelper.new []
  (RTSLayer2SelectedLogHelper._jinit (setmetatable {} RTSLayer2SelectedLogHelper)))
(fn RTSLayer2SelectedLogHelper.getInstance []
  RTSLayer2SelectedLogHelper.instanceC)
(fn RTSLayer2SelectedLogHelper.steeringUp [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Up")) self self.TRACK_TO_FIRE_OR_MOVE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "steeringUp" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayer2SelectedLogHelper.steeringFireOrStop [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Fire/All Stop")) self self.TRACK_TO_FIRE_OR_MOVE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "steeringFireOrStop" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayer2SelectedLogHelper.buildingAbove [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " Building Above")) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingAbove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayer2SelectedLogHelper.buildingChaseLeft [self pathFindingLayerInterface angle]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Going Left: ") "appendint" angle)) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingChaseLeft" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")))))
(fn RTSLayer2SelectedLogHelper.buildingChaseRight [self pathFindingLayerInterface angle]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Going Right: ") "appendint" angle)) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingChaseRight" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")))))
(fn RTSLayer2SelectedLogHelper.buildingDown [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " Building Below")) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingDown" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayer2SelectedLogHelper.buildingChaseDown [self pathFindingLayerInterface angle]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Going Down: ") "appendint" angle)) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingChaseDown" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")))))
(fn RTSLayer2SelectedLogHelper.buildingChaseUp [self pathFindingLayerInterface angle]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " steering - Going Up: ") "appendint" angle)) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingChaseUp" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")))))
(fn RTSLayer2SelectedLogHelper.buildingLeft [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " Building Left")) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingLeft" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayer2SelectedLogHelper.buildingRight [self pathFindingLayerInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (pathFindingLayerInterface:getName)) "append" " Building Right")) self self.BUILDING_CHASE)
  (values))
(do
  (java_overload RTSLayer2SelectedLogHelper "buildingRight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(set RTSLayer2SelectedLogHelper.instanceC (RTSLayer2SelectedLogHelper.new))
RTSLayer2SelectedLogHelper

