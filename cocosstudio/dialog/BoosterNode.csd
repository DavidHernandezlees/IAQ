<GameFile>
  <PropertyGroup Name="BoosterNode" Type="Node" ID="2f8d4b08-893e-5ad3-85c6-796cb1b2ba38" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="390" Speed="1" ActivedAnimationName="show">
        <Timeline ActionTag="-1502206515" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
        </Timeline>
        <Timeline ActionTag="781209081" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
        </Timeline>
        <Timeline ActionTag="1413416046" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0.0108">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="390" Tween="True" X="360" Y="360.0108032">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="1413416046" Property="Alpha">
          <IntFrame FrameIndex="0" Tween="True" Value="153">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="1413416046" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="show" StartIndex="10" EndIndex="390">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="unshow" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="48" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="Particle_2" ActionTag="-1502206515" Tag="131" IconVisible="True" VisibleForFrame="False" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.64" ScaleY="0.64" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/booster_bg1.plist" Plist="" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="Particle_1" ActionTag="781209081" Tag="130" IconVisible="True" VisibleForFrame="False" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.5" ScaleY="0.5" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/booster_bg2.plist" Plist="" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="btn" ActionTag="-1864746569" Tag="301" IconVisible="False" TouchEnable="True" LeftMargin="-66" RightMargin="-66" TopMargin="-62" BottomMargin="-70" Scale9Enable="False" Scale9OriginX="15" Scale9OriginY="11" Scale9Width="102" Scale9Height="110" LeftEage="15" RightEage="15" TopEage="11" BottomEage="11" DisplayState="True" FontSize="14" OutlineEnabled="False" OutlineSize="1" ShadowEnabled="False" ShadowOffsetX="2" ShadowOffsetY="-2" ShadowBlurRadius="0" ButtonText="" ctype="ButtonObjectData">
            <Size X="132" Y="132" />
            <Children>
              <AbstractNodeData Name="selected" ActionTag="1413416046" Tag="138" IconVisible="False" Alpha="153" VisibleForFrame="False" RotationSkewX="0" RotationSkewY="0.0108" LeftMargin="-83.0400009" RightMargin="-84.9599991" TopMargin="-46.9339981" BottomMargin="-51.0660019" ctype="SpriteObjectData">
                <Size X="300" Y="230" />
                <AnchorPoint ScaleX="0.4968" ScaleY="0.5242" />
                <Position X="66" Y="69.5" />
                <Scale ScaleX="0.5394" ScaleY="0.705" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5265" />
                <PreSize X="2.2727001" Y="1.7424001" />
                <FileData Type="PlistSubImage" Path="images/plist/img_effect/Character_Shine.png" Plist="images/plist/img_effect.plist" />
                <BlendFunc Src="1" Dst="1" />
              </AbstractNodeData>
              <AbstractNodeData Name="icon" ActionTag="-1982853237" Tag="51" IconVisible="False" RotationSkewX="0" RotationSkewY="0.0017" LeftMargin="12.1254997" RightMargin="13.8745003" TopMargin="3.2509999" BottomMargin="21.7490005" ctype="SpriteObjectData">
                <Size X="106" Y="107" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="65.1255035" Y="75.2490005" />
                <Scale ScaleX="0.9" ScaleY="0.9" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.4934" Y="0.5701" />
                <PreSize X="0.803" Y="0.8106" />
                <FileData Type="PlistSubImage" Path="images/plist/img_atlas2/Item_1.png" Plist="images/plist/img_atlas2.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="count_bg" ActionTag="1390181115" Tag="53" IconVisible="False" VisibleForFrame="False" LeftMargin="50.9396019" RightMargin="41.0603981" TopMargin="97.5671005" BottomMargin="-5.5671" ctype="SpriteObjectData">
                <Size X="40" Y="40" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70.9395981" Y="14.4329004" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5374" Y="0.1093" />
                <PreSize X="0.303" Y="0.303" />
                <FileData Type="PlistSubImage" Path="images/plist/img_atlas2/Spookiz_Ui_70_1.png" Plist="images/plist/img_atlas2.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="Image_1" ActionTag="-615022325" Tag="1067" IconVisible="False" LeftMargin="22.9218006" RightMargin="22.0781994" TopMargin="114.9873962" BottomMargin="-57.9874001" Scale9Enable="False" Scale9OriginX="27" Scale9OriginY="13" Scale9Width="33" Scale9Height="49" LeftEage="27" RightEage="27" TopEage="13" BottomEage="13" ctype="ImageViewObjectData">
                <Size X="87" Y="75" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="66.4217987" Y="-20.4874001" />
                <Scale ScaleX="0.7947" ScaleY="0.8084" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5032" Y="-0.1552" />
                <PreSize X="0.6591" Y="0.5682" />
                <FileData Type="Normal" Path="images/plist/UI/UI_Coin.png" Plist="" />
              </AbstractNodeData>
              <AbstractNodeData Name="lbl_count" ActionTag="-2140141013" Tag="52" IconVisible="False" LeftMargin="59.1204987" RightMargin="57.8795013" TopMargin="137.4985962" BottomMargin="-37.4986" LabelText="3" ctype="TextBMFontObjectData">
                <Size X="15" Y="32" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="66.6204987" Y="-21.4986" />
                <Scale ScaleX="1.5698" ScaleY="1.2438" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5047" Y="-0.1629" />
                <PreSize X="0.1136" Y="0.2424" />
                <LabelBMFontFile_CNB Type="Normal" Path="Font/fnt_common.fnt" Plist="" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="-4" />
            <Scale ScaleX="0.9" ScaleY="0.9" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <OutlineColor A="255" R="255" G="0" B="0" />
            <ShadowColor A="255" R="110" G="110" B="110" />
            <TextColor A="255" R="65" G="65" B="70" />
            <DisabledFileData Type="Default" Path="Default/Button_Disable.png" Plist="" />
            <PressedFileData Type="Normal" Path="images/plist/UI/UI_buttne-item-b.png" Plist="" />
            <NormalFileData Type="Normal" Path="images/plist/UI/UI_buttne-item-b.png" Plist="" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>