/*const express = require("express")
const mysql = require("mysql2")
const bodyParser = require("body-parser")

const app = express()
const PUERTO = 3000



app.use(bodyParser.json())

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

app.listen(PUERTO, ()=>{
    console.log("Servidor corriendo en el puerto "+PUERTO)
})

app.get("/", (req,rest) => {
    rest.send("Bienvenido a mi servicio web con Node")
})*/

/*app.get("/trabajadores", (req,res) => {
    const consulta = "SELECT * FROM trabajador;"
    conexion.query(consulta,(error,rpta)=>{
        if(error){
            console.error(error)
            throw error
        }
        const obj = {}
        if(rpta.length > 0){
            obj.listaTrabajadores = rpta
            res.json(obj)
        }
        console.log(rpta)
    })
})*/


const bookingRouter = require('../workspace_service/src/routes/bookingRoutes');
const express = require("express")
const bodyParser = require("body-parser")
const app = express()
const PUERTO = 3000

app.use(bodyParser.json())

app.listen(PUERTO, ()=>{
    console.log("Servidor corriendo en el puerto "+PUERTO)
})

app.use('/upn/aparca', bookingRouter);
