[gd_scene format=3 uid="uid://bki6ic4dbujnp"]

[ext_resource type="Script" uid="uid://btvf0jgtbjtpg" path="res://scripts/startscreen.gd" id="1_m3gk3"]
[ext_resource type="FontFile" uid="uid://dhdc5he0yegrk" path="res://assets/fonts/C&C Red Alert [INET].ttf" id="2_q1oon"]

[sub_resource type="LabelSettings" id="LabelSettings_q1oon"]
font = ExtResource("2_q1oon")
font_size = 38

[node name="StartScene" type="Control" unique_id=20930352]
layout_mode = 3
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
grow_horizontal = 2
grow_vertical = 2
script = ExtResource("1_m3gk3")

[node name="TitleLabel" type="Label" parent="." unique_id=189767147]
layout_mode = 0
offset_left = 17.0
offset_top = 74.0
offset_right = 1256.0
offset_bottom = 450.0
scale = Vector2(0.94605905, 0.9750208)
text = "Sunny was a happy sunflower until the fungi moved in.
They brought terrible jokes, worse punchlines, and way too much confidence.

Every day it was something.

After a while, Sunny learned two things:
fungi never stop talking,
and getting smacked does not improve their material."
label_settings = SubResource("LabelSettings_q1oon")
vertical_alignment = 1

[node name="StartButton" type="Button" parent="." unique_id=248300067]
layout_mode = 0
offset_left = 536.0
offset_top = 495.0
offset_right = 582.0
offset_bottom = 526.0
scale = Vector2(1.8219639, 2.195352)
text = "Start"
