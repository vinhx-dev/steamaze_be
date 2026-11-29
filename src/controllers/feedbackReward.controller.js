const feedbackRewardService = require("../services/feedbackReward.service");
const { sendSuccess } = require("../utils/response");

async function claimFeedbackReward(req, res) {
  const result = await feedbackRewardService.claimFeedbackReward(req.user.id);
  return sendSuccess(res, result, result.message);
}

module.exports = { claimFeedbackReward };
