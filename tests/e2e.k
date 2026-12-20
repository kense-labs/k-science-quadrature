import std;
import math;
import science_quadrature from "..";

fn main() {
    // integral_0^2 (1 + 2x + 3x^2 + 4x^3) dx = 30 (exact for order >= 2!)
    let r = science_quadrature::quadrature(1.0, 2.0, 3.0, 4.0, 0.0, 2.0, 2);
    assert(r.ok && abs(r.value - 30.0) < 1.0e-12);
    let r4 = science_quadrature::quadrature(1.0, 2.0, 3.0, 4.0, 0.0, 2.0, 4);
    assert(r4.ok && abs(r4.value - 30.0) < 1.0e-12);

    let bad = science_quadrature::quadrature(1.0, 0.0, 0.0, 0.0, 2.0, 1.0, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(science_quadrature::quadrature_diagnostic(bad.rc) == "order must be 2..4 and a < b");

    let r3 = science_quadrature::quadrature(1.0, 2.0, 3.0, 4.0, 0.0, 2.0, 3);
    assert(r3.ok && r3.order == 3 && abs(r3.value - 30.0) < 1.0e-12);
    assert(science_quadrature::quadrature_diagnostic(0) == "ok");
    print("E2E OK");
}
