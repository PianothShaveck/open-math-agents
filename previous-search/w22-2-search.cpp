#include <gmp.h>
#include <array>
#include <cstdlib>
#include <iostream>
#include <vector>

using Digit = std::pair<bool, unsigned long>;

bool isEven(const std::vector<Digit>& digits, int t, unsigned long d, int q) {
  const unsigned long w = 3240UL * q + 209 - t;
  mpz_t dividend, quotient;
  mpz_inits(dividend, quotient, nullptr);
  unsigned long r = 0;
  unsigned long parity = 0;
  for (auto it = digits.rbegin(); it != digits.rend(); ++it) {
    const auto [borrow, low] = *it;
    mpz_set_ui(dividend, r + borrow);
    mpz_mul_2exp(dividend, dividend, w);
    if (borrow) mpz_sub_ui(dividend, dividend, 1);
    mpz_mul_2exp(dividend, dividend, t);
    mpz_add_ui(dividend, dividend, low);
    r = mpz_tdiv_q_ui(quotient, dividend, d);
    parity ^= mpz_popcount(quotient) & 1;
  }
  mpz_clears(dividend, quotient, nullptr);
  return parity == 0;
}

int main(int argc, char** argv) {
  if (argc < 2) return 2;
  const int upper = std::atoi(argv[1]);
  const std::vector<Digit> col20 = {
    {false, 0}, {true, 1031276404198014976UL}, {false, 431565146817638399UL},
    {true, 484311774265693696UL}, {false, 610116075740491775UL}, {true, 781536717261618976UL},
    {false, 161429736530118959UL}, {true, 1100660601244334256UL}, {false, 12953636989943895UL},
    {true, 1150417645851379426UL}, {false, 381922055502194UL}, {true, 1152875223959095066UL},
    {false, 4465226757380UL}, {true, 1152921162354335076UL}, {false, 20692933629UL},
    {true, 1152921503632905076UL}, {false, 34916945UL}, {true, 1152921504605926426UL},
    {false, 16814UL}, {true, 1152921504606846786UL}, {false, 0}
  };
  const std::vector<Digit> col21 = {
    {false, 0}, {false, 2432902008176640000UL}, {true, 9693796036947951616UL},
    {false, 13803759753640703999UL}, {true, 5575812828558562816UL}, {false, 8037811822645051775UL},
    {true, 14846764555761944416UL}, {false, 1206647803780373359UL}, {true, 18135410430548160976UL},
    {false, 63030812099294895UL}, {true, 18436601773844040166UL}, {false, 1307535010540394UL},
    {true, 18446608488526652086UL}, {false, 11310276995380UL}, {true, 18446743317598367116UL},
    {false, 40171771629UL}, {true, 18446744072037270796UL}, {false, 53327945UL},
    {true, 18446744073708294766UL}, {false, 20614UL}, {true, 18446744073709551406UL}, {false, 0}
  };
  constexpr std::array parent{399, 443, 525, 1185, 1239, 1395, 1493, 1703, 1785, 1815};
  std::array<bool, 9450> covered{};
  for (int shift = 0; shift < 9450; shift += 1890) {
    for (int base : parent) {
      int r = shift + base;
      covered[r] = isEven(col20, 60, 9280784638125UL, r);
      if (covered[r]) std::cout << 20 << ' ' << r << std::endl;
    }
  }
  for (int shift = 0; shift < upper; shift += 1890) {
    for (int base : parent) {
      int r = shift + base;
      if (r >= upper || covered[r % 9450]) continue;
      if (isEven(col21, 64, 194896477400625UL, r)) std::cout << 21 << ' ' << r << std::endl;
    }
  }
}