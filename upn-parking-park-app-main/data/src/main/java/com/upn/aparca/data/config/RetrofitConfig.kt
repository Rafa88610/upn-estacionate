package com.upn.aparca.data.config

import com.upn.aparca.data.res.IAparcaUPN
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import okhttp3.OkHttpClient
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import java.util.concurrent.TimeUnit
import javax.inject.Singleton
@Module
@InstallIn(SingletonComponent::class)
class RetrofitConfig {

    private val BASE_URL = "http://10.12.133.143:3000/upn/aparca/"

    @Singleton // Similar a @Bean, pero asegura que solo habrá una instancia (singleton).
    @Provides   // Similar a @Bean, indica que esta función "provee" una dependencia.
    fun provideOkHttpClient(): OkHttpClient {
        return OkHttpClient.Builder()
            .connectTimeout(30, TimeUnit.SECONDS)
            .readTimeout(30, TimeUnit.SECONDS)
            .writeTimeout(30, TimeUnit.SECONDS)
            .build()
    }

    @Singleton
    @Provides
    fun provideRetrofit(okHttpClient: OkHttpClient): Retrofit { // Hilt inyectará el OkHttpClient de la función anterior.
        return Retrofit.Builder()
            .baseUrl(BASE_URL)
            .client(okHttpClient)
            .addConverterFactory(GsonConverterFactory.create())
            .build()
    }

    @Singleton
    @Provides
    fun provideApiService(retrofit: Retrofit): IAparcaUPN { // Hilt inyectará la instancia de Retrofit.
        return retrofit.create(IAparcaUPN::class.java)
    }
}