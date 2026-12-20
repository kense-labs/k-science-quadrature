import std;
import math;
import science_quadrature from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for order in 1..6 {
        for b_i in 0..3 {
            let b = b_i * 1.0;
            let res = science_quadrature::quadrature(1.0, 2.0, 3.0, 4.0, 0.0, b, order);
            let exp = order >= 2 && order <= 4 && b > 0.0;
            let exact = b + b * b + b * b * b + b * b * b * b;
            let post = if exp {
                res.rc == 0 && res.order == order && abs(res.value - exact) < 1.0e-11
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
