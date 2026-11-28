#include "ConvLang.h"

#include "../../Util/BotLocaleText.h"

namespace Playerbot::V2::ConvData {

LangData const* DataFor(uint8_t lang)
{
    switch (Locale::Lang(lang))
    {
        case Locale::Lang::Fr: return &French();
        default:               return nullptr;
    }
}

std::vector<LangData const*> const& AllData()
{
    static std::vector<LangData const*> const all = { &French() };
    return all;
}

std::string Word(LangData const& d, std::string const& en)
{
    for (auto const& [e, w] : d.words)
        if (en == e)
            return w;
    return en;
}

} // namespace Playerbot::V2::ConvData
