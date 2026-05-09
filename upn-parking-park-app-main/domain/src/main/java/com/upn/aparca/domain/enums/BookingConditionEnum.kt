package com.upn.aparca.domain.enums

enum class BookingConditionEnum(val id: Long) {
    PENDING(1),
    INSIDE_OK(2),
    OUTSIDE_OK(3);

    companion object{
        /**
         * Permite obtener un estado del enum a partir de su ID.
         * Devuelve null si no se encuentra un estado con ese ID.
         */
        fun fromConditionId(id: Long): BookingConditionEnum? {
            return BookingConditionEnum.entries.find { it.id == id }
        }
    }
}