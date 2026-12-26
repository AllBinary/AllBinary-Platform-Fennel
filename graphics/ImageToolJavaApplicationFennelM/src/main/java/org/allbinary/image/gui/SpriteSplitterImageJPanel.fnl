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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SpriteSplitterImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.SpriteSplitterImageJPanel" SpriteSplitterImageJPanel)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var SpriteSplitterUtil (java_lazy "org.allbinary.media.image.SpriteSplitterUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set SpriteSplitterImageJPanel.__index SpriteSplitterImageJPanel)
(set SpriteSplitterImageJPanel.className "SpriteSplitterImageJPanel")
(set SpriteSplitterImageJPanel.javaClassName "org.allbinary.image.gui.SpriteSplitterImageJPanel")
(setmetatable SpriteSplitterImageJPanel {"__index" JPanel})
(set SpriteSplitterImageJPanel.java_implements " ImageProcessedVisitor ")
(do
  (set SpriteSplitterImageJPanel.java_interfaces (fn []
      [ImageProcessedVisitor])))
(fn SpriteSplitterImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pSpriteSplitterImageJPanel (CommonStrings.getInstance))
  (set self.commonSeps_pSpriteSplitterImageJPanel (CommonSeps.getInstance))
  (set self.imageStrings_pSpriteSplitterImageJPanel (ImageStrings.getInstance))
  (if (= self.imageProcessorInput_pSpriteSplitterImageJPanel nil)
    (do
      (set self.imageProcessorInput_pSpriteSplitterImageJPanel nil)))
  (if (= self.result_pSpriteSplitterImageJPanel nil)
    (do
      (set self.result_pSpriteSplitterImageJPanel nil)))
  (if (= self.generateJButton_pSpriteSplitterImageJPanel nil)
    (do
      (set self.generateJButton_pSpriteSplitterImageJPanel nil)))
  (if (= self.heightReductionTextField_pSpriteSplitterImageJPanel nil)
    (do
      (set self.heightReductionTextField_pSpriteSplitterImageJPanel nil)))
  (if (= self.increaseHeightTextField_pSpriteSplitterImageJPanel nil)
    (do
      (set self.increaseHeightTextField_pSpriteSplitterImageJPanel nil)))
  (if (= self.increaseWidthTextField_pSpriteSplitterImageJPanel nil)
    (do
      (set self.increaseWidthTextField_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel1_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel1_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel2_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel2_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel3_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel3_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel4_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel4_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel5_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel5_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel6_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel6_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel7_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel7_pSpriteSplitterImageJPanel nil)))
  (if (= self.jLabel8_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jLabel8_pSpriteSplitterImageJPanel nil)))
  (if (= self.jPanel1_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jPanel1_pSpriteSplitterImageJPanel nil)))
  (if (= self.jPanel2_pSpriteSplitterImageJPanel nil)
    (do
      (set self.jPanel2_pSpriteSplitterImageJPanel nil)))
  (if (= self.spriteTypeJComboBox_pSpriteSplitterImageJPanel nil)
    (do
      (set self.spriteTypeJComboBox_pSpriteSplitterImageJPanel nil)))
  (if (= self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel nil)
    (do
      (set self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel nil)))
  (if (= self.totalFramesJComboBox_pSpriteSplitterImageJPanel nil)
    (do
      (set self.totalFramesJComboBox_pSpriteSplitterImageJPanel nil)))
  (if (= self.widthReductionTextField_pSpriteSplitterImageJPanel nil)
    (do
      (set self.widthReductionTextField_pSpriteSplitterImageJPanel nil)))
  (if (= self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel nil)
    (do
      (set self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel nil))))
(fn SpriteSplitterImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (SpriteSplitterImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput_pSpriteSplitterImageJPanel imageProcessorInput)
  self)
(fn SpriteSplitterImageJPanel.new [...]
  (var self (setmetatable {} SpriteSplitterImageJPanel))
  (SpriteSplitterImageJPanel._jinit self ...)
  self)
(fn SpriteSplitterImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var spriteSplitterUtil (SpriteSplitterUtil.getInstance))
      (var spriteType (java_outer_self.spriteTypeJComboBox_pSpriteSplitterImageJPanel:getSelectedItem))
      (var totalFrames ((. (require "java.lang.Integer") "valueOf") (java_outer_self.totalFramesJComboBox_pSpriteSplitterImageJPanel:getSelectedItem)))
      (var totalAnimations ((. (require "java.lang.Integer") "valueOf") (java_outer_self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel:getSelectedItem)))
      (var widthReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.widthReductionTextField_pSpriteSplitterImageJPanel:getText)))
      (var heightReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.heightReductionTextField_pSpriteSplitterImageJPanel:getText)))
      (var increaseWidth ((. (require "java.lang.Integer") "valueOf") (java_outer_self.increaseWidthTextField_pSpriteSplitterImageJPanel:getText)))
      (var increaseHeight ((. (require "java.lang.Integer") "valueOf") (java_outer_self.increaseHeightTextField_pSpriteSplitterImageJPanel:getText)))
      (spriteSplitterUtil:process (java_outer_self:getImageProcessorInput) totalFrames totalAnimations widthReduction heightReduction increaseWidth increaseHeight spriteType java_outer_self)
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pSpriteSplitterImageJPanel.EXCEPTION self java_outer_self.commonStrings_pSpriteSplitterImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload SpriteSplitterImageJPanel "process" 0 nil "")
(fn SpriteSplitterImageJPanel.initComponents [self]
  (set self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel (JCheckBox.new))
  (set self.widthReductionTextField_pSpriteSplitterImageJPanel (JTextField.new))
  (set self.jLabel5_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.jPanel1_pSpriteSplitterImageJPanel ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result_pSpriteSplitterImageJPanel nil))
          (do
            (graphics:drawImage java_outer_self.result_pSpriteSplitterImageJPanel 0 0 (java_outer_self.result_pSpriteSplitterImageJPanel:getWidth nil) (java_outer_self.result_pSpriteSplitterImageJPanel:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics")
      o)))
  (set self.jLabel4_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.jLabel6_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.heightReductionTextField_pSpriteSplitterImageJPanel (JTextField.new))
  (set self.generateJButton_pSpriteSplitterImageJPanel (JButton.new))
  (set self.jPanel2_pSpriteSplitterImageJPanel (JPanel.new))
  (set self.jLabel1_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.totalFramesJComboBox_pSpriteSplitterImageJPanel (JComboBox.new))
  (var size 70)
  (var animationStringArray2 (java_new_array nil (- size 1)))
  (for [index 1 (- size 1)]
    (tset animationStringArray2 (+ (- index 1) 1) ((. (require "java.lang.Integer") "toString") index)))
  (self.totalFramesJComboBox_pSpriteSplitterImageJPanel:setModel (DefaultComboBoxModel.new animationStringArray2))
  (set self.jLabel2_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel (JComboBox.new))
  (var animationStringArray (java_new_array nil (- size 1)))
  (for [index 1 (- size 1)]
    (tset animationStringArray (+ (- index 1) 1) ((. (require "java.lang.Integer") "toString") index)))
  (self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel:setModel (DefaultComboBoxModel.new animationStringArray))
  (set self.jLabel3_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.spriteTypeJComboBox_pSpriteSplitterImageJPanel (JComboBox.new))
  (self.spriteTypeJComboBox_pSpriteSplitterImageJPanel:setModel (DefaultComboBoxModel.new [(. (SpriteSplitterUtil.getInstance) "DIRECTIONAL_ANIMATIONS") (. (SpriteSplitterUtil.getInstance) "HORIZONTAL_ANIMATIONS") (. (SpriteSplitterUtil.getInstance) "HORIZONTAL_SPRITE")]))
  (set self.jLabel7_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.increaseWidthTextField_pSpriteSplitterImageJPanel (JTextField.new))
  (set self.jLabel8_pSpriteSplitterImageJPanel (JLabel.new))
  (set self.increaseHeightTextField_pSpriteSplitterImageJPanel (JTextField.new))
  (self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel:setText "Write Over Original")
  (self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.writeOverOriginalJCheckBoxActionPerformed self) java_outer_self) "writeOverOriginalJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.widthReductionTextField_pSpriteSplitterImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.widthReductionTextFieldActionPerformed self) java_outer_self) "widthReductionTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel5_pSpriteSplitterImageJPanel:setText "Less Width:")
  (self.jLabel4_pSpriteSplitterImageJPanel:setText "Results:")
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pSpriteSplitterImageJPanel))
  (self.jPanel1_pSpriteSplitterImageJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel4_pSpriteSplitterImageJPanel) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel4_pSpriteSplitterImageJPanel) "addGap" 0 184 (. (require "java.lang.Short") "MAX_VALUE"))))
  (self.jLabel6_pSpriteSplitterImageJPanel:setText "Less Height:")
  (self.heightReductionTextField_pSpriteSplitterImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.generateJButton_pSpriteSplitterImageJPanel:setText "Generate")
  (self.generateJButton_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pSpriteSplitterImageJPanel:setText "Row Total:")
  (self.totalFramesJComboBox_pSpriteSplitterImageJPanel:setSelectedIndex 1)
  (self.totalFramesJComboBox_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.totalFramesJComboBoxActionPerformed self) java_outer_self) "totalFramesJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel2_pSpriteSplitterImageJPanel:setText "Column Total :")
  (self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel:setSelectedIndex 3)
  (self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.totalAnimationsJComboBoxActionPerformed self) java_outer_self) "totalAnimationsJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel3_pSpriteSplitterImageJPanel:setText "Type:")
  (self.spriteTypeJComboBox_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.spriteTypeJComboBoxActionPerformed self) java_outer_self) "spriteTypeJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var jPanel2Layout (GroupLayout.new self.jPanel2_pSpriteSplitterImageJPanel))
  (self.jPanel2_pSpriteSplitterImageJPanel:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap") "addComponent" self.jLabel1_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.totalFramesJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 48 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel2_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 39 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel3_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.spriteTypeJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 172 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pSpriteSplitterImageJPanel) "addComponent" self.totalFramesJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2_pSpriteSplitterImageJPanel) "addComponent" self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel3_pSpriteSplitterImageJPanel) "addComponent" self.spriteTypeJComboBox_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))))
  (self.jLabel7_pSpriteSplitterImageJPanel:setText "More Width:")
  (self.increaseWidthTextField_pSpriteSplitterImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.increaseWidthTextField_pSpriteSplitterImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.increaseWidthTextFieldActionPerformed self) java_outer_self) "increaseWidthTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel8_pSpriteSplitterImageJPanel:setText "More Height:")
  (self.increaseHeightTextField_pSpriteSplitterImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 415 (. (require "java.lang.Short") "MAX_VALUE")) "addGap" 78 78 78)) "addGroup" (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jPanel1_pSpriteSplitterImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.generateJButton_pSpriteSplitterImageJPanel)) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel5_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.widthReductionTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel6_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.heightReductionTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel7_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.increaseWidthTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel8_pSpriteSplitterImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.increaseHeightTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE))) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel7_pSpriteSplitterImageJPanel) "addComponent" self.increaseWidthTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel8_pSpriteSplitterImageJPanel) "addComponent" self.increaseHeightTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel5_pSpriteSplitterImageJPanel) "addComponent" self.widthReductionTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel6_pSpriteSplitterImageJPanel) "addComponent" self.heightReductionTextField_pSpriteSplitterImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel) "addComponent" self.generateJButton_pSpriteSplitterImageJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1_pSpriteSplitterImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload SpriteSplitterImageJPanel "initComponents" 0 nil "")
(fn SpriteSplitterImageJPanel.writeOverOriginalJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload SpriteSplitterImageJPanel "writeOverOriginalJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload SpriteSplitterImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.spriteTypeJComboBoxActionPerformed [self evt]
  (var spriteSplitterUtil (SpriteSplitterUtil.getInstance))
  (self.jLabel1_pSpriteSplitterImageJPanel:setText (. spriteSplitterUtil.ANIMATIONS_LABELS (+ (self.spriteTypeJComboBox_pSpriteSplitterImageJPanel:getSelectedIndex) 1)))
  (self.jLabel2_pSpriteSplitterImageJPanel:setText (. spriteSplitterUtil.ANIMATIONS_LABELS (+ (+ (self.spriteTypeJComboBox_pSpriteSplitterImageJPanel:getSelectedIndex) 1) 1)))
  (values))
(do
  (java_overload SpriteSplitterImageJPanel "spriteTypeJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.totalAnimationsJComboBoxActionPerformed [self evt] nil)
(do
  (java_overload SpriteSplitterImageJPanel "totalAnimationsJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.totalFramesJComboBoxActionPerformed [self evt] nil)
(do
  (java_overload SpriteSplitterImageJPanel "totalFramesJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.widthReductionTextFieldActionPerformed [self evt] nil)
(do
  (java_overload SpriteSplitterImageJPanel "widthReductionTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.increaseWidthTextFieldActionPerformed [self evt] nil)
(do
  (java_overload SpriteSplitterImageJPanel "increaseWidthTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn SpriteSplitterImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pSpriteSplitterImageJPanel)
(java_overload SpriteSplitterImageJPanel "getImageProcessorInput" 0 nil "")
(fn SpriteSplitterImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pSpriteSplitterImageJPanel imageProcessorInput))
(do
  (java_overload SpriteSplitterImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
(fn SpriteSplitterImageJPanel.visit [self generatedBufferedImage name index]
  (self.logUtil:putF self.commonStrings_pSpriteSplitterImageJPanel.VISIT self self.commonStrings_pSpriteSplitterImageJPanel.VISIT)
  (set self.result_pSpriteSplitterImageJPanel generatedBufferedImage)
  (: (self:getParent) "repaint")
  (var file (. (self.imageProcessorInput_pSpriteSplitterImageJPanel:getFiles) (+ index 1)))
  (if (not (pick-values 1 (self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel:isSelected)))
    (do
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings_pSpriteSplitterImageJPanel.PNG_EXTENSION 1 true) 0) 1))
      (set filePath ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" self.commonSeps_pSpriteSplitterImageJPanel.UNDERSCORE) "append" name) "append" self.imageStrings_pSpriteSplitterImageJPanel.PNG_EXTENSION)))
      (set file (File.new filePath))))
  (var isWritten (ImageIO.write self.result_pSpriteSplitterImageJPanel self.imageStrings_pSpriteSplitterImageJPanel.PNG file))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "File: ") "append" (: (StringUtil.getInstance) "toString" file)) "append" " Wrote: ") "appendboolean" isWritten)) self self.commonStrings_pSpriteSplitterImageJPanel.RUN)
  (values))
(do
  (java_overload SpriteSplitterImageJPanel "visit" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BufferedImage"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BufferedImage,ClassOrInterfaceType:String,INT:"))
SpriteSplitterImageJPanel

