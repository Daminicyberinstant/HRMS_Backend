CREATE TABLE hr_table (
    employee_id BIGINT AUTO_INCREMENT PRIMARY KEY
)ENGINE=InnoDB;

CREATE TABLE HR_ONBOARDING_EMPLOYEE_INVITATIONS (
    invitation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_mobile_number CHAR(15) unique  NOT NULL,
    employee_email VARCHAR(255) NOT NULL,
    invited_by_hr_id BIGINT,
    FOREIGN KEY (invited_by_hr_id) REFERENCES hr_table(employee_id)
)ENGINE=InnoDB;

CREATE TABLE HR_ONBOARDING_EMPLOYEES (
    onboarding_employee_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    invitation_id BIGINT NOT NULL,
    employee_mobile_number CHAR(15) unique NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    last_name VARCHAR(100) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    birth_place VARCHAR(100),
    date_of_birth DATE NOT NULL,
    age INT NOT NULL,
    blood_group VARCHAR(10),
    marital_status ENUM('SINGLE','MARRIED') NOT NULL,
    spouse_name VARCHAR(100),
    aadhaar_number VARCHAR(20) UNIQUE NOT NULL,
    pan_number VARCHAR(20) UNIQUE NOT NULL,
    personal_email VARCHAR(255) UNIQUE NOT NULL,
    alternative_email VARCHAR(255),
    nationality VARCHAR(50) NOT NULL,
    religion VARCHAR(50),
    hobbies TEXT,
        current_full_address TEXT NOT NULL,
        current_city VARCHAR(100) NOT NULL,
        current_district VARCHAR(100) NOT NULL,
        current_state VARCHAR(100) NOT NULL,
        current_country VARCHAR(100) NOT NULL,
        current_pin_code VARCHAR(10) NOT NULL,
    permanent_full_address TEXT NOT NULL,
    permanent_city VARCHAR(100) NOT NULL,
    permanent_district VARCHAR(100) NOT NULL,
    permanent_state VARCHAR(100) NOT NULL,
    permanent_country VARCHAR(100) NOT NULL,
    permanent_pin_code VARCHAR(10) NOT NULL,
    
    emergency_contact_name1 VARCHAR(100) NOT NULL,
    emergency_contact_relationship1 VARCHAR(100) NOT NULL,
    emergency_contact_number1 VARCHAR(15) NOT NULL,
    emergency_contact_name2 VARCHAR(100),
    emergency_contact_relationship2 VARCHAR(100),
    emergency_contact_number2 VARCHAR(15),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (invitation_id) REFERENCES HR_ONBOARDING_EMPLOYEE_INVITATIONS(invitation_id)
)ENGINE=InnoDB;


CREATE TABLE HR_ONBOARDING_PASSPORT_DETAILS (
    passport_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    passport_number VARCHAR(20) UNIQUE NOT NULL,
    place_of_issue VARCHAR(100),
    date_of_issue DATE,
    date_of_expiry DATE,
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;


CREATE TABLE HR_ONBOARDING_PRIOR_EXPERIENCE (
    experience_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    post_held VARCHAR(100),
    department_function VARCHAR(100),
    company_name_size VARCHAR(255),
    city VARCHAR(100),
    tenure_years_months DECIMAL(5,2),
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;


CREATE TABLE HR_ONBOARDING_EMPLOYEE_SKILLS (
    skill_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    skill_area VARCHAR(100),
    skills_acquired TEXT,
    certification_grade VARCHAR(100),
    project_summary TEXT,
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;




CREATE TABLE HR_ONBOARDING_FAMILY_DETAILS (
    family_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    fathers_full_name VARCHAR(100),
    fathers_dob DATE,
    fathers_occupation VARCHAR(100),
    mothers_full_name VARCHAR(100),
    mothers_dob DATE,
    mothers_occupation VARCHAR(100),
    spouse_full_name VARCHAR(100),
    spouse_dob DATE,
    spouse_occupation VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;




CREATE TABLE HR_ONBOARDING_INSURANCE_DETAILS (
    insurance_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    self_name VARCHAR(100),
    self_dob DATE,
    self_age INT,
    self_gender ENUM('M', 'F'),
    marital_status ENUM('SINGLE', 'MARRIED'),
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;




CREATE TABLE HR_ONBOARDING_CHILDREN_DETAILS (
    child_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    child_number INT NOT NULL,
    child_name VARCHAR(100),
    child_dob DATE,
    child_age INT,
    child_gender ENUM('M', 'F'),
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;


CREATE TABLE HR_ONBOARDING_BANK_ACCOUNT_DETAILS (
    bank_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    account_holder_name VARCHAR(100) NOT NULL,
    registered_mobile_number CHAR(15) NOT NULL,
    account_number VARCHAR(50) UNIQUE NOT NULL,
    ifsc_code VARCHAR(20) NOT NULL,
    bank_name VARCHAR(100) NOT NULL,
    branch_name VARCHAR(100),
    account_type ENUM('SAVINGS', 'CURRENT', 'SALARY', 'NRI') NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
) ENGINE=InnoDB;



-- // new table
CREATE TABLE HR_ONBOARDING_REFERENCES (
    reference_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT NOT NULL,
    reference_name VARCHAR(255),
    reference_mobile_number CHAR(15),
    area VARCHAR(255),
    organization VARCHAR(255),
    relationship_with_reference VARCHAR(255),
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
)ENGINE=InnoDB;

CREATE TABLE HR_ONBOARDING_DOCUMENT_CHECKLIST (
    checklist_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT,
    passport_size_photo_url VARCHAR(255),
    resume_url VARCHAR(255),
    signed_offer_letter_url VARCHAR(255),
    cheque_for_trainee_url VARCHAR(255),
    medical_certificate_for_trainee_url VARCHAR(255),
    pan_card_url VARCHAR(255),
    aadhaar_card_url VARCHAR(255),
    passport_url VARCHAR(255),
    tenth_marks_card_url VARCHAR(255),
    twelfth_marks_card_url VARCHAR(255),
    degree_marks_card_certificate_url VARCHAR(255),
    master_marks_card_certificate_url VARCHAR(255),
    current_local_address_proof_url VARCHAR(255),
    permanent_address_proof_url VARCHAR(255),
    experience_letter_url VARCHAR(255),
    relieving_letter_url VARCHAR(255),
    last_3months_payslip_url VARCHAR(255),
    physical_verification_date TIMESTAMP NULL DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, 
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id)
)ENGINE=InnoDB;


CREATE TABLE HR_ONBOARDING_STATUS (
    status_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    onboarding_employee_id BIGINT,
    invitation_id BIGINT,
    stage ENUM(
  'Invitation_Sent',
  'Basic_Information',
  'Family_Details',
  'Children_Details',
  'Insurance_Details',
  'Prior_Experience',
  'Employee_Skills',
  'Bank_Details',
  'References',
  'Passport_Details',
  'Document_Upload',
  'Document_Verification',
  'Physical_Verification',
  'Final_Review',
  'Completed'
) NOT NULL DEFAULT 'Invitation_Sent',

    status ENUM('Pending', 'In Progress', 'Completed', 'Rejected') NOT NULL DEFAULT 'Pending',
    completion_date DATE,
    notes TEXT,
    processed_by VARCHAR(100),
    -- The processed_by field should store who handled the current onboarding stage updat
    
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (onboarding_employee_id) REFERENCES HR_ONBOARDING_EMPLOYEES(onboarding_employee_id),
    FOREIGN KEY (invitation_id) REFERENCES HR_ONBOARDING_EMPLOYEE_INVITATIONS(invitation_id)
)ENGINE=InnoDB;






-- new tables and property is added 
-- this property is added on table HR_ONBOARDING_EMPLOYEES
Alter table HR_ONBOARDING_EMPLOYEES add column alterante_mobile_number char(15);

