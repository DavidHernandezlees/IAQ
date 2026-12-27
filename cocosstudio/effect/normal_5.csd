<GameFile>
  <PropertyGroup Name="normal_5" Type="Node" ID="f7b6a836-51c5-5bda-aa19-e5ae2a09d364" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="45" Speed="1" ActivedAnimationName="reflect">
        <Timeline ActionTag="1596228256" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
          <BoolFrame FrameIndex="45" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="1596228256" Property="FileData">
          <TextureFrame FrameIndex="10" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_1.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="13" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_2.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="16" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_3.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="19" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_4.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="22" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_5.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="25" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_6.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="28" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_7.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="31" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_8.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="34" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_9.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="37" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_10.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="40" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_11.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="43" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/5_12.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="1596228256" Property="BlendFunc">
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
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="1">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="1">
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
                  <AbstractNodeData Name="Sprite_1" ActionTag="1596228256" Tag="1540" IconVisible="False" Alpha="204" VisibleForFrame="False" ctype="SpriteObjectData">
                    <Size X="70" Y="70" />
                    <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                    <Position X="35" Y="35" />
                    <Scale ScaleX="1" ScaleY="1" />
                    <CColor A="255" R="255" G="255" B="255" />
                    <PrePosition X="0.5" Y="0.5" />
                    <PreSize X="1" Y="1" />
                    <FileData Type="PlistSubImage" Path="images/plist/img_effect/5_1.png" Plist="images/plist/img_effect.plist" />
                    <BlendFunc Src="1" Dst="1" />
                  </AbstractNodeData>
                </Children>
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/block_5.png" Plist="images/plist/img_candy.plist" />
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