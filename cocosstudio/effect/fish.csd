<GameFile>
  <PropertyGroup Name="fish" Type="Node" ID="79ba2f1b-b000-5c52-bbf6-88266eafd1c3" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="45" Speed="0.9167">
        <Timeline ActionTag="372148031" Property="Alpha">
          <IntFrame FrameIndex="0" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="25" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="33" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="45" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="372148031" Property="Position">
          <PointFrame FrameIndex="33" Tween="True" X="-0.455" Y="1.8217">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="40" Tween="True" X="3.3636999" Y="34.7033005">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="45" Tween="True" X="-0.455" Y="1.8217">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="372148031" Property="Scale">
          <ScaleFrame FrameIndex="33" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="40" Tween="True" X="1.3181" Y="1.3181">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="45" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="372148031" Property="RotationSkew">
          <ScaleFrame FrameIndex="33" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="40" Tween="True" X="-4.8973999" Y="-4.8973999">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="45" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="423387933" Property="Alpha">
          <IntFrame FrameIndex="13" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="20" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="25" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="35" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1307599986" Property="Alpha">
          <IntFrame FrameIndex="5" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="20" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1307599986" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="-34">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="0" Y="-34">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1307599986" Property="Scale">
          <ScaleFrame FrameIndex="5" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="13" Tween="True" X="0.9464" Y="1.1473">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1307599986" Property="AnchorPoint">
          <ScaleFrame FrameIndex="13" Tween="True" X="0.5" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="to1" StartIndex="5" EndIndex="20">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="to2" StartIndex="25" EndIndex="45">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="3" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="2" ActionTag="372148031" Tag="14" IconVisible="False" Alpha="0" LeftMargin="-34.4550018" RightMargin="-33.5449982" TopMargin="-35.821701" BottomMargin="-32.178299" ctype="SpriteObjectData">
            <Size X="68" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="-0.455" Y="1.8217" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/fish2/small3.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="1" ActionTag="423387933" Tag="12" IconVisible="False" Alpha="0" LeftMargin="-34" RightMargin="-34" TopMargin="-34" BottomMargin="-34" ctype="SpriteObjectData">
            <Size X="68" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/fish2/s2.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="0" ActionTag="-1307599986" Tag="11" IconVisible="False" LeftMargin="-34" RightMargin="-34" TopMargin="-34" BottomMargin="-34" ctype="SpriteObjectData">
            <Size X="68" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0" />
            <Position X="0" Y="-34" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/fish2/s1.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>