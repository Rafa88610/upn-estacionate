package com.upn.aparca.app.ui

import android.content.Intent
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.TextView
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import com.upn.aparca.app.R
import com.upn.aparca.app.activity_login
import com.upn.aparca.app.datastore.SessionRepository
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import javax.inject.Inject

@AndroidEntryPoint
class ProfileFragment : Fragment() {

    @Inject
    lateinit var sessionRepository: SessionRepository

    private lateinit var txtFullName: TextView
    private lateinit var txtEmail: TextView
    private lateinit var txtRol: TextView
    private lateinit var txtTelefono: TextView

    private lateinit var txtGender: TextView
    private lateinit var txtSede: TextView

    private lateinit var btnCerrarSesion: Button


    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.activity_profile, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        txtFullName = view.findViewById(R.id.txt_name)
        txtEmail = view.findViewById(R.id.txtCorreo)
        txtRol = view.findViewById(R.id.txtTipoUsuario)
        txtTelefono = view.findViewById(R.id.txtTelefono)
        txtGender = view.findViewById(R.id.txtGenero)
        txtSede = view.findViewById(R.id.txtSede)
        btnCerrarSesion = view.findViewById(R.id.btnCerrarSesion)

        getUserData()

        btnCerrarSesion.setOnClickListener {

            // Creamos un Intent para ir a la pantalla de login
            val intent = Intent(requireActivity(), activity_login::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
            }
            startActivity(intent)
            requireActivity().finish() // Cierra la actividad actual (MainActivity)
        }


    }

    private fun getUserData() {
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.fullNameFlow.collect { fullName ->

                if (fullName.isNotEmpty()) {
                    txtFullName.text = fullName
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.emailFlow.collect { email ->

                if (email.isNotEmpty()) {
                    txtEmail.text = email
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.rolFlow.collect { rol ->

                if (rol.isNotEmpty()) {
                    txtRol.text = rol
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.telefonoFlow.collect { telefono ->

                if (telefono.isNotEmpty()) {
                    txtTelefono.text = telefono
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.genderFlow.collect { gender ->

                if (gender.isNotEmpty()) {
                    txtGender.text = gender
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch{
            sessionRepository.sedeFlow.collect { sede ->

                if (sede.isNotEmpty()) {
                    txtSede.text = sede
                }
            }
        }


    }
}

