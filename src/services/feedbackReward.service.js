const { prisma } = require("../config/db");
const { AppError } = require("../utils/AppError");

const FEEDBACK_REWARD_COINS = 50;

/**
 * Cộng 50 xu khi người dùng gửi góp ý. Mỗi tài khoản chỉ được nhận 1 lần.
 * Điều kiện và cộng xu nằm trong cùng một câu lệnh nên gửi song song cũng chỉ cộng 1 lần.
 */
async function claimFeedbackReward(userId) {
  const [user] = await prisma.user.updateManyAndReturn({
    where: { id: userId, feedbackRewardedAt: null },
    data: { feedbackRewardedAt: new Date(), coins: { increment: FEEDBACK_REWARD_COINS } },
    select: { coins: true, feedbackRewardedAt: true },
  });

  if (!user) {
    throw AppError.conflict("Bạn đã nhận xu góp ý rồi");
  }

  return {
    coinsEarned: FEEDBACK_REWARD_COINS,
    userCoins: user.coins,
    feedbackRewardedAt: user.feedbackRewardedAt,
    message: `Cảm ơn bạn đã góp ý, bạn được cộng ${FEEDBACK_REWARD_COINS} xu!`,
  };
}

module.exports = { claimFeedbackReward, FEEDBACK_REWARD_COINS };
