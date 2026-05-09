package com.upn.aparca.domain.dto

data class HistoryBookingData(

    val id: Long,
    val date: String,
    val status: String,
    val numberPlate:String,
    val campus: String
)
