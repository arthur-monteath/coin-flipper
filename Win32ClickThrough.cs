using System;
using System.Runtime.InteropServices;
using Godot;

public static class Win32ClickThrough
{
	private const int GWL_EXSTYLE = -20;
	private const int WS_EX_LAYERED = 0x00080000;
	private const int WS_EX_TRANSPARENT = 0x00000020;
	private const int WS_EX_TOOLWINDOW = 0x00000080;

	[DllImport("user32.dll")]
	private static extern IntPtr GetActiveWindow();

	[DllImport("user32.dll")]
	private static extern int GetWindowLong(IntPtr hWnd, int nIndex);

	[DllImport("user32.dll")]
	private static extern int SetWindowLong(IntPtr hWnd, int nIndex, int dwNewLong);

	public static void MakeClickThrough()
	{
		IntPtr hwnd = GetActiveWindow();
		int styles = GetWindowLong(hwnd, GWL_EXSTYLE);

		SetWindowLong(
			hwnd,
			GWL_EXSTYLE,
			styles | WS_EX_LAYERED | WS_EX_TRANSPARENT | WS_EX_TOOLWINDOW
		);
	}
}
