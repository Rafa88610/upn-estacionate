package com.upn.aparca.domain.dto

data class ParkingLotData(
    val id: Long,
    val floor: String,
    val numLot: String,
    val isAvailable: Boolean,
    val parkingLotCode: String
)
