namespace science_quadrature;

import std;
import .internal.science_quadrature_core;

struct QuadResult {
    ok:    bool = false,
    rc:    i64  = 0,
    order: i64  = 0,
    value: f64  = 0.0,
}

inline fn quadrature_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "order must be 2..4 and a < b";
}

inline fn quadrature(c0: f64, c1: f64, c2: f64, c3: f64, a: f64, b: f64, order: i64) -> QuadResult {
    if order < 2 || order > 4 || a >= b {
        return QuadResult { ok: false, rc: 1, .. };
    }
    let mid = 0.5 * (a + b);
    let half = 0.5 * (b - a);
    var sum = 0.0;
    if order == 2 {
        let p = 0.57735026918962576451;
        sum = science_quadrature_core::eval_f(c0, c1, c2, c3, mid - half * p) + science_quadrature_core::eval_f(c0, c1, c2, c3, mid + half * p);
    } else if order == 3 {
        let p = 0.77459666924148337704;
        sum = (5.0 / 9.0) * science_quadrature_core::eval_f(c0, c1, c2, c3, mid - half * p)
            + (8.0 / 9.0) * science_quadrature_core::eval_f(c0, c1, c2, c3, mid)
            + (5.0 / 9.0) * science_quadrature_core::eval_f(c0, c1, c2, c3, mid + half * p);
    } else {
        let p1 = 0.33998104358485626480;
        let p2 = 0.86113631159405257522;
        let w1 = 0.65214515486254614263;
        let w2 = 0.34785484513745385737;
        sum = w1 * (science_quadrature_core::eval_f(c0, c1, c2, c3, mid - half * p1) + science_quadrature_core::eval_f(c0, c1, c2, c3, mid + half * p1))
            + w2 * (science_quadrature_core::eval_f(c0, c1, c2, c3, mid - half * p2) + science_quadrature_core::eval_f(c0, c1, c2, c3, mid + half * p2));
    }
    return QuadResult { ok: true, rc: 0, order: order, value: half * sum };
}
