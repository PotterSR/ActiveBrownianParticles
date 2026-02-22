#Parametros Iniciales
  
N         = 30         #Numero de particulas
L         = 30       #Tamaño de la caja
sigma     = 1.0        #Radio de la partícula
dt        = 0.01        #Paso de intergación
v0        = 1.0        #Velocidad
Dr        = 0.1        #Difusión rotacional
Dt        = 0.1        #Difusión traslacional
n_steps   = 10000
save_step = 100
filename  = "trayectory.xyz"; open(filename, "w")


#Inicializar los arrays
x_pos = rand(Float64, N)*L
y_pos = rand(Float64, N)*L
theta = rand(Float64, N)*2*pi

#Empezar Simulación
dt_bart = sqrt(2*Dt*dt)
dt_barr = sqrt(2*Dr*dt)
for step in 1:n_steps
    
    for ii in 1:N #Actualizando las posiciones y angulos sin guardar las anteriores   
        x_pos[ii] = x_pos[ii] + dt_bart*randn() + v0*cos(theta[ii])*dt
        y_pos[ii] = y_pos[ii] + dt_bart*randn() + v0*sin(theta[ii])*dt
        theta[ii] = mod2pi(theta[ii] + dt_barr*randn())

        x_pos[ii] = mod(x_pos[ii], L)
        y_pos[ii] = mod(y_pos[ii], L)

    end

    if step % save_step == 0
        println("Step: $step")

        open(filename, "a") do file
            #Header of every step
            println(file, "$N")
            println(file, "Step = $step, Box = $L $L 0.0, dim = 2")

            for i in 1:N
                println(file, "A $(x_pos[i]) $(y_pos[i]) 0.0")
            end

        end
        
    end




end

