package com.upn.aparca.domain.dto

import com.google.gson.annotations.SerializedName
import java.sql.Timestamp

data class RecordBooking (

    @SerializedName("people_id")
    val peopleId: Long,
    @SerializedName("people_code")
    val peopleCode: String,
    @SerializedName("people_name")
    val peopleName: String,
    @SerializedName("people_lastname")
    val peopleLastname:String,
    @SerializedName("people_email")
    val peopleEmail:String,
    @SerializedName("parking_lot_id")
    val parkingLotId:Long,
    @SerializedName("parking_lot_code")
    val parkingLotCode:String,
    @SerializedName("parking_lot_number")
    val parkingLotNumber:String,
    @SerializedName("booking_cond_id")
    val bookingCondId:Long
)