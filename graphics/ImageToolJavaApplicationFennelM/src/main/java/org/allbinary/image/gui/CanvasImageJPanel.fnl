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
(var CanvasImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.CanvasImageJPanel" CanvasImageJPanel)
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
(var CanvasExpandUtil (java_lazy "org.allbinary.media.image.CanvasExpandUtil"))
(var CanvasTrimUtil (java_lazy "org.allbinary.media.image.CanvasTrimUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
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
(set CanvasImageJPanel.__index CanvasImageJPanel)
(set CanvasImageJPanel.className "CanvasImageJPanel")
(set CanvasImageJPanel.javaClassName "org.allbinary.image.gui.CanvasImageJPanel")
(setmetatable CanvasImageJPanel {"__index" JPanel})
(set CanvasImageJPanel.java_implements " ImageProcessedVisitor ")
(do
  (set CanvasImageJPanel.java_interfaces (fn []
      [ImageProcessedVisitor])))
(fn CanvasImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pCanvasImageJPanel (CommonStrings.getInstance))
  (set self.commonSeps_pCanvasImageJPanel (CommonSeps.getInstance))
  (set self.imageStrings_pCanvasImageJPanel (ImageStrings.getInstance))
  (if (= self.imageProcessorInput_pCanvasImageJPanel nil)
    (do
      (set self.imageProcessorInput_pCanvasImageJPanel nil)))
  (if (= self.result_pCanvasImageJPanel nil)
    (do
      (set self.result_pCanvasImageJPanel nil)))
  (if (= self.generateJButton_pCanvasImageJPanel nil)
    (do
      (set self.generateJButton_pCanvasImageJPanel nil)))
  (if (= self.heightReductionTextField_pCanvasImageJPanel nil)
    (do
      (set self.heightReductionTextField_pCanvasImageJPanel nil)))
  (if (= self.heightReductionTextField1_pCanvasImageJPanel nil)
    (do
      (set self.heightReductionTextField1_pCanvasImageJPanel nil)))
  (if (= self.jLabel4_pCanvasImageJPanel nil)
    (do
      (set self.jLabel4_pCanvasImageJPanel nil)))
  (if (= self.jLabel5_pCanvasImageJPanel nil)
    (do
      (set self.jLabel5_pCanvasImageJPanel nil)))
  (if (= self.jLabel6_pCanvasImageJPanel nil)
    (do
      (set self.jLabel6_pCanvasImageJPanel nil)))
  (if (= self.jLabel7_pCanvasImageJPanel nil)
    (do
      (set self.jLabel7_pCanvasImageJPanel nil)))
  (if (= self.jLabel8_pCanvasImageJPanel nil)
    (do
      (set self.jLabel8_pCanvasImageJPanel nil)))
  (if (= self.jPanel1_pCanvasImageJPanel nil)
    (do
      (set self.jPanel1_pCanvasImageJPanel nil)))
  (if (= self.jPanel2_pCanvasImageJPanel nil)
    (do
      (set self.jPanel2_pCanvasImageJPanel nil)))
  (if (= self.widthReductionTextField_pCanvasImageJPanel nil)
    (do
      (set self.widthReductionTextField_pCanvasImageJPanel nil)))
  (if (= self.widthReductionTextField1_pCanvasImageJPanel nil)
    (do
      (set self.widthReductionTextField1_pCanvasImageJPanel nil)))
  (if (= self.writeOverOriginalJCheckBox_pCanvasImageJPanel nil)
    (do
      (set self.writeOverOriginalJCheckBox_pCanvasImageJPanel nil))))
(fn CanvasImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (CanvasImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput_pCanvasImageJPanel imageProcessorInput)
  self)
(fn CanvasImageJPanel.new [...]
  (var self (setmetatable {} CanvasImageJPanel))
  (CanvasImageJPanel._jinit self ...)
  self)
(fn CanvasImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var canvasTrimUtil (CanvasTrimUtil.getInstance))
      (var canvasExpandUtil (CanvasExpandUtil.getInstance))
      (var leftReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.widthReductionTextField1_pCanvasImageJPanel:getText)))
      (var topReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.heightReductionTextField1_pCanvasImageJPanel:getText)))
      (var widthReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.widthReductionTextField_pCanvasImageJPanel:getText)))
      (var heightReduction ((. (require "java.lang.Integer") "valueOf") (java_outer_self.heightReductionTextField_pCanvasImageJPanel:getText)))
      (if (or (or (or (<= leftReduction 0) (<= topReduction 0)) (<= widthReduction 0)) (<= heightReduction 0))
        (do
          (canvasTrimUtil:process (java_outer_self:getImageProcessorInput) (- (band (+ (- leftReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- topReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- widthReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- heightReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) java_outer_self))
        (do
          (canvasExpandUtil:process (java_outer_self:getImageProcessorInput) leftReduction topReduction java_outer_self))))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pCanvasImageJPanel.EXCEPTION self java_outer_self.commonStrings_pCanvasImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload CanvasImageJPanel "process" 0 nil "")
(fn CanvasImageJPanel.initComponents [self]
  (set self.writeOverOriginalJCheckBox_pCanvasImageJPanel (JCheckBox.new))
  (set self.jPanel1_pCanvasImageJPanel ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result_pCanvasImageJPanel nil))
          (do
            (graphics:drawImage java_outer_self.result_pCanvasImageJPanel 0 0 (java_outer_self.result_pCanvasImageJPanel:getWidth nil) (java_outer_self.result_pCanvasImageJPanel:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics")
      o)))
  (set self.generateJButton_pCanvasImageJPanel (JButton.new))
  (set self.jLabel4_pCanvasImageJPanel (JLabel.new))
  (set self.jPanel2_pCanvasImageJPanel (JPanel.new))
  (set self.jLabel5_pCanvasImageJPanel (JLabel.new))
  (set self.widthReductionTextField_pCanvasImageJPanel (JTextField.new))
  (set self.jLabel6_pCanvasImageJPanel (JLabel.new))
  (set self.heightReductionTextField_pCanvasImageJPanel (JTextField.new))
  (set self.widthReductionTextField1_pCanvasImageJPanel (JTextField.new))
  (set self.jLabel7_pCanvasImageJPanel (JLabel.new))
  (set self.jLabel8_pCanvasImageJPanel (JLabel.new))
  (set self.heightReductionTextField1_pCanvasImageJPanel (JTextField.new))
  (self.writeOverOriginalJCheckBox_pCanvasImageJPanel:setSelected true)
  (self.writeOverOriginalJCheckBox_pCanvasImageJPanel:setText "Write Over Original")
  (self.writeOverOriginalJCheckBox_pCanvasImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.writeOverOriginalJCheckBoxActionPerformed self) java_outer_self) "writeOverOriginalJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pCanvasImageJPanel))
  (self.jPanel1_pCanvasImageJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 196 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.generateJButton_pCanvasImageJPanel:setText "Generate")
  (self.generateJButton_pCanvasImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel4_pCanvasImageJPanel:setText "Results:")
  (self.jLabel5_pCanvasImageJPanel:setText "Right:")
  (self.widthReductionTextField_pCanvasImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField_pCanvasImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.widthReductionTextFieldActionPerformed self) java_outer_self) "widthReductionTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel6_pCanvasImageJPanel:setText "Bottom")
  (self.heightReductionTextField_pCanvasImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField1_pCanvasImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField1_pCanvasImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.widthReductionTextField1ActionPerformed self) java_outer_self) "widthReductionTextField1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel7_pCanvasImageJPanel:setText "Top")
  (self.jLabel8_pCanvasImageJPanel:setText "Left:")
  (self.heightReductionTextField1_pCanvasImageJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (var jPanel2Layout (GroupLayout.new self.jPanel2_pCanvasImageJPanel))
  (self.jPanel2_pCanvasImageJPanel:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap") "addComponent" self.jLabel8_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.widthReductionTextField1_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.widthReductionTextField_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel7_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.heightReductionTextField1_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel6_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.heightReductionTextField_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE) "addContainerGap" 140 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (jPanel2Layout:createSequentialGroup) "addGap" 0 16 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6_pCanvasImageJPanel) "addComponent" self.heightReductionTextField_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel8_pCanvasImageJPanel) "addComponent" self.widthReductionTextField1_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel7_pCanvasImageJPanel) "addComponent" self.heightReductionTextField1_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel5_pCanvasImageJPanel) "addComponent" self.widthReductionTextField_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE)))))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2_pCanvasImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGap" 78 78 78)) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addContainerGap") "addComponent" self.jPanel1_pCanvasImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel4_pCanvasImageJPanel) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.writeOverOriginalJCheckBox_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.generateJButton_pCanvasImageJPanel))) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2_pCanvasImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.generateJButton_pCanvasImageJPanel) "addComponent" self.writeOverOriginalJCheckBox_pCanvasImageJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel4_pCanvasImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1_pCanvasImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload CanvasImageJPanel "initComponents" 0 nil "")
(fn CanvasImageJPanel.writeOverOriginalJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "writeOverOriginalJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn CanvasImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload CanvasImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn CanvasImageJPanel.widthReductionTextFieldActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "widthReductionTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn CanvasImageJPanel.widthReductionTextField1ActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "widthReductionTextField1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn CanvasImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pCanvasImageJPanel)
(java_overload CanvasImageJPanel "getImageProcessorInput" 0 nil "")
(fn CanvasImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pCanvasImageJPanel imageProcessorInput))
(do
  (java_overload CanvasImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
(fn CanvasImageJPanel.visit [self generatedBufferedImage name index]
  (self.logUtil:putF self.commonStrings_pCanvasImageJPanel.VISIT self self.commonStrings_pCanvasImageJPanel.VISIT)
  (set self.result_pCanvasImageJPanel generatedBufferedImage)
  (: (self:getParent) "repaint")
  (var file (. (self.imageProcessorInput_pCanvasImageJPanel:getFiles) (+ index 1)))
  (if (not (pick-values 1 (self.writeOverOriginalJCheckBox_pCanvasImageJPanel:isSelected)))
    (do
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings_pCanvasImageJPanel.PNG_EXTENSION 1 true) 0) 1))
      (set filePath ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" self.commonSeps_pCanvasImageJPanel.UNDERSCORE) "append" name) "append" self.imageStrings_pCanvasImageJPanel.PNG_EXTENSION)))
      (set file (File.new filePath))))
  (var isWritten (ImageIO.write self.result_pCanvasImageJPanel self.imageStrings_pCanvasImageJPanel.PNG file))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "File: ") "append" (: (StringUtil.getInstance) "toString" file)) "append" " Wrote: ") "appendboolean" isWritten)) self self.commonStrings_pCanvasImageJPanel.RUN)
  (values))
(do
  (java_overload CanvasImageJPanel "visit" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BufferedImage"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BufferedImage,ClassOrInterfaceType:String,INT:"))
CanvasImageJPanel

