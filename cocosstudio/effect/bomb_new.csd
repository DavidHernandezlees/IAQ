<GameFile>
  <PropertyGroup Name="bomb_new" Type="Node" ID="df2aec25-b17f-56b5-9589-cd494e071cee" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="165" Speed="1">
        <Timeline ActionTag="-677417958" Property="Scale">
          <ScaleFrame FrameIndex="115" Tween="True" X="1.05" Y="1.05">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="128" Tween="True" X="1.3017" Y="1.3017">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="138" Tween="True" X="1.1177" Y="1.1177">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="152" Tween="True" X="1.2299" Y="1.2299">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="165" Tween="True" X="1.05" Y="1.05">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-677417958" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="25" Tween="True" X="-5" Y="-5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="55" Tween="True" X="5" Y="5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="105" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="115" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="128" Tween="True" X="-4.5865998" Y="-4.5865998">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="138" Tween="True" X="2" Y="2">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="152" Tween="True" X="-1" Y="-1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="165" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1894613105" Property="Scale">
          <ScaleFrame FrameIndex="115" Tween="True" X="0.75" Y="0.75">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="128" Tween="True" X="0.9298" Y="0.9298">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="138" Tween="True" X="0.7983" Y="0.7983">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="152" Tween="True" X="0.8785" Y="0.8785">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="165" Tween="True" X="0.75" Y="0.75">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1894613105" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="25" Tween="True" X="-5" Y="-5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="55" Tween="True" X="5" Y="5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="105" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="115" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="128" Tween="True" X="-4.5865998" Y="-4.5865998">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="138" Tween="True" X="2" Y="2">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="152" Tween="True" X="-1" Y="-1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="165" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="10" EndIndex="105">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="urgent" StartIndex="115" EndIndex="165">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="35" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="candy" ActionTag="-677417958" Tag="89" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1.05" ScaleY="1.05" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/block_bomb_0.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="bubble" ActionTag="-1894613105" Tag="88" IconVisible="False" LeftMargin="-64" RightMargin="-64" TopMargin="-64" BottomMargin="-64" ctype="SpriteObjectData">
            <Size X="128" Y="128" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.75" ScaleY="0.75" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/bomb_bubble.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>