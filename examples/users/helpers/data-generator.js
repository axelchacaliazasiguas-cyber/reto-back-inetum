function randomString(length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return Array.from({ length }, () => chars[Math.floor(Math.random() * chars.length)]).join('');
}

function randomEmail() {
    return `${randomString(8)}@example.com`;
}

function randomName() {
    const firstNames = ['Juan', 'Ana', 'Luis', 'María', 'Pedro', 'Sofía'];
    const lastNames = ['Pérez', 'Gómez', 'Rodríguez', 'López', 'Martínez', 'Sánchez'];
    return `${firstNames[Math.floor(Math.random() * firstNames.length)]} ${lastNames[Math.floor(Math.random() * lastNames.length)]}`;
}

function generateUser() {
    return {
        name: randomName(),
        email: randomEmail(),
        age: Math.floor(Math.random() * 50) + 18
    };
}

module.exports = {
    randomString,
    randomEmail,
    randomName,
    generateUser
};
