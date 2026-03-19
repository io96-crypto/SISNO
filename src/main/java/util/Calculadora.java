package util;

import java.math.BigDecimal;
import java.math.RoundingMode;

/**
 * Lógica de cálculo de nómina según legislación colombiana 2024.
 */
public class Calculadora {

    // Parámetros legales 2024
    public static final BigDecimal SMMLV          = new BigDecimal("1300000");
    public static final BigDecimal AUX_TRANSPORTE = new BigDecimal("162000");
    public static final BigDecimal PORC_SALUD     = new BigDecimal("0.04");   // 4%
    public static final BigDecimal PORC_PENSION   = new BigDecimal("0.04");   // 4%
    public static final BigDecimal TOPE_AUX       = SMMLV.multiply(new BigDecimal("2")); // 2 SMMLV

    public static class Resultado {
        public BigDecimal salarioBase;
        public BigDecimal auxTransporte;
        public BigDecimal dedSalud;
        public BigDecimal dedPension;
        public BigDecimal neto;
    }

    /**
     * Calcula la nómina neta de un empleado.
     *
     * @param salarioBase Salario base mensual
     * @return Resultado con todos los componentes
     */
    public static Resultado calcular(BigDecimal salarioBase) {
        Resultado r = new Resultado();
        r.salarioBase = salarioBase;

        // Auxilio de transporte: solo si salario <= 2 SMMLV
        r.auxTransporte = salarioBase.compareTo(TOPE_AUX) <= 0
                ? AUX_TRANSPORTE
                : BigDecimal.ZERO;

        // Deducciones obligatorias (sobre salario base)
        r.dedSalud   = salarioBase.multiply(PORC_SALUD).setScale(0, RoundingMode.HALF_UP);
        r.dedPension = salarioBase.multiply(PORC_PENSION).setScale(0, RoundingMode.HALF_UP);

        // Neto = salario + aux - deducciones
        r.neto = salarioBase
                .add(r.auxTransporte)
                .subtract(r.dedSalud)
                .subtract(r.dedPension)
                .setScale(0, RoundingMode.HALF_UP);

        return r;
    }
}
