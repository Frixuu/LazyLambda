// SPDX-License-Identifier: MIT
package;

import utest.Runner;
import utest.ui.Report;

final class TestSuiteMain {

    private static function main() {
    
        final runner = new Runner();
        #if instrument
        runner.onComplete.add(_ -> {
            instrument.coverage.Coverage.endCoverage();
        });
        #end
        
        runner.addCase(new CollectTest());
        runner.addCase(new CountTest());
        runner.addCase(new DistinctTest());
        runner.addCase(new FilterTest());
        runner.addCase(new FlatMapTest());
        runner.addCase(new FoldTest());
        runner.addCase(new FirstTest());
        runner.addCase(new ForEachTest());
        runner.addCase(new JoinTest());
        runner.addCase(new MapTest());
        runner.addCase(new MatchTest());
        runner.addCase(new ReduceTest());
        runner.addCase(new SortTest());
        runner.addCase(new TakeTest());
        runner.addCase(new ZipTest());
        
        Report.create(runner);
        runner.run();
    }
}
