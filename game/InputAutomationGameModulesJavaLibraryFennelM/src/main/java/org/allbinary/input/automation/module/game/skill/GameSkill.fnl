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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GameSkillPropertyInterface (java_lazy "org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface"))
(var GameSkillType (java_lazy "org.allbinary.input.automation.module.game.skill.GameSkillType"))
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
(set GameSkill.__index GameSkill)
(set GameSkill.className "GameSkill")
(set GameSkill.javaClassName "org.allbinary.input.automation.module.game.skill.GameSkill")
(fn GameSkill._init_fields [self]
  (if (= self.gameSkillType_pGameSkill nil)
    (do
      (set self.gameSkillType_pGameSkill nil)))
  (if (= self.extra_pGameSkill nil)
    (do
      (set self.extra_pGameSkill nil)))
  (if (= self.time_pGameSkill nil)
    (do
      (set self.time_pGameSkill 0)))
  (if (= self.vector_pGameSkill nil)
    (do
      (set self.vector_pGameSkill nil)))
  (set self.GAME_SKILL_LABEL_pGameSkill "GameSkill: ")
  (set self.EXTRA_LABEL_pGameSkill "Extra: ")
  (set self.TIME_LABEL_pGameSkill "Time: "))
(fn GameSkill._jinit [self gameSkillType extra time]
  (GameSkill._init_fields self)
  (self:setGameSkillType gameSkillType)
  (self:setExtra extra)
  (self:setTime time)
  (set self.vector_pGameSkill (BasicArrayListD.new))
  (GameSkill.hashMap:put ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (: (self:getGameSkillType) "getName")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" extra)) self)
  self)
(fn GameSkill.new [...]
  (var self (setmetatable {} GameSkill))
  (GameSkill._jinit self ...)
  self)
(fn GameSkill.getGameSkillType [self]
  self.gameSkillType_pGameSkill)
(fn GameSkill.setGameSkillType [self gameSkillType]
  (set self.gameSkillType_pGameSkill gameSkillType))
(fn GameSkill.getExtra [self]
  self.extra_pGameSkill)
(fn GameSkill.setExtra [self extra]
  (set self.extra_pGameSkill extra))
(fn GameSkill.getTime [self]
  self.time_pGameSkill)
(fn GameSkill.setTime [self time]
  (set self.time_pGameSkill time))
(fn GameSkill.addProperty [self gameSkillPropertyInterface]
  (self.vector_pGameSkill:add gameSkillPropertyInterface)
  (values))
(fn GameSkill.getProperties [self]
  self.vector_pGameSkill)
(fn GameSkill.getInstance [gameSkillType extra]
  (GameSkill.hashMap:get ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (gameSkillType:getName)) "append" (. (CommonSeps.getInstance) "SPACE")) "append" extra))))
(fn GameSkill.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.GAME_SKILL_LABEL_pGameSkill)
  (stringBuffer:append ((. (require "allbinary_java") "to_string") (self:getGameSkillType)))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append self.EXTRA_LABEL_pGameSkill)
  (stringBuffer:append (self:getExtra))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append self.TIME_LABEL_pGameSkill)
  (stringBuffer:appendlong (self:getTime))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set GameSkill.__tostring (fn [self]
      (self:toString))))
(set GameSkill.hashMap (: (StdUtil.getInstance) "createHashMap"))
GameSkill

