[gd_scene format=3 uid="uid://cbcxyksjuwiu6"]

[ext_resource type="Script" uid="uid://dbytfunhhskdt" path="res://scripts/main.gd" id="1_0wfyh"]
[ext_resource type="PackedScene" uid="uid://cng1i5al5xg1u" path="res://scenes/levels/level1.tscn" id="2_0wfyh"]
[ext_resource type="PackedScene" uid="uid://bki6ic4dbujnp" path="res://scenes/intro_screen.tscn" id="2_tbgi4"]
[ext_resource type="Script" uid="uid://chmtcshashj31" path="res://scripts/hud.gd" id="3_jyhfs"]
[ext_resource type="FontFile" uid="uid://dhdc5he0yegrk" path="res://assets/fonts/C&C Red Alert [INET].ttf" id="4_tbgi4"]
[ext_resource type="PackedScene" uid="uid://dt1sh3110gmq3" path="res://scenes/game_over_screen.tscn" id="6_o6xl0"]
[ext_resource type="PackedScene" uid="uid://bkyev0oxyai8l" path="res://scenes/level_complete_screen.tscn" id="7_tipki"]
[ext_resource type="AudioStream" uid="uid://cbkjyyi7mxf0e" path="res://assets/sounds/music.ogg" id="8_tipki"]

[sub_resource type="LabelSettings" id="LabelSettings_o6xl0"]
font = ExtResource("4_tbgi4")
font_size = 55

[sub_resource type="LabelSettings" id="LabelSettings_tefeu"]
font = ExtResource("4_tbgi4")
font_size = 55

[node name="Main" type="Node2D" unique_id=569417723]
script = ExtResource("1_0wfyh")

[node name="LevelRoot" parent="." unique_id=1079068134 instance=ExtResource("2_0wfyh")]
position = Vector2(3, -1)

[node name="HUD" type="CanvasLayer" parent="." unique_id=1984711041 groups=["hud"]]
script = ExtResource("3_jyhfs")

[node name="MarginContainer" type="MarginContainer" parent="HUD" unique_id=785437736]
anchors_preset = 10
anchor_right = 1.0
offset_bottom = 23.0
grow_horizontal = 2

[node name="ScoreLabel" type="Label" parent="HUD/MarginContainer" unique_id=954171541]
layout_mode = 2
text = "Score: 0"
label_settings = SubResource("LabelSettings_o6xl0")
horizontal_alignment = 2

[node name="LivesLabel" type="Label" parent="HUD/MarginContainer" unique_id=1570313948]
layout_mode = 2
text = "Lives: 3"
label_settings = SubResource("LabelSettings_tefeu")

[node name="StartScene" parent="." unique_id=20930352 instance=ExtResource("2_tbgi4")]

[node name="GameOverScreen" parent="." unique_id=24918379 instance=ExtResource("6_o6xl0")]

[node name="LevelCompleteScreen" parent="." unique_id=902000145 instance=ExtResource("7_tipki")]

[node name="BGMPlayer" type="AudioStreamPlayer" parent="." unique_id=640478678]
stream = ExtResource("8_tipki")
autoplay = true
