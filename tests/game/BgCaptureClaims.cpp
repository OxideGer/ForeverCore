#include "tc_catch2.h"
#include "../../src/modules/PlayerbotV2/Bot/Battleground/BgCaptureClaims.h"

using namespace Playerbot;

TEST_CASE("Battleground banner: one captures, the others see it", "[battleground]")
{
    BgCaptureClaims claims;
    CHECK(claims.TryClaim(1, 1, 100.0f, 100.0f, 7, 1000));
    CHECK(!claims.TryClaim(1, 1, 101.0f, 100.0f, 8, 1500));          // the second banner object on the same spot
    CHECK(claims.TakenByOther(1, 1, 100.0f, 100.0f, 8, 1500));
    CHECK(!claims.TakenByOther(1, 1, 100.0f, 100.0f, 7, 1500));
    CHECK(claims.TryClaim(1, 2, 100.0f, 100.0f, 9, 1500));           // the other team
    CHECK(claims.TryClaim(2, 1, 100.0f, 100.0f, 9, 1500));           // another match
    CHECK(claims.TryClaim(1, 1, 200.0f, 100.0f, 8, 1500));           // another base
    CHECK(claims.TryClaim(1, 1, 100.0f, 100.0f, 7, 4000));           // renewed
    CHECK(!claims.TryClaim(1, 1, 100.0f, 100.0f, 8, 6000));
    CHECK(claims.TryClaim(1, 1, 100.0f, 100.0f, 8, 8001));           // the capper is gone: the next one takes over
    claims.Force(1, 1, 100.0f, 100.0f, 50, 8100);                    // a player captures
    CHECK(claims.TakenByOther(1, 1, 100.0f, 100.0f, 8, 8200));
    claims.RenewOwn(50, 11000);
    CHECK(claims.TakenByOther(1, 1, 100.0f, 100.0f, 8, 14000));
}

TEST_CASE("Battleground banner: the cover stands round it, not on it", "[battleground]")
{
    for (uint64_t who = 1; who < 200; ++who)
    {
        float x = 0.f, y = 0.f;
        BgCoverSpot(100.0f, 100.0f, who, x, y);
        float const d = std::hypot(x - 100.0f, y - 100.0f);
        CHECK(d >= 8.9f);
        CHECK(d <= 14.1f);
    }
}
