using Godot;
using System;

public partial class dropDown : Control
{
	private OptionButton drop_down_menu;

	public override void _Ready()
	{
		drop_down_menu = GetNode<OptionButton>("HBoxContainer/OptionButton");
		AddItems();
	}

	private void AddItems()
	{
		drop_down_menu.AddItem("1920 x 1080");
		drop_down_menu.AddItem("1600 x 900");
		drop_down_menu.AddItem("1920 x 720");
	}
}				
