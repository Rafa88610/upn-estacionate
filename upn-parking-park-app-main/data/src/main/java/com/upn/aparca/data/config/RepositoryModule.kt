package com.upn.aparca.data.config

import com.upn.aparca.data.res.ApiAparcaRepositorympl
import com.upn.aparca.data.res.IApiAparcaRepository
import dagger.Binds
import dagger.Module
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
abstract class RepositoryModule {

    @Binds
    @Singleton
    abstract fun bindUserRepository(
        impl: ApiAparcaRepositorympl
    ): IApiAparcaRepository
}