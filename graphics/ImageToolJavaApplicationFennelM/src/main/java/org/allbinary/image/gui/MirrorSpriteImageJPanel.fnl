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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MirrorSpriteImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.MirrorSpriteImageJPanel" MirrorSpriteImageJPanel)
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
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BufferedImageUtil2 (java_lazy "org.allbinary.media.image.BufferedImageUtil2"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var MirrorImageUtil (java_lazy "org.allbinary.media.image.MirrorImageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JLayeredPane (java_lazy "javax.swing.JLayeredPane"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var GroupLayout (java_lazy "org.jdesktop.layout.GroupLayout"))
(var LayoutStyle (java_lazy "org.jdesktop.layout.LayoutStyle"))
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
(set MirrorSpriteImageJPanel.__index MirrorSpriteImageJPanel)
(set MirrorSpriteImageJPanel.className "MirrorSpriteImageJPanel")
(set MirrorSpriteImageJPanel.javaClassName "org.allbinary.image.gui.MirrorSpriteImageJPanel")
(setmetatable MirrorSpriteImageJPanel {"__index" JPanel})
(set MirrorSpriteImageJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set MirrorSpriteImageJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn MirrorSpriteImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pMirrorSpriteImageJPanel (CommonStrings.getInstance))
  (set self.imageStrings_pMirrorSpriteImageJPanel (ImageStrings.getInstance))
  (if (= self.imageProcessorInput_pMirrorSpriteImageJPanel nil)
    (do
      (set self.imageProcessorInput_pMirrorSpriteImageJPanel nil)))
  (if (= self.result_pMirrorSpriteImageJPanel nil)
    (do
      (set self.result_pMirrorSpriteImageJPanel nil)))
  (if (= self.generateJButton_pMirrorSpriteImageJPanel nil)
    (do
      (set self.generateJButton_pMirrorSpriteImageJPanel nil)))
  (if (= self.horizontalJCheckBox_pMirrorSpriteImageJPanel nil)
    (do
      (set self.horizontalJCheckBox_pMirrorSpriteImageJPanel nil)))
  (if (= self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel nil)
    (do
      (set self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel nil)))
  (if (= self.jLabel2_pMirrorSpriteImageJPanel nil)
    (do
      (set self.jLabel2_pMirrorSpriteImageJPanel nil)))
  (if (= self.jLayeredPane1_pMirrorSpriteImageJPanel nil)
    (do
      (set self.jLayeredPane1_pMirrorSpriteImageJPanel nil)))
  (if (= self.jPanel1_pMirrorSpriteImageJPanel nil)
    (do
      (set self.jPanel1_pMirrorSpriteImageJPanel nil)))
  (if (= self.jPanel2_pMirrorSpriteImageJPanel nil)
    (do
      (set self.jPanel2_pMirrorSpriteImageJPanel nil)))
  (if (= self.jPanel3_pMirrorSpriteImageJPanel nil)
    (do
      (set self.jPanel3_pMirrorSpriteImageJPanel nil)))
  (if (= self.verticleJCheckBox_pMirrorSpriteImageJPanel nil)
    (do
      (set self.verticleJCheckBox_pMirrorSpriteImageJPanel nil)))
  (if (= self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel nil)
    (do
      (set self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel nil))))
(fn MirrorSpriteImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (MirrorSpriteImageJPanel._init_fields self)
  (self.logUtil:putF "Starting" self self.commonStrings_pMirrorSpriteImageJPanel.CONSTRUCTOR)
  (self:initComponents)
  (set self.imageProcessorInput_pMirrorSpriteImageJPanel imageProcessorInput)
  self)
(fn MirrorSpriteImageJPanel.new [...]
  (var self (setmetatable {} MirrorSpriteImageJPanel))
  (MirrorSpriteImageJPanel._jinit self ...)
  self)
(fn MirrorSpriteImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var generatedBufferedImageArray nil)
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (set generatedBufferedImageArray (: (MirrorImageUtil.getInstance) "getImages" (. bufferedImageArray (+ index 1)) (java_outer_self.verticleJCheckBox_pMirrorSpriteImageJPanel:isSelected) (java_outer_self.horizontalJCheckBox_pMirrorSpriteImageJPanel:isSelected)))
        (set java_outer_self.result_pMirrorSpriteImageJPanel (: (BufferedImageUtil2.getInstance) "createSpriteImage" generatedBufferedImageArray))
        (: (java_outer_self:getParent) "repaint")
        (var file (. (imageProcessorInput:getFiles) (+ index 1)))
        (if (not (pick-values 1 (java_outer_self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel:isSelected)))
          (do
            (var filePath (file:getAbsolutePath))
            (var extensionIndex (- (or (string.find filePath java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG_EXTENSION 1 true) 0) 1))
            (set filePath (.. ((. (require "allbinary_java") "to_string") (string.sub filePath (+ 0 1) extensionIndex)) (.. "_mirror" ((. (require "allbinary_java") "to_string") java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG_EXTENSION))))
            (logUtil:putF (.. "Renamed File: " ((. (require "allbinary_java") "to_string") filePath)) self java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN)
            (set file (File.new filePath))))
        (var isWritten (ImageIO.write java_outer_self.result_pMirrorSpriteImageJPanel java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG file))
        (logUtil:putF (.. "File: " (.. ((. (require "allbinary_java") "to_string") file) (.. " Wrote: " ((. (require "allbinary_java") "to_string") isWritten)))) self java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN)))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pMirrorSpriteImageJPanel.EXCEPTION self java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload MirrorSpriteImageJPanel "process" 0 nil "")
(fn MirrorSpriteImageJPanel.initComponents [self]
  (set self.jLayeredPane1_pMirrorSpriteImageJPanel (JLayeredPane.new))
  (set self.jPanel1_pMirrorSpriteImageJPanel ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result_pMirrorSpriteImageJPanel nil))
          (do
            (graphics:drawImage java_outer_self.result_pMirrorSpriteImageJPanel 0 0 (java_outer_self.result_pMirrorSpriteImageJPanel:getWidth nil) (java_outer_self.result_pMirrorSpriteImageJPanel:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics")
      o)))
  (set self.jPanel2_pMirrorSpriteImageJPanel (JPanel.new))
  (set self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel (JCheckBox.new))
  (set self.horizontalJCheckBox_pMirrorSpriteImageJPanel (JCheckBox.new))
  (set self.verticleJCheckBox_pMirrorSpriteImageJPanel (JCheckBox.new))
  (set self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel (JCheckBox.new))
  (set self.generateJButton_pMirrorSpriteImageJPanel (JButton.new))
  (set self.jPanel3_pMirrorSpriteImageJPanel (JPanel.new))
  (set self.jLabel2_pMirrorSpriteImageJPanel (JLabel.new))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pMirrorSpriteImageJPanel))
  (self.jPanel1_pMirrorSpriteImageJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 507 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 230 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel:setSelected true)
  (self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel:setText "Image Height Is Frame Size")
  (self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel:setEnabled false)
  (self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.imageHeightIsFrameSizeJCheckBoxActionPerformed self) java_outer_self) "imageHeightIsFrameSizeJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.horizontalJCheckBox_pMirrorSpriteImageJPanel:setSelected true)
  (self.horizontalJCheckBox_pMirrorSpriteImageJPanel:setText "Horizontal")
  (self.horizontalJCheckBox_pMirrorSpriteImageJPanel:setEnabled false)
  (self.verticleJCheckBox_pMirrorSpriteImageJPanel:setText "Verticle")
  (self.verticleJCheckBox_pMirrorSpriteImageJPanel:setEnabled false)
  (self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel:setText "Write Over Original")
  (self.generateJButton_pMirrorSpriteImageJPanel:setText "Generate")
  (self.generateJButton_pMirrorSpriteImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var jPanel2Layout (GroupLayout.new self.jPanel2_pMirrorSpriteImageJPanel))
  (self.jPanel2_pMirrorSpriteImageJPanel:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" self.verticleJCheckBox_pMirrorSpriteImageJPanel) "addPreferredGap" LayoutStyle.UNRELATED) "add" self.horizontalJCheckBox_pMirrorSpriteImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.generateJButton_pMirrorSpriteImageJPanel)))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (jPanel2Layout:createSequentialGroup) "add" (: (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.BASELINE) "add" self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" self.horizontalJCheckBox_pMirrorSpriteImageJPanel) "add" self.verticleJCheckBox_pMirrorSpriteImageJPanel) "add" self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel) "add" self.generateJButton_pMirrorSpriteImageJPanel GroupLayout.PREFERRED_SIZE 25 GroupLayout.PREFERRED_SIZE)) "addContainerGap")))
  (self.jLabel2_pMirrorSpriteImageJPanel:setText "Results:")
  (var jPanel3Layout (GroupLayout.new self.jPanel3_pMirrorSpriteImageJPanel))
  (self.jPanel3_pMirrorSpriteImageJPanel:setLayout jPanel3Layout)
  (jPanel3Layout:setHorizontalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (jPanel3Layout:createSequentialGroup) "add" self.jLabel2_pMirrorSpriteImageJPanel) "addContainerGap" 448 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel3Layout:setVerticalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" self.jLabel2_pMirrorSpriteImageJPanel))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (layout:createParallelGroup GroupLayout.LEADING) "add" GroupLayout.TRAILING (: (: (: (layout:createSequentialGroup) "addContainerGap") "add" self.jPanel3_pMirrorSpriteImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addContainerGap")) "add" self.jPanel1_pMirrorSpriteImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (layout:createSequentialGroup) "add" self.jPanel2_pMirrorSpriteImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (layout:createSequentialGroup) "add" self.jPanel2_pMirrorSpriteImageJPanel GroupLayout.PREFERRED_SIZE 25 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.jPanel3_pMirrorSpriteImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.jPanel1_pMirrorSpriteImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload MirrorSpriteImageJPanel "initComponents" 0 nil "")
(fn MirrorSpriteImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload MirrorSpriteImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MirrorSpriteImageJPanel.imageHeightIsFrameSizeJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload MirrorSpriteImageJPanel "imageHeightIsFrameSizeJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MirrorSpriteImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pMirrorSpriteImageJPanel)
(java_overload MirrorSpriteImageJPanel "getImageProcessorInput" 0 nil "")
(fn MirrorSpriteImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pMirrorSpriteImageJPanel imageProcessorInput))
(do
  (java_overload MirrorSpriteImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
MirrorSpriteImageJPanel

