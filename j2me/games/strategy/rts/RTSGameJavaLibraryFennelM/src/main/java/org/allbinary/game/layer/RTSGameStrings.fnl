;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var RTSGameStrings {})
(tset package.loaded "org.allbinary.game.layer.RTSGameStrings" RTSGameStrings)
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
(set RTSGameStrings.__index RTSGameStrings)
(set RTSGameStrings.className "RTSGameStrings")
(set RTSGameStrings.javaClassName "org.allbinary.game.layer.RTSGameStrings")
(fn RTSGameStrings._init_fields [self]
  (set self.DRAG_TO_SPOT "Please Drag")
  (set self.NOT_YOURS "Not Yours")
  (set self.NEW_UNIT "New Unit")
  (set self.NEW_WAYPOINT "New Waypoint")
  (set self.BUILDING "Building")
  (set self.UPGRADE "Upgrading")
  (set self.DOWNGRADE "Downgrading")
  (set self.NO_MONEY "Not Enough Money")
  (set self.SPOT_TAKEN "Spot Taken")
  (set self.BUILDING_COLLISION "Building Collision")
  (set self.STRUCTURE_TO_CLOSE "Building To Close")
  (set self.MAP_EDGE "Map Edge")
  (set self.ROAD_COLLISION "Road Collision")
  (set self.SELECT_BUILD_SPOT "Select Build Spot")
  (set self.BUILD_ON_PATH "Not On Path")
  (set self.DRAGGABLE "Draggable"))
(fn RTSGameStrings._jinit [self]
  (RTSGameStrings._init_fields self)
  self)
(fn RTSGameStrings.new []
  (RTSGameStrings._jinit (setmetatable {} RTSGameStrings)))
(fn RTSGameStrings.getInstance []
  RTSGameStrings.instance_f)
(set RTSGameStrings.instance_f (RTSGameStrings.new))
RTSGameStrings

