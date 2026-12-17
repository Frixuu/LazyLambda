// SPDX-License-Identifier: MIT
package;

import utest.Assert;
import utest.Test;

using lazylambda.Prelude;

class FoldTest extends Test {

    public function test__Strings_can_be_folded() {
    
        final src = ["he", "ll", "o ", "wor", "ld!"];
        final sb = src.iterator().fold(new StringBuf(), (b, s) -> {
            b.add(s);
            b;
        });
        
        Assert.equals("hello world!", sb.toString());
    }
    
    public function test__Integers_can_be_summed() {
        Assert.equals(0, ([]: Array<Int>).iterator().sum());
        Assert.equals(67, [67].iterator().sum());
        Assert.equals(10, (1...5).sum());
    }
    
    public function test__Floats_can_be_summed() {
        Assert.floatEquals(0.0, ([]: Array<Float>).iterator().sumFloat());
        Assert.floatEquals(6.7, [6.7].iterator().sumFloat());
        Assert.floatEquals(16.5, [1.1, 2.2, 3.3, 4.4, 5.5].iterator().sumFloat());
    }
}
