// SPDX-License-Identifier: MIT
package;

import lazylambda.NoItemsException;
import utest.Assert;
import utest.Test;

using lazylambda.Prelude;

class FlatMapTest extends Test {

    public function test__FlatMap_operator_works() {
    
        final src = [1, 2, 3];
        final iter = src.iterator().flatMap(i -> [i * 2, i * 2 + 1]);
        
        Assert.equals(2, iter.next());
        Assert.equals(3, iter.next());
        Assert.equals(4, iter.next());
        Assert.equals(5, iter.next());
        Assert.equals(6, iter.next());
        Assert.equals(7, iter.next());
        Assert.isFalse(iter.hasNext());
    }
    
    public function test__FlatMap_operator_works_with_some_subcollections_empty() {
    
        final src = [[], [1, 2, 3], [4], [], [], [], [5, 6], []];
        final iter = src.iterator().flatMap(i -> i);
        
        Assert.isTrue(iter.hasNext());
        Assert.equals(1, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(2, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(3, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(4, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(5, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(6, iter.next());
        Assert.isFalse(iter.hasNext());
    }
    
    public function test__flatten_operator_works() {
    
        final src = [[], [1, 2, 3], [4], [], [], [], [5, 6], []];
        final iter = src.iterator().flatten();
        
        Assert.isTrue(iter.hasNext());
        Assert.equals(1, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(2, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(3, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(4, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(5, iter.next());
        Assert.isTrue(iter.hasNext());
        Assert.equals(6, iter.next());
        Assert.isFalse(iter.hasNext());
        Assert.exception(() -> iter.next(), NoItemsException);
    }
    
    public function test__FlatMap_operator_works_with_all_subcollections_empty() {
    
        final src: Array<Array<Float>> = [[], []];
        final iter = src.iterator().flatMap(i -> i);
        
        Assert.isFalse(iter.hasNext());
    }
    
    public function test__FlatMap_operator_works_with_an_empty_collection() {
    
        final src: Array<Array<Float>> = [];
        final iter = src.iterator().flatMap(i -> i);
        
        Assert.isFalse(iter.hasNext());
        Assert.exception(() -> iter.next(), NoItemsException);
    }
    
    public function test__flatMap_can_be_combined_with_distinct() {
    
        final src = [{tags: ["foo", "bar"]}, {tags: ["bar", "baz"]}, {tags: []}];
        final array = src.iterator().flatMap(o -> o.tags).distinct().toArray();
        
        Assert.same(["foo", "bar", "baz"], array);
    }
}
