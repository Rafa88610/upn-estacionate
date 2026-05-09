package com.upn.aparca.app.config

import android.app.Application
import com.jakewharton.threetenabp.AndroidThreeTen

class DatetimeConfig : Application() {

    override fun onCreate(){
        super.onCreate()
        AndroidThreeTen.init(this)
    }

}