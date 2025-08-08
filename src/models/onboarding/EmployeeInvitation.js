//    invitation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
//     employee_mobile_number CHAR(15) NOT NULL,
//     employee_email VARCHAR(255) NOT NULL,
//     invited_by_hr_id BIGINT,
//     FOREIGN KEY (invited_by_hr_id) REFERENCES hr_table(employee_id)

const { DataTypes } = require('sequelize');
const sequelize = require('../../config/database');
const HRTable = require('./HrTable');

const EmployeeInvitation = sequelize.define('HR_ONBOARDING_EMPLOYEE_INVITATIONS', {
  invitation_id: {
    type: DataTypes.BIGINT,
    autoIncrement: true,
    primaryKey: true
  },
  employee_mobile_number: {
    type: DataTypes.CHAR(15),
    allowNull: false,
    unique:true,
    validate:
    {notEmpty:true}
  },
  employee_email: {
    type: DataTypes.STRING,
    allowNull: false
  },
  invited_by_hr_id: {
    type: DataTypes.BIGINT,
    references: {
      model: HRTable,
      key: 'employee_id'
    }
  }
}, {
  timestamps: false,
  tableName: 'HR_ONBOARDING_EMPLOYEE_INVITATIONS'
});

EmployeeInvitation.belongsTo(HRTable, { foreignKey: 'invited_by_hr_id' });

module.exports = EmployeeInvitation;
