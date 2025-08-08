// validations/onboarding/employeeInvitation.validations.js
const Joi = require('joi');

const createSchema = {
  employee_mobile_number: Joi.string()
    .pattern(/^\d{10,15}$/)
    .required()
    .max(15)
    .messages({
      'string.base': 'Mobile number must be a string of digits.',
      'string.pattern.base': 'Mobile number must be 10 to 15 digits.',
      'any.required': 'Mobile number is required.',
        'string.empty': 'Mobile number must not be empty.'
    }),

  employee_email: Joi.string()
    .email()
    .max(255)
    .required()
    .messages({
      'string.email': 'Email must be a valid email address.',
      'any.required': 'Email is required.',
      'string.empty':'Eamil must not be empty '
    }),

  invited_by_hr_id: Joi.number()
    .integer()
    .positive()
    .optional()
    .messages({
      'number.base': 'invited_by_hr_id must be a number.',
      'number.positive': 'invited_by_hr_id must be positive.'
    })
};

const createEmployeeInvitation = Joi.object(createSchema);

const updateEmployeeInvitation = Joi.object({
  invitation_id: Joi.number().required().messages({
    'any.required': 'invitation_id is required for update.'
  }),
  ...createSchema
});

module.exports = {
  createEmployeeInvitation,
  updateEmployeeInvitation
};
