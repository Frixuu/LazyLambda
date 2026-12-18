// SPDX-License-Identifier: MIT OR Unlicense
package scripts;

function main(): Void {

    final now = Date.now();
    final fileName = DateTools.format(now, "lazylambda-%Y%m%d-%H%M%S.zip");
    Sys.command("zip", [
        "-r",
        fileName,
        "src",
        "extraParams.hxml",
        "haxelib.json",
        "LICENSE.txt",
        "README.md",
    ]);
}
