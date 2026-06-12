
Modelo Gra
 BIT and Trade 
************************************************************************
*B. Call the data and transform some of the variables for the analysis.*
************************************************************************

generate ln_trade=ln(Trade)
generate ln_dist=ln(Distance)
generate ln_gdp_exp=ln(GDP_Exporter)
generate ln_gdp_imp=ln(GDP_Importer)

******************************************
*C. Obtain the estimates from the Chapter*
******************************************
******************************************************
*1. Estimate "Naive Gravity" and store the estimates.*
******************************************************
regress ln_trade ln_dist RTA EU ln_gdp_exp ln_gdp_imp if Year==2023
estimates store naive
***********************************************************
*2. Estimate "Structural Gravity" and store the estimates.*
***********************************************************
reghdfe ln_trade ln_dist RTA EU if Year==2023, absorb(Exporter Importer)
estimates store structural
******************************************************
*3. Estimate "Panel Gravity" and store the estimates.*
******************************************************
reghdfe ln_trade ln_dist RTA EU, absorb(Exporter#Year Importer#Year)
estimates store panel
*****************************************************
*4. Estimate "HDFE Gravity" and store the estimates.*
*****************************************************
reghdfe ln_trade RTA EU, absorb(Exporter#Year Importer#Year Importer#Exporter) 
estimates store hdfe
***************************************************************
*5. Estimate "Multiplicative Gravity" and store the estimates.*
***************************************************************
ppmlhdfe Trade RTA EU, absorb(Exporter#Year Importer#Year Importer#Exporter) 
estimates store multiplicative
 
***************
*D. Bonus code*
***************
*************************************
*1. Create Table 1 from the Chapter.*
*************************************
cd "C:\Users\pablo\Documents\Master UGR\Internship with python and stata"
esttab naive structural panel hdfe multiplicative using gravity_estimates.rtf, append title(Evolution of the Gravity Estimations) mtitles(Naive Structural Panel HDFE Multiplicative) b(3) se(3) scalars(N r2) star(+ 0.10 * .05 ** .01) staraux
**************************************
*2. Create Figure 3 from the Chapter.*
**************************************
****************************************************
*a. Re-estimate the "Multiplicative" gravity model.*
*Note: Option "d" added, so trade can be predicted.*
****************************************************
ppmlhdfe Trade RTA EU, absorb(Exporter#Year Importer#Year Importer#Exporter) d
******************
*b. Predict trade*
******************
predict trade_pred1, mu
***********************
*c. Construct Figure 3*
***********************
twoway (scatter Trade trade_pred1) (lfit Trade trade_pred1), xtitle("Trade, Predicted from Gravity") ytitle("Actual Trade") graphregion(color(white))
************************************
*d. Export the figure as a pdf file*
************************************
graph export gravity_fit.pdf, replace



*Modelo básico (OLS con efectos fijos de año)
reg ln_trade BIT_force ln_dist Contiguous_Border Common_Language Colonial_Ties i.Year, cluster(ccode_scr)

---------------------

"Analiza el efecto que tiene los acuerdos BIT sobre el comercio en general estimando el modelo completo de gravedad"


*Modelo básico (OLS con efectos fijos de año)
reg ln_trade BIT_force ln_dist Contiguous_Border Common_Language Colonial_Ties i.Year, cluster(ccode_scr)

* --- CLASIFICACIÓN EXPORTADOR (Origen) ---
gen hi_orig = 0
local hi_2019 "ABW AND ARE ATG AUS AUT BEL BHR BHS BMU BRB BRN CAN CHE CHL CUW CYP CZE DEU DNK ESP EST FIN FRA GBR GRC GRL GUM HKG HUN IRL ISL ISR ITA JPN KNA KOR KWT LVA LIE LTU LUX MAC MAF MCO MLT Mauritius NAC NCL NLD NOR NZL OMN PAN PLW POL PRI PRT QAT ROU SAU SGP SVK SVN SWE SYC TCA TTO URU USA VGB VIR"

foreach code in `hi_2019' {
    replace hi_orig = 1 if ccode_scr == "`code'"
}

* --- CLASIFICACIÓN IMPORTADOR (Destino) ---
gen hi_dest = 0
foreach code in `hi_2019' {
    replace hi_dest = 1 if ccode_dest == "`code'"
}

label variable hi_orig "Exportador High Income (2019)"
label variable hi_dest "Importador High Income (2019)"

* Interacción con Destino: ¿El BIT afecta más si el importador es rico?
gen BIT_x_hi_dest = BIT_force * hi_dest

* Interacción con Origen: ¿El BIT afecta más si el inversor viene de país rico?
gen BIT_x_hi_orig = BIT_force * hi_orig


-----------------------------------
* Modelo 1: Efecto general de los BITs

* Nota: Aquí NO usas ln_Trade, usas Trade directamente. 
* La distancia y el PIB sí van en logaritmos.

*ssc install ppmlhdfe
ssc install ppmlhdfe
describe BIT_force
summarize BIT_force

ppmlhdfe Trade BIT_force ln_dist Contiguous_Border Common_Language Colonial_Ties, absorb(ccode_scr ccode_dest Year) cluster(Distance)


*2.Interacción con Destino High Income (2019)

ppmlhdfe Trade BIT_force BIT_x_hi_dest ln_dist Contiguous_Border Common_Language Colonial_Ties, absorb(ccode_scr ccode_dest Year) cluster()

*3. Interacción con Origen High Income (2019)

ppmlhdfe Trade BIT_force BIT_x_hi_orig ln_dist Contiguous_Border Common_Language Colonial_Ties, absorb(ccode_scr ccode_dest Year) cluster()