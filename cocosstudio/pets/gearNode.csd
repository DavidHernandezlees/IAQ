<GameFile>
  <PropertyGroup Name="gearNode" Type="Node" ID="7f524842-1d60-5bdb-870a-3cf032736b5d" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="30" Speed="0.1667" ActivedAnimationName="rotate">
        <Timeline ActionTag="413560265" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="413560265" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="360" Y="360">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1343599296" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1343599296" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1343599296" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="360" Y="360">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="rotate" StartIndex="0" EndIndex="30">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="985" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="Node_1" ActionTag="183476684" Tag="988" IconVisible="True" RotationSkewX="30" RotationSkewY="30" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="Sprite_1_0" ActionTag="413560265" Tag="987" IconVisible="False" RotationSkewX="360" RotationSkewY="360" LeftMargin="-10.7586002" RightMargin="-99.2414017" TopMargin="-169.308197" BottomMargin="58.3082008" ctype="SpriteObjectData">
                <Size X="110" Y="111" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="44.2414017" Y="113.808197" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="pets/ui/xiao.png" Plist="pets/img_ui.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="Sprite_1" ActionTag="-1343599296" Tag="986" IconVisible="False" LeftMargin="-79" RightMargin="-79" TopMargin="-79.5" BottomMargin="-79.5" ctype="SpriteObjectData">
                <Size X="158" Y="159" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="pets/ui/da .png" Plist="pets/img_ui.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.6" ScaleY="0.6" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>