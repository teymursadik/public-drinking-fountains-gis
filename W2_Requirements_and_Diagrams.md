
# W2 – Requirements and System Design

## 1. Introduction

This document presents the second stage of the project, including detailed system requirements and design diagrams.

The project focuses on monitoring public drinking fountains in Paris, France. The main purpose is to provide information about fountain locations, availability and maintenance conditions through a GIS-based system.

The system will use real data from the Paris Open Data Portal. QGIS will be used for spatial analysis, and PostgreSQL/PostGIS will be considered for database management.

## 2. Detailed System Requirements – II

This section extends the initial requirements prepared in W1. It describes the additional functions and conditions that the proposed system should provide.

### 2.1 Functional Requirements

| ID | Requirement | Priority |
|---|---|---|
| FR-09 | The system shall import fountain data from CSV or GeoJSON files. | High |
| FR-10 | The system shall check imported records for missing information and duplicate fountain IDs. | High |
| FR-11 | The system shall include only fountains located within the 20 arrondissements of Paris. | High |
| FR-12 | The system shall display fountain locations on a GIS map. | High |
| FR-13 | Users shall be able to view detailed information about each fountain. | High |
| FR-14 | Users shall be able to filter fountains by type, arrondissement and availability. | High |
| FR-15 | The system shall identify the nearest available fountain based on geographic distance. | Medium |
| FR-16 | The system shall calculate available and unavailable fountain counts for each arrondissement. | High |
| FR-17 | The system shall store availability information with its observation or import date. | High |
| FR-18 | Authorized staff shall be able to create and update maintenance records. | High |
| FR-19 | Authorized staff shall be able to create inspection records. | Medium |
| FR-20 | The system shall allow different access permissions for system users. | Medium |
| FR-21 | The system shall display the original data source and the latest import date. | High |
| FR-22 | The system shall identify missing availability information as unknown instead of available. | High |

### 2.2 Non-Functional Requirements

| ID | Requirement |
|---|---|
| NFR-06 | Geographic coordinates should be stored in a consistent coordinate reference system. |
| NFR-07 | Each fountain should have a unique identification number. |
| NFR-08 | The database should maintain correct relationships between its tables. |
| NFR-09 | The system should be easy to use and understand. |
| NFR-10 | Only authorized users should be able to modify maintenance and inspection records. |
| NFR-11 | The system should clearly show when the source data was last updated. |
| NFR-12 | Missing or incomplete information should not produce misleading results. |
| NFR-13 | The database should allow future updates without unnecessary data duplication. |

## 3. Business Rules

The system will follow the following rules:

1. Each fountain must have a unique identification number.
2. Each fountain must belong to one arrondissement.
3. Each fountain must have a fountain type and model.
4. One fountain can have multiple availability records over time.
5. One fountain can have multiple maintenance records.
6. One fountain can have multiple inspection records.
7. Only authorized users can update maintenance and inspection information.
8. The availability values from the original dataset will be stored as reported.
9. A fountain reported as unavailable must not be presented as available.
10. Missing availability information will be classified as unknown.
11. Every imported dataset must have a recorded import date.
12. Artificial records created for database testing must be identified as simulated data.

## 4. Related Academic Study

A related study was examined to support the design of the proposed system.

**Article Title:** Access to public drinking water fountains in Berkeley, California: a geospatial analysis.

**Authors:** Dylan C. Avery and Charlotte D. Smith.

**Journal:** BMC Public Health.

**Year:** 2018.

**DOI:** https://doi.org/10.1186/s12889-018-5087-4

BMC Public Health is an academic journal indexed in Scopus.

### 4.1 Summary of the Study

The study examined the locations and conditions of public drinking water fountains in Berkeley, California.

The researchers used mobile GIS technology to collect fountain locations and information about their conditions. Spatial analysis was used to examine access to public drinking water fountains.

The study also showed how geographic databases and maps can help public authorities understand the condition and distribution of existing fountains.

One important finding was that GIS-based information can support maintenance planning and help identify suitable locations for future drinking water facilities.

### 4.2 How the Study Supports Our Project

The study provides a useful example of how GIS can be used for public drinking fountain management.

Based on its approach, our project will also:

- Store fountain locations in a spatial database.
- Display the distribution of fountains on a map.
- Examine the availability and condition of fountains.
- Keep maintenance and inspection information.
- Provide spatial information to support maintenance planning.

The Berkeley study also examined demographic differences. However, our current dataset does not contain the necessary demographic information, so this type of analysis is outside the scope of our project.

## 5. Mini-World and Stakeholders

The mini-world represents public drinking fountains and the activities related to their availability and maintenance in Paris.

The system will contain information about fountain locations, types, districts, availability observations, maintenance activities, inspections and system users.

### 5.1 Stakeholders

**Residents and Visitors**

They can view fountain locations, check the reported availability of fountains and find nearby available facilities.

**Maintenance Staff**

They can view fountains requiring maintenance, create maintenance records and update repair information.

**Municipal Management**

They can examine fountain distribution, compare availability between arrondissements and identify areas that may need additional maintenance.

**System Administrator**

The administrator manages system users, imports new datasets and checks the consistency of the database.

### 5.2 System Use

A resident or visitor opens the map and searches for a nearby fountain. The system displays the available fountain information.

Maintenance staff can examine unavailable fountains and record repair activities.

Municipal managers can view statistics about the number of available and unavailable fountains in different arrondissements.

The administrator is responsible for importing the latest official data and maintaining the system.

## 6. Use-Case Diagram

The use-case diagram shows the main activities that different users can perform in the system.

### 6.1 Main Use Cases

| Use Case | Actor | Description |
|---|---|---|
| UC-01 | Resident / Visitor | View fountain locations on the map. |
| UC-02 | Resident / Visitor | Filter fountains by type and availability. |
| UC-03 | Resident / Visitor | Find the nearest available fountain. |
| UC-04 | Maintenance Staff | View unavailable fountains. |
| UC-05 | Maintenance Staff | Create and update maintenance records. |
| UC-06 | Maintenance Staff | Record inspection results. |
| UC-07 | Municipal Manager | View fountain statistics by arrondissement. |
| UC-08 | System Administrator | Import and validate fountain data. |
| UC-09 | System Administrator | Manage system users and permissions. |

### 6.2 Use-Case Diagram

```mermaid
flowchart LR
    Resident["Resident / Visitor"]
    Staff["Maintenance Staff"]
    Manager["Municipal Manager"]
    Admin["System Administrator"]

    subgraph System["Public Drinking Fountain Monitoring System"]
        UC1(["View Fountain Map"])
        UC2(["Filter Fountains"])
        UC3(["Find Nearest Available Fountain"])
        UC4(["View Unavailable Fountains"])
        UC5(["Manage Maintenance Records"])
        UC6(["Record Inspections"])
        UC7(["View Arrondissement Statistics"])
        UC8(["Import and Validate Data"])
        UC9(["Manage User Permissions"])
    end

    Resident --- UC1
    Resident --- UC2
    Resident --- UC3

    Staff --- UC4
    Staff --- UC5
    Staff --- UC6

    Manager --- UC4
    Manager --- UC7

    Admin --- UC8
    Admin --- UC9
```

## 7. Entity–Relationship Design

The proposed database contains seven main entities. These entities represent the main objects and activities of the system.

### 7.1 Entities and Attributes

**1. ARRONDISSEMENT**

- arrondissement_id (PK)
- arrondissement_name

This entity stores the 20 administrative districts of Paris.

**2. FOUNTAIN_TYPE**

- fountain_type_id (PK)
- object_type
- model

This entity stores fountain categories and models.

**3. FOUNTAIN**

- fountain_id (PK)
- arrondissement_id (FK)
- fountain_type_id (FK)
- street_name
- even_street_number
- odd_street_number
- location

This entity stores the general information and geographic location of each fountain.

**4. AVAILABILITY_RECORD**

- availability_id (PK)
- fountain_id (FK)
- source_status
- observed_at
- unavailability_start
- unavailability_end
- unavailability_reason

This entity stores the reported availability information of fountains over time.

**5. MAINTENANCE_RECORD**

- maintenance_id (PK)
- fountain_id (FK)
- user_id (FK)
- reported_at
- maintenance_status
- description
- start_date
- completion_date

This entity stores maintenance and repair activities.

**6. INSPECTION_RECORD**

- inspection_id (PK)
- fountain_id (FK)
- user_id (FK)
- inspection_date
- inspection_result
- notes

This entity stores information about fountain inspections.

**7. SYSTEM_USER**

- user_id (PK)
- username
- role
- is_active

This entity stores the authorized users of the system.

### 7.2 ER Diagram

```mermaid
erDiagram

    ARRONDISSEMENT ||--o{ FOUNTAIN : contains
    FOUNTAIN_TYPE ||--o{ FOUNTAIN : classifies
    FOUNTAIN ||--o{ AVAILABILITY_RECORD : has
    FOUNTAIN ||--o{ MAINTENANCE_RECORD : has
    FOUNTAIN ||--o{ INSPECTION_RECORD : has
    SYSTEM_USER ||--o{ MAINTENANCE_RECORD : creates
    SYSTEM_USER ||--o{ INSPECTION_RECORD : performs

    ARRONDISSEMENT {
        int arrondissement_id PK
        string arrondissement_name
    }

    FOUNTAIN_TYPE {
        int fountain_type_id PK
        string object_type
        string model
    }

    FOUNTAIN {
        string fountain_id PK
        int arrondissement_id FK
        int fountain_type_id FK
        string street_name
        string even_street_number
        string odd_street_number
        geometry location
    }

    AVAILABILITY_RECORD {
        int availability_id PK
        string fountain_id FK
        string source_status
        datetime observed_at
        datetime unavailability_start
        datetime unavailability_end
        string unavailability_reason
    }

    MAINTENANCE_RECORD {
        int maintenance_id PK
        string fountain_id FK
        int user_id FK
        datetime reported_at
        string maintenance_status
        string description
        datetime start_date
        datetime completion_date
    }

    INSPECTION_RECORD {
        int inspection_id PK
        string fountain_id FK
        int user_id FK
        datetime inspection_date
        string inspection_result
        string notes
    }

    SYSTEM_USER {
        int user_id PK
        string username
        string role
        boolean is_active
    }
```

### 7.3 Relationships Between Entities

The relationships are defined as follows:

- One arrondissement can contain many fountains.
- One fountain type can be assigned to many fountains.
- One fountain can have many availability records.
- One fountain can have many maintenance records.
- One fountain can have many inspection records.
- One system user can create many maintenance records.
- One system user can perform many inspections.

These relationships help organize the database and avoid unnecessary data duplication.

## 8. Class Diagram

The class diagram represents the main objects of the system, their attributes, operations and relationships.

### 8.1 Main Classes

The main classes are:

- Arrondissement
- FountainType
- Fountain
- AvailabilityRecord
- MaintenanceRecord
- InspectionRecord
- SystemUser

### 8.2 Class Diagram

```mermaid
classDiagram

    class Arrondissement {
        +int arrondissementId
        +string arrondissementName
        +getFountains()
    }

    class FountainType {
        +int fountainTypeId
        +string objectType
        +string model
        +getTypeDetails()
    }

    class Fountain {
        +string fountainId
        +string streetName
        +geometry location
        +getLatestAvailability()
        +calculateDistance()
    }

    class AvailabilityRecord {
        +int availabilityId
        +string sourceStatus
        +datetime observedAt
        +recordAvailability()
    }

    class MaintenanceRecord {
        +int maintenanceId
        +string maintenanceStatus
        +string description
        +updateMaintenanceStatus()
    }

    class InspectionRecord {
        +int inspectionId
        +datetime inspectionDate
        +string inspectionResult
        +saveInspection()
    }

    class SystemUser {
        +int userId
        +string username
        +string role
        +boolean isActive
        +checkPermissions()
    }

    Arrondissement "1" --> "0..*" Fountain : contains
    FountainType "1" --> "0..*" Fountain : classifies
    Fountain "1" --> "0..*" AvailabilityRecord : has
    Fountain "1" --> "0..*" MaintenanceRecord : has
    Fountain "1" --> "0..*" InspectionRecord : has
    SystemUser "1" --> "0..*" MaintenanceRecord : creates
    SystemUser "1" --> "0..*" InspectionRecord : performs
```

## 9. State-Machine Diagram

The state-machine diagram describes the maintenance process of a public drinking fountain.

A maintenance record starts when a problem is reported. It is then assigned to maintenance staff. After the repair is completed, the fountain can be inspected.

If the inspection is successful, the maintenance process is closed. If the inspection fails, additional maintenance is required.

### 9.1 Main States

- Reported
- Assigned
- In Progress
- Completed
- Verified
- Cancelled

### 9.2 State-Machine Diagram

```mermaid
stateDiagram-v2

    [*] --> Reported

    Reported --> Assigned : Staff assigned
    Reported --> Cancelled : Invalid report

    Assigned --> InProgress : Maintenance starts

    InProgress --> Completed : Repair completed

    Completed --> Verified : Inspection passed
    Completed --> InProgress : Inspection failed

    Verified --> [*]
    Cancelled --> [*]
```

This diagram represents the proposed maintenance workflow. It is separate from the availability information imported from the official dataset.

## 10. Data Sources and Design Decisions

The main source of real geographic data will be the Paris Open Data Portal.

**Dataset:** Fontaines à boire

**Data Provider:** Eau de Paris

**Source:** https://opendata.paris.fr/explore/dataset/fontaines-a-boire/

The dataset contains information about public drinking fountains, including:

- `gid`: Fountain identification number.
- `type_objet`: Type of fountain.
- `modele`: Fountain model.
- `no_voirie_pair`: Even street number.
- `no_voirie_impair`: Odd street number.
- `voie`: Street name.
- `commune`: Municipality or arrondissement.
- `dispo`: Availability information.
- `debut_ind`: Beginning of unavailability.
- `fin_ind`: End of unavailability.
- `motif_ind`: Reason for unavailability.
- `geo_shape`: Geographic geometry.
- `geo_point_2d`: Geographic coordinates.

The dataset includes records from Paris and some nearby municipalities. Therefore, records belonging to the 20 arrondissements of Paris will be selected for the project.

The original availability values are provided as `OUI` and `NON`. These values will be stored without changing their original meaning. Missing availability information will be treated as unknown.

The dataset metadata states that the data is updated daily. However, the system will only display the latest imported information and will not claim to provide guaranteed real-time status.

Availability history will be created through dated data imports. The original dataset alone does not provide a complete historical record of all previous status changes.

Maintenance and inspection records will be added as part of the proposed system. Artificial records created for testing will be identified as simulated data.

For geographic distance calculations, fountain coordinates will be converted to a suitable projected coordinate reference system so that distances can be calculated in metres.

## 11. Project Limitations

The project has some limitations:

- The system depends on the accuracy of the official dataset.
- The availability information may not always represent the current physical condition of a fountain.
- The dataset does not provide laboratory water quality measurements.
- The system will not directly measure whether water is safe to drink.
- Finding the nearest fountain will initially use geographic distance rather than a complete pedestrian routing network.
- The project will focus on fountain distribution, availability and maintenance rather than population-based accessibility analysis.

These limitations will be considered when interpreting the results.

## 12. Conclusion

The second stage of the project defines the detailed system requirements and the main design structure.

The ER diagram contains seven entities and their relationships. The use-case diagram presents the activities of different system users. The class diagram describes the main system objects, and the state-machine diagram explains the maintenance process.

These designs will be used as a basis for the database implementation and spatial queries in the next stage of the project.

## References

1. Avery, D. C., & Smith, C. D. (2018). Access to public drinking water fountains in Berkeley, California: a geospatial analysis. BMC Public Health, 18, 173. https://doi.org/10.1186/s12889-018-5087-4

2. Paris Open Data Portal. Fontaines à boire. Eau de Paris. https://opendata.paris.fr/explore/dataset/fontaines-a-boire/

3. BMC Public Health. Journal information and indexing. https://link.springer.com/journal/12889
