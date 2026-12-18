// SPDX-License-Identifier: MIT
package;

import utest.Assert;
import utest.Test;

using lazylambda.Prelude;

class MatchTest extends Test {

    public function test__Any_short_circuits() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isTrue(iter.anyMatch(i -> i >= 60));
        Assert.equals(31, iter.next());
    }
    
    public function test__Any_fails_on_no_matches() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isFalse(iter.anyMatch(i -> i > 60));
    }
    
    @:noMutate("BooleanLiteral")
    public function test__anyMatch_always_fails_when_iterator_is_empty() {
        Assert.isFalse(([]: Array<Int>).iterator().anyMatch(_ -> true));
        Assert.isFalse(([]: Array<Int>).iterator().anyMatch(_ -> false));
    }
    
    public function test__All_short_circuits() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isFalse(iter.allMatch(i -> i < 60));
        Assert.equals(31, iter.next());
    }
    
    public function test__All_works_when_every_item_matches() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isTrue(iter.allMatch(i -> i <= 60));
    }
    
    @:noMutate("BooleanLiteral")
    public function test__allMatch_always_succeeds_when_iterator_is_empty() {
        Assert.isTrue(([]: Array<Int>).iterator().allMatch(_ -> true));
        Assert.isTrue(([]: Array<Int>).iterator().allMatch(_ -> false));
    }
    
    public function test__None_short_circuits() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isFalse(iter.noneMatch(i -> i >= 60));
        Assert.equals(31, iter.next());
    }
    
    public function test__None_works_when_no_item_matches() {
        final iter = [20, 40, 60, 31].iterator();
        Assert.isTrue(iter.noneMatch(i -> i > 60));
    }
    
    @:noMutate("BooleanLiteral")
    public function test__noneMatch_always_succeeds_when_iterator_is_empty() {
        Assert.isTrue(([]: Array<Int>).iterator().noneMatch(_ -> true));
        Assert.isTrue(([]: Array<Int>).iterator().noneMatch(_ -> false));
    }
}
