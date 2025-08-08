--  only have access to admin to perform crud operations

CREATE TABLE HR_DEPARTMENT (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE HR_DESIGNATION (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE HR_OFFICES_LOCATION (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    full_address VARCHAR(255) NOT NULL,
    pincode VARCHAR(20) NOT NULL,
    latitude DECIMAL(13, 7),     -- Accurate to ~1cm
    longitude DECIMAL(13, 7)     -- Accurate to ~1cm
) ENGINE=InnoDB;





-- Employee Operations : 


CREATE TABLE HR_EMPLOYEE_MASTER (
   employee_id BIGINT AUTO_INCREMENT PRIMARY KEY, 
    employee_code VARCHAR(35) NOT NULL UNIQUE,
--     I want to generate the employee_code based on the employee’s role and their onboarding_employee_id.
-- For example:
-- If the employee is a regular staff member with ID 6, the code should be EMP0006.
-- If the employee is a manager, it should be MAN0006.
-- If the employee is in HR, it should be HR0006.
-- if the employee is in FINANCE,it should be FIN0006
-- if the employee is in IT Department, it should be IT0006
    employee_mobile_number CHAR(15) NOT NULL UNIQUE,
    alternate_mobile_number CHAR(15),

    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    last_name VARCHAR(100) NOT NULL,

    gender ENUM('M', 'F') NOT NULL,

    birth_place VARCHAR(100),
    date_of_birth DATE NOT NULL,
    age INT NOT NULL,

    blood_group VARCHAR(10),
    marital_status ENUM('SINGLE', 'MARRIED') NOT NULL,
    spouse_name VARCHAR(100),

    aadhaar_number VARCHAR(20) NOT NULL UNIQUE,
    pan_number VARCHAR(20) NOT NULL UNIQUE,
    personal_email VARCHAR(255) NOT NULL UNIQUE,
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

    is_active BOOLEAN DEFAULT TRUE,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pending HR Details Table This is Part of Onboarding 
-- After Onboarding Successfully hr will feed this details :

CREATE TABLE HR_EMPLOYEE_EMPLOYMENT_DETAILS (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
   employee_id BIGINT NOT NULL,
   
    date_of_joining DATE NOT NULL,

    department_id INT NOT NULL,
    designation_id INT NOT NULL,
    reporting_manager_id BIGINT NOT NULL,
    reporting_hr_id BIGINT NOT NULL,
    reporting_location INT NOT NULL,

   -- Role Flags
    -- is_hr BOOLEAN DEFAULT FALSE,
    -- is_manager BOOLEAN DEFAULT FALSE,
    -- is_finance BOOLEAN DEFAULT FALSE,
    -- is_it BOOLEAN DEFAULT FALSE,
    -- is_admin BOOLEAN DEFAULT FALSE,
    employee_role ENUM('EMPLOYEE', 'MANAGER', 'HR', 'FINANCE', 'IT','ADMIN') NOT NULL,
employment_type ENUM('FULL_TIME', 'PART_TIME', 'INTERN') NOT NULL,
work_location_type ENUM('ONSITE', 'REMOTE', 'HYBRID'),
  -- Probation tracking
    probation_period_days INT, -- e.g., 90 days
    probation_start_date DATE,
    probation_end_date DATE,
    probation_confirmation_status ENUM('Pending', 'Confirmed', 'Rejected', 'Extended', 'In_Review') DEFAULT 'Pending',
    confirmation_date DATE,
    is_probation BOOLEAN DEFAULT TRUE,
    is_confirmed_employee BOOLEAN DEFAULT FALSE,

-- HR responsible parties
    recruiter_id BIGINT,-- whose invited by 

    verification_status ENUM('Pending', 'In_Review', 'Approved', 'Rejected') DEFAULT 'Pending',

    holiday_category VARCHAR(100),-- this will be changed in future initial just for testing Pending 
    official_email VARCHAR(255) UNIQUE,

    previous_experience DECIMAL(5,2), -- years/months before joining
    tenure_with_digicomm DECIMAL(5,2), -- current company
    overall_experience DECIMAL(5,2), -- total experience


    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
FOREIGN KEY (department_id) REFERENCES HR_DEPARTMENT(id),
FOREIGN KEY (designation_id) REFERENCES HR_DESIGNATION(id),
FOREIGN KEY (reporting_location) REFERENCES HR_OFFICES_LOCATION(id),

FOREIGN KEY (reporting_manager_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
FOREIGN KEY (reporting_hr_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
FOREIGN KEY (recruiter_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;


-- This all are same as onboarding Employee
CREATE TABLE HR_EMPLOYEE_PASSPORT_DETAILS (
    passport_id BIGINT AUTO_INCREMENT PRIMARY KEY,
 employee_id BIGINT NOT NULL,
    passport_number VARCHAR(20) UNIQUE NOT NULL,
    place_of_issue VARCHAR(100),
    date_of_issue DATE,
    date_of_expiry DATE,
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;


CREATE TABLE HR_EMPLOYEE_PRIOR_EXPERIENCE (
    experience_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    post_held VARCHAR(100),
    department_function VARCHAR(100),
    company_name_size VARCHAR(255),
    city VARCHAR(100),
    tenure_years_months DECIMAL(5,2),
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;


CREATE TABLE HR_EMPLOYEE_SKILLS (
    skill_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    skill_area VARCHAR(100),
    skills_acquired TEXT,
    certification_grade VARCHAR(100),
    project_summary TEXT,
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;




CREATE TABLE HR_EMPLOYEE_FAMILY_DETAILS (
    family_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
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
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;




CREATE TABLE HR_EMPLOYEE_INSURANCE_DETAILS (
    insurance_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    self_name VARCHAR(100),
    self_dob DATE,
    self_age INT,
    self_gender ENUM('M', 'F'),
    marital_status ENUM('SINGLE', 'MARRIED'),
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;




CREATE TABLE HR_EMPLOYEE_CHILDREN_DETAILS (
    child_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    child_number INT NOT NULL,
    child_name VARCHAR(100),
    child_dob DATE,
    child_age INT,
    child_gender ENUM('M', 'F'),
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;


CREATE TABLE HR_EMPLOYEE_BANK_ACCOUNT_DETAILS (
    bank_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    account_holder_name VARCHAR(100) NOT NULL,
    registered_mobile_number CHAR(15) NOT NULL,
    account_number VARCHAR(50) UNIQUE NOT NULL,
    ifsc_code VARCHAR(20) NOT NULL,
    bank_name VARCHAR(100) NOT NULL,
    branch_name VARCHAR(100),
    account_type ENUM('SAVINGS', 'CURRENT', 'SALARY', 'NRI') NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
) ENGINE=InnoDB;




CREATE TABLE HR_EMPLOYEE_REFERENCES (
    reference_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    reference_name VARCHAR(255),
    reference_mobile_number CHAR(15),
    area VARCHAR(255),
    organization VARCHAR(255),
    relationship_with_reference VARCHAR(255),
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
)ENGINE=InnoDB;

CREATE TABLE HR_EMPLOYEE_DOCUMENT_CHECKLIST (
    checklist_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id BIGINT,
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
      FOREIGN KEY (employee_id) REFERENCES HR_EMPLOYEE_MASTER(employee_id),
)ENGINE=InnoDB;