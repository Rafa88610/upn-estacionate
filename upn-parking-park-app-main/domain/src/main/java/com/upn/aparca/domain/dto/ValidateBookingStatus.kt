package com.upn.aparca.domain.dto

import com.google.gson.annotations.SerializedName
data class ValidateBookingStatus (
    /* Permite definir el nombre del atributo pero a nivel de JSON BODY REQUEST */
    @SerializedName("booking_id")
    val bookingId: Long,
    @SerializedName("people_id")
    val peopleId: Long,
    @SerializedName("people_code")
    val peopleCode: String,
    @SerializedName("booking_cond_id")
    val bookingCondId: Long
)