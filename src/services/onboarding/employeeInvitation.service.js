const EmployeeInvitation = require('../../models/onboarding/EmployeeInvitation');
const CustomError = require('../../exceptions/CustomError');
const { Op } = require('sequelize');


const addInvitation = async (data) => {
  //Pending
// Here, we need to check whether the HR exists or not.
// Currently, I'm not performing this check because we're using a dummy table.
// Once onboarding is complete, we should validate the presence of the HR in both the add and update methods.
  const existing = await EmployeeInvitation.findOne({ where: { employee_mobile_number: data.employee_mobile_number } });
  if (existing) throw new CustomError('Mobile number is already in use by another invited employee', 404);
  return await EmployeeInvitation.create(data);
};

// Update existing invitation
const updateInvitation = async (data) => {
  // Here, we need to check whether the HR exists or not.
// Currently, I'm not performing this check because we're using a dummy table.
// Once onboarding is complete, we should validate the presence of the HR in both the add and update methods.
  const invitation = await EmployeeInvitation.findByPk(data.invitation_id);
  if (!invitation) throw new CustomError('Employee invitation not found', 404);

  if (data.employee_mobile_number) {
    const existing = await EmployeeInvitation.findOne({
      where: {
        employee_mobile_number: data.employee_mobile_number,
        invitation_id: { [Op.ne]: data.invitation_id },
      },
    });
    if (existing) throw new CustomError('Mobile number already in use by another invitation', 400);
  }

  await invitation.update(data);
  return invitation;
};

// Delete invitation
const deleteInvitation = async (invitation_id) => {
  const deletedCount = await EmployeeInvitation.destroy({ where: { invitation_id } });
  if (deletedCount === 0) throw new CustomError('Employee invitation not found', 404);
};

// Get all invitations
const getAllInvitations = async () => {
  return await EmployeeInvitation.findAll();
};

// Get invitation by ID
const getInvitationById = async (invitation_id) => {
  console.log("Invitation id : ",invitation_id);
  const invitation = await EmployeeInvitation.findByPk(invitation_id);
  if (!invitation) throw new CustomError('Employee invitation not found', 404);
  return invitation;
};

// Get invitations by HR
const getInvitationsByHr = async (invited_by_hr_id) => {
  const invitations= await EmployeeInvitation.findAll({ where: { invited_by_hr_id } });

  if (!invitations) throw new CustomError('No invitations have been sent by this HR.', 404);
  return invitations;
};

module.exports = {
  addInvitation,
  updateInvitation,
  deleteInvitation,
  getAllInvitations,
  getInvitationById,
  getInvitationsByHr,
};
