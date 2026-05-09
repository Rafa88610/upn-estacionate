package com.upn.aparca.domain.dto

import com.google.gson.annotations.SerializedName

data class UsedParking (
    @SerializedName("parking_lot_id")
    val parkingLotId: Long,
    @SerializedName("parking_lot_code")
    val parkingLotCode: String,
    @SerializedName("parking_lot_used")
    val bookingCond: Boolean
)