erDiagram
    %% Core Employee Entity (Post-Onboarding)
    EMPLOYEE_MASTER {
        int employee_id PK
        string employee_code UK
        string first_name
        string middle_name
        string last_name
        string full_name
        string gender
        string birth_place
        date dob_records
        date actual_dob
        int age
        string blood_group
        string marital_status
        string spouse_name
        string aadhaar_number UK
        string pan_number UK
        string personal_email
        string alternative_email
        string mobile_number
        string nationality
        string religion
        text hobbies
        string current_full_address
        string current_city
        string current_district
        string current_state
        string current_country
        string current_pin_code
        string permanent_full_address
        string permanent_city
        string permanent_district
        string permanent_state
        string permanent_country
        string permanent_pin_code
        string emergency_contact_name1
        string emergency_contact_relationship1
        string emergency_contact_number1
        string emergency_contact_name2
        string emergency_contact_relationship2
        string emergency_contact_number2
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    %% Employment Details with Manager Hierarchy
    EMPLOYEE_EMPLOYMENT_DETAILS {
        int employment_id PK
        int employee_id FK
        string employee_id_display
        string dts_id
        date doj
        string department
        string designation
        int reporting_manager_id FK
        string reporting_location
        string work_location
        string probation_confirmation_status
        int probation_period_days
        date confirmation_date
        string hrbp_name
        string recruiter_name
        string holiday_category
        string official_email
        decimal previous_experience
        decimal tenure_with_digicomm
        decimal overall_experience
        string employee_type
        string employee_status
        boolean is_manager
        timestamp updated_at
    }



    %% Probation Management
    EMPLOYEE_PROBATION_TRACKING {
        int probation_id PK
        int employee_id FK
        string current_stage
        date probation_start_date
        date probation_end_date
        int probation_period_days
        string probation_status
        date confirmation_due_date
        boolean auto_trigger_sent
        date auto_trigger_date
        string final_outcome
        text pip_remarks
        boolean pip_initiated
        timestamp created_at
        timestamp updated_at
    }

    %% Performance Review for Probation Confirmation
    EMPLOYEE_PERFORMANCE_REVIEWS {
        int review_id PK
        int employee_id FK
        int probation_id FK
        string review_type
        string review_stage
        date review_date
        string reviewer_type
        int reviewer_id FK
        string reviewer_name
        text goal_description
        text responsibilities
        text comments_by_employee
        text comments_by_reviewer
        decimal rating
        string outcome
        text remarks_on_outcome
        string acceptance_status
        boolean is_approved
        timestamp created_at
        timestamp updated_at
    }

    %% Enhanced Leave Management with Manager Approval
    EMPLOYEE_LEAVE_APPLICATIONS {
        int leave_id PK
        int employee_id FK
        int reporting_manager_id FK
        string leave_type
        date from_date
        date to_date
        int total_days
        text reason_remarks
        string application_status
        date applied_date
        string manager_approval_status
        date manager_approval_date
        text manager_comments
        int approved_by_manager_id FK
        string hr_approval_status
        date hr_approval_date
        text hr_comments
        int approved_by_hr_id FK
        string final_status
        boolean manager_notification_sent
        boolean hr_notification_sent
        timestamp created_at
        timestamp updated_at
    }

    %% Leave Balance Management
    EMPLOYEE_LEAVE_BALANCE {
        int balance_id PK
        int employee_id FK
        string leave_type
        int allocated_days
        int used_days
        int remaining_days
        int year
        date last_updated
        timestamp updated_at
    }

    %% Manager Dashboard View for Leave Approvals
    MANAGER_LEAVE_DASHBOARD {
        int dashboard_id PK
        int manager_id FK
        int employee_id FK
        int leave_application_id FK
        string leave_status
        int days_pending_approval
        boolean is_urgent
        date created_at
    }

    %% Time Sheet Management
    EMPLOYEE_TIMESHEET_MASTER {
        int timesheet_id PK
        int employee_id FK
        int assigned_by_manager_id FK
        string project_title
        string client_name
        string project_manager
        date start_date
        date end_date
        string client_location
        string role
        string team_member_names
        text challenges_faced
        text successes_achieved
        text lessons_learned
        text client_feedback
        int rating
        text remarks
        string status
        timestamp created_at
        timestamp updated_at
    }

    %% Employee Status Tracking
    EMPLOYEE_STATUS_TRACKING {
        int status_id PK
        int employee_id FK
        string current_status
        date status_effective_date
        string placement_type
        string previous_status
        text status_change_reason
        int updated_by_manager_id FK
        timestamp updated_at
    }

    %% Employee Family Details
    EMPLOYEE_FAMILY_DETAILS {
        int family_id PK
        int employee_id FK
        string fathers_full_name
        date fathers_dob
        string fathers_occupation
        string mothers_maiden_name
        date mothers_dob
        string mothers_occupation
        string spouse_full_name
        date spouse_dob
        string spouse_occupation
        timestamp updated_at
    }

    %% Employee Children Details
    EMPLOYEE_CHILDREN_DETAILS {
        int child_id PK
        int employee_id FK
        int child_number
        string child_name
        date child_dob
        int child_age
        string child_gender
        timestamp updated_at
    }

    %% Employee Bank Details
    EMPLOYEE_BANK_DETAILS {
        int bank_id PK
        int employee_id FK
        string account_holder_name
        string registered_mobile_number
        string account_number
        string ifsc_code
        timestamp updated_at
    }

    %% Employee Skills
    EMPLOYEE_SKILLS {
        int skill_id PK
        int employee_id FK
        string area
        text skills_acquired
        string certification_grade
        text project_summary
        timestamp updated_at
    }

    %% Employee Prior Experience
    EMPLOYEE_PRIOR_EXPERIENCE {
        int experience_id PK
        int employee_id FK
        string post_held
        string department_function
        string company_name_size
        string city
        decimal tenure_years_months
        timestamp updated_at
    }

    %% Employee References
    EMPLOYEE_REFERENCES {
        int reference_id PK
        int employee_id FK
        string reference_name
        string area
        string organization
        string relationship_with_reference
        timestamp updated_at
    }

    %% Relationships
    EMPLOYEE_MASTER ||--|| EMPLOYEE_EMPLOYMENT_DETAILS : has
    EMPLOYEE_MASTER ||--o| EMPLOYEE_PROBATION_TRACKING : tracks
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_PERFORMANCE_REVIEWS : has
    EMPLOYEE_PROBATION_TRACKING ||--o{ EMPLOYEE_PERFORMANCE_REVIEWS : includes
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : applies
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : approves_as_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : approves_as_hr
    EMPLOYEE_LEAVE_APPLICATIONS ||--|| MANAGER_LEAVE_DASHBOARD : displays
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_BALANCE : maintains
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TIMESHEET_MASTER : manages
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TIMESHEET_MASTER : assigns_as_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_STATUS_TRACKING : tracks
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_STATUS_TRACKING : updates_as_manager
    EMPLOYEE_MASTER ||--o| EMPLOYEE_FAMILY_DETAILS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_CHILDREN_DETAILS : has
    EMPLOYEE_MASTER ||--o| EMPLOYEE_BANK_DETAILS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_SKILLS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_PRIOR_EXPERIENCE : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_REFERENCES : haserDiagram
    %% Core Employee Entity (All roles including HR, Manager, Developer, Technician, Finance)
    EMPLOYEE_MASTER {
        int employee_id PK
        string employee_code UK
        string first_name
        string middle_name
        string last_name
        string full_name
        string gender
        string birth_place
        date dob_records
        date actual_dob
        int age
        string blood_group
        string marital_status
        string spouse_name
        string aadhaar_number UK
        string pan_number UK
        string personal_email
        string alternative_email
        string mobile_number
        string nationality
        string religion
        text hobbies
        string current_full_address
        string current_city
        string current_district
        string current_state
        string current_country
        string current_pin_code
        string permanent_full_address
        string permanent_city
        string permanent_district
        string permanent_state
        string permanent_country
        string permanent_pin_code
        string emergency_contact_name1
        string emergency_contact_relationship1
        string emergency_contact_number1
        string emergency_contact_name2
        string emergency_contact_relationship2
        string emergency_contact_number2
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    %% Employment Details with Role-based Hierarchy
    EMPLOYEE_EMPLOYMENT_DETAILS {
        int employment_id PK
        int employee_id FK
        date doj
        string department
        string designation
        string employee_role
        int direct_manager_id FK
        int assigned_hr_id FK
        string reporting_location
        string work_location
        string probation_confirmation_status
        int probation_period_days
        date confirmation_date
        string recruiter_name
        string holiday_category
        string official_email
        decimal previous_experience
        decimal tenure_with_digicomm
        decimal overall_experience
        string employee_type
        string employee_status
        boolean is_manager
        boolean is_hr
        boolean is_finance
        boolean is_technician
        boolean is_admin
        int hierarchy_level
        timestamp updated_at
    }

    %% Employee Hierarchy Management
    EMPLOYEE_HIERARCHY {
        int hierarchy_id PK
        int employee_id FK
        int parent_id FK
        string hierarchy_type
        int hierarchy_level
        string path
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    %% Asset Management System
    ASSET_CATEGORIES {
        int category_id PK
        string category_name
        string category_description
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    ASSET_MASTER {
        int asset_id PK
        string asset_code UK
        string asset_name
        int category_id FK
        string asset_type
        string brand
        string model
        string serial_number
        decimal purchase_cost
        date purchase_date
        string vendor_name
        string warranty_period
        date warranty_expiry
        string asset_condition
        string asset_status
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    EMPLOYEE_ASSET_ASSIGNMENT {
        int assignment_id PK
        int employee_id FK
        int asset_id FK
        date assignment_date
        date return_date
        string assignment_status
        int assigned_by_id FK
        string assignment_remarks
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    EMPLOYEE_ASSET_DETAILS {
        int asset_detail_id PK
        int employee_id FK
        string dts_id
        string first_name
        string middle_name
        string last_name
        string full_name
        string access_card
        string id_card
        string security_card_sez_pass
        string drawer_keys
        string library_books
        string mobile_sim_card
        string laptop
        string mouse
        string headphone
        decimal company_vehicle_due_amount
        string company_transportation_facility
        string other_assets
        date assets_assigned_date
        date assets_submission_date
        string asset_status
        boolean due_clearance_notification_sent
        timestamp created_at
        timestamp updated_at
    }

    ASSET_RECOVERY_TRACKING {
        int recovery_id PK
        int employee_id FK
        int asset_detail_id FK
        string recovery_stage
        boolean recovery_info_submitted
        decimal damaged_cost
        string recovery_status
        text recovery_remarks
        date recovery_initiated_date
        date recovery_completed_date
        int processed_by_hr_id FK
        boolean employee_notification_sent
        timestamp created_at
        timestamp updated_at
    }

    %% Enhanced Leave Management with Hierarchy
    EMPLOYEE_LEAVE_APPLICATIONS {
        int leave_id PK
        int employee_id FK
        int direct_manager_id FK
        int assigned_hr_id FK
        string leave_type
        date from_date
        date to_date
        int total_days
        text reason_remarks
        string application_status
        date applied_date
        string manager_approval_status
        date manager_approval_date
        text manager_comments
        int approved_by_manager_id FK
        string hr_approval_status
        date hr_approval_date
        text hr_comments
        int approved_by_hr_id FK
        string final_status
        boolean manager_notification_sent
        boolean hr_notification_sent
        int approval_sequence
        timestamp created_at
        timestamp updated_at
    }

    %% Leave Balance Management
    EMPLOYEE_LEAVE_BALANCE {
        int balance_id PK
        int employee_id FK
        string leave_type
        int allocated_days
        int used_days
        int remaining_days
        int year
        date last_updated
        timestamp updated_at
    }

    %% Probation Management
    EMPLOYEE_PROBATION_TRACKING {
        int probation_id PK
        int employee_id FK
        string current_stage
        date probation_start_date
        date probation_end_date
        int probation_period_days
        string probation_status
        date confirmation_due_date
        boolean auto_trigger_sent
        date auto_trigger_date
        string final_outcome
        text pip_remarks
        boolean pip_initiated
        timestamp created_at
        timestamp updated_at
    }

    %% Performance Review for Probation Confirmation
    EMPLOYEE_PERFORMANCE_REVIEWS {
        int review_id PK
        int employee_id FK
        int probation_id FK
        string review_type
        string review_stage
        date review_date
        string reviewer_type
        int reviewer_id FK
        string reviewer_name
        text goal_description
        text responsibilities
        text comments_by_employee
        text comments_by_reviewer
        decimal rating
        string outcome
        text remarks_on_outcome
        string acceptance_status
        boolean is_approved
        timestamp created_at
        timestamp updated_at
    }

    %% Time Sheet Management
    EMPLOYEE_TIMESHEET_MASTER {
        int timesheet_id PK
        int employee_id FK
        int assigned_by_manager_id FK
        string project_title
        string client_name
        string project_manager
        date start_date
        date end_date
        string client_location
        string role
        string team_member_names
        text challenges_faced
        text successes_achieved
        text lessons_learned
        text client_feedback
        int rating
        text remarks
        string status
        timestamp created_at
        timestamp updated_at
    }

    %% Employee Status Tracking
    EMPLOYEE_STATUS_TRACKING {
        int status_id PK
        int employee_id FK
        string current_status
        date status_effective_date
        string placement_type
        string previous_status
        text status_change_reason
        int updated_by_manager_id FK
        timestamp updated_at
    }

    %% Employee Helpdesk System
    HELPDESK_CATEGORIES {
        int category_id PK
        string category_name
        string category_description
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    HELPDESK_DOMAINS {
        int domain_id PK
        int category_id FK
        string domain_name
        string domain_description
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    HELPDESK_TICKETS {
        int ticket_id PK
        string ticket_number UK
        int employee_id FK
        int category_id FK
        int domain_id FK
        string subject
        text description
        string priority
        string status
        date raised_date
        int assigned_hr_id FK
        date hr_assignment_date
        int assigned_poc_id FK
        date poc_assignment_date
        string resolution_type
        text resolution_description
        date resolution_date
        int resolved_by_id FK
        boolean employee_notification_sent
        int sla_hours
        boolean sla_breached
        timestamp created_at
        timestamp updated_at
    }

    HELPDESK_TICKET_COMMENTS {
        int comment_id PK
        int ticket_id FK
        int commented_by_id FK
        string comment_type
        text comment_text
        timestamp comment_date
        boolean is_internal
    }

    HELPDESK_POC_MAPPING {
        int mapping_id PK
        int category_id FK
        int domain_id FK
        int poc_employee_id FK
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    %% Transfer/Relocation Management System
    EMPLOYEE_TRANSFER_REQUESTS {
        int transfer_id PK
        string transfer_request_number UK
        int employee_id FK
        string employee_dts_id
        string employee_first_name
        string employee_middle_name
        string employee_last_name
        string employee_full_name
        string current_department
        string current_designation
        int current_reporting_manager_id FK
        string current_reporting_location
        string new_department
        string new_designation
        int new_reporting_manager_id FK
        string new_reporting_location
        date transfer_effective_date
        text transfer_remarks
        string request_status
        date request_date
        int requested_by_manager_id FK
        string hr_initiation_status
        date hr_initiation_date
        int hr_initiated_by_id FK
        string bu_head_approval_status
        date bu_head_approval_date
        int bu_head_id FK
        text bu_head_comments
        string hr_head_approval_status
        date hr_head_approval_date
        int hr_head_id FK
        text hr_head_comments
        string ceo_approval_status
        date ceo_approval_date
        int ceo_id FK
        text ceo_comments
        string transfer_letter_status
        date transfer_letter_issued_date
        string transfer_letter_reference
        boolean payroll_notification_sent
        date payroll_notification_date
        string final_status
        boolean employee_notification_sent
        timestamp created_at
        timestamp updated_at
    }

    EMPLOYEE_TRANSFER_HISTORY {
        int transfer_history_id PK
        int employee_id FK
        int transfer_request_id FK
        string previous_department
        string previous_designation
        int previous_reporting_manager_id FK
        string previous_reporting_location
        string new_department
        string new_designation
        int new_reporting_manager_id FK
        string new_reporting_location
        date transfer_effective_date
        text transfer_reason
        string transfer_type
        boolean is_active_record
        timestamp created_at
    }

    TRANSFER_APPROVALS {
        int approval_id PK
        int transfer_request_id FK
        int approver_id FK
        string approver_type
        string approval_status
        text approval_comments
        date approval_date
        int approval_sequence
        timestamp created_at
    }

    %% Expense Management System
    EXPENSE_CATEGORIES {
        int expense_category_id PK
        string category_name
        string category_description
        boolean requires_approval
        decimal approval_limit
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    EXPENSE_APPLICATIONS {
        int expense_id PK
        string expense_number UK
        int employee_id FK
        string employee_name
        string employee_domain
        date expense_date
        string expense_category
        text expense_description
        decimal amount
        text purpose_business_justification
        string project_activity
        string account_coding
        string cost_center
        string gl_account
        string submission_status
        date submission_date
        int hr_reviewer_id FK
        string hr_approval_status
        date hr_approval_date
        text hr_comments
        int finance_reviewer_id FK
        string finance_approval_status
        date finance_approval_date
        text finance_comments
        string payment_status
        date payment_date
        string payment_reference
        string final_status
        boolean employee_notification_sent
        timestamp created_at
        timestamp updated_at
    }

    EXPENSE_RECEIPTS {
        int receipt_id PK
        int expense_id FK
        string receipt_filename
        string file_path
        string file_type
        decimal file_size
        timestamp uploaded_date
    }

    EXPENSE_APPROVALS {
        int approval_id PK
        int expense_id FK
        int approver_id FK
        string approver_type
        string approval_status
        text comments
        date approval_date
        timestamp created_at
    }

    %% Employee Family Details
    EMPLOYEE_FAMILY_DETAILS {
        int family_id PK
        int employee_id FK
        string fathers_full_name
        date fathers_dob
        string fathers_occupation
        string mothers_maiden_name
        date mothers_dob
        string mothers_occupation
        string spouse_full_name
        date spouse_dob
        string spouse_occupation
        timestamp updated_at
    }

    %% Employee Children Details
    EMPLOYEE_CHILDREN_DETAILS {
        int child_id PK
        int employee_id FK
        int child_number
        string child_name
        date child_dob
        int child_age
        string child_gender
        timestamp updated_at
    }

    %% Employee Bank Details
    EMPLOYEE_BANK_DETAILS {
        int bank_id PK
        int employee_id FK
        string account_holder_name
        string registered_mobile_number
        string account_number
        string ifsc_code
        timestamp updated_at
    }

    %% Employee Skills
    EMPLOYEE_SKILLS {
        int skill_id PK
        int employee_id FK
        string area
        text skills_acquired
        string certification_grade
        text project_summary
        timestamp updated_at
    }

    %% Employee Prior Experience
    EMPLOYEE_PRIOR_EXPERIENCE {
        int experience_id PK
        int employee_id FK
        string post_held
        string department_function
        string company_name_size
        string city
        decimal tenure_years_months
        timestamp updated_at
    }

    %% Employee References
    EMPLOYEE_REFERENCES {
        int reference_id PK
        int employee_id FK
        string reference_name
        string area
        string organization
        string relationship_with_reference
        timestamp updated_at
    }

    %% Core Relationships
    EMPLOYEE_MASTER ||--|| EMPLOYEE_EMPLOYMENT_DETAILS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_HIERARCHY : manages
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_HIERARCHY : reports_to
    
    %% Asset Management Relationships
    ASSET_CATEGORIES ||--o{ ASSET_MASTER : categorizes
    ASSET_MASTER ||--o{ EMPLOYEE_ASSET_ASSIGNMENT : assigned_to
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_ASSET_ASSIGNMENT : receives
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_ASSET_ASSIGNMENT : assigns_as_manager
    EMPLOYEE_MASTER ||--o| EMPLOYEE_ASSET_DETAILS : has
    EMPLOYEE_ASSET_DETAILS ||--o{ ASSET_RECOVERY_TRACKING : tracks
    EMPLOYEE_MASTER ||--o{ ASSET_RECOVERY_TRACKING : processes_as_hr

    %% Leave Management with Hierarchy
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : applies
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : approves_as_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_APPLICATIONS : approves_as_hr
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_LEAVE_BALANCE : maintains

    %% Probation & Performance
    EMPLOYEE_MASTER ||--o| EMPLOYEE_PROBATION_TRACKING : tracks
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_PERFORMANCE_REVIEWS : has
    EMPLOYEE_PROBATION_TRACKING ||--o{ EMPLOYEE_PERFORMANCE_REVIEWS : includes

    %% Timesheet Management
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TIMESHEET_MASTER : manages
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TIMESHEET_MASTER : assigns_as_manager

    %% Status Tracking
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_STATUS_TRACKING : tracks
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_STATUS_TRACKING : updates_as_manager

    %% Helpdesk Relationships
    HELPDESK_CATEGORIES ||--o{ HELPDESK_DOMAINS : contains
    HELPDESK_CATEGORIES ||--o{ HELPDESK_TICKETS : categorizes
    HELPDESK_DOMAINS ||--o{ HELPDESK_TICKETS : classifies
    HELPDESK_CATEGORIES ||--o{ HELPDESK_POC_MAPPING : maps_to
    HELPDESK_DOMAINS ||--o{ HELPDESK_POC_MAPPING : maps_to
    EMPLOYEE_MASTER ||--o{ HELPDESK_TICKETS : raises
    EMPLOYEE_MASTER ||--o{ HELPDESK_TICKETS : assigned_as_hr
    EMPLOYEE_MASTER ||--o{ HELPDESK_TICKETS : assigned_as_poc
    EMPLOYEE_MASTER ||--o{ HELPDESK_TICKETS : resolves
    EMPLOYEE_MASTER ||--o{ HELPDESK_POC_MAPPING : serves_as_poc
    HELPDESK_TICKETS ||--o{ HELPDESK_TICKET_COMMENTS : has
    EMPLOYEE_MASTER ||--o{ HELPDESK_TICKET_COMMENTS : comments

    %% Transfer/Relocation Relationships
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : initiates
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : requests_as_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : current_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : new_manager
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : initiates_as_hr
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : approves_as_bu_head
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : approves_as_hr_head
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_REQUESTS : approves_as_ceo
    EMPLOYEE_TRANSFER_REQUESTS ||--o{ EMPLOYEE_TRANSFER_HISTORY : creates
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_TRANSFER_HISTORY : has
    EMPLOYEE_TRANSFER_REQUESTS ||--o{ TRANSFER_APPROVALS : requires
    EMPLOYEE_MASTER ||--o{ TRANSFER_APPROVALS : approves

    %% Expense Management Relationships
    EXPENSE_CATEGORIES ||--o{ EXPENSE_APPLICATIONS : categorizes
    EMPLOYEE_MASTER ||--o{ EXPENSE_APPLICATIONS : submits
    EMPLOYEE_MASTER ||--o{ EXPENSE_APPLICATIONS : reviews_as_hr
    EMPLOYEE_MASTER ||--o{ EXPENSE_APPLICATIONS : reviews_as_finance
    EXPENSE_APPLICATIONS ||--o{ EXPENSE_RECEIPTS : has
    EXPENSE_APPLICATIONS ||--o{ EXPENSE_APPROVALS : requires
    EMPLOYEE_MASTER ||--o{ EXPENSE_APPROVALS : approves

    %% Personal Details Relationships
    EMPLOYEE_MASTER ||--o| EMPLOYEE_FAMILY_DETAILS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_CHILDREN_DETAILS : has
    EMPLOYEE_MASTER ||--o| EMPLOYEE_BANK_DETAILS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_SKILLS : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_PRIOR_EXPERIENCE : has
    EMPLOYEE_MASTER ||--o{ EMPLOYEE_REFERENCES : has