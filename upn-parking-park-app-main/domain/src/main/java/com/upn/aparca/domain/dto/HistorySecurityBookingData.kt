package com.upn.aparca.domain.dto

data class HistorySecurityBookingData(

    val id: Long,
    val status: String,
    val numberPlate:String,
    val numberBookin: String,
    val sedeName: String,
    val bookingDate: String,
    val ubicationNumber: String,
    val subUbicationNumber: String,
    val bookingPeopleId: Long,
    val bookingPeopleCode: String,
    val bookingParkingLotId:Long,
    val bookingParkingLotCode: String,
    val bookingConditionId: Long
)
