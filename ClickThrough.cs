using Godot;
using System;

public partial class ClickThrough : Node
{
	public override void _Ready()
	{
		CallDeferred(nameof(EnableClickThrough));
	}

	private void EnableClickThrough()
	{
		Win32ClickThrough.MakeClickThrough();
	}
}
