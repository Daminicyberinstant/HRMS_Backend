const express = require('express');
const router = express.Router();
const invitationController = require('../../controllers/onboarding/employeeInvitation.controller');
const validate = require('../../middlewares/validation.middleware');

const {
  createEmployeeInvitation,
  updateEmployeeInvitation
} = require('../../validations/onboarding/EmployeeInvitation.validations');

router.post('/onboarding/employeeInvitation/add', validate(createEmployeeInvitation), invitationController.create);

router.post('/onboarding/employeeInvitation/update', validate(updateEmployeeInvitation), invitationController.update);

router.delete('/onboarding/employeeInvitation/delete/:id', invitationController.remove);

router.get('/onboarding/employeeInvitation/:id', invitationController.getById);

router.get('/onboarding/employeeInvitations', invitationController.getAll);

router.get('/onboarding/employeeInvitation/hr/:hrId', invitationController.getByHrId);

module.exports = router;
