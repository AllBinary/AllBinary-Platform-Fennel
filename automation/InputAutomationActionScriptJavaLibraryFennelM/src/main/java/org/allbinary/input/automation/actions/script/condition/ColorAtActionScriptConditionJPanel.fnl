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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ColorAtActionScriptConditionJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel" ColorAtActionScriptConditionJPanel)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ColorAtActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set ColorAtActionScriptConditionJPanel.__index ColorAtActionScriptConditionJPanel)
(set ColorAtActionScriptConditionJPanel.className "ColorAtActionScriptConditionJPanel")
(set ColorAtActionScriptConditionJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel")
(setmetatable ColorAtActionScriptConditionJPanel {"__index" JPanel})
(fn ColorAtActionScriptConditionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.blueJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.blueJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.colorAtActionJButton_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtActionJButton_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.colorAtXJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtXJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.colorAtYJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtYJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.colorRangeJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorRangeJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.greenJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.greenJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.jLabel1_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.jLabel1_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.locationJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.locationJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.maxBlueJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.maxBlueJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.maxGreenJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.maxGreenJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.maxJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.maxJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.maxRedJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.maxRedJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.minBlueJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.minBlueJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.minGreenJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.minGreenJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.minJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.minJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.minRedJTextField_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.minRedJTextField_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.okJButton_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.okJButton_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.redJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.redJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.titleJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.titleJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.xJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.xJLabel_pColorAtActionScriptConditionJPanel nil)))
  (if (= self.yJLabel_pColorAtActionScriptConditionJPanel nil)
    (do
      (set self.yJLabel_pColorAtActionScriptConditionJPanel nil))))
(fn ColorAtActionScriptConditionJPanel._jinit [self colorAtActionScriptConditionInterface]
  (java_super_init JPanel self)
  (ColorAtActionScriptConditionJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel colorAtActionScriptConditionInterface)
  (: self "set")
  self)
(fn ColorAtActionScriptConditionJPanel.new [...]
  (var self (setmetatable {} ColorAtActionScriptConditionJPanel))
  (ColorAtActionScriptConditionJPanel._jinit self ...)
  self)
(tset ColorAtActionScriptConditionJPanel "set" (fn [self]
  (var colorRangeInterface (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getColorRangeInterface))
  (: (self:getMinRedJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMinRed)))
  (: (self:getMaxRedJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMaxRed)))
  (: (self:getMinGreenJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMinGreen)))
  (: (self:getMaxGreenJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMaxGreen)))
  (: (self:getMinBlueJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMinBlue)))
  (: (self:getMaxBlueJTextField) "setText" ((. (require "java.lang.Integer") "toString") (colorRangeInterface:getMaxBlue)))
  (: (self:getColorAtXJTextField) "setText" ((. (require "java.lang.Integer") "toString") (. (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getPoint) "x")))
  (: (self:getColorAtYJTextField) "setText" ((. (require "java.lang.Integer") "toString") (. (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getPoint) "y")))
  (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:log)
  (values)))
(java_overload ColorAtActionScriptConditionJPanel "set" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.update [self]
  (var colorRangeInterface (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getColorRangeInterface))
  (colorRangeInterface:setMinRed ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMinRedJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxRed ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMaxRedJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMinGreen ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMinGreenJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxGreen ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMaxGreenJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMinBlue ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMinBlueJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxBlue ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (: (self:getMaxBlueJTextField) "getText")) "intValue"))
  (var xString (: (self:getColorAtXJTextField) "getText"))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" xString))) (: (StringValidationUtil.getInstance) "isNumber" xString))
    (do
      (do
        (var java_o (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getPoint))
        (set java_o.x ((. (require "java.lang.Integer") "parseInt") xString)))))
  (var yString (: (self:getColorAtYJTextField) "getText"))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" yString))) (: (StringValidationUtil.getInstance) "isNumber" yString))
    (do
      (do
        (var java_o (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:getPoint))
        (set java_o.y ((. (require "java.lang.Integer") "parseInt") xString)))))
  (self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel:log)
  (values))
(java_overload ColorAtActionScriptConditionJPanel "update" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.getColorAtXJTextField [self]
  self.colorAtXJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtXJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setColorAtXJTextField [self colorAtXJTextField]
  (set self.colorAtXJTextField_pColorAtActionScriptConditionJPanel colorAtXJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtXJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getColorAtYJTextField [self]
  self.colorAtYJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtYJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setColorAtYJTextField [self colorAtYJTextField]
  (set self.colorAtYJTextField_pColorAtActionScriptConditionJPanel colorAtYJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtYJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMaxBlueJTextField [self]
  self.maxBlueJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMaxBlueJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMaxBlueJTextField [self maxBlueJTextField]
  (set self.maxBlueJTextField_pColorAtActionScriptConditionJPanel maxBlueJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMaxGreenJTextField [self]
  self.maxGreenJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMaxGreenJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMaxGreenJTextField [self maxGreenJTextField]
  (set self.maxGreenJTextField_pColorAtActionScriptConditionJPanel maxGreenJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMaxRedJTextField [self]
  self.maxRedJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMaxRedJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMaxRedJTextField [self maxRedJTextField]
  (set self.maxRedJTextField_pColorAtActionScriptConditionJPanel maxRedJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMinBlueJTextField [self]
  self.minBlueJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMinBlueJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMinBlueJTextField [self minBlueJTextField]
  (set self.minBlueJTextField_pColorAtActionScriptConditionJPanel minBlueJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMinGreenJTextField [self]
  self.minGreenJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMinGreenJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMinGreenJTextField [self minGreenJTextField]
  (set self.minGreenJTextField_pColorAtActionScriptConditionJPanel minGreenJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getMinRedJTextField [self]
  self.minRedJTextField_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getMinRedJTextField" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setMinRedJTextField [self minRedJTextField]
  (set self.minRedJTextField_pColorAtActionScriptConditionJPanel minRedJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ColorAtActionScriptConditionJPanel.getYJLabel [self]
  self.yJLabel_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getYJLabel" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setYJLabel [self yJLabel]
  (set self.yJLabel_pColorAtActionScriptConditionJPanel yJLabel))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setYJLabel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JLabel")))) "ClassOrInterfaceType:JLabel"))
(fn ColorAtActionScriptConditionJPanel.getColorAtActionJDialog [self]
  self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtActionJDialog" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.setColorAtActionJDialog [self colorAtActionJDialog]
  (set self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel colorAtActionJDialog))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog")))) "ClassOrInterfaceType:JDialog"))
(fn ColorAtActionScriptConditionJPanel.initComponents [self]
  (set self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel (JDialog.new))
  (set self.titleJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.locationJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.colorAtXJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.xJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.yJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.colorAtYJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.colorRangeJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.redJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.minJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.maxJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.greenJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.blueJLabel_pColorAtActionScriptConditionJPanel (JLabel.new))
  (set self.minRedJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.maxRedJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.maxGreenJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.minBlueJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.maxBlueJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.okJButton_pColorAtActionScriptConditionJPanel (JButton.new))
  (set self.minGreenJTextField_pColorAtActionScriptConditionJPanel (JTextField.new))
  (set self.colorAtActionJButton_pColorAtActionScriptConditionJPanel (JButton.new))
  (set self.jLabel1_pColorAtActionScriptConditionJPanel (JLabel.new))
  (self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel:setMinimumSize (Dimension.new 350 250))
  (self.titleJLabel_pColorAtActionScriptConditionJPanel:setText "              Color At Action Options            ")
  (self.locationJLabel_pColorAtActionScriptConditionJPanel:setText "Location:")
  (self.xJLabel_pColorAtActionScriptConditionJPanel:setText "X:")
  (self.yJLabel_pColorAtActionScriptConditionJPanel:setText "Y:")
  (self.colorRangeJLabel_pColorAtActionScriptConditionJPanel:setText "Color Range")
  (self.redJLabel_pColorAtActionScriptConditionJPanel:setText "Red:")
  (self.minJLabel_pColorAtActionScriptConditionJPanel:setText "Minimum")
  (self.maxJLabel_pColorAtActionScriptConditionJPanel:setText "Maximum")
  (self.greenJLabel_pColorAtActionScriptConditionJPanel:setText "Green:")
  (self.blueJLabel_pColorAtActionScriptConditionJPanel:setText "Blue:")
  (self.okJButton_pColorAtActionScriptConditionJPanel:setText "OK")
  (self.okJButton_pColorAtActionScriptConditionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var colorAtActionJDialogLayout (GroupLayout.new (self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel:getContentPane)))
  (: (self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel:getContentPane) "setLayout" colorAtActionJDialogLayout)
  (colorAtActionJDialogLayout:setHorizontalGroup (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.okJButton_pColorAtActionScriptConditionJPanel) "addGroup" (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addGroup" (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.blueJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.greenJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.redJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.colorRangeJLabel_pColorAtActionScriptConditionJPanel)) "addGap" 29 29 29)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addComponent" self.locationJLabel_pColorAtActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.xJLabel_pColorAtActionScriptConditionJPanel) "addGap" 18 18 18))) "addGroup" (: (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.minBlueJTextField_pColorAtActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minGreenJTextField_pColorAtActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minJLabel_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minRedJTextField_pColorAtActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.colorAtXJTextField_pColorAtActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE"))) "addGap" 16 16 16))) "addGap" 6 6 6) "addComponent" self.yJLabel_pColorAtActionScriptConditionJPanel) "addGap" 24 24 24) "addGroup" (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.maxJLabel_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 1 1 1) "addGroup" (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.maxBlueJTextField_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.TRAILING) "addComponent" self.maxRedJTextField_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 43 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.maxGreenJTextField_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.TRAILING GroupLayout.PREFERRED_SIZE 43 GroupLayout.PREFERRED_SIZE))) "addComponent" self.colorAtYJTextField_pColorAtActionScriptConditionJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 44 (. (require "java.lang.Short") "MAX_VALUE"))) "addGap" 22 22 22)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel_pColorAtActionScriptConditionJPanel) "addGap" 33 33 33)))))
  (colorAtActionJDialogLayout:setVerticalGroup (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.titleJLabel_pColorAtActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 15 15 15) "addGroup" (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.xJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.locationJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.colorAtXJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.yJLabel_pColorAtActionScriptConditionJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.minJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.colorRangeJLabel_pColorAtActionScriptConditionJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.minRedJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.redJLabel_pColorAtActionScriptConditionJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.greenJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.minGreenJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.blueJLabel_pColorAtActionScriptConditionJPanel) "addComponent" self.minBlueJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 17 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okJButton_pColorAtActionScriptConditionJPanel)) "addGroup" (: (: (: (: (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 14 14 14) "addComponent" self.colorAtYJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxJLabel_pColorAtActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxRedJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxGreenJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxBlueJTextField_pColorAtActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "addContainerGap")))
  (self:setPreferredSize (Dimension.new 100 0))
  (self.colorAtActionJButton_pColorAtActionScriptConditionJPanel:setText "Edit")
  (self.colorAtActionJButton_pColorAtActionScriptConditionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.colorAtActionJButtonActionPerformed self) java_outer_self) "colorAtActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pColorAtActionScriptConditionJPanel:setText "Color At:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1_pColorAtActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 15 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.colorAtActionJButton_pColorAtActionScriptConditionJPanel)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pColorAtActionScriptConditionJPanel) "addComponent" self.colorAtActionJButton_pColorAtActionScriptConditionJPanel)))
  (values))
(java_overload ColorAtActionScriptConditionJPanel "initComponents" 0 nil "")
(fn ColorAtActionScriptConditionJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getColorAtActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload ColorAtActionScriptConditionJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ColorAtActionScriptConditionJPanel.colorAtActionJButtonActionPerformed [self evt]
  (: (self:getColorAtActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload ColorAtActionScriptConditionJPanel "colorAtActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
ColorAtActionScriptConditionJPanel

