function randomString(length) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  return Array.from({ length }, () => chars[Math.floor(Math.random() * chars.length)]).join('');
}

function randomEmail() {
  const timestamp = new Date().getTime();
  return `user_${randomString(6)}_${timestamp}@example.com`;
}

function randomName() {
  const firstNames = ['Juan', 'Ana', 'Luis', 'María', 'Pedro', 'Sofía', 'Carlos', 'Laura'];
  const lastNames = ['Pérez', 'Gómez', 'Rodríguez', 'López', 'Martínez', 'Sánchez', 'Torres', 'Ramírez'];
  return `${firstNames[Math.floor(Math.random() * firstNames.length)]} ${lastNames[Math.floor(Math.random() * lastNames.length)]}`;
}

function generateUser() {
  return {
    name: randomName(),
    email: randomEmail(),
    age: Math.floor(Math.random() * 60) + 18
  };
}

module.exports = {
  randomString,
  randomEmail,
  randomName,
  generateUser
};
