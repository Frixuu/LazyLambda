// SPDX-License-Identifier: MIT
package;

import haxe.Exception;
import haxe.ds.Option;
import utest.Assert;
import utest.Test;

using lazylambda.Prelude;

class ReduceTest extends Test {

    public function test__Strings_can_be_reduced() {
        final src: Array<String> = ["he", "ll", "o ", "wor", "ld!"];
        Assert.same(Some("hello world!"), (src.iterator().reduce((a, s) -> a + s): Null<Dynamic>));
        Assert.equals("hello world!", src.iterator().reduceOrNull((a, s) -> a + s));
        Assert.equals("hello world!", src.iterator().reduceOrThrow((a, s) -> a + s));
    }
    
    public function test__Empty_iterator_is_treated_appropriately() {
        final src: Array<String> = [];
        Assert.equals(None, (src.iterator().reduce((a, s) -> a + s): Null<Dynamic>));
        Assert.equals(null, src.iterator().reduceOrNull((a, s) -> a + s));
        Assert.raises(() -> src.iterator().reduceOrThrow((a, s) -> a + s), Exception);
    }
    
    public function test__minOrNull_works_with_integers() {
        final src: Array<Int> = [8, 5, 99, -1, 0, 67];
        Assert.equals(-1, src.iterator().minOrNull());
    }
    
    public function test__minOrNull_works_with_no_integers() {
        final src: Array<Int> = [];
        Assert.equals(null, src.iterator().minOrNull());
    }
    
    public function test__minOrNull_works_with_floats() {
        final src: Array<Float> = [8.1, 5.0, 99.8, -1.2, 0.1, 6.7];
        Assert.floatEquals(-1.2, src.iterator().minOrNull());
    }
    
    public function test__minOrNull_works_with_no_floats() {
        final src: Array<Float> = [];
        Assert.equals(null, src.iterator().minOrNull());
    }
}
