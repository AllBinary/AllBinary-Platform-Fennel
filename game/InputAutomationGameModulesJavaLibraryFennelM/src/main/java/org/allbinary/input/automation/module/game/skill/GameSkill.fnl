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
;; package org.allbinary.input.automation.module.game.skill
(var GameSkill {})
(tset package.loaded "org.allbinary.input.automation.module.game.skill.GameSkill" GameSkill)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GameSkillPropertyInterface (java_lazy "org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface"))
(var GameSkillType (java_lazy "org.allbinary.input.automation.module.game.skill.GameSkillType"))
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
(set GameSkill.__index GameSkill)
(set GameSkill.className "GameSkill")
(set GameSkill.javaClassName "org.allbinary.input.automation.module.game.skill.GameSkill")
(fn GameSkill._init_fields [self]
  (if (= self.gameSkillType nil)
    (do
      (set self.gameSkillType nil)))
  (if (= self.extra nil)
    (do
      (set self.extra nil)))
  (if (= self.time nil)
    (do
      (set self.time 0)))
  (if (= self.vector nil)
    (do
      (set self.vector nil)))
  (set self.GAME_SKILL_LABEL "GameSkill: ")
  (set self.EXTRA_LABEL "Extra: ")
  (set self.TIME_LABEL "Time: "))
(fn GameSkill._jinit [self gameSkillType extra time]
  (GameSkill._init_fields self)
  (self:setGameSkillType gameSkillType)
  (self:setExtra extra)
  (self:setTime time)
  (set self.vector (BasicArrayListD.new))
  (GameSkill.hashMap:put (tostring (: (: (: (StringMaker.new) "append" (: (self:getGameSkillType) "getName")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" extra)) self)
  self)
(fn GameSkill.new [...]
  (var self (setmetatable {} GameSkill))
  (GameSkill._jinit self ...)
  self)
(fn GameSkill.getGameSkillType [self]
  self.gameSkillType)
(fn GameSkill.setGameSkillType [self gameSkillType]
  (set self.gameSkillType gameSkillType))
(fn GameSkill.getExtra [self]
  self.extra)
(fn GameSkill.setExtra [self extra]
  (set self.extra extra))
(fn GameSkill.getTime [self]
  self.time)
(fn GameSkill.setTime [self time]
  (set self.time time))
(fn GameSkill.addProperty [self gameSkillPropertyInterface]
  (self.vector:add gameSkillPropertyInterface)
  (values))
(fn GameSkill.getProperties [self]
  self.vector)
(fn GameSkill.getInstance [gameSkillType extra]
  (GameSkill.hashMap:get (tostring (: (: (: (StringMaker.new) "append" (gameSkillType:getName)) "append" (. (CommonSeps.getInstance) "SPACE")) "append" extra))))
(fn GameSkill.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.GAME_SKILL_LABEL)
  (stringBuffer:append (tostring (self:getGameSkillType)))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append self.EXTRA_LABEL)
  (stringBuffer:append (self:getExtra))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append self.TIME_LABEL)
  (stringBuffer:appendlong (self:getTime))
  (tostring stringBuffer))
(do
  (set GameSkill.__tostring (fn [self]
      (self:toString))))
(set GameSkill.hashMap (: (StdUtil.getInstance) "createHashMap"))
GameSkill

