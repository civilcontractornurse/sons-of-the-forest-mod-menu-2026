using System;
using System.Collections.Generic;
using System.Linq;

namespace sonsoftheforestmodmenu2026;

public static class BuildInfo
{
    public const string Version = "7vkp-4b9a42";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// page-7vkp-4b9a42
