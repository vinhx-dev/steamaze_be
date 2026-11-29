const router = require("express").Router();

const feedbackRewardController = require("../controllers/feedbackReward.controller");
const { requireAuth } = require("../middlewares/auth");

router.post("/claim", requireAuth, feedbackRewardController.claimFeedbackReward);

module.exports = router;
