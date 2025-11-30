use "C:\Users\admin\OneDrive - THPT Lê Hồng Phong\Đề án môn học\Data\df.dta"
tsset t, monthly
drop cn19
ds t, not
foreach var of varlist `r(varlist)' {
    capture confirm numeric variable `var'
    if _rc==0 {
        gen ln_`var' = ln(`var')
        replace ln_`var' = ln(`var' + 1) if `var' == 0
    }
}


gen d_ln_gpr = D.ln_gpr
gen d_ln_tpu_us = D.ln_tpu_us
gen d_ln_tpu_chn = D.ln_tpu_chn

gen d_ln_gpr_pos = d_ln_gpr if d_ln_gpr > 0
replace d_ln_gpr_pos = 0 if d_ln_gpr <= 0

gen d_ln_gpr_neg = d_ln_gpr if d_ln_gpr < 0
replace d_ln_gpr_neg = 0 if d_ln_gpr >= 0

gen d_ln_tpu_us_pos = d_ln_tpu_us if d_ln_tpu_us > 0
replace d_ln_tpu_us_pos = 0 if d_ln_tpu_us <= 0

gen d_ln_tpu_us_neg = d_ln_tpu_us if d_ln_tpu_us < 0
replace d_ln_tpu_us_neg = 0 if d_ln_tpu_us >= 0

gen d_ln_tpu_chn_pos = d_ln_tpu_chn if d_ln_tpu_chn > 0
replace d_ln_tpu_chn_pos = 0 if d_ln_tpu_chn <= 0

gen d_ln_tpu_chn_neg = d_ln_tpu_chn if d_ln_tpu_chn < 0
replace d_ln_tpu_chn_neg = 0 if d_ln_tpu_chn >= 0

gen ln_gpr_pos = sum(d_ln_gpr_pos)
gen ln_gpr_neg = sum(d_ln_gpr_neg)

gen ln_tpu_us_pos = sum(d_ln_tpu_us_pos)
gen ln_tpu_us_neg = sum(d_ln_tpu_us_neg)

gen ln_tpu_chn_pos = sum(d_ln_tpu_chn_pos)
gen ln_tpu_chn_neg = sum(d_ln_tpu_chn_neg)