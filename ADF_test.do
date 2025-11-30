ds *, not(type string) 
local vars `r(varlist)'
capture postutil clear
tempname mem
postfile `mem' str20 varname float pvalue str5 integration using adf_results, replace

foreach v of varlist `vars' {
    quietly dfuller `v'
    local p = r(p)

    // Xác định bậc tích hợp (ngưỡng 5%)
    if `p' < 0.05 {
        local order "I(0)"
    }
    else {
        // test first difference
        quietly gen D_`v' = D.`v'
        quietly dfuller D_`v'
        local p2 = r(p)

        if `p2' < 0.05 {
            local order "I(1)"
        }
        else {
            local order "I(>1)"
        }
        drop D_`v'
    }

    post `mem' ("`v'") (`p') ("`order'")
}

postclose `mem'
use adf_results, clear
list