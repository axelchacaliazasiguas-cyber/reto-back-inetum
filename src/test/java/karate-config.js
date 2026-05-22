function fn() {
    var env = karate.env; // Entorno (por ejemplo: dev, qa, prod)
    karate.log('karate.env system property was:', env);
    
    var config = {
        baseUrl: 'https://serverest.dev'
    };

    // Tiempos de espera por defecto
    karate.configure('connectTimeout', 5000);
    karate.configure('readTimeout', 5000);
    
    return config;
}
