const express = require('express');
const app = express();
const cors = require('cors');
const morgan = require('morgan');
const employeeInvitationRoutes = require('./routes/onboarding/employeeInvitation.routes');

app.use(cors());
app.use(express.json());
app.use(morgan('dev'));

app.use('/hrms', employeeInvitationRoutes);

module.exports = app;
