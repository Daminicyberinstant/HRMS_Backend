const Joi = require('joi');
const Gender = require('../../enums/Gender');
const MaritalStatus = require('../../enums/MaritalStatus');

const onboardingEmployeeSchema = Joi.object({
  invitation_id: Joi.number().integer().required().messages({
    'number.base': 'Invitation ID must be a number.',
    'any.required': 'Invitation ID is required.'
  }),

  employee_mobile_number: Joi.string().pattern(/^[0-9]{10,15}$/).required().messages({
    'string.base': 'Mobile number must be a string of digits.',
    'string.pattern.base': 'Mobile number must be between 10 to 15 digits.',
    'string.empty': 'Mobile number must not be empty.',
    'any.required': 'Mobile number is required.'
  }),
  first_name: Joi.string().max(100).required().messages({
    'string.base': 'First name must be a string.',
    'string.empty': 'First name must not be empty.',
    'any.required': 'First name is required.',
    'string.max': 'First name must not exceed 100 characters.'
  }),

  middle_name: Joi.string().max(100).allow('', null).messages({
    'string.base': 'Middle name must be a string.',
    'string.max': 'Middle name must not exceed 100 characters.'
  }),

  last_name: Joi.string().max(100).required().messages({
    'string.base': 'Last name must be a string.',
    'string.empty': 'Last name must not be empty.',
    'any.required': 'Last name is required.',
    'string.max': 'Last name must not exceed 100 characters.'
  }),

  gender: Joi.string().valid(...Object.values(Gender)).required().messages({
    'any.only': 'Gender must be one of the allowed values.',
    'any.required': 'Gender is required.'
  }),

  birth_place: Joi.string().max(100).allow('', null).messages({
    'string.base': 'Birth place must be a string.',
    'string.max': 'Birth place must not exceed 100 characters.'
  }),

  date_of_birth: Joi.date().required().messages({
    'date.base': 'Date of birth must be a valid date.',
    'any.required': 'Date of birth is required.'
  }),

  age: Joi.number().integer().min(18).max(65).required().messages({
    'number.base': 'Age must be a number.',
    'number.min': 'Age must be at least 18.',
    'number.max': 'Age must not exceed 65.',
    'any.required': 'Age is required.'
  }),

  blood_group: Joi.string().max(10).allow('', null).messages({
    'string.base': 'Blood group must be a string.',
    'string.max': 'Blood group must not exceed 10 characters.'
  }),

  marital_status: Joi.string().valid(...Object.values(MaritalStatus)).required().messages({
    'any.only': 'Marital status must be one of the allowed values.',
    'any.required': 'Marital status is required.'
  }),

  spouse_name: Joi.string().max(100).allow('', null).messages({
    'string.base': 'Spouse name must be a string.',
    'string.max': 'Spouse name must not exceed 100 characters.'
  }),

  aadhaar_number: Joi.string().max(20).required().messages({
    'string.base': 'Aadhaar number must be a string.',
    'string.max': 'Aadhaar number must not exceed 20 characters.',
    'any.required': 'Aadhaar number is required.'
  }),

  pan_number: Joi.string().max(20).required().messages({
    'string.base': 'PAN number must be a string.',
    'string.max': 'PAN number must not exceed 20 characters.',
    'any.required': 'PAN number is required.'
  }),

  personal_email: Joi.string().email().max(255).required().messages({
    'string.email': 'Personal email must be a valid email address.',
    'string.max': 'Email must not exceed 255 characters.',
    'any.required': 'Personal email is required.'
  }),

  alternative_email: Joi.string().email().max(255).allow('', null).messages({
    'string.email': 'Alternative email must be a valid email address.',
    'string.max': 'Email must not exceed 255 characters.'
  }),

  nationality: Joi.string().max(50).required().messages({
    'string.base': 'Nationality must be a string.',
    'string.max': 'Nationality must not exceed 50 characters.',
    'any.required': 'Nationality is required.'
  }),

  religion: Joi.string().max(50).allow('', null).messages({
    'string.base': 'Religion must be a string.',
    'string.max': 'Religion must not exceed 50 characters.'
  }),

  hobbies: Joi.string().allow('', null).messages({
    'string.base': 'Hobbies must be a string.'
  }),

  current_full_address: Joi.string().required().messages({
    'string.base': 'Current full address must be a string.',
    'any.required': 'Current full address is required.'
  }),

  current_city: Joi.string().max(100).required().messages({
    'string.base': 'Current city must be a string.',
    'any.required': 'Current city is required.',
    'string.max': 'City must not exceed 100 characters.'
  }),

  current_district: Joi.string().max(100).required().messages({
    'string.base': 'Current district must be a string.',
    'any.required': 'Current district is required.',
    'string.max': 'District must not exceed 100 characters.'
  }),

  current_state: Joi.string().max(100).required().messages({
    'string.base': 'Current state must be a string.',
    'any.required': 'Current state is required.',
    'string.max': 'State must not exceed 100 characters.'
  }),

  current_country: Joi.string().max(100).required().messages({
    'string.base': 'Current country must be a string.',
    'any.required': 'Current country is required.',
    'string.max': 'Country must not exceed 100 characters.'
  }),

  current_pin_code: Joi.string().max(10).required().messages({
    'string.base': 'Current PIN code must be a string.',
    'string.max': 'PIN code must not exceed 10 characters.',
    'any.required': 'Current PIN code is required.'
  }),

  permanent_full_address: Joi.string().required().messages({
    'string.base': 'Permanent full address must be a string.',
    'any.required': 'Permanent full address is required.'
  }),

  permanent_city: Joi.string().max(100).required().messages({
    'string.base': 'Permanent city must be a string.',
    'any.required': 'Permanent city is required.',
    'string.max': 'City must not exceed 100 characters.'
  }),

  permanent_district: Joi.string().max(100).required().messages({
    'string.base': 'Permanent district must be a string.',
    'any.required': 'Permanent district is required.',
    'string.max': 'District must not exceed 100 characters.'
  }),

  permanent_state: Joi.string().max(100).required().messages({
    'string.base': 'Permanent state must be a string.',
    'any.required': 'Permanent state is required.',
    'string.max': 'State must not exceed 100 characters.'
  }),

  permanent_country: Joi.string().max(100).required().messages({
    'string.base': 'Permanent country must be a string.',
    'any.required': 'Permanent country is required.',
    'string.max': 'Country must not exceed 100 characters.'
  }),

  permanent_pin_code: Joi.string().max(10).required().messages({
    'string.base': 'Permanent PIN code must be a string.',
    'string.max': 'PIN code must not exceed 10 characters.',
    'any.required': 'Permanent PIN code is required.'
  }),

  emergency_contact_name1: Joi.string().max(100).required().messages({
    'string.base': 'Emergency contact name 1 must be a string.',
    'any.required': 'Emergency contact name 1 is required.',
    'string.max': 'Name must not exceed 100 characters.'
  }),

  emergency_contact_relationship1: Joi.string().max(100).required().messages({
    'string.base': 'Emergency contact relationship 1 must be a string.',
    'any.required': 'Emergency contact relationship 1 is required.',
    'string.max': 'Relationship must not exceed 100 characters.'
  }),

  emergency_contact_number1: Joi.string().pattern(/^[0-9]{10,15}$/).required().messages({
    'string.base': 'Emergency contact number 1 must be a string.',
    'string.pattern.base': 'Emergency contact number 1 must be between 10 to 15 digits.',
    'any.required': 'Emergency contact number 1 is required.'
  }),

  emergency_contact_name2: Joi.string().max(100).allow('', null).messages({
    'string.base': 'Emergency contact name 2 must be a string.',
    'string.max': 'Name must not exceed 100 characters.'
  }),

  emergency_contact_relationship2: Joi.string().max(100).allow('', null).messages({
    'string.base': 'Emergency contact relationship 2 must be a string.',
    'string.max': 'Relationship must not exceed 100 characters.'
  }),

  emergency_contact_number2: Joi.string().pattern(/^[0-9]{10,15}$/).allow('', null).messages({
    'string.base': 'Emergency contact number 2 must be a string.',
    'string.pattern.base': 'Emergency contact number 2 must be between 10 to 15 digits.'
  })
});

module.exports = {
  onboardingEmployeeSchema
};
