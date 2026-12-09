SELECT 0.03                         AS pd_base,
       0.40                         AS lgd,
       1000000                      AS ead_inr,
       0.03*0.40*1000000            AS el_base_inr,
       0.09                         AS pd_stress,
       0.09*0.40*1000000            AS el_stress_inr,
       (0.09*0.40*1000000) - (0.03*0.40*1000000) AS extra_loss_inr,
       (0.09*0.40*1000000) / (0.03*0.40*1000000) AS growth_multiple;