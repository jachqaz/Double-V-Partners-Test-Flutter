// lib/app/data/services/sample_data.dart
class SampleData {
  static List<Map<String, dynamic>> get sampleUsers {
    return [
      {
        'id': '1',
        'name': 'Ana',
        'lastname': 'García López',
        'birthDate': '1990-05-15T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr1_1',
            'country': 'España',
            'state': 'Madrid',
            'city': 'Madrid'
          },
          {
            'id': 'addr1_2',
            'country': 'España',
            'state': 'Barcelona',
            'city': 'Barcelona'
          },
        ],
      },
      {
        'id': '2',
        'name': 'Carlos',
        'lastname': 'Rodríguez Méndez',
        'birthDate': '1985-08-22T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr2_1',
            'country': 'México',
            'state': 'Ciudad de México',
            'city': 'CDMX'
          },
          {
            'id': 'addr2_2',
            'country': 'México',
            'state': 'Jalisco',
            'city': 'Guadalajara'
          },
          {
            'id': 'addr2_3',
            'country': 'Estados Unidos',
            'state': 'Texas',
            'city': 'Austin'
          },
        ],
      },
      {
        'id': '3',
        'name': 'María',
        'lastname': 'Fernández Castro',
        'birthDate': '1992-12-03T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr3_1',
            'country': 'Colombia',
            'state': 'Bogotá',
            'city': 'Bogotá'
          },
        ],
      },
      {
        'id': '4',
        'name': 'David',
        'lastname': 'Martínez Ruiz',
        'birthDate': '1988-03-18T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr4_1',
            'country': 'Argentina',
            'state': 'Buenos Aires',
            'city': 'Buenos Aires'
          },
          {
            'id': 'addr4_2',
            'country': 'Argentina',
            'state': 'Córdoba',
            'city': 'Córdoba'
          },
          {
            'id': 'addr4_3',
            'country': 'Chile',
            'state': 'Santiago',
            'city': 'Santiago'
          },
          {
            'id': 'addr4_4',
            'country': 'Uruguay',
            'state': 'Montevideo',
            'city': 'Montevideo'
          },
        ],
      },
      {
        'id': '5',
        'name': 'Laura',
        'lastname': 'Pérez Santos',
        'birthDate': '1995-07-30T00:00:00.000Z',
        'addresses': [], // Usuario sin direcciones
      },
      {
        'id': '6',
        'name': 'Javier',
        'lastname': 'Gómez Herrera',
        'birthDate': '1982-11-14T00:00:00.000Z',
        'addresses': [
          {'id': 'addr6_1', 'country': 'Perú', 'state': 'Lima', 'city': 'Lima'},
          {
            'id': 'addr6_2',
            'country': 'Perú',
            'state': 'Cusco',
            'city': 'Cusco'
          },
        ],
      },
      {
        'id': '7',
        'name': 'Elena',
        'lastname': 'Díaz Navarro',
        'birthDate': '1991-04-25T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr7_1',
            'country': 'España',
            'state': 'Valencia',
            'city': 'Valencia'
          },
        ],
      },
      {
        'id': '8',
        'name': 'Roberto',
        'lastname': 'Sánchez Ortega',
        'birthDate': '1987-09-08T00:00:00.000Z',
        'addresses': [
          {
            'id': 'addr8_1',
            'country': 'Estados Unidos',
            'state': 'California',
            'city': 'Los Angeles'
          },
          {
            'id': 'addr8_2',
            'country': 'Estados Unidos',
            'state': 'Florida',
            'city': 'Miami'
          },
        ],
      },
    ];
  }
}
