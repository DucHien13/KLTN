ardl ln_cntotal ln_cli_chn ln_rer_chn ln_gpr_pos ln_gpr_neg ln_tpu_us_pos ln_tpu_us_neg ln_tpu_chn_pos ln_tpu_chn_neg ,ec1 aic fast maxlags(3) maxcombs (200000) 
eststo regress_res
estimates restore regress_res 
estat hettest , normal
matrix Z1=(r(chi2), r(p))
estat bgodfrey, lags(4)
matrix Z2=(r(chi2), r(p))
estat ovtest
matrix Z3=(r(F), r(p))
estat vif 

ardl, noctable btest 
matrix Z5=(e(F_pss))
matrix Z01=Z1,Z2,Z3,Z5
matrix drop Z2 Z3 Z5 
est store US01

estat sbcusum
test L.ln_gpr_pos = L.ln_gpr_neg
test L.ln_tpu_us_pos = L.ln_tpu_us_neg
test L.ln_tpu_chn_pos = L.ln_tpu_chn_neg

//test (D.ln_tpu_chn_pos+LD.ln_tpu_chn_pos+L2D.ln_tpu_chn_pos) = (D.ln_tpu_chn_neg+LD.ln_tpu_chn_neg+L2D.ln_tpu_chn_neg)//
//test (D.ln_tpu_us_pos+LD.ln_tpu_us_pos+L2D.ln_tpu_us_pos) = (D.ln_tpu_us_neg+LD.ln_tpu_us_neg+L2D.ln_tpu_us_neg)//
//test (D.ln_gpr_pos+LD.ln_gpr_pos+L2D.ln_gpr_pos) = (D.ln_gpr_neg+LD.ln_gpr_neg+L2D.ln_gpr_neg)//