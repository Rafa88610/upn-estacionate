package com.upn.aparca.app

import android.app.Application
import com.jakewharton.threetenabp.AndroidThreeTen
import dagger.hilt.android.HiltAndroidApp

@HiltAndroidApp
class AparcaApplication : Application(){
    override fun onCreate() {
        super.onCreate()
        // INICIALIZA LA LIBRERÍA DE ZONAS HORARIAS AQUÍ
        AndroidThreeTen.init(this)
    }
}