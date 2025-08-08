const { DataTypes } = require('sequelize');
const sequelize = require('../../config/database');
const EmployeeInvitation = require('./EmployeeInvitation'); 

const HROnboardingEmployee = sequelize.define('HROnboardingEmployee', {
  onboarding_employee_id: {
    type: DataTypes.BIGINT,
    autoIncrement: true,
    primaryKey: true
  },
  invitation_id: {
    type: DataTypes.BIGINT,
    allowNull: false,
    references: {
      model: EmployeeInvitation,
      key: 'invitation_id'
    }
  },
  employee_mobile_number:{
    type:DataTypes.CHAR(15),
    allowNULL:false,
    unique:true,
    validate:{
        notEmpty:true
    }
  },
  first_name: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  middle_name: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  last_name: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  gender: {
    type: DataTypes.ENUM('M', 'F'),
    allowNull: false
  },
  birth_place: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  date_of_birth: {
    type: DataTypes.DATEONLY,
    allowNull: false
  },
  age: {
    type: DataTypes.INTEGER,
    allowNull: false
  },
  blood_group: {
    type: DataTypes.STRING(10),
    allowNull: true
  },
  marital_status: {
    type: DataTypes.ENUM('SINGLE','MARRIED'),
    allowNull: false
  },
  spouse_name: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  aadhaar_number: {
    type: DataTypes.STRING(20),
    allowNull: false,
    unique: true
  },
  pan_number: {
    type: DataTypes.STRING(20),
    allowNull: false,
    unique: true
  },
  personal_email: {
    type: DataTypes.STRING(255),
    allowNull: false,
    validate: {
      isEmail: true
    }
  },
  alternative_email: {
    type: DataTypes.STRING(255),
    allowNull: true,
validate:{
    isEmail:true
}
  },
  nationality: {
    type: DataTypes.STRING(50),
    allowNull: false
  },
  religion: {
    type: DataTypes.STRING(50),
    allowNull: true
  },
  hobbies: {
    type: DataTypes.TEXT,
    allowNull: true
  },
  current_full_address: {
    type: DataTypes.TEXT,
    allowNull: false
  },
  current_city: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  current_district: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  current_state: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  current_country: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  current_pin_code: {
    type: DataTypes.STRING(10),
    allowNull: false
  },
  permanent_full_address: {
    type: DataTypes.TEXT,
    allowNull: false
  },
  permanent_city: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  permanent_district: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  permanent_state: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  permanent_country: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  permanent_pin_code: {
    type: DataTypes.STRING(10),
    allowNull: false
  },
  emergency_contact_name1: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  emergency_contact_relationship1: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  emergency_contact_number1: {
    type: DataTypes.STRING(15),
    allowNull: false
  },
  emergency_contact_name2: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  emergency_contact_relationship2: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  emergency_contact_number2: {
    type: DataTypes.STRING(15),
    allowNull: true
  },
  updated_at: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW
  }
}, {
  timestamps: false,
  tableName: 'HR_ONBOARDING_EMPLOYEES',
  underscored: true
});

HROnboardingEmployee.belongsTo(EmployeeInvitation, {
  foreignKey: 'invitation_id'
});

module.exports = HROnboardingEmployee;
