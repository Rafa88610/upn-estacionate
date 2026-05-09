package com.upn.aparca.data.res

import com.google.gson.JsonArray
import com.google.gson.JsonObject
import com.upn.aparca.domain.dto.RecordBooking
import com.upn.aparca.domain.dto.UsedParking
import com.upn.aparca.domain.dto.ValidateBookingStatus
import retrofit2.Response
import javax.inject.Inject

class ApiAparcaRepositorympl @Inject constructor(
    private val apiAparcaService: IAparcaUPN
) : IApiAparcaRepository {

    private fun executeArrayMethodResponse(apiResponse: Response<JsonObject>): JsonArray {
        if (apiResponse.isSuccessful) {
            val body = apiResponse.body()
            // Se asegura de que el cuerpo exista y contenga la clave "response".
            if (body != null && body.has("response")) {
                return body.getAsJsonArray("response")
            } else {
                throw IllegalStateException("La respuesta no contiene el campo 'response' o el cuerpo es nulo.")
            }
        } else {
            val errorBody = apiResponse.errorBody()?.string()
            throw Exception("Error en la petición: ${apiResponse.code()}. Detalles: $errorBody")
        }
    }

    private fun executeMethodResponse(apiResponse: Response<JsonObject>):JsonObject {
        if(apiResponse.isSuccessful){
            val body = apiResponse.body()
            if(body!=null){
                val data = body.getAsJsonObject("response")
                return data;
            }else{
                throw IllegalStateException("La respuesta del servidor fue exitosa pero el cuerpo es nulo.")
            }
        } else {
            // La petición falló (error 4xx o 5xx)
            val errorBody = apiResponse.errorBody()?.string()
            throw Exception("Error en la petición: ${apiResponse.code()} - ${apiResponse.message()}. Detalles: $errorBody")
        }
    }

    override suspend fun getAllBookingsForSecurity(): JsonArray {
        val parkingSecurityResponse = apiAparcaService.getAllBookingsForSecurity();
        return executeArrayMethodResponse(parkingSecurityResponse);
    }

    override suspend fun getAllParkingLots(): JsonArray {
        val parkingResponse = apiAparcaService.getBookinsEnabled();
        return executeArrayMethodResponse(parkingResponse);
    }

    override suspend fun getDataUser(userName: String, credentialUserName: String): JsonObject {
        val apiResponse = apiAparcaService.getDataUser(userName,credentialUserName);
        return executeMethodResponse(apiResponse)
    }

    override suspend fun validateUser(userName: String, credentialUserName: String): JsonObject {
        val validateResponse = apiAparcaService.validateUser(userName,credentialUserName);
        return executeMethodResponse(validateResponse)
    }

    override suspend fun getBookinsForUser(peopleId: Long, peopleCode: String): JsonArray {
        val lastBookingResponse = apiAparcaService.getBookingForUser(peopleId,peopleCode);
        return executeArrayMethodResponse(lastBookingResponse)
    }

    override suspend fun getHistoryBookingsForUser(
        peopleId: Long,
        peopleCode: String
    ): JsonArray {
        val historyResponse = apiAparcaService.getHistoryBookingsForUser(peopleId,peopleCode);
        return executeArrayMethodResponse(historyResponse)
    }

    override suspend fun recordBookingForUser(request: RecordBooking): JsonObject {
        val recordResponse = apiAparcaService.recordBookingForUser(request)
        return executeMethodResponse(recordResponse)
    }

    override suspend fun validateBookingForSecurityUser(
        parkingLotId: Long,
        parkingLotCode: String
    ): JsonObject {
        TODO("Not yet implemented")
    }

    override suspend fun usedParkingByUser(request: UsedParking): JsonObject {
        val validateResponse = apiAparcaService.usedParkingByUser(request);
        return executeMethodResponse(validateResponse)
    }

    override suspend fun validateUsedParkingLot(request: ValidateBookingStatus): JsonObject {
        val modifyBookingConditionResponse = apiAparcaService.validateUsedParkingLot(request);
        return executeMethodResponse(modifyBookingConditionResponse)
    }

    override suspend fun validateBookingUsed(
        parkingLotId: Long,
        parkingLotCode: String
    ): JsonObject {
        val validateUbiResponse = apiAparcaService.validateBookingUsed(parkingLotId,parkingLotCode);
        return executeMethodResponse(validateUbiResponse);
    }


}
