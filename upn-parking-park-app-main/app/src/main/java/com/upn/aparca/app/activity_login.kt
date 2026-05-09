package com.upn.aparca.app

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import android.widget.CheckBox
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import androidx.lifecycle.lifecycleScope
import com.google.android.material.textfield.TextInputEditText
import com.google.gson.JsonObject
import com.upn.aparca.app.datastore.SessionRepository
import com.upn.aparca.data.res.IApiAparcaRepository
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@AndroidEntryPoint
class activity_login : AppCompatActivity() {

    //asignamos los elementos de la vista a variables
    private lateinit var txtEmail: TextInputEditText
    private lateinit var txtPassword: TextInputEditText

    private lateinit var chkRecordar: CheckBox
    private lateinit var btnIniciarSesion: Button
    //private val userViewModel: UserViewModel by viewModels()


    @Inject
    lateinit var aparcaRepository: IApiAparcaRepository

    @Inject
    lateinit var sessionRepository: SessionRepository


    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_login)
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.login)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }

        val remenberUser = sessionRepository.rememberUserFlow
        val rememberCredential = sessionRepository.rememberCredentialFlow

        //Usando findById para obtener los elementos de la vista
        txtEmail = findViewById(R.id.txtEmail)
        txtPassword = findViewById(R.id.txtPassword)
        chkRecordar = findViewById(R.id.chkRecordar)
        btnIniciarSesion = findViewById(R.id.btnIniciarSesion)


        //Llenar usuario y contraseña si existen datos guardados
        lifecycleScope.launch {
            remenberUser.collect { rememberUser ->
                if (rememberUser.isNotEmpty()) {
                    txtEmail.setText(rememberUser)
                    chkRecordar.isChecked = true
                }
            }
        }

        lifecycleScope.launch {
            rememberCredential.collect { rememberCredential ->
                if (rememberCredential.isNotEmpty()) {
                    txtPassword.setText(rememberCredential)
                }
            }
        }

        //Configurando el evento de clic del botón
        btnIniciarSesion.setOnClickListener {
            val userName = txtEmail.text.toString()
            val credentialUserName = txtPassword.text.toString()
            val guardarDatos = chkRecordar.isChecked

            if (guardarDatos){
                lifecycleScope.launch {
                    sessionRepository.saveRememberUser(userName, credentialUserName)
                }
            } else {
                lifecycleScope.launch {
                    sessionRepository.clearRememberUser()
                }
            }

            CoroutineScope(Dispatchers.IO).launch{
                try {
                    val validationResponse : JsonObject = aparcaRepository.validateUser(userName, credentialUserName)
                    if (validationResponse.has("isValid")){
                        if(validationResponse.get("isValid").asBoolean) {
                            withContext(Dispatchers.Main) {

                                // guardar en sesión los valores
                                // obtener los datos del usuario (rol, datos básicos, menus)
                                val sessionData = aparcaRepository.getDataUser(userName, credentialUserName)
                                val peopleData = sessionData.getAsJsonObject("people")
                                val rolData= sessionData.getAsJsonObject("role")

                                val fullName = "${peopleData.get("people_name").asString} ${ peopleData.get("people_lastname").asString}"
                                val email= peopleData?.get("people_email")?.asString ?: "No especificado"
                                val rol= rolData?.get("role_name")?.asString ?: "No especificado"
                                val telefono= peopleData?.get("people_phone_number")?.asString ?: "No especificado"
                                val gender= peopleData?.get("gender_name")?.asString ?: "No especificado"
                                val sede= peopleData?.get("sede_name")?.asString?: "No especificado"
                                val placa= peopleData?.get("number_plate")?.asString?: "No especificado"
                                val peopleId =  peopleData?.get("people_id")?.asString?: "No especificado"
                                val peopleCode = peopleData?.get("people_code")?.asString?: "No especificado"
                                //Guardar en DataStore
                                sessionRepository.saveUserSession(userName, credentialUserName,
                                    fullName, email, rol, telefono, gender, sede, placa,peopleId,peopleCode)

                                withContext(Dispatchers.Main) {
                                    // saludo de bienvenida
                                    Toast.makeText(this@activity_login, "¡Bienvenido ${fullName}!!", Toast.LENGTH_SHORT).show()
                                    // enviar al formulario home
                                    val intent = Intent(this@activity_login, MainActivity::class.java)
                                    startActivity(intent)
                                    finish() // Opcional, pero recomendado para que el usuario no vuelva al login con el botón "atrás"
                                }

                            }
                        }else{
                            // FALLO: Credenciales inválidas
                            withContext(Dispatchers.Main) {
                                Toast.makeText(this@activity_login, "Usuario o contraseña incorrectos", Toast.LENGTH_LONG).show()
                            }
                        }
                    }else{
                        // mostrar una ventana de error
                        withContext(Dispatchers.Main) {
                            Toast.makeText(this@activity_login, "Error del servidor: No se tiene una respuesta.", Toast.LENGTH_LONG).show()
                        }
                    }
                }catch (e: Exception){
                    withContext(Dispatchers.Main){
                        Toast.makeText(this@activity_login, "${e.message}", Toast.LENGTH_LONG).show()
                    }
                }
            }

        }
    }
}


