# W1 – Project Definition

## 1. Project Overview

**Project Title:** GIS-Based Public Drinking Fountain Availability and Maintenance Monitoring System

**Study Area:** Paris, France

This project aims to develop a GIS-based system for monitoring public drinking fountains in Paris. The system will store and display the locations of fountains and their availability and maintenance conditions.

The project will use real data from the Paris Open Data Portal. QGIS and PostgreSQL/PostGIS will be used for spatial analysis and database management.

## 2. Problem Definition

Public drinking fountains are important facilities in urban areas. They provide people with access to drinking water in streets, parks and other public spaces.

However, not all fountains are always available. Some may be closed because of maintenance, technical problems or seasonal conditions. People may have difficulty finding a working fountain, while maintenance teams need information about unavailable facilities.

This project aims to address this problem by creating a GIS-based monitoring system. The system will combine fountain locations, availability information and maintenance records in a spatial database.

Users will be able to view fountain locations, check their reported availability and identify nearby available fountains. The system will also help visualize areas with unavailable fountains and support maintenance planning.

The main purpose is to make public drinking fountain information easier to access and manage.

## 3. Project Objectives

The main objectives are:

- To map public drinking fountain locations in Paris.
- To identify available and unavailable fountains.
- To examine the distribution of fountains across different districts.
- To store and monitor maintenance records.
- To identify nearby available fountains.
- To support better planning of public drinking water facilities.

## 4. Sustainable Development Goals

### SDG 6 – Clean Water and Sanitation

This project is mainly related to SDG 6,
especially Target 6.1, which aims to provide
safe and affordable drinking water for everyone.

The official indicator 6.1.1 measures the
proportion of the population using safely
managed drinking water services.

Our system cannot directly calculate this
official indicator because the dataset does
not contain water quality measurements or
population-level drinking water information.

However, the system can provide supporting
information through:
- Available and unavailable fountain counts.
- Availability percentages in each district.
- Locations of fountains requiring maintenance.
- Distance to the nearest available fountain.

### SDG 11 – Sustainable Cities and Communities

The project is also related to SDG 11,
particularly Target 11.7, which focuses on
access to safe, inclusive and accessible
public spaces.

The system can support local accessibility
assessment by showing the distribution of
public drinking fountains in different areas.

It can provide information about fountain
availability and the distance to nearby
facilities. However, it does not directly
calculate the official SDG indicator 11.7.1.

## 5. Study Area and Data Sources

The study area is Paris, France.

The main dataset will be obtained from the Paris Open Data Portal.

**Dataset:** Fontaines à boire

**Data provider:** Eau de Paris

**Data source:** https://opendata.paris.fr/explore/dataset/fontaines-a-boire/

The dataset includes information such as:

- Fountain identification number
- Fountain type and model
- Street and municipality
- Availability status
- Unavailability start and end dates
- Reason for unavailability
- Geographic location

The dataset will be examined and prepared before spatial analysis. Records outside the selected Paris study area will be excluded when necessary.

## 6. Mini-World and Stakeholders

The system will represent public drinking fountains and their management processes.

The main objects in the system will include:

- Public drinking fountains
- Fountain types
- Districts
- Availability information
- Maintenance records
- Inspection records

The main stakeholders are:

**Residents and Visitors:** They can locate public drinking fountains and check their reported availability.

**Municipal Management:** They can monitor the distribution of fountains and identify facilities requiring maintenance.

**Maintenance Staff:** They can access maintenance information and update repair records.

**System Administrator:** The administrator manages the database and updates the system information.

## 7. Legal and Ethical Aspects

### Legal Aspects

The project will use publicly available information from the Paris Open Data Portal.

The selected dataset is published under the Open Database License (ODbL).

The following conditions will be considered:

- The original data source must be clearly mentioned.
- The dataset license must be respected.
- The meaning of the original information must not be misrepresented.
- If a modified database is publicly shared, the applicable ODbL share-alike requirements must be followed.

### Ethical Aspects

The system should provide accurate and understandable information.

The following ethical principles will be considered:

- Unavailable fountains should be clearly identified.
- The system should not present outdated information as real-time information.
- The system will not claim that water is safe to drink without official water quality information.
- Personal information will not be collected unnecessarily.
- Artificial maintenance records used for testing will be clearly identified as simulated data.
- Data limitations should be explained to avoid misleading users.

## 8. Initial System Requirements – I

### Functional Requirements

**FR-01:** The system shall store public drinking fountain locations.

**FR-02:** The system shall display fountain locations on a map.

**FR-03:** The system shall show the type and availability status of each fountain.

**FR-04:** Users shall be able to filter fountains according to their type, district and availability.

**FR-05:** The system shall provide the number of available and unavailable fountains in each district.

**FR-06:** The system shall support finding nearby available fountains from a selected location.

**FR-07:** The system shall store maintenance and inspection records.

**FR-08:** Authorized users shall be able to update maintenance information.

### Non-Functional Requirements

**NFR-01:** The system should provide a simple and understandable interface.

**NFR-02:** Spatial information should be displayed accurately.

**NFR-03:** Data sources and update dates should be clearly indicated.

**NFR-04:** The system should maintain consistent and organized database records.

**NFR-05:** The system should protect personal information and avoid unnecessary data collection.

## 9. Project Scope and Limitations

The project will focus on the locations, availability and maintenance conditions of public drinking fountains.

QGIS will be used for spatial analysis, while PostgreSQL/PostGIS will be considered for database management.

The system will not perform laboratory water quality testing. It will also not provide guaranteed real-time fountain status. Its results will depend on the available dataset and the date of its latest update.

## 10. Expected Outcomes

The expected result is a GIS-based database and monitoring system that provides a spatial overview of public drinking fountains.

The system will help users identify available facilities and help management teams monitor maintenance needs and the distribution of fountains across the study area.

## References

1. Paris Open Data Portal. Fontaines à boire. Eau de Paris. https://opendata.paris.fr/explore/dataset/fontaines-a-boire/

2. United Nations. Sustainable Development Goal 6: Clean Water and Sanitation. https://sdgs.un.org/goals/goal6

3. United Nations. Sustainable Development Goal 11: Sustainable Cities and Communities. https://sdgs.un.org/goals/goal11

4. Open Data Commons. Open Database License (ODbL) v1.0. https://opendatacommons.org/licenses/odbl/
