-- =============================================================================
-- Domain: Biology
-- =============================================================================

-- Database: medical_research
CREATE DATABASE IF NOT EXISTS medical_research;
USE medical_research;

CREATE TABLE medical_research.patient_records (
  `patient_id` INT COMMENT 'Unique patient identifier',
  `first_name` STRING COMMENT 'Patient first name',
  `last_name` STRING COMMENT 'Patient last name',
  `date_of_birth` DATE COMMENT 'Date of birth',
  `gender` STRING COMMENT 'Gender',
  `home_address` STRING COMMENT 'Address',
  `phone` STRING COMMENT 'Phone number',
  `email` STRING COMMENT 'Email address',
  `blood_type` STRING COMMENT 'Blood type',
  `allergies` STRING COMMENT 'Known allergies',
  `primary_diagnosis` STRING COMMENT 'Primary diagnosis',
  `enrollment_date` DATE COMMENT 'Study enrollment date'
);

CREATE TABLE medical_research.genetic_samples (
  `sample_id` INT COMMENT 'Sample identifier',
  `patient_id` INT COMMENT 'Patient reference',
  `collection_date` DATE COMMENT 'Collection date',
  `tissue_type` STRING COMMENT 'Tissue type',
  `source_organism` STRING COMMENT 'Source organism',
  `researcher_name` STRING COMMENT 'Researcher name',
  `institution` STRING COMMENT 'Research institution',
  `dna_concentration` DECIMAL(8,2) COMMENT 'DNA concentration ng/uL',
  `quality_score` DECIMAL(3,2) COMMENT 'Quality score',
  `storage_location` STRING COMMENT 'Storage location',
  `consent_obtained` BOOLEAN COMMENT 'Consent flag'
);

-- Database: ecology
CREATE DATABASE IF NOT EXISTS ecology;
USE ecology;

CREATE TABLE ecology.species_catalog (
  `species_id` INT COMMENT 'Species identifier',
  `common_name` STRING COMMENT 'Common name',
  `scientific_name` STRING COMMENT 'Scientific name',
  `family` STRING COMMENT 'Taxonomic family',
  `genus` STRING COMMENT 'Genus',
  `habitat_type` STRING COMMENT 'Habitat type',
  `region` STRING COMMENT 'Geographic region',
  `conservation_status` STRING COMMENT 'Conservation status',
  `is_endangered` BOOLEAN COMMENT 'Endangered flag',
  `average_lifespan_years` INT COMMENT 'Average lifespan'
);

CREATE TABLE ecology.ecosystem_surveys (
  `survey_id` INT COMMENT 'Survey identifier',
  `park_id` INT COMMENT 'Park reference',
  `species_name` STRING COMMENT 'Species observed',
  `survey_date` DATE COMMENT 'Survey date',
  `population_estimate` INT COMMENT 'Population estimate',
  `observer_name` STRING COMMENT 'Observer name',
  `habitat_type` STRING COMMENT 'Habitat type',
  `weather_conditions` STRING COMMENT 'Weather',
  `notes` STRING COMMENT 'Survey notes'
);

CREATE TABLE ecology.fauna_records (
  `animal_id` INT COMMENT 'Animal identifier',
  `common_name` STRING COMMENT 'Common name',
  `scientific_name` STRING COMMENT 'Scientific name',
  `class` STRING COMMENT 'Class',
  `order_name` STRING COMMENT 'Order',
  `habitat` STRING COMMENT 'Habitat',
  `diet_type` STRING COMMENT 'Diet type',
  `avg_weight_kg` DECIMAL(6,2) COMMENT 'Average weight',
  `avg_lifespan_years` INT COMMENT 'Lifespan',
  `is_endangered` BOOLEAN COMMENT 'Endangered flag',
  `migration_pattern` STRING COMMENT 'Migration',
  `population_trend` STRING COMMENT 'Population trend'
);

-- Database: genetics_research
CREATE DATABASE IF NOT EXISTS genetics_research;
USE genetics_research;

CREATE TABLE genetics_research.gene_sequences (
  `gene_id` INT COMMENT 'Gene identifier',
  `gene_symbol` STRING COMMENT 'Gene symbol',
  `gene_name` STRING COMMENT 'Full name',
  `chromosome` STRING COMMENT 'Chromosome location',
  `start_position` BIGINT COMMENT 'Start bp',
  `end_position` BIGINT COMMENT 'End bp',
  `organism` STRING COMMENT 'Species',
  `function_description` STRING COMMENT 'Gene function',
  `related_diseases` STRING COMMENT 'Associated diseases'
);

CREATE TABLE genetics_research.genetic_variants (
  `variant_id` INT COMMENT 'Variant ID',
  `gene_id` INT COMMENT 'Gene reference',
  `variant_type` STRING COMMENT 'Variant type',
  `position` BIGINT COMMENT 'Position',
  `reference_allele` STRING COMMENT 'Reference allele',
  `alternate_allele` STRING COMMENT 'Alternate allele',
  `population_frequency` DECIMAL(6,4) COMMENT 'Frequency',
  `clinical_significance` STRING COMMENT 'Significance',
  `associated_phenotype` STRING COMMENT 'Phenotype',
  `research_study_id` INT COMMENT 'Study reference'
);