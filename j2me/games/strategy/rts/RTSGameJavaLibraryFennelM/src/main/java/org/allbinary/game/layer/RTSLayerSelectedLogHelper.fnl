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
(var RTSLayerSelectedLogHelper {})
(tset package.loaded "org.allbinary.game.layer.RTSLayerSelectedLogHelper" RTSLayerSelectedLogHelper)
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
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var NamedAngle (java_lazy "org.allbinary.math.NamedAngle"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var RTSLayerLogHelper (require "org.allbinary.game.layer.RTSLayerLogHelper"))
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
(set RTSLayerSelectedLogHelper.__index RTSLayerSelectedLogHelper)
(set RTSLayerSelectedLogHelper.className "RTSLayerSelectedLogHelper")
(set RTSLayerSelectedLogHelper.javaClassName "org.allbinary.game.layer.RTSLayerSelectedLogHelper")
(setmetatable RTSLayerSelectedLogHelper {"__index" RTSLayerLogHelper})
(fn RTSLayerSelectedLogHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.positionStrings (PositionStrings.getInstance))
  (set self.TRACKTO_TURNTO "trackTo:turnTo"))
(fn RTSLayerSelectedLogHelper._jinit [self]
  (java_super_init RTSLayerLogHelper self)
  (RTSLayerSelectedLogHelper._init_fields self)
  self)
(fn RTSLayerSelectedLogHelper.new []
  (RTSLayerSelectedLogHelper._jinit (setmetatable {} RTSLayerSelectedLogHelper)))
(fn RTSLayerSelectedLogHelper.getInstance []
  RTSLayerSelectedLogHelper.instanceC)
(fn RTSLayerSelectedLogHelper.setClosestGeographicMapCellHistory [self associatedAdvancedRTSGameLayer pathsList]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (. (CommonLabels.getInstance) "START"))
  (stringBuffer:appendint (pathsList:size))
  (stringBuffer:append " -> ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" pathsList))
  (self.logUtil:putF (tostring stringBuffer) self "selected: setClosestGeographicMapCellHistory")
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "setClosestGeographicMapCellHistory" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn RTSLayerSelectedLogHelper.trackTo [self associatedAdvancedRTSGameLayer nextUnvisitedPathGeographicMapCellPosition dx dy reason]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (: (StringUtil.getInstance) "toString" nextUnvisitedPathGeographicMapCellPosition))
  (stringBuffer:append self.positionStrings.DX_LABEL)
  (stringBuffer:appendint dx)
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.positionStrings.DY_LABEL)
  (stringBuffer:appendint dy)
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append reason)
  (self.logUtil:putF (tostring stringBuffer) self "selected: trackTo")
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "trackTo" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (= (type java_a3) "number")) (= (type java_a4) "number")) (or (= java_a5 nil) (= (type java_a5) "string"))))))
(fn RTSLayerSelectedLogHelper.turnTo [self associatedAdvancedRTSGameLayer dx dy angleInfo angle movementAngle evading targetAngle]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " steering - ")
  (stringBuffer:append self.positionStrings.DX_LABEL)
  (stringBuffer:appendint dx)
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.positionStrings.DY_LABEL)
  (stringBuffer:appendint dy)
  (stringBuffer:append " angle: ")
  (stringBuffer:appendint angle)
  (stringBuffer:append " movementAngle: ")
  (stringBuffer:append movementAngle.name_f)
  (stringBuffer:append self.commonSeps.FORWARD_SLASH)
  (stringBuffer:appendshort (java_int (movementAngle:getValue)))
  (if (not (rawequal angleInfo nil))
    (do
      (var angleIncrement (: (angleInfo:getAngleIncrementInfo) "getAngleIncrement"))
      (stringBuffer:append " angleIncrement: ")
      (stringBuffer:appendshort angleIncrement)))
  (stringBuffer:append " Evading: ")
  (stringBuffer:appendboolean evading)
  (self.logUtil:putF (tostring stringBuffer) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "turnTo" 8 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7 java_a8]
      (and (and (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "AngleInfo"))) (= (type java_a5) "number")) (or (= java_a6 nil) (java_is java_a6 "NamedAngle"))) (= (type java_a7) "boolean")) (= (type java_a8) "number")))))
(fn RTSLayerSelectedLogHelper.doneMoving [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - done moving 0,0")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "doneMoving" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.closeEnough [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - close enough")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "closeEnough" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.movingLeft [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - allow movingLeft")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "movingLeft" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.movingRight [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - allow movingRight")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "movingRight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.movingUp [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - allow movingUp")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "movingUp" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.movingDown [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - allow movingDown")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "movingDown" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.currentMoveEnded [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - correct angle, but movement not needed for current deltas so reseting movement angle")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "currentMoveEnded" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.evade [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - evade")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "evade" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.rotateLeft [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - rotating left")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "rotateLeft" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.rotateRight [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - rotating right")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "rotateRight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.handle [self associatedAdvancedRTSGameLayer movementAngle]
  (self.logUtil:putF (tostring (: (: (: (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - movementAngle: ") "append" movementAngle.name_f) "append" self.commonSeps.FORWARD_SLASH) "appendshort" (java_int (movementAngle:getValue)))) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "handle" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "NamedAngle"))))))
(fn RTSLayerSelectedLogHelper.noRotation [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " steering - Do not rotate")) self self.TRACKTO_TURNTO)
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "noRotation" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn RTSLayerSelectedLogHelper.notOnPath [self associatedAdvancedRTSGameLayer geographicMapCellHistory currentGeographicMapCellPosition pathList]
  (var stringUtil (StringUtil.getInstance))
  (self.logUtil:putF (tostring (: (: (: (: (: (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" (. (CommonSeps.getInstance) "SPACE")) "appendint" (java_int (geographicMapCellHistory:getTotalVisited))) "append" (. (CommonSeps.getInstance) "SPACE")) "append" (stringUtil:toString currentGeographicMapCellPosition)) "append" " - trying to move but not on path: ") "append" (stringUtil:toString pathList))) self "turnTo")
  (values))
(do
  (java_overload RTSLayerSelectedLogHelper "notOnPath" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellHistory"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "BasicArrayList"))))))
(set RTSLayerSelectedLogHelper.instanceC (RTSLayerSelectedLogHelper.new))
RTSLayerSelectedLogHelper

