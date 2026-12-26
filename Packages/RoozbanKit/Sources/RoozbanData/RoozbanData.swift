import CSQLite
import RoozbanCore

/// Module marker for persistence (SQLite wrapper, schema, repositories).
public enum RoozbanData {
    /// Proves the C target links; replaced by the real SQLite version in iOS-03.
    public static var nativeVersion: Int {
        Int(csqlite_placeholder_version())
    }
}
