package com.upn.aparca.app.datastore

import android.content.Context
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.dataStore: DataStore<Preferences> by preferencesDataStore(name = "user_session")

class SessionRepository(private val context: Context) {
    companion object {
        val USER_NAME_KEY = stringPreferencesKey("user_name")
        val CREDENTIAL_KEY = stringPreferencesKey("credential")
        val FULL_NAME_KEY = stringPreferencesKey("full_name")
        val PEOPLE_ID_KEY = stringPreferencesKey("people_id")
        val PEOPLE_CODE_KEY = stringPreferencesKey("people_code")
        val EMAIL_KEY = stringPreferencesKey("email")
        val ROL_KEY = stringPreferencesKey("rol")
        val TELEFONO_KEY = stringPreferencesKey("telefono")
        val GENDER_KEY = stringPreferencesKey("gender_name")
        val SEDE_KEY = stringPreferencesKey("sede_name")
        val PLACA_KEY = stringPreferencesKey("number_plate")

        val REMEMBER_USER_KEY = stringPreferencesKey("remember_user")
        val REMEMBER_CREDENTIAL_KEY = stringPreferencesKey("remember_credential")

        val LAST_BOOKING_DATE_KEY = stringPreferencesKey("last_booking_date")
        val LAST_BOOKING_TIME_KEY = stringPreferencesKey("last_booking_time")
        val LAST_BOOKING_NUMBER_KEY = stringPreferencesKey("last_booking_number")
        val LAST_BOOKING_PARKING_LOT_KEY = stringPreferencesKey("last_booking_parking_lot")
        val LAST_BOOKING_PARKING_NUMBER_KEY = stringPreferencesKey("last_booking_parking_number")

    }

    suspend fun saveRememberUser(rememberUser: String, rememberCredential: String) {
        context.dataStore.edit { preferences ->
            preferences[REMEMBER_USER_KEY] = rememberUser
            preferences[REMEMBER_CREDENTIAL_KEY] = rememberCredential
        }
    }

    suspend fun clearRememberUser() {
        context.dataStore.edit { preferences ->
            preferences.remove(REMEMBER_USER_KEY)
            preferences.remove(REMEMBER_CREDENTIAL_KEY)
        }
    }

    val rememberUserFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[REMEMBER_USER_KEY] ?: ""
    }

    val rememberCredentialFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[REMEMBER_CREDENTIAL_KEY] ?: ""
    }

    suspend fun saveUserSession(
        userName: String,
        credential: String,
        fullName: String,
        email: String,
        rol: String,
        telefono: String,
        gender: String,
        sede: String,
        placa: String,
        peopleId: String,
        peopleCode: String
    ) {
        context.dataStore.edit { preferences ->
            preferences[USER_NAME_KEY] = userName
            preferences[CREDENTIAL_KEY] = credential
            preferences[FULL_NAME_KEY] = fullName
            preferences[EMAIL_KEY] = email
            preferences[ROL_KEY] = rol
            preferences[TELEFONO_KEY] = telefono
            preferences[GENDER_KEY] = gender
            preferences[SEDE_KEY] = sede
            preferences[PLACA_KEY] = placa
            preferences[PEOPLE_ID_KEY] = peopleId
            preferences[PEOPLE_CODE_KEY] = peopleCode
        }

    }

    val userNameFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[USER_NAME_KEY] ?: ""
    }

    val credentialFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[CREDENTIAL_KEY] ?: ""
    }

    val peopleIdFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[PEOPLE_ID_KEY] ?: ""
    }

    val peopleCodelow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[PEOPLE_CODE_KEY] ?: ""
    }

    val fullNameFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[FULL_NAME_KEY] ?: ""
    }

    val emailFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[EMAIL_KEY] ?: ""
    }

    val rolFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[ROL_KEY] ?: ""
    }

    val telefonoFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[TELEFONO_KEY] ?: ""
    }
    val genderFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[GENDER_KEY] ?: ""
    }
    val sedeFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[SEDE_KEY] ?: ""
    }
    val placaFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[PLACA_KEY] ?: ""
    }

    val lastBookingDateFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[LAST_BOOKING_DATE_KEY] ?: ""
    }
    val lastBookingTimeFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[LAST_BOOKING_TIME_KEY] ?: ""
    }

    val lastBookingNumberFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[LAST_BOOKING_NUMBER_KEY] ?: ""
    }
    val lastBookingParkingLotFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[LAST_BOOKING_PARKING_LOT_KEY] ?: ""
    }

    val lastBookingParkingNumberFlow: Flow<String> = context.dataStore.data.map { preferences ->
        preferences[LAST_BOOKING_PARKING_NUMBER_KEY] ?: ""
    }


    suspend fun clearUserSession() {
        context.dataStore.edit { preferences ->
            preferences.clear()
        }
    }

    suspend fun saveLastBooking(
        fecha: String,
        hora: String,
        numReserva: String,
        parkingLot: String,
        parkingNumber: String
    ) {
        context.dataStore.edit { preferences ->
            preferences[LAST_BOOKING_DATE_KEY] = fecha
            preferences[LAST_BOOKING_TIME_KEY] = hora
            preferences[LAST_BOOKING_NUMBER_KEY] = numReserva
            preferences[LAST_BOOKING_PARKING_LOT_KEY] = parkingLot
            preferences[LAST_BOOKING_PARKING_NUMBER_KEY] = parkingNumber
        }

    }

}