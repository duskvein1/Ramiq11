using System;
using System.Runtime.InteropServices;

public static class NvidiaColor {
    [DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
    [DllImport("nvapi64.dll", EntryPoint="nvapi_QueryInterface", CallingConvention=CallingConvention.Cdecl)]
    private static extern IntPtr Query(uint id);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)]
    private delegate int Initialize();
    [UnmanagedFunctionPointer(CallingConvention.Cdecl, CharSet=CharSet.Ansi)]
    private delegate int Lookup(string device, out IntPtr handle);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)]
    private delegate int Color(IntPtr handle, uint output, ref Levels value);
    [StructLayout(LayoutKind.Sequential)]
    public struct Levels {
        public int Version, Current, Minimum, Maximum, Neutral;
    }
    private static T Function<T>(uint id) where T : class {
        IntPtr ptr = Query(id);
        if (ptr == IntPtr.Zero) throw new NotSupportedException("Driver has no matching NVIDIA color interface.");
        return Marshal.GetDelegateForFunctionPointer(ptr, typeof(T)) as T;
    }
    private static void Check(int status) {
        if (status != 0) throw new InvalidOperationException("NVIDIA driver returned status " + status);
    }
    public static IntPtr Open(string device) {
        Check(Function<Initialize>(0x0150E828)());
        IntPtr handle;
        Check(Function<Lookup>(0x35C29134)(device, out handle));
        return handle;
    }
    public static Levels Read(IntPtr handle) {
        Levels levels = new Levels { Version = (1 << 16) | Marshal.SizeOf(typeof(Levels)) };
        Check(Function<Color>(0x0E45002D)(handle, 0, ref levels));
        return levels;
    }
    public static void Write(IntPtr handle, int value) {
        Levels levels = Read(handle);
        if (value < levels.Minimum || value > levels.Maximum) throw new ArgumentOutOfRangeException("value");
        levels.Current = value;
        Check(Function<Color>(0x4A82C2B1)(handle, 0, ref levels));
        if (Read(handle).Current != value) throw new InvalidOperationException("Driver did not confirm the requested level.");
    }
}
