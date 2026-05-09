package com.upn.aparca.app

import android.os.Bundle
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import androidx.lifecycle.lifecycleScope
import androidx.navigation.fragment.NavHostFragment
import androidx.navigation.ui.setupWithNavController
import com.google.android.material.bottomnavigation.BottomNavigationView
import com.upn.aparca.app.datastore.SessionRepository
import dagger.hilt.android.AndroidEntryPoint
import jakarta.inject.Inject
import kotlinx.coroutines.launch

@AndroidEntryPoint
class MainActivity : AppCompatActivity() {

    @Inject
    lateinit var sessionRepository: SessionRepository


    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }
        val navHostFragment = supportFragmentManager.findFragmentById(R.id.navigationHostFragment) as NavHostFragment
        val navController = navHostFragment.navController
        val bottomNavigationView = findViewById<BottomNavigationView>(R.id.btnNavigation)
        /*enlaza el BottomNavigationView con el NavController usando setupWithNavController*/
        bottomNavigationView.setupWithNavController(navController)
        setupMenuByRole(bottomNavigationView)

        /*NOTAS:
        * 1. El id de los fragments definidos en el navigation_graph deben de coincidir con el id de los item
        * definidos en el option_nav_menu
        * */
    }

    private fun setupMenuByRole(bottomNavView: BottomNavigationView) {
        lifecycleScope.launch {
            sessionRepository.rolFlow.collect { rol ->

                val menuHome = bottomNavView.menu.findItem(R.id.nav_home)
                val menuBooking = bottomNavView.menu.findItem(R.id.nav_booking)
                val menuProfile = bottomNavView.menu.findItem(R.id.nav_profile)
                val menuHistory = bottomNavView.menu.findItem(R.id.nav_history)
                val menuSecurityHistory = bottomNavView.menu.findItem(R.id.nav_security_history)

                when (rol) {
                    "student" , "worker" -> {
                        menuHome.isVisible = true
                        menuBooking.isVisible = true
                        menuProfile.isVisible = true
                        menuHistory.isVisible = true
                        menuSecurityHistory.isVisible = false

                    }
                    "security_worker" -> {
                        menuHome.isVisible = false
                        menuBooking.isVisible = false
                        menuProfile.isVisible = false
                        menuHistory.isVisible = false
                        menuSecurityHistory.isVisible = true
                        menuSecurityHistory.isChecked = true
                    }
                    else -> {
                        menuHome.isVisible = false
                        menuBooking.isVisible = false
                        menuProfile.isVisible = false
                        menuHistory.isVisible = false
                        menuSecurityHistory.isVisible = false
                    }

                }
            }
        }
    }
}