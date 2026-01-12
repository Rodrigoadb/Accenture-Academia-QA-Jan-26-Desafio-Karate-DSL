function fn() {
    var env = karate.env; // get system property 'karate.env'
    var config = {env: env} //objeto de configuração global
    // var headers = {"cache-control": "no-cache", "Content-Type": "application/json"} //headers fixos em todas as requests
    config.baseUrl = "https://bookstore.demoqa.com"

    karate.log('karate.env system property was:', env);

    karate.log('karate.env system property was:', env);
    // karate.configure('headers', headers);
    karate.configure('retry', {count: 10, interval: 5000}); //10 tentativas com invtervalo de 5 segundos

    return config;
}