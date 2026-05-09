const express = require("express")
const mysql = require("mysql2")
const bodyParser = require("body-parser")


const PUERTO = 3000



const conexion = mysql.createConnection(
    {
        host:"localhost",
        database:"aparcaupn",
        user:"root"
    }
)

conexion.connect(error => {
    if(error){
        throw error
    }
    console.log("La conexión fue exitosa contra la base de datos")
})



module.exports = conexion