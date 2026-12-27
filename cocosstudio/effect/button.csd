<GameFile>
  <PropertyGroup Name="button" Type="Node" ID="17661f79-c540-5b44-9d5a-5a120dab104b" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="150" Speed="1">
        <Timeline ActionTag="1156055325" Property="VisibleForFrame">
          <BoolFrame FrameIndex="110" Tween="False" Value="True" />
          <BoolFrame FrameIndex="150" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="-1760569658" Property="VisibleForFrame">
          <BoolFrame FrameIndex="70" Tween="False" Value="True" />
          <BoolFrame FrameIndex="100" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="314460030" Property="VisibleForFrame">
          <BoolFrame FrameIndex="40" Tween="False" Value="True" />
          <BoolFrame FrameIndex="70" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="-726399892" Property="VisibleForFrame">
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
          <BoolFrame FrameIndex="40" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="330702117" Property="Position">
          <PointFrame FrameIndex="147" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="330702117" Property="Scale">
          <ScaleFrame FrameIndex="110" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="147" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="330702117" Property="RotationSkew">
          <ScaleFrame FrameIndex="147" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="330702117" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="False" />
          <BoolFrame FrameIndex="110" Tween="False" Value="True" />
          <BoolFrame FrameIndex="147" Tween="False" Value="False" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="off4" StartIndex="10" EndIndex="40">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="off3" StartIndex="40" EndIndex="70">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="off2" StartIndex="70" EndIndex="100">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="110" EndIndex="150">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="93" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="bottom" ActionTag="92698814" Tag="97" IconVisible="False" LeftMargin="-37.5" RightMargin="-37.5" TopMargin="-37.5" BottomMargin="-37.5" ctype="SpriteObjectData">
            <Size X="75" Y="75" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/button.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="bg" ActionTag="-1879320251" Tag="95" IconVisible="False" LeftMargin="-42.5" RightMargin="-42.5" TopMargin="-46.5" BottomMargin="-38.5" ctype="SpriteObjectData">
            <Size X="85" Y="85" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="4" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="hole1" ActionTag="-1322616818" Tag="105" IconVisible="False" Alpha="0" LeftMargin="-20.7359009" RightMargin="6.7358999" TopMargin="-9.1873999" BottomMargin="-2.8125999" ctype="SpriteObjectData">
            <Size X="14" Y="12" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="-13.7358999" Y="3.1874001" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="hole2" ActionTag="-564227548" Tag="106" IconVisible="False" Alpha="0" LeftMargin="6" RightMargin="-20" TopMargin="-9.1873999" BottomMargin="-2.8125999" ctype="SpriteObjectData">
            <Size X="14" Y="12" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="13" Y="3.1874001" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="part1" ActionTag="1156055325" Tag="121" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="bg" ActionTag="414129964" Tag="2284" IconVisible="False" LeftMargin="-37.5" RightMargin="-37.5" TopMargin="-37.5" BottomMargin="-37.5" ctype="SpriteObjectData">
                <Size X="75" Y="75" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button_1.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="bar_x" ActionTag="1929641358" Tag="101" IconVisible="False" Alpha="0" LeftMargin="-23.0436993" RightMargin="-22.9563007" TopMargin="-16.2968006" BottomMargin="-6.7031999" ctype="SpriteObjectData">
                <Size X="46" Y="23" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="-0.0437" Y="4.7968001" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_x.png" Plist="images/plist/img_candy.plist" />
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
          <AbstractNodeData Name="part2" ActionTag="-1760569658" Tag="123" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="bg" ActionTag="-1084415949" Tag="2285" IconVisible="False" LeftMargin="-37.5" RightMargin="-37.5" TopMargin="-37.5" BottomMargin="-37.5" ctype="SpriteObjectData">
                <Size X="75" Y="75" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button_2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole3" ActionTag="1054491690" Tag="107" IconVisible="False" Alpha="0" LeftMargin="-6.3917999" RightMargin="-7.6082001" TopMargin="-22.3600006" BottomMargin="10.3599997" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0.6082" Y="16.3600006" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y1.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole4" ActionTag="1650988784" Tag="108" IconVisible="False" Alpha="0" LeftMargin="-6.4917002" RightMargin="-7.5082998" TopMargin="3.8002999" BottomMargin="-15.8002996" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0.5083" Y="-9.8002996" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y1.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="bar_y" ActionTag="-648676295" Tag="102" IconVisible="False" Alpha="0" LeftMargin="-12.0433998" RightMargin="-11.9566002" TopMargin="-28.2968006" BottomMargin="-18.7031994" ctype="SpriteObjectData">
                <Size X="24" Y="47" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="-0.0434" Y="4.7968001" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_x1.png" Plist="images/plist/img_candy.plist" />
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
          <AbstractNodeData Name="part3" ActionTag="314460030" Tag="120" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="bg" ActionTag="516824358" Tag="96" IconVisible="False" LeftMargin="-37.5" RightMargin="-37.5" TopMargin="-37.5" BottomMargin="-37.5" ctype="SpriteObjectData">
                <Size X="75" Y="75" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button_3.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole1" ActionTag="-757192398" Tag="109" IconVisible="False" Alpha="0" LeftMargin="-21.9039993" RightMargin="7.9039998" TopMargin="-5.0120001" BottomMargin="-6.9879999" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="-14.9040003" Y="-0.988" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole2" ActionTag="838913492" Tag="110" IconVisible="False" Alpha="0" LeftMargin="4.8316998" RightMargin="-18.8316994" TopMargin="-5.0120001" BottomMargin="-6.9879999" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="11.8317003" Y="-0.988" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="bar_x" ActionTag="1279458291" Tag="103" IconVisible="False" Alpha="0" LeftMargin="-24.3593006" RightMargin="-21.6406994" TopMargin="-11.4728003" BottomMargin="-11.5271997" ctype="SpriteObjectData">
                <Size X="46" Y="23" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="-1.3593" Y="-0.0272" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_x2.png" Plist="images/plist/img_candy.plist" />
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
          <AbstractNodeData Name="part4" ActionTag="-726399892" Tag="122" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="bg" ActionTag="-923127562" Tag="2286" IconVisible="False" LeftMargin="-37.5" RightMargin="-37.5" TopMargin="-37.5" BottomMargin="-37.5" ctype="SpriteObjectData">
                <Size X="75" Y="75" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button_4.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole3" ActionTag="15776521" Tag="111" IconVisible="False" Alpha="0" LeftMargin="-6.2444" RightMargin="-7.7556" TopMargin="-23.5300007" BottomMargin="11.5299997" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0.7556" Y="17.5300007" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="hole4" ActionTag="-1008503519" Tag="112" IconVisible="False" Alpha="0" LeftMargin="-6.3443999" RightMargin="-7.6556001" TopMargin="2.6301999" BottomMargin="-14.6302004" ctype="SpriteObjectData">
                <Size X="14" Y="12" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0.6556" Y="-8.6302004" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_y2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="bar_y" ActionTag="704491953" Tag="104" IconVisible="False" Alpha="0" LeftMargin="-12.0433998" RightMargin="-11.9566002" TopMargin="-28.2968006" BottomMargin="-18.7031994" ctype="SpriteObjectData">
                <Size X="24" Y="47" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="-0.0434" Y="4.7968001" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Button_x3.png" Plist="images/plist/img_candy.plist" />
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
          <AbstractNodeData Name="Particle_1" ActionTag="330702117" Tag="472" IconVisible="True" VisibleForFrame="False" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.7" ScaleY="0.7" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/particle_x_button.plist" Plist="" />
            <BlendFunc Src="770" Dst="1" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>