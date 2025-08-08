const { DataTypes } = require('sequelize');
const sequelize = require('../../config/database');

const HrTable = sequelize.define('hr_table', {
  employee_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true
  }
}, {
  timestamps: false,
  tableName: 'hr_table'
});

module.exports = HrTable;




// timestamps: true
// This tells Sequelize to automatically manage two columns in your table:

// created_at: when the record was created

// updated_at: when the record was last updated


// This changes how Sequelize maps camelCase model field names to snake_case database column names.

// Without underscored: true:

// model field: createdAt → DB column: createdAt
// With underscored: true:
// model field: createdAt → DB column: created_at