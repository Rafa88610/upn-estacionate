package com.upn.aparca.data.res

import com.google.gson.JsonArray
import com.google.gson.JsonObject
import com.upn.aparca.domain.dto.RecordBooking
import com.upn.aparca.domain.dto.UsedParking
import com.upn.aparca.domain.dto.ValidateBookingStatus
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.POST
import retrofit2.http.PUT
import retrofit2.http.Query

interface IAparcaUPN {


    @GET("bookings-security-enabled")
    suspend fun getAllBookingsForSecurity(): Response<JsonObject>;

    @GET("bookings-enabled")
    suspend fun getBookinsEnabled(): Response<JsonObject>;

    @GET("validate-user")
    suspend fun validateUser(@Query("userName")userName: String,
                             @Query("userCredential")credentialUserName: String): Response<JsonObject>;

    @GET("data-user")
    suspend fun getDataUser(@Query("userName")userName: String,
                             @Query("userCredential")credentialUserName: String): Response<JsonObject>;

    @GET("history-bookings")
    suspend fun getHistoryBookingsForUser(@Query("people_id")peopleId: Long,
                                          @Query("people_code")peopleCode: String): Response<JsonObject>;

    @POST("record-booking")
    suspend fun recordBookingForUser(@Body request: RecordBooking): Response<JsonObject>;

    @GET("validate-used-parking-lot")
    suspend fun validateBookingUsed(@Query("parking_lot_id") parkingLotId:Long,
                                    @Query("parking_lot_code")parkingLotCode:String): Response<JsonObject>;

    @PUT("used-parking-by-user")
    suspend fun usedParkingByUser(@Body request: UsedParking): Response<JsonObject>;

    @GET("last-bookings-for-user")
    suspend fun getBookingForUser(@Query("people_id")peopleId: Long,
                                  @Query("people_code")peopleCode: String): Response<JsonObject>;

    @PUT("validate_used_booking")
    suspend fun validateUsedParkingLot(@Body request: ValidateBookingStatus): Response<JsonObject>;
}