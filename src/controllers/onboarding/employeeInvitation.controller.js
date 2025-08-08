const employeeInvitationService = require('../../services/onboarding/employeeInvitation.service');
const apiResponse = require('../../utils/apiResponse');

const create = async (req, res, next) => {
  try {
    const result = await employeeInvitationService.addInvitation(req.body);
    res.status(201).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 201,
      result,
      message: 'Invitation created successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

const update = async (req, res, next) => {
  try {
    const result = await employeeInvitationService.updateInvitation(req.body);
    res.status(200).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 200,
      result,
      message: 'Invitation updated successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

const remove = async (req, res, next) => {
  try {
    await employeeInvitationService.deleteInvitation(req.params.id);
    res.status(200).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 200,
      result: null,
      message: 'Invitation deleted successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

const getAll = async (req, res, next) => {
  try {
    const result = await employeeInvitationService.getAllInvitations();
    res.status(200).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 200,
      result,
      message: 'Invitations fetched successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

const getById = async (req, res, next) => {
  try {
    console.log("Id : ",req.params.id);
    const result = await employeeInvitationService.getInvitationById(req.params.id);
    res.status(200).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 200,
      result,
      message: 'Invitation fetched successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

const getByHrId = async (req, res, next) => {
  try {
    console.log(req.params.hrId);
    const result = await employeeInvitationService.getInvitationsByHr(req.params.hrId);
    res.status(200).json(apiResponse({
      success: true,
      isException: false,
      statusCode: 200,
      result,
      message: 'Invitations fetched by HR ID successfully',
    }));
  } catch (err) {
    res.status(500).json(apiResponse({
      success: false,
      isException: true,
      statusCode: 500,
      result: null,
      message: err.message,
    }));
  }
};

module.exports = {
  create,
  update,
  remove,
  getAll,
  getById,
  getByHrId,
};
