The KVM test framework requires less hardware than you might think.  The recommended minimum is:

- virt support
- Debian or Fedora<br>No one has tried to get the scripts running on BSD or windows
- 4gb RAM (just don't try to do anything else)
- some amount of disk

But like with any test framework, the more hardware you throw at it the faster it gets.

Here are some numbers from some seriously old hardware we're using:

vintage | H/W | GHz | cores | RAM | workers | time | notes
-|-|-|-|-|-|-|-|
2011 | Intel(R) Xeon(R) CPU E3-1240 | 3.7  |  4 | 64bg | 4 | 4:30  | testing.libreswan.org<br>time includes WIP tests
|||||||
2017 | Intel(R) Celeron(R) J4105    | 1.5 |  4 | 16gb | 1 | 21:39  | mini-pc
2017 | Intel(R) Celeron(R) J4105    | 1.5 |  4 | 16gb | 4 | TPD    |
2019 | AMD Ryzen 9 3950X            | 4.1 | 16 | 64gb | 4 |  2:30? | tests multiple build trees in parallel
2012 | Intel(R) CORE(TM) i5-3317U   | 1.7 |  2 |  4gb | 1 | 12:00? | laptop