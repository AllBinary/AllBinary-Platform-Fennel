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
(var GameSkillType {})
(tset package.loaded "org.allbinary.input.automation.module.game.skill.GameSkillType" GameSkillType)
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
(set GameSkillType.__index GameSkillType)
(set GameSkillType.className "GameSkillType")
(set GameSkillType.javaClassName "org.allbinary.input.automation.module.game.skill.GameSkillType")
(fn GameSkillType._init_fields [self]
  (set self.SPELL_GAME_SKILL_TYPE "SpellGameSkillType: ")
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn GameSkillType._jinit [self name]
  (GameSkillType._init_fields self)
  (self:setName name)
  self)
(fn GameSkillType.new [...]
  (var self (setmetatable {} GameSkillType))
  (GameSkillType._jinit self ...)
  self)
(fn GameSkillType.getName [self]
  self.name_f)
(fn GameSkillType.setName [self name]
  (set self.name_f name))
(fn GameSkillType.toString [self]
  (.. ((. (require "allbinary_java") "to_string") self.SPELL_GAME_SKILL_TYPE) ((. (require "allbinary_java") "to_string") (self:getName))))
(do
  (set GameSkillType.__tostring (fn [self]
      (self:toString))))
(set GameSkillType.MANA (GameSkillType.new "Mana"))
(set GameSkillType.REPLENISH (GameSkillType.new "Replenish"))
(set GameSkillType.TIMED (GameSkillType.new "Timed"))
(set GameSkillType.ATTACK (GameSkillType.new "Attack"))
(set GameSkillType.TRANSPORT (GameSkillType.new "Transport"))
GameSkillType

