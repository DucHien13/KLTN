ardl ln_cntotal ln_cli_chn ln_rer_chn ln_gpr ln_tpu_us ln_tpu_chn ,ec1 aic fast maxlags(3) maxcombs (200000) 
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
matrix ZUS1=Z1,Z2,Z3,Z5 
matrix drop Z2 Z3 Z5 
estat sbcusum

