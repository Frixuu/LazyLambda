// SPDX-License-Identifier: MIT
package;

import utest.Assert;
import utest.Test;

using lazylambda.Prelude;

class JoinTest extends Test {

    public function test__join_works_with_implicit_prefix_and_suffix() {
        final src = ["Hello", "everyone", "!"];
        Assert.equals("Hello everyone !", src.iterator().join(" "));
    }
    
    public function test__join_works_with_explicit_prefix_and_suffix() {
        final src = ["Hello", "everyone", "!"];
        Assert.equals("(Hello everyone !)", src.iterator().join(" ", "(", ")"));
    }
}
