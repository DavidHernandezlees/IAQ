<GameFile>
  <PropertyGroup Name="keybag" Type="Node" ID="a71d40b4-285c-5d74-a7e3-67ca99324748" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="30" Speed="1" ActivedAnimationName="explode">
        <Timeline ActionTag="-1222068988" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="21" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1222068988" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="5" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="21" Tween="True" X="1.2" Y="1.2">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1222068988" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="21" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1222068988" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="5" Tween="False" Value="True" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
          <BoolFrame FrameIndex="21" Tween="False" Value="False" />
          <BoolFrame FrameIndex="30" Tween="False" Value="True" />
        </Timeline>
        <Timeline ActionTag="218663342" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="21" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="218663342" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="1.2" Y="1.2">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="5" Tween="True" X="1.2" Y="1.2">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="21" Tween="True" X="1.2" Y="1.2">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="218663342" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="21" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="218663342" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="5" Tween="False" Value="False" />
          <BoolFrame FrameIndex="10" Tween="False" Value="False" />
          <BoolFrame FrameIndex="21" Tween="False" Value="True" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="10" EndIndex="30">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="119" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="body" ActionTag="-996505391" Tag="192" IconVisible="True" TopMargin="-7" BottomMargin="7" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="Sprite_1" ActionTag="-1222068988" Tag="120" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
                <Size X="70" Y="70" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/key-gabang.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="Sprite_2" ActionTag="218663342" Tag="121" IconVisible="False" VisibleForFrame="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
                <Size X="70" Y="70" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1.2" ScaleY="1.2" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/key-gabang_opne.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="7" />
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