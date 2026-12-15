Alias: $PlanetExtension = http://fhir.ufp/StructureDefinition/planet
Alias: $SpeziesValueSet = http://fhir.ufp/ValueSet/species
Alias: $SpeziesCodeSystem = http://fhir.ufp/CodeSystem/species

Profile: MeinPatientenProfil
Parent: Patient
Title: "Mein Patienten-Profil"
Description: "Dies ist ein Profil einer Patientenressource für die Übung der Spezifiziererschulung"

* name 1..3 MS
  * given MS
  * family 1.. MS
* birthDate MS
* address 1.. MS
* address only MeineAdresse
* contact.address only MeineAdresse
extension contains Spezies named spezies 1..*

Profile: MeineAdresse
Parent: Address
Title: "Meine Adress-Profil"
Description: "Profil mit einheitlichen Contraints für den Datentyp 'Address'"
* line 1.. MS
* postalCode 1.. MS
  * ^comment = "Wichtig für Statistik!"
* city 1.. MS
  * ^comment = "Stadt ist wichtig, weil sonst Brief nicht ankommt!" 
* extension contains $PlanetExtension named planet 1..1 MS
  * ^comment = "Angabe zum Planeten sind wichtig!"

Instance: BeispielPatient1
InstanceOf: MeinPatientenProfil
Description: "Dies ist ein Beispielpatient mit Minimaldaten"
* name 
  * family = "Geburtsname"
* name
  * family = "Heckmann"
  * given = "Simone"
* gender = #female
* address
  * line = "Milchstraße 113"
  * postalCode = "12345"
  * city = "Spöck"
  * extension[planet].valueString = "Erde"
  * extension[Quadranten].valueCode = #alpha
* extension[spezies].valueCodeableConcept.coding
  * code = #HS
  * system = $SpeziesCodeSystem
  * display = "human"

//
CodeSystem: QuadrantenDerMilchstrasse
Title: "Quadranten der Milchstraße"
Description: "Terminologie zur Codierung der Quadranten der Milchstraße"
* #alpha "Alpha-Quadrant" "Alpha-Quadrant der Milchstraße"
* #beta "beta-Quadrant" "Alpha-Quadrant der Milchstraße"
* #gamma "gamma-Quadrant" "Alpha-Quadrant der Milchstraße"
* #delta "delta-Quadrant" "Alpha-Quadrant der Milchstraße"

ValueSet: QuadrantenValueSet
* insert Metadaten
* include codes from system QuadrantenDerMilchstrasse

Extension: Quadranten
* value[x] only code
* value[x] from QuadrantenValueSet (required)

Extension: Spezies
Context: Patient, Patient.contact, RelatedPerson, Practitioner
Description: "Extension zur Angabe der Spezies einer Person"
* value[x] only CodeableConcept
* value[x] from $SpeziesValueSet (required)
* value[x].coding
  * code 1..1 MS
  * system 1..1 MS

RuleSet: Metadaten
* ^purpose = "Dies ist ein Test"
* ^copyright = "Jeder kann machen, was er will"