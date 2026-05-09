package com.upn.aparca.data.res

import com.google.gson.JsonArray
import com.google.gson.JsonObject
import com.upn.aparca.domain.dto.RecordBooking
import com.upn.aparca.domain.dto.UsedParking
import com.upn.aparca.domain.dto.ValidateBookingStatus
import retrofit2.Response
import retrofit2.http.Query

interface IApiAparcaRepository {

    suspend fun getAllBookingsForSecurity(): JsonArray;
    suspend fun getAllParkingLots(): JsonArray;
    suspend fun getDataUser(userName: String, credentialUserName: String): JsonObject;
    suspend fun validateUser(userName: String, credentialUserName: String): JsonObject;
    suspend fun getBookinsForUser(peopleId: Long,peopleCode: String): JsonArray;
    suspend fun getHistoryBookingsForUser(peopleId: Long,peopleCode: String): JsonArray;
    suspend fun recordBookingForUser(request: RecordBooking): JsonObject;
    suspend fun validateBookingForSecurityUser(parkingLotId:Long,parkingLotCode: String): JsonObject;
    suspend fun usedParkingByUser(request: UsedParking): JsonObject;

    suspend fun validateUsedParkingLot(request: ValidateBookingStatus): JsonObject;

    suspend fun validateBookingUsed( parkingLotId:Long,
                                    parkingLotCode:String): JsonObject;


}