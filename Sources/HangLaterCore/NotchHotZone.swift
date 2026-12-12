import CoreGraphics
import Foundation

public enum NotchHotZone {
    public static let hoverDelay: TimeInterval = 0.4

    /// Returns a global-screen-coordinate trigger covering the camera housing and
    /// a small visible margin on each side. Screens without a top safe-area inset
    /// deliberately have no trigger.
    public static func activationRect(screenFrame: CGRect,
                                      safeAreaTop: CGFloat,
                                      auxiliaryTopLeftArea: CGRect?,
                                      auxiliaryTopRightArea: CGRect?,
                                      horizontalMargin: CGFloat = 24) -> CGRect? {
        guard safeAreaTop > 0,
              let left = auxiliaryTopLeftArea,
              let right = auxiliaryTopRightArea,
              left.maxX < right.minX else { return nil }

        let minX = max(screenFrame.minX, left.maxX - horizontalMargin)
        let maxX = min(screenFrame.maxX, right.minX + horizontalMargin)
        guard maxX > minX else { return nil }
        return CGRect(x: minX,
                      y: screenFrame.maxY - safeAreaTop,
                      width: maxX - minX,
                      height: safeAreaTop)
    }

    public static func shouldReveal(hoverDuration: TimeInterval, isDragging: Bool) -> Bool {
        isDragging || hoverDuration >= hoverDelay
    }
}
