local profile = os.getenv("NVIM_PROFILE") or "faith"

require(profile)
require(profile .. ".lazy")