<GameFile>
  <PropertyGroup Name="normal_2" Type="Node" ID="e6f83946-afe1-51ac-8e61-53d85b9466a1" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="45" Speed="1" ActivedAnimationName="reflect">
        <Timeline ActionTag="-805509889" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
          <BoolFrame FrameIndex="45" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="-805509889" Property="FileData">
          <TextureFrame FrameIndex="10" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_1.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="13" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_2.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="16" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_3.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="19" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_4.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="22" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_5.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="25" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_6.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="28" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_7.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="31" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_8.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="34" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_9.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="37" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_10.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="40" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_11.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="43" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/2_12.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="-805509889" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="10" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="13" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="16" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="19" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="22" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="25" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="28" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="31" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="34" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="37" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="40" Tween="False" Src="1" Dst="1" />
          <BlendFuncFrame FrameIndex="43" Tween="False" Src="1" Dst="1" />
        </Timeline>
        <Timeline ActionTag="-1833717084" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="648178042" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="648178042" Property="Scale">
          <ScaleFrame FrameIndex="5" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="648178042" Property="RotationSkew">
          <ScaleFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="reflect" StartIndex="10" EndIndex="45">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="195" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="_body" ActionTag="648178042" Tag="199" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="block_5_10" ActionTag="-1833717084" Tag="208" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
                <Size X="70" Y="70" />
                <Children>
                  <AbstractNodeData Name="Sprite_1" ActionTag="-805509889" Tag="1513" IconVisible="False" Alpha="204" VisibleForFrame="False" ctype="SpriteObjectData">
                    <Size X="70" Y="70" />
                    <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                    <Position X="35" Y="35" />
                    <Scale ScaleX="1" ScaleY="1" />
                    <CColor A="255" R="255" G="255" B="255" />
                    <PrePosition X="0.5" Y="0.5" />
                    <PreSize X="1" Y="1" />
                    <FileData Type="PlistSubImage" Path="images/plist/img_effect/2_1.png" Plist="images/plist/img_effect.plist" />
                    <BlendFunc Src="1" Dst="1" />
                  </AbstractNodeData>
                </Children>
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/block_2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>