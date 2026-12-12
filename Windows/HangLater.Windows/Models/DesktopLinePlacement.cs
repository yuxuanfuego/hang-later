namespace HangLater.Windows.Models;

public readonly record struct DesktopLineBounds(int X, int Y, int Width, int Height);

public static class DesktopLinePlacement
{
    public static DesktopLineBounds PhysicalBounds(
        int workingLeft,
        int workingTop,
        int workingWidth,
        int workingHeight,
        double dpiScaleY,
        double verticalPosition)
    {
        var safeScale = Math.Max(0.5, dpiScaleY);
        var height = Math.Min(
            (int)Math.Round(330 * safeScale),
            (int)Math.Round(workingHeight * 0.38));
        height = Math.Max(1, Math.Min(workingHeight, height));
        var position = Math.Clamp(verticalPosition, 0, 1);
        var y = workingTop + (int)Math.Round((workingHeight - height) * position);
        return new DesktopLineBounds(workingLeft, y, workingWidth, height);
    }
}
