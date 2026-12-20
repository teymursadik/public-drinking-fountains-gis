# W3 – Database Realisation and Queries

## 1. Introduction

In the third week of the project, the database was created based on the requirements and diagrams prepared in W1 and W2. PostgreSQL and PostGIS were used to store and analyse public drinking fountain data in Paris.

Real fountain data and artificial records were integrated into the database. SQL queries were prepared to test the database and examine how it could be used by different stakeholders.

## 2. Database Realisation

The database was named `paris_fountain_db`. It consists of seven main tables based on the Entity-Relationship diagram prepared in W2.

| Table | Description | Number of Records |
|---|---|---:|
| arrondissement | Administrative districts of Paris | 20 |
| fountain_type | Fountain types and models | 35 |
| fountain | Fountain locations and general information | 1164 |
| availability_record | Fountain availability information | 1164 |
| system_user | System users and their roles | 200 |
| maintenance_record | Fountain maintenance records | 200 |
| inspection_record | Fountain inspection records | 200 |
| **Total** | | **2983** |

Primary and foreign keys were defined to establish relationships between the tables. Spatial and foreign key indexes were also created.

The `arrondissement` table contains 20 records because Paris has 20 arrondissements. Similarly, the `fountain_type` table contains 35 records based on the types and models found in the original dataset. These two reference tables were kept unchanged to maintain consistency with the real data.

## 3. Real-Life Dataset

The public drinking fountain dataset was obtained from the Paris Open Data Portal. A total of 1164 fountain records were imported into the database.

The main information obtained from the dataset includes:

- Fountain ID
- Geographic coordinates
- Street information
- Arrondissement
- Fountain type and model
- Availability status
- Reason for unavailability

The fountain locations were stored as point geometries using WGS 84 (EPSG:4326).

PostGIS was used for spatial operations, including distance calculations between geographic locations.

**Data source:** [Paris Open Data Portal](https://opendata.paris.fr/)

## 4. Artificial Records

The original dataset provides information about fountain locations and availability. However, it does not contain the operational records needed to test the maintenance, inspection and user management parts of the proposed system.

For this reason, artificial records were generated for three tables.

| Table | Number of Artificial Records |
|---|---:|
| system_user | 200 |
| maintenance_record | 200 |
| inspection_record | 200 |
| **Total** | **600** |

The artificial records were associated with existing database records through foreign keys.

These records were created only for testing the database design. They do not represent actual municipal employees, maintenance activities or inspections in Paris.

## 5. Sample SQL Queries

Five SQL queries were prepared based on the use cases and stakeholder requirements defined in W2.

### 5.1. Fountain Distribution by Arrondissement

This query calculates the total number of fountains in each arrondissement.

The results can be used by urban planners to compare the distribution of drinking fountains across Paris and identify areas with fewer fountains.

### 5.2. Fountain Availability by Arrondissement

This query calculates the number of available and unavailable fountains in each arrondissement. It also calculates the availability percentage.

Municipal authorities can use these results to identify districts with lower fountain availability and determine which areas may require more attention.

### 5.3. Unavailable Fountains and Their Reasons

This query lists unavailable fountains together with their locations and reported reasons for unavailability.

Maintenance teams can use this information to identify fountains that may require inspection or maintenance.

### 5.4. Five Nearest Available Fountains

This query finds the five nearest available fountains to a selected geographic location.

The Eiffel Tower was used as an example location. Distances between the selected location and the fountains were calculated in metres using PostGIS.

This query is mainly intended for citizens and tourists who need to find a nearby drinking fountain.

### 5.5. Maintenance and Inspection Statistics

This query calculates the number of maintenance and inspection records for each arrondissement.

The results demonstrate how municipal authorities could monitor maintenance and inspection activities through the database.

Since these records are artificial, the results are only used to test the proposed system.

## 6. Results and Initial Observations

The availability analysis produced the following results:

| Availability Status | Number of Fountains | Percentage |
|---|---:|---:|
| Available | 1080 | 92.78% |
| Unavailable | 84 | 7.22% |
| **Total** | **1164** | **100%** |

According to the imported dataset, approximately 93% of the fountains were reported as available. The remaining 84 fountains were reported as unavailable.

Comparing availability percentages between arrondissements can help identify districts where maintenance may be needed. The nearest fountain query also shows how spatial data can be used to provide practical information to citizens and tourists.

The availability results are based on the imported dataset and should not be considered real-time information.

## 7. Spatial Visualization

The PostgreSQL database was connected to QGIS to visualize fountain locations and availability across Paris.

Two different symbols were used:

- Green circles for available fountains.
- Red diamonds for unavailable fountains.

Paris and arrondissement boundaries were added to make the spatial distribution easier to understand. OpenStreetMap was used as the basemap.

The final maps were prepared in English and French.

## 8. Software and Technologies

| Software / Technology | Purpose |
|---|---|
| PostgreSQL | Database creation and management |
| PostGIS | Spatial data storage and analysis |
| pgAdmin | Database administration and query execution |
| SQL | Data retrieval and analysis |
| Python | Data processing |
| QGIS | Spatial visualization and map preparation |
| GitHub | Project documentation |

## 9. Relation to Sustainable Development Goals

### SDG 6 – Clean Water and Sanitation

The system provides information about the locations and availability of public drinking fountains. Fountain availability percentages can be used as a local measure to monitor public drinking water infrastructure.

### SDG 11 – Sustainable Cities and Communities

The distribution of fountains across arrondissements can be examined to identify differences in public drinking water infrastructure between districts. This information may be useful for urban planning and maintenance decisions.

These local measures support the objectives of SDG 6 and SDG 11, but they are not direct measurements of the official UN indicators.

## 10. Conclusion

During W3, the database was implemented using the design prepared in the previous weeks. Real fountain data and artificial operational records were stored in the same relational database.

The five SQL queries were prepared to examine fountain distribution, availability, geographic distance and maintenance information.

The results show that the proposed database can be used for both spatial analysis and infrastructure management. The maps prepared in QGIS also provide a general overview of fountain availability in Paris.

## 11. Query Results

All five SQL queries were executed in PostgreSQL using pgAdmin.

### Query 1 – Fountain Distribution

The 20th arrondissement has the highest number of drinking fountains with 135 fountains, while the 2nd arrondissement has the lowest number with 8 fountains.

The results show that fountains are not equally distributed across Paris. Population and district area should also be considered when evaluating accessibility.

![Query 1](query_results/Query_01_Fountain_Distribution.png)

### Query 2 – Fountain Availability

The 6th, 10th and 17th arrondissements have an availability rate of 100%.

The 18th arrondissement has the lowest availability rate at 84.62%, with 16 unavailable fountains. This district may require more attention from maintenance teams.

![Query 2](query_results/Query_02_Fountain_Availability.png)

### Query 3 – Unavailable Fountains

The query returned 84 unavailable fountains. Their identification numbers, locations and fountain types can help maintenance teams identify fountains that may require inspection or repair.

![Query 3](query_results/Query_03_Unavailable_Fountains.png)

### Query 4 – Nearest Available Fountains

The nearest available fountain to the Eiffel Tower is located on Rue de l'Université, at a distance of 168.51 metres.

All five fountains are located in the 7th arrondissement and within approximately 257 metres of the selected location.

The calculated distances are geographic distances rather than walking distances.

![Query 4](query_results/Query_04_Nearest_Available_Fountains.png)

### Query 5 – Maintenance and Inspection Statistics

The query returned 200 maintenance records and 200 inspection records across the 20 arrondissements.

The 12th arrondissement has the highest number of maintenance and inspection records (47 each), followed by the 16th arrondissement (38 each).

These results are based on artificial records and demonstrate the functionality of the database rather than actual municipal activities.

![Query 5](query_results/Query_05_Maintenance_and_Inspection.png)  

## 12. Final Maps

The maps show the spatial distribution and availability of public drinking fountains across Paris based on the imported dataset.

### English Version

![Public Drinking Fountain Availability in Paris](maps/Paris_Drinking_Fountain_Availability_EN.png)

[Download English Map (PDF)](maps/Paris_Drinking_Fountain_Availability_EN.pdf)

### French Version

![Disponibilité des fontaines à boire à Paris](maps/Paris_Drinking_Fountain_Availability_FR.png)

[Download French Map (PDF)](maps/Paris_Drinking_Fountain_Availability_FR.pdf)
