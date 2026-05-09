package com.upn.aparca.app.res

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.google.gson.JsonObject
import com.upn.aparca.data.res.IApiAparcaRepository
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.launch
import javax.inject.Inject

/*
* Sobrevive a los cambios de configuración (como rotar la pantalla).
* Contiene la lógica de la UI y pide los datos al Repository.
* */
@HiltViewModel
class UserViewModel @Inject constructor(
    private val aparcaRepository: IApiAparcaRepository
): ViewModel() {
    fun getDataUser(userName: String, credentialUserName: String) {
        viewModelScope.launch {
            val userData : JsonObject = aparcaRepository.getDataUser(userName, credentialUserName)
            // guardar en sesión los valores
        }

    }

    fun validateUser(userName: String, credentialUserName: String){
        viewModelScope.launch {
            val userData : JsonObject = aparcaRepository.validateUser(userName, credentialUserName)
            if (userData.has("response")){
                 if(userData.get("response").asBoolean) {
                     // guardar en sesión los valores
                     // obtener los datos del usuario (rol, datos básicos, menus)
                     val sessionData = aparcaRepository.getDataUser(userName, credentialUserName)

                 }else{

                 }
            }else{
                // mostrar una ventana de error

            }
        }
    }
}