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
;; package org.allbinary.direction
(var DirectionFactory {})
(tset package.loaded "org.allbinary.direction.DirectionFactory" DirectionFactory)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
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
(set DirectionFactory.__index DirectionFactory)
(set DirectionFactory.className "DirectionFactory")
(set DirectionFactory.javaClassName "org.allbinary.direction.DirectionFactory")
(fn DirectionFactory._init_fields [self]
  (set self.NAME "DIRECTION")
  (set self.LEFT (Direction.new (. (CommonPhoneStrings.getInstance) "LEFT") "WEST" 0 1))
  (set self.RIGHT (Direction.new (. (CommonPhoneStrings.getInstance) "RIGHT") "EAST" 1 0))
  (set self.DOWN (Direction.new (. (CommonPhoneStrings.getInstance) "DOWN") "SOUTH" 2 0))
  (set self.UP (Direction.new (. (CommonPhoneStrings.getInstance) "UP") "NORTH" 3 0))
  (if (= self.UP_LEFT nil)
    (do
      (set self.UP_LEFT nil)))
  (if (= self.UP_RIGHT nil)
    (do
      (set self.UP_RIGHT nil)))
  (if (= self.DOWN_LEFT nil)
    (do
      (set self.DOWN_LEFT nil)))
  (if (= self.DOWN_RIGHT nil)
    (do
      (set self.DOWN_RIGHT nil)))
  (set self.NOT_BORDERED_WITH (Direction.new "NOT_BORDERED_WITH" "NOT_BORDERED_WITH" 8 0))
  (set self.NO_DIRECTION (Direction.new "NO_DIRECTION" "NO_DIRECTION" 9 0))
  (set self.TOP (Direction.new "TOP" "TOP" 10 0))
  (set self.BOTTOM (Direction.new "BOTTOM" "BOTTOM" 11 0))
  (set self.ALL_DIRECTION (Direction.new "ALL_DIRECTION" "ALL_DIRECTION" 12 0)))
(fn DirectionFactory.getInstance []
  DirectionFactory.instance_f)
(fn DirectionFactory._jinit [self]
  (DirectionFactory._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (set self.UP_LEFT (Direction.new "UP LEFT" (tostring (: (: (stringBuffer:append (self.UP:getOtherName)) "append" commonSeps.SPACE) "append" (self.LEFT:getOtherName))) 4 0))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (set self.UP_RIGHT (Direction.new "UP RIGHT" (tostring (: (: (stringBuffer:append (self.UP:getOtherName)) "append" commonSeps.SPACE) "append" (self.RIGHT:getOtherName))) 5 0))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (set self.DOWN_LEFT (Direction.new "DOWN LEFT" (tostring (: (: (stringBuffer:append (self.DOWN:getOtherName)) "append" commonSeps.SPACE) "append" (self.LEFT:getOtherName))) 6 0))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (set self.DOWN_RIGHT (Direction.new "DOWN RIGHT" (tostring (: (: (stringBuffer:append (self.DOWN:getOtherName)) "append" commonSeps.SPACE) "append" (self.RIGHT:getOtherName))) 7 0))
  self)
(fn DirectionFactory.new [...]
  (var self (setmetatable {} DirectionFactory))
  (DirectionFactory._jinit self ...)
  self)
(set DirectionFactory.instance_f (DirectionFactory.new))
DirectionFactory

