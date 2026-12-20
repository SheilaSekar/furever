// ============================================================
// FUNGSI: Mendefinisikan "cetakan" (class) data hewan.
//         Setiap objek Animal mewakili satu hewan yang bisa diadopsi.
//         Field-field ini diambil dari struktur data aplikasi web FurEver.
// ============================================================

class Animal {
  final int id;               
  final String name;          
  final String species;       
  final String breed;         
  final String gender;        
  final int age;              
  final String ageUnit;       
  final double weight;        
  final String color;         
  final String origin;        
  final String description;   
  final List<String> traits;  
  final String vaccinated;    
  final bool sterilized;      
  final String healthNotes;   
  final String status;        
  final String location;      
  final String shelterName;   
  final String photoUrl;      

  const Animal({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.gender,
    required this.age,
    required this.ageUnit,
    required this.weight,
    required this.color,
    required this.origin,
    required this.description,
    required this.traits,
    required this.vaccinated,
    required this.sterilized,
    required this.healthNotes,
    required this.status,
    required this.location,
    required this.shelterName,
    required this.photoUrl,
  });

  String get ageText => '$age $ageUnit';

  String get speciesIcon {
    switch (species.toLowerCase()) {
      case 'kucing':
        return '🐱';
      case 'anjing':
        return '🐶';
      case 'kelinci':
        return '🐰';
      case 'burung':
        return '🐦';
      default:
        return '🐾';
    }
  }

  String get genderText => gender == 'jantan' ? '♂ Jantan' : '♀ Betina';
}