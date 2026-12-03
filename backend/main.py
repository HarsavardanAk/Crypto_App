"""CryptoPulse API: a small cache-first CoinGecko gateway with demo fallback."""
import os, time
from typing import Any
import httpx
from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="CryptoPulse API", version="1.0.0")
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"])
CACHE: dict[str, tuple[float, Any]] = {}
TTL = int(os.getenv("CACHE_TTL_SECONDS", "60"))
BASE = "https://api.coingecko.com/api/v3"
DEMO = [{"id":"bitcoin","name":"Bitcoin","symbol":"btc","current_price":67240.2,"price_change_percentage_24h":2.48,"market_cap":1324000000000}, {"id":"ethereum","name":"Ethereum","symbol":"eth","current_price":3520.84,"price_change_percentage_24h":1.76,"market_cap":423000000000}, {"id":"solana","name":"Solana","symbol":"sol","current_price":184.72,"price_change_percentage_24h":5.63,"market_cap":85400000000}]

async def cg(path: str, params: dict[str, Any] | None = None):
    key = path + str(params)
    if key in CACHE and time.time() - CACHE[key][0] < TTL: return CACHE[key][1]
    try:
        async with httpx.AsyncClient(timeout=8) as client:
            r = await client.get(BASE + path, params=params); r.raise_for_status(); data = r.json(); CACHE[key] = (time.time(), data); return data
    except (httpx.HTTPError, ValueError): return None

@app.get("/api/health")
async def health(): return {"status":"ok","service":"cryptopulse-api","demo_fallback":True}

@app.get("/api/coins")
async def coins(page: int = Query(1, ge=1), per_page: int = Query(25, ge=1, le=100), order: str = "market_cap_desc"):
    data = await cg("/coins/markets", {"vs_currency":"usd","order":order,"per_page":per_page,"page":page,"sparkline":"true"}) or DEMO
    return {"data":data,"meta":{"page":page,"per_page":per_page,"source":"coingecko" if data is not DEMO else "demo"}}

@app.get("/api/coins/{coin_id}")
async def coin(coin_id: str):
    data = await cg(f"/coins/{coin_id}", {"localization":"false","tickers":"false","market_data":"true"})
    if not data: raise HTTPException(404, "Coin unavailable")
    return {"data":data,"meta":{"source":"coingecko"}}

@app.get("/api/coins/{coin_id}/chart")
async def chart(coin_id: str, days: str = Query("1")):
    data = await cg(f"/coins/{coin_id}/market_chart", {"vs_currency":"usd","days":days})
    if not data: raise HTTPException(503, "Chart data unavailable")
    return {"data":data,"meta":{"source":"coingecko"}}

@app.get("/api/market/global")
async def global_market(): return {"data":await cg("/global") or {"data":{"total_market_cap":{"usd":2480000000000},"total_volume":{"usd":84200000000},"market_cap_percentage":{"btc":52.4}}},"meta":{"source":"coingecko"}}

@app.get("/api/search")
async def search(q: str = Query(..., min_length=1)):
    search_data = await cg("/search", {"query":q})
    if search_data:
        ids = [coin["id"] for coin in search_data.get("coins", [])[:25]]
        market_data = await cg("/coins/markets", {"vs_currency":"usd","ids":",".join(ids),"sparkline":"true"}) if ids else []
        # Identity-only search results do not contain prices or chart data.
        # Do not return them as market cards because the client would display
        # their missing numeric fields as zero.
        valid_market_data = [
            coin for coin in (market_data or [])
            if isinstance(coin.get("current_price"), (int, float))
            and coin["current_price"] > 0
        ]
        data = {"coins": valid_market_data}
    else:
        data = {"coins":[x for x in DEMO if q.lower() in x["name"].lower() or q.lower() in x["symbol"]]}
    return {"data":data,"meta":{"source":"coingecko" if search_data else "demo"}}

@app.get("/api/watchlist")
async def watchlist(ids: str = Query("")):
    wanted = [x for x in ids.split(",") if x]; data = await cg("/coins/markets", {"vs_currency":"usd","ids":",".join(wanted),"sparkline":"true"}) if wanted else []
    return {"data":data or [x for x in DEMO if x["id"] in wanted],"meta":{"source":"coingecko" if data else "demo"}}


if __name__ == "__main__":
    import uvicorn

    # 0.0.0.0 is required for Android emulators and phones on the same LAN.
    uvicorn.run(app, host="0.0.0.0", port=int(os.getenv("PORT", "8000")))
