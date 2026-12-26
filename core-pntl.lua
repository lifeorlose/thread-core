-- Obfuscated by https://lifeorlose.xyz | https://discord.gg/lifeorlose
return (function(...)
local _f5l89zfvas = {"\x74\x61\x62\x6c\x65","\x63\x6f\x6e\x63\x61\x74","\x73\x74\x72\x69\x6e\x67","\x63\x68\x61\x72","\x6d\x61\x74\x68","\x6d\x69\x6e","\x66\x6c\x6f\x6f\x72","\x6c\x6f\x61\x64\x73\x74\x72\x69\x6e\x67","\x6c\x6f\x61\x64","\x67\x73\x75\x62","\x73\x75\x62","\x62\x79\x74\x65","\x62\x69\x74\x33\x32","\x62\x78\x6f\x72","\x41\x42\x43\x44\x45\x46\x47\x48\x49\x4a\x4b\x4c\x4d\x4e\x4f\x50\x51\x52\x53\x54\x55\x56\x57\x58\x59\x5a\x61\x62\x63\x64\x65\x66\x67\x68\x69\x6a\x6b\x6c\x6d\x6e\x6f\x70\x71\x72\x73\x74\x75\x76\x77\x78\x79\x7a\x30\x31\x32\x33\x34\x35\x36\x37\x38\x39\x2b\x2f","\x5b\x5e\x25\x77\x25\x2b\x2f\x3d\x5d","","\x3d\x28\x4c\x32\x2d\x48\x55\x42\x29"}
local _dbaNZj5M = {(-275 + 275),(-407 + 408),(591 - 589),(283 - 280),(-213 + 217),(330 - 314),((64) / 2),(496 - 435),((320) / 5),(-371 + 626),((1024) / 4),(538 - 26),(2147483989 - 342)}
local _UVE2fHJ = (getgenv and getgenv()) or (getfenv and getfenv()) or _G
if not _UVE2fHJ then error("[L2H-DEBUG] v_env is nil") end
local _r7Zp_wiC7
if _UVE2fHJ[_f5l89zfvas[13]] and _UVE2fHJ[_f5l89zfvas[13]][_f5l89zfvas[14]] then
  (function() _r7Zp_wiC7 = _UVE2fHJ[_f5l89zfvas[13]][_f5l89zfvas[14]] end)()
else
  _r7Zp_wiC7 = function(a, b)
    local r, bit = _dbaNZj5M[1], _dbaNZj5M[2]
    for _ = _dbaNZj5M[2], _dbaNZj5M[7] do
      if a % _dbaNZj5M[3] ~= b % _dbaNZj5M[3] then r = r + bit end
      a = _K_GXzPQ(_f5l89zfvas[7])(a / _dbaNZj5M[3])
      b = _K_GXzPQ(_f5l89zfvas[7])(b / _dbaNZj5M[3])
      bit = bit * _dbaNZj5M[3]
    end
    return r
  end
end
local _QqQ6aMCFjPMZcC = {
[_f5l89zfvas[4]] = _UVE2fHJ[_f5l89zfvas[3]][_f5l89zfvas[4]],
[_f5l89zfvas[12]] = _UVE2fHJ[_f5l89zfvas[3]][_f5l89zfvas[12]],
[_f5l89zfvas[11]] = _UVE2fHJ[_f5l89zfvas[3]][_f5l89zfvas[11]],
[_f5l89zfvas[10]] = _UVE2fHJ[_f5l89zfvas[3]][_f5l89zfvas[10]],
[_f5l89zfvas[2]] = _UVE2fHJ[_f5l89zfvas[1]][_f5l89zfvas[2]],
[_f5l89zfvas[7]] = _UVE2fHJ[_f5l89zfvas[5]][_f5l89zfvas[7]],
[_f5l89zfvas[6]] = _UVE2fHJ[_f5l89zfvas[5]][_f5l89zfvas[6]],
[_f5l89zfvas[8]] = _UVE2fHJ[_f5l89zfvas[8]] or _UVE2fHJ[_f5l89zfvas[9]]
}
local _JvnNEcVs5l = function(k) return _QqQ6aMCFjPMZcC[k] end
local _UKF5K_IC7XohNn = function(k) return _JvnNEcVs5l(k) end
local _K_GXzPQ = function(k) return _UKF5K_IC7XohNn(k) end
local _iEBc0zRy = _f5l89zfvas[15]
local _G15PVxOErE = {}
(function() for i = _dbaNZj5M[2], _dbaNZj5M[9] do _G15PVxOErE[_K_GXzPQ(_f5l89zfvas[11])(_iEBc0zRy, i, i)] = i - _dbaNZj5M[2] end end)()
local function _KlrkBiv(str)
  local res, n = {}, _dbaNZj5M[2]
  str = _K_GXzPQ(_f5l89zfvas[10])(str, _f5l89zfvas[16], _f5l89zfvas[17])
  for i = _dbaNZj5M[2], #str, _dbaNZj5M[5] do
    local c1, c2, c3, c4 = _K_GXzPQ(_f5l89zfvas[12])(str, i, i+_dbaNZj5M[4])
    local v1, v2 = _G15PVxOErE[_K_GXzPQ(_f5l89zfvas[4])(c1)], _G15PVxOErE[_K_GXzPQ(_f5l89zfvas[4])(c2)]
    local v3 = c3 == _dbaNZj5M[8] and _dbaNZj5M[1] or _G15PVxOErE[_K_GXzPQ(_f5l89zfvas[4])(c3)]
    local v4 = c4 == _dbaNZj5M[8] and _dbaNZj5M[1] or _G15PVxOErE[_K_GXzPQ(_f5l89zfvas[4])(c4)]
    res[n] = _K_GXzPQ(_f5l89zfvas[4])(_K_GXzPQ(_f5l89zfvas[7])(v1 * _dbaNZj5M[5] + v2 / _dbaNZj5M[6]))
    if c3 ~= _dbaNZj5M[8] then
      res[n+_dbaNZj5M[2]] = _K_GXzPQ(_f5l89zfvas[4])(_K_GXzPQ(_f5l89zfvas[7])(v2 * _dbaNZj5M[6] + v3 / _dbaNZj5M[5]) % _dbaNZj5M[11])
      if c4 ~= _dbaNZj5M[8] then
        res[n+_dbaNZj5M[3]] = _K_GXzPQ(_f5l89zfvas[4])(_K_GXzPQ(_f5l89zfvas[7])(v3 * _dbaNZj5M[9] + v4) % _dbaNZj5M[11])
      end
    end
    n = n + _dbaNZj5M[4]
  end
  return _K_GXzPQ(_f5l89zfvas[2])(res)
end
local function _Kck9y4P(str)
  local dict = {}
  for i = _dbaNZj5M[1], _dbaNZj5M[10] do dict[i] = _K_GXzPQ(_f5l89zfvas[4])(i) end
  local res = {}
  local code = _dbaNZj5M[11]
  local b1, b2 = _K_GXzPQ(_f5l89zfvas[12])(str, _dbaNZj5M[2], _dbaNZj5M[3])
  local currCode = b1 + (b2 * _dbaNZj5M[11])
  local phrase = dict[currCode]
  res[_dbaNZj5M[2]] = phrase
  for i = _dbaNZj5M[4], #str, _dbaNZj5M[3] do
    b1, b2 = _K_GXzPQ(_f5l89zfvas[12])(str, i, i+_dbaNZj5M[2])
    currCode = b1 + (b2 * _dbaNZj5M[11])
    local entry = dict[currCode]
    if not entry then
      if currCode == code then
        entry = phrase .. _K_GXzPQ(_f5l89zfvas[11])(phrase, _dbaNZj5M[2], _dbaNZj5M[2])
      else
        error("[L2H-DEBUG] LZW decode error: invalid code")
      end
    end
    res[#res+_dbaNZj5M[2]] = entry
    dict[code] = phrase .. _K_GXzPQ(_f5l89zfvas[11])(entry, _dbaNZj5M[2], _dbaNZj5M[2])
    code = code + _dbaNZj5M[2]
    phrase = entry
  end
  return _K_GXzPQ(_f5l89zfvas[2])(res)
end
local _m1lH2v = _KlrkBiv(_K_GXzPQ(_f5l89zfvas[2])({
"dnt5jWAHcJ58rnrUetZr7HYJfuFmimvCdnJr3GvLeV5jBnrsdox3NWJld1V5FGcneuRr+XrlZ79g7GA1ev56jXcWa9dr6XhsZXdjYGJ/dgpieWvqeZZw1mJr",
"d1d2gnV4YmB3VWJidLlwamY/a+V0tWvqdwt8J3X4YYJ7Omvmdgd0zXBqfCVwyXgmZ0ZnQHisZ0F1cWPcY9VlpmsaZjdmhXr2ZbhmTmaea1J65mZSay5mLGb0",
"euZm8GXSZiRgWXD4etlwanr7ZpFrPmY9azhmP2s6ZrRrNGPcZeJmHGZjZuR57WssZnN6/GarZuFmFmL8ayllM2b6ZclmU2sgee9rIWULZvdln2Yree1lHnD6",
"dpJ0Xmbda15lFncaZRBno2bRa0F943kfYlRm8nRBZsxlK32/YNVlIGUpdcRmyWtra1ZraGU/ZsBlOXtFZTt3FmuRZpFmI2c4Zt9lqmVEZtthomVAa25wYGt5",
"fthm7GFTZYJ4JmCia39/9WB8Z1NlOmB4Z+Nwj3skYntlFGVnYHVlF2eadxVnnXBzf3tiLGcfZhJm7WUue/5hVmX2edZ4MGXTftFjgmV7ffZ4R30kY4dgenTt",
"YlhhGnoPeqx4oXgdYSxh12LgZqZm/GagfTZw3HsidNl7CmUFZgt6lHb/ZrlmYHD4YLdmtWWrf61j72JWdGt7MmX0ZbRmT2U8fxFjYWApdyFidGbeZth6/Hsk",
"Z0Fl62YAZhNgoWY7ZbBlcXaYZSlmymb+YEt4DGDRZSJ5RGU8dwh8CXBhYGNw0WVMZTR96XnLZu5mkWXRZj5lTWXlZUlhZnVwZUVl62BqdxVgZGVDZap7MmCs",
"dvdj3GYBZnxmMHBzZgp54WPCZadjzmW5Zkhltn89eRF54GPHZY55PWZDdI1mCntMZQRmKmaRZQdlmmPwZcN9p3/edzB2A2O+fHZmkWWsZjhmOmXlZSxmYnmK",
"enVl42Z+Yk1/zGYoZnNlumZNZnRmdn/Sf/N/OH7YZlxlCGZeZiZ5+WYhZQt3J2UFZmx0jXhmdi5gDndXYk9/zmXSZe5mZHBoZRV3AmUXZU9l4GPcZmFlpWX+",
"edVmR36+Ywpmf2H1eSdl9mXwZStwz3BzcI9042WxcJF6ymZXZTNlymWIeWt8HmUaZYR3EGXzd0tlGmWHZYFmaH8PZZ5liWXQZZl1/XaVfqNh3mXSZXNlG3CM",
"Za5gb2WqeTFlpHXeZfxloHmEZZZj2WX6fLVl+2W7dwNltX/jeU5g/X+FfbVj23+kZc9lDXk6Y8Nj3WWAY5x892PDYepgTXmqdzx0jWPbcEBlBmVxZdVwbGXX",
"f3x3VH/TYaN5CmJ0fpdl1mUZZe15WHZcdyZno2XmZVF5G2XncNtl4XpwdURlv2DQeIJweH7DfONlyHDTeZ19gmAwefhl9XXEZfd6HmUadxh5PWAceWtlEXk1",
"fr1lcWVpeT9lD2fkeQt4D37HYIh+UH7FeQBjMmfXYEhg0HSNemR4B2ULY71lL2UAZQJ3fWNKeABh3mUFYJJlTnjkYF92AHc7dxtnvna7ZV1lX2UudXB0a3k1",
"end5iWeOZQx2LnmeenpjzX7fe4t3FXU5eVV5G3lyYBZlQ3DQeTh0IGfYZRxh3XbKdytwbmUaeU53EGfheWt8dGB5d1d8mHpmcExgN3YDYJF0gHm8Z89gF2B3",
"eqllSnk1eQxlWXnseS9gUGNoYt9lIXd9Zx54FHTQdEFwbGBAdI15JWDRYGJnqH3AZy1lTGcoZypjRWPYYnRiXWB0YE5gTWc9YGxnmncHdP5lWHcIcPR2hnzS",
"e0tgd3kbZ413FWAacHN6qXYAdzp/D3gmfbh2e2Alev9/1WAHYVZg53BMZXhgmHCJYnV+2GCQYIx0On/wYnZ3I371YM93DmCLYMtg62CCYAFnpWC+YPx/22PY",
"Y4t2RmCzftpg22C0ef1g0GAzf915ImEGfq9wTGCpYA9gymCrYAtgxngMYapgx2ChYNxgGnBMYN1gUnyCYKhjqnqteq9jj3BzYLZg12CwdwZg8navYMx2mHpP",
"dzRw0WDIYOhgJWDpYAZgxWDmYGV7ImAfY5Z5eWAXYN96R2OlY2Zg9mDVestgKHsyYB1wZmG9dqRw1Hk1YFZ60GAkelxgJmDqfQpgIXyYYABg5XvZcG93Fncw",
"cNFg4XrpeWZ/EGI/Ywd3GmNleRRgMXDIdbtiU3dXfTZwTGAIYApgPWAEf0VgImAFfeNwlHtKYBx0XmAQZ6x1PHowZ8t5KXBMe1J/TWHxfuFifXVsfOVhynsh",
"YC13V3o7Yb9w0WApdytgK2BPcLFgJ30JYDxw72BmdPx2n3c8YxNgZXcGcG99wHcmfqlidGcaYdhj1HD4dytwyGEVYgNj1HQjesZ2jH6gY5Z6MXrpfQ13BmA4",
"dGZwa3lofQR8onlTfT13CnYAeCZhyH+ncHhhyXx4YfV5L2BVfxpgX2fpfXdgV2BVdq91SHcld3155HnmcP1wd3lWdwpjPH3CYzBht3cldxRwp3cHeWR8GGBo",
"YQtie2BQYFd3V3B8Z6dnP3CJfM10TnoHYHd/D3qJZ4hjTHdXcFB2dXlodp93TXaGZ693VXhEZ6RwyGJefHZwTGegZ6J6iWe8Z4N3D2eAY/9hCGGBZzl2xHlS",
"eJV5SXlLcG5+8ncCZ5lwa3ZCdzZno2e9eolnlHB4Y5xnT2c5Z7twy2e1erZwj2OWcKh3K3aMcIB2jndNZyxnLnBMYZFnL3aMZ7tw0Wc9dyF65Gc5dxt3G3cw",
"d013CnSWf+tnc3arYQ12eX5ddI12kXjpcAF3GncGdwl0RXcadxp8pHkPdqp3G3RAdEJ0XHDRegBwaXovf8phU3lwd316UH1RecF3Jn5QYip3L3dVeXN7pnnh",
"dxZnB3b0ZwF3B390e1p5a3ojcHZ7Cn5QdE53D3QjdzlwTHwYYr53HHRGdz5+UHt7dgB3G3cIdz9+UHcPdoZ5Vn5Qdy92r3Q5ehl3MH5QcOl6ymclfT12cntH",
"e0F7SmKeeql9wnn+Z1R1G3Bme0x5/HT8Z0hnSnDrd1x6s3nwcGF753cWdCN0Xnpsdzh0jXYfZzx3H2dJd1V4FHrqdI17tWdPcLl5OXupeRJ0h3cVZ053FHQ2",
"dz928Xm9dJh64HricHN6iXcrdh90EXcVcMN/S3V7YfZ3OHcke3h5X38JdzV6q3Z5Yot4tXrDYgR2lH1ye5V6mnc9fKRndWdudb11bGdqcNZnd3DufZJ753cC",
"Z3B2y3dVeo9w3nZDdxl3InwWeIJw23icdwVijGKJdapij2KzdMlj13ZJdC90SHb3cF18rXYaf859QmP9dvt0RnDdf7l6w3vmdcdj2HYVd0F7Q3Szf0Vi0XcK",
"YtN4kmKtdcd3V2Pfdy93QXSMcGV2cncHeXpi7HhpYvJiOHk1dzR5NXkeY8V5HmNHdlh3BXbBdld893b/dwd6L3B2Yuti7HBtYu57lGLodrV2g3BrYsB1InRG",
"e6l2Xn1icIZ3Nn8geKR7h3/reHdwfHB1ddN4JX1YdgB67HcUcIZw13cQdJ96QmLpYhJi5nVqYupwdnUbeEx3KXZte6h7j3vmY/19QHcDdDx/RXBpddNiDHV+",
"Yyt57nnoeepjwnxoYvBjzHlld0BiG2IIfFl5InxqdI9+T36ffLVh93uGdZZ0YWGqYSF6oGE8Yhl3QXxYYhZ6+GJ3ftB8PWGMeYVhxnjQYax9g3z4Y3V+L36y",
"cDJwa2JyfXV6MHD6YiFwTH7RYkV0/nDAe2dhvXn4Yb55WGGLcI90ZXwXfql/UHdxdGt72XhAeVhj5WEVfqd6XmOXfMN7pX1odoNjhH4vdAl4Zn6odtl0yXDI",
"dwp6CnsrdxpwkHgtdIR4M3gKflB/D2EFfHV662EZYax5E3oYYpJ8lWPGYZ9hmXCmeS1hbXqNfw92B3SmY5l5lnlJYQN2vGEYdy5wbXpPfp95G2GcfSRjmnSg",
"dKJ7+XV3eRtjln7wY5BjUHwjYRZjVH6ifDR+7noXe9djfXWYfhl4+3goeXlhmn6tdX51+mHedgl5q3qOeh5j73ofdxRh3Ha1fpVhzX2TdiJ1+n79eo5jO2N7",
"d190ZWN3fFp+JHk+eCx01HRldpV3AnwqdxR1I2EHdnJ1inaqf79/PXRefn9hEGFIYdt/8XXofxp4ZX+ndVhhyXWkf7x/vn9Ff7h/PnTEe29jVXtncKp49HoY",
"ehp6FHQJfw954X+CeYFwpnt3fIJwgGFRcNZhU3p7cO9hPX48fE1h+mHmfJV7y3B4d3F3V3i9YfR+iXdXdNJhOHWffit8b2PxdIR8ZH/jdtF5CmNjcMt8JHi/",
"enR0E3ltfrJ1anqJfSZ893dXcMd9Jnaveal5MXx7eeF98Hb0dMxw/XnBfPtwv3SIdIpwbXr0fHd3fWNffnh6Onw4f0l9rX7JeL13Bnd9YSB9cX4zdq98ymEn",
"d1Z3Lnloemx+TXDvcNtjoX29dkZ7bnySePJ98GEwfKRhTHX6cNxjG3oufjl8mWFaYUF9jGFeYVt+F38PdbVjznyFdHN6ymFdfhxhcH4VfjB6JH2OfDp8mnyr",
"YWF8m3DFfI929H5gdkN4IHzTe0V8hnDufIB1pnoDYWZw+nnnfIxj73DAetljs3w2dMxwkWF3fJZ3C3jYeMl42XyMehJ4ynjaeMt+dXyMfEB9mnyafIF3Lng3",
"fEN/0HyQfs59k3DRetp8rXCmYzt2MXcbfJR3X3l5fjx/IHgbef18NnaFfKZ94Xd9cIJjJnpIdSt3In2Tdeh/R3uLf656/3iNfJN3G3QRfL57Z3QJftZ9BnDR",
"eZt8v3y5dZJ6zXTMdwh7hnDIY859/3rBdoxjSX0MYw5juXQ3dqp3I2MJeERw+Hx4dxR8En8ndf14yXs8cHhjtXV1Y7x043+OeBl84Xcbf4BjtXdVdoh2CXa1",
"dIR8/Hz+dLV8/2NBcG14gHwVdGV8DnZCfOdwqnUKe9R4E3kUdDp4AHcUfnp103wDdOF/THcDe0x5w3cQdDF3EHc8cG18FnZyfBB8UnxTdq18BXBYfCp1LnxT",
"fBl3BXwvdfp5k38YfHh3RHdAcMhwUHcLdq58LXR5eNF9fHoUfsh3KndNdG96Q3DXcJB5CnBrefB3B3Z5eEZ3FnRKcFR/RXo5eqt4uX7WfiV6OH6gY1t2dn2d",
"Y1V6Fn52fJN8RX41fhd1HH/BfjN8V35AeO1+CnnqePx4634Fdyxjf34WfFx+AX44fTt4IH4desN+LWNwfipw3n0FfGF+XHtLfH1/V36LfGd+Pn6Af5tjendX",
"Y7d6W35Ofp1+SndEfkt3V34NeO5jKWPhfiV5vXkyY294Jn7wY352jHkbdi55cXdVegh21XuhYy5jBXdBYwd6qHqqeet26GOBfv9jaX+ZfnBjn36UY2dwTHcP",
"Y2l4VmPreHl6gH5gfuNw1H8PdF5jY36idI56g2MDcJFjKmM3dphwi3m9fjJjNWM3cNR5G2NbdRx4sHpodRx2BHRzY8BwTGNKYzNjRmMIY0djCXWuY0Fw1Hgx",
"fnN+nnUiec55sX2BdZRjdXnwdoZ+sna1dgN0TnnneXF69XUieSx5fXdHYzB3QndXY9t4AnkUeQ99wncbeHN9ZnnndI13VXbedgN9zWP+fcV0IX3Ce9l93n2q",
"Yyl99n3VcGtwlWP6fgV9j3ldeXl0KHvZeU9+A2NOd319DWNXdqp5AnC/fldjRHCPdcR+bXVwf6RjQXrDeoN2QmMef4Fja36Jf51/oGMtYy99qn7LcLl4+Hbe",
"dTF/PX6Pfix3X3B4YyR5LWM2f9x/hnB8dwh553h5cHNjOna1cJR3JnZSdz51tXkDdx9wYHc8eB99qXV1eFN293oDeSV1AXdAd1d4NH6wfjJ9435ffYp+VH6v",
"cL9+1nZKfpF3Gn6TfV940X5vfyB+aXa1frB/rnSqftt+1XBMftd+en4yeCl+7XAydx95B3QxdgN4T3abcNR0c348cJR+m36HfuJwln78duR0p37+fZN+9Xpz",
"fjJ2tX4cfYh+gntnf65+LndBeXh+yHRnfil+K37Ofi93V3/lf4Jw1n4ad1xw034hfgh1WH4cfht+AnCqfkx6Vn5NeTR0cHDvfgN+ZX5nfuB+/n2PfZV3VXY3",
"dA1+fHowcGl6QnS0fsF3VXVYefh/CX63ekN+EnWWfux9hHCRefd5MX7dcMh+u3dEdt51eHdBd0t1Ln7ad193D3QveMN5FH8Tdwt0KHineKF9tnh5dAl5BHkG",
"ewR4CXn4eAt1tXpkeR14AnB4dLR/LHi5dMVwMncUej1w0Xo/f3J+eX9yfnt6QH2Je3dwUH4Meap023UWdox25H9dfgd49nCPfSt+YnVdeCB44Hmleqd3HXXW",
"dEp+VXoScN5wjX50f9R3QH5LcNN+RX4jcHhwe3jqeOR5X3jmfzh95340fh51rn3nfnB+P3CmdrV+UXgrfTB+dX+Wfjt6KHoqfjdwc3opdpt4uXXdeZF0ZnRg",
"dGJ0fHd9dH5+QXcbfkN2P3Rrf/J4E35HcKp9l35ffeF1Ln51eB9+d3cCfbFw1n2ze91903kidlx6hHc/dgN0dXR3d0t3V3dedGt47HUEfmB5FH6TdoV2hnb3",
"feN3G35mekB9DnaMcJV6JH59dox28X+AewpwlnZcesp9WnDbcGZ/N38ZcO92QHh5dPJ3AnDBdN13Vngteap9s3dVekN1G3o5dJN6B38vfXF2QH2qf5B/jnov",
"eil6K3d9dkB/gX2ifeZ9lXDvf5xwaHofeRtwhHg8eLp4s32+ehZ9a305feF2tXvceZR6EHcaelJ1WHmWfeJ9TntndVhw1H20eLx4GHggdZ94EH02d194e3gu",
"cGt4Gn3kfXV7d3i1eVN5a3nbell2mHBreB54o3lrcN5/snbOeH19LHlre4N9x3ggfS59WX0ofdl9Kn3oe4R3BHk3eWt/i31SeFV99XggfRF00H1Wfe59ZHoS",
"fSB5K3BVfep9k30tfVt9anvkfVB9a30xfTN5a3vncHh6EHSAfXF3G300fTZ7d3rdd1h99nBjd196mHqaepR6En+Ff4dwyH0hcHN3HHcUf5R3DnDIfTh0ZnpC",
"cJV3QXR2erB4YX1SfR53G39/d013WHdedyx3UncKd1R3Ln96dMl6l3cadlh/WnBVdEZ4f32Td1V9bX1vfVV3Fn19de56h3mqeZN4UHpVdxx6fXY3eCp6U3pD",
"eJF2eXY+fUx3LncGfZNw0Hr3eyF51nmLe+d2uHixdrV//HmUcNR9S3vcdVh6EHBrfV53QXRvdYN9kXpCdyRwa3XEcGZwbXbxfWhwkHskfWlw8XtidWp2QHcF",
"eFJwbXafdxVwin/7dl14j3B4e9x293gQec5wgHlfeNN2XXiUeq54LHh2eE5w8XZEf4x3V3hPeVN6LnVAdHNwe3/CerR/iXZbeJt0tXBQdzZ3J3cheNF0dXZe",
"eK10MniqeV94mnUueV93BXigekNw8XcBdnl70Xlfe453VXZFdnV/znCJesd3G3kCd01wb3ltf+R6QHRRdwp103vfeAN0cXsKdwFwdXCEeEF01HhDePF6tHV1",
"eF97d3+cehJ4xXWueMJ0SHjDdjd43XsieEx29Xh6cIl2m3/TeG52wXcEcNh6hnbef/13BnCAeqp7QXh5eyV7Dngrf6FwxX/XdNJwQ3cWdJNwxH/meZp44XcB",
"dUh4/ncCePh2N3U3cPp7WnQTeud5RHlWeHl73XqudVhw03ggf4N/xHcef8Zwqn9OerV4FnUieQR2rnrpewt3X3pEfwR16HkceR5/D3r1dt52mH93dwJ22X/3",
"eVh7wX+leuh6iXROddN4NXBXeHJ6j3hMe4Z4Tn+ccMh/s3hKegV7LHaWfxV1Tnonf8t6qntFf8B/QXRpdMZ6tHVxcPNweHdecP17BHh8dwZ5WHoiea13GHmv",
"eHB3UnY3f453fXaxetF2939JeFV5Vn+ce0V/LnD1fyh5/nr/dbF1pn+Iev9/r3+Ef6Bw+3+Af4J3EHhkd192P3DTf9x/n3+Zf5t0Rnoxf5d5/3+kf0V/rHUi",
"eudw03pTdAlw3nCXe0F3QX+ceo95qHaucP15qXRGetB0zXdSdt53GXr4eh51S3+1dTJ13XbeeZN0/nccdzB3QXcFf5V3X39Xdgx23nmWdxx28Xc4d0Fwa3/K",
"dy53Hn+pf6twsHdXdat/u3q0f7B5+H/xd0F/Pn+iegp/w3+6cNB/DX9JdxB/NX8+dNN/RXB1dvd6+Hn+dYl1vnXVdLRwcHn6dx559Hc2evV0tXlYdnJ2J3ci",
"e252jnoJech/LXqlf9R2N3/0dxl/Un8ycP11o38pd0d3Rnq0d31wwHmAeX97C3B8dIZ3BXkxe+l7qnuLe4x7jnB4d3Nw0H/4eyJ/+nQJd0dweHY6f/twYH/w",
"fzJ23nDQdzB3C3Rzewp3QXcAe2d23n8Ce917YnoDdll2IncEdyB3QXU8dVh/G3BzdwB103cQfyV/J3oCdlx/O3SefyJwc3U8cHt5jnRmdCB3I3tuekt6CX9C",
"ebN/XHt8ev96vH8+fzhw6X86dxR/cn80erR2tXDQdhp3NndBdWV/MH9Nf0x1LnDpf0t3QXbxcOlwZX9PdVh2A3oHe9l6AXUidkZ1ZXc7dwt3BXasec17OXqm",
"dK96s3bocNNwMXZudAlwMXcld1x3VXUudrF2OnquerR1anC/f2B3VHdRd1V/eX97f3VwV3qydlh3QXdAd1Rwv3kEf3h/eHcbd1R3X3BtdsR3Bncad016dXum",
"eTVwgHRCehJ0/nXTdKR6rncGdxV3EHdBdx96l3dfdRp0pXpDdvd2snQJetN1Tnabdxx3BHcBe0x2iHB3dAxwwnQvcHhw/XDvdwF3X3cfdxB3GHcHdwRwzXrB",
"cMt0y3V1er9683q0e3d3LHdAdy529HtJesp1RHTFda56PncVcOl3VXWDe0p6z3RzeZx2S3badHZ3FHX9eyFwdncpdwt7pnk7cP1643XTe/513ncMcJxweHoJ",
"cORwhnc7cMh3C3cPegx58XQ3eUJwyHoOell0hHcLdIZ3V3SHdwh6+3dNdUh3G3ScdGtw+HoEent3fXmKddt1i3tqdxl513dBdyZ73XsWe1F223DBeeN0i3mu",
"edB2SnZEezJ6eXb3dnZ6FXbxel12QnvbddN3FHkoeRRw9HcicG93BXT9ddN2dXtjdkBwlnuZdXt6PHcOcHh7BHlHdzh3AXB+dxR3NXXTeldwV3YfdyJwy3pf",
"d1V0dnZAdF50TnDkcIlwyHk+cJJ3V3CWdql0/3DRew5wbHlhekB5eXYadM15bHYiewh3V3lie+B5MXRzdw53V3urcOR5+nZ5edl5/nB4eSJ3GHB2cMh3DHlz",
"eWh3AXRxeXN70nWzdXB5oHcmcGh5A3D0dzR5u3m1ebdwyHnYeaF073QgdGVwPHRrec15jHdfeclw03BoeTB3BntFezF5z3V7eVF5inVwcNR0ZHcJcHh5lnmC",
"db105XmVeZd3X3XydYN3CXdfdSt1nXZ1dkR2zXdXdyx3HncudyZw7nmpdH57UXdfe6Z0KHXGcJV3V3addMh23nTUdKR3Onnfd190dnQxdoV3FHCxdoZ0cXtL",
"dyF3Incmdz13TXQfcHhw0Hb3cNN0v3tAcPRw9nC3dctwMnD4dwZ3HXdBe3hw1nlEe9l5RnRedzp3OXc2dvd5U3kReetwwXn1cO10/3d9eeN5Gnkndz53OXcw",
"dxh72XkreyF3BXn9dHN0IXcndwJ2/3krdxR053Bze257THcme25wx3lVddd2lXBse0t3FHBkeRh1eXdIcHNwgHRxdyZ0jXdYdwd0hndfdTF2cHk7dF52hncC",
"dzx5G3SOeSZwdnTUdLF76nk8d315c3cmcMt0l3kudwx3fXRzeSBweHQScFR5cXlrdHN3A3k/cHN5NXk3eXF0jXcLdwN0IXcZe0t0XnTvdzl3FHcJdxB3JncC",
"ds90gHBzdxp3GHlbeVV2iXBsdwJ2QncndCZ5VHcBeVZ3UnbEe39w0XY3doZ3A3T9dxp0MXD4dzZ5a3dEd0d3QXdHcHN72XYee4V3AXRGdGV3JHd9d0N3WHl8",
"d0ZwyHaxeX13RXdEcMh3R3dfdwp3FHcBd0F3RXccdxh3O3ckcHh2A3tedyZ3fXChdoJ3V3BCdF50dnRldyt3fXcOd191SHDbdJV3FHDkcIB3NndNdxV0rXb9",
"dUh0Mncqdnl7nHYncPt0yXBzdsR2xnRqe6J123TAd1h2CXTye0x26HdXdNhwwHYNcNR0dnQodOl3AXTrda53HnTKcBN0BXRLcLF1gXcbdoBwc3YJcMh3HncB",
"dEh3FnZ5djJwxXWycO90WHRadFR0VnRQduR273T5dxx2AHcZd1dwEXRGdxV3GHB0doV3AnaXdwp0fntMdph2dXAWcG1wi3YddrVw03shcJd1+3aMdxtw+3cC",
"dzlw0HsLd1d3TXdLd0d3S3C/dAt2RXCVdxl3QXWBdt5wlHXodBRwzXvBdwp0RnDQe9h3I3cldF90WXRbdFV24nvkdwd7mHZre4l0S3s1cDJ0PHCNdHNwd3Zy",
"dxRw7XQ+cJV3EHccdCZ2hXDHd0J3BncZdxR0RXcEdxB3BHcDd0J3EHcPcHd3BHcUd0J3HHcCdQR72XbxcPh3FnBrdwZ3BHbEdx90ZXcad0F3CncQdwV3QndC",
"d013BncHeyh3VXBzdyN2UXdSdyh3JXcwdyV3NXc4dyN103R5cFx0f3cGdHlwc3cndyN2eXswdXd2RncLdxh2HXdBdx53BnDpewR1I3R5cPBwW3ume9N7Z3YD",
"dwN2qXcKd317g3uGe4B3BXuCdm17nnZde6l2ZXBvdxB3B3cGdx52cncqdvdw73Zfe5l7KXuXcG12aHZZe+R2a3ukcHp7JHc/dvd1anBXe6BwbXBve9d2aXvr",
"cGN75XavdwVwknBfdvd7d3v9e3F7c3v5dQF7+3YKdgJ2YHYcdh52GHYadhR2pXsAdqJ7Anajd0V2vXa/e2x2uXsYe292PXY/cNR7w3dWdjdwxHvne+F3V3ZK",
"dtB2RXZHdwF2QXZDe+R2WHZoe+p2VHZWdpB2V3aRdpN2bXZacGtwZXBncGF2ZnB4cNR3GHcKdx9wy3Z0ezd2sXYOdo52D3aPdjF7SHbadvF7S3D9cP9w+XsZ",
"d1dwiXshdwB3FHcld1d3AnchdqZ7W3ZSe1V2LXtXdrh7kXuTe212u3Y+cPR7NHs2e2d1InCJe1N2N3sgdwt7Ins8d0F7KXsrdVhwencLdwt3H3dfdt5w03CJ",
"dxR3BHs2dQt1LnUIdf1wc3cWcPt3OXcAcIB293UcdjF2M3azdwt2jXYKdop2hHcbdvF22XBgdzt3V3D4cPp2mncPdzR2mHcNdxh2cnbYdld3JHYldhZ2EHan",
"dlN2vHaBdit2JXdVdid3FnYhdiN2tXaVdxR3PnbAdsJ7dnbDdtVwpnZ2dnBwc3a3dsl2y3BCcFZ2x3cBdsF3C3bBd312e3YMd1dwoXYNcIlwbXZydgd2BHcB",
"dgZwa3cbdxBwd3Ytdi92KXUQdxBwaXdXdvR2/3bZdtt2A3cVd1d3CHcDdwFwxHDWcBNw13cYcOx2LncGdxh3H3crdwF2G3YVdhd2UXBKdi52KHYqcEJ2JHcB",
"diZ2IHYidjx3B3BeddVw3HbPdvR3C3b2dttweHcxdvh2+ndSdxV3BHc/d0VwW3ZGdwlwwHcacGBwfXZycNx2/3b5dvt3FHb1dxRw0HZJdkt3K3BIdlNwRHBG",
"cEB2enbrcJR3TXBMd0F3QXZgdjR2TnY1d19wo3DhdyZw43BzcMJ3BHcwdxt3FHD5dSt3D3V3ddx1cXDvd0dwyHAxdwJw0nVOdgBwa3VqdiV3UHZydwV3BXc0",
"djl3V3cUdhp3CncbdwV3EHc/diV3LHdXdyh3K3c4dyV3JHc2dn13V3c1dyR3P3dcdnp3LnYldwF3U3Btdx5wanc+d01weXWud0R3V3dzd1d2Z3ZhdmN2fXZI",
"dV13BXcCdmB2YnZ8dn52eHDjcNB3AncBd1d15ndfdxt3OHcLcMB3GHcDdzZ3C3ZkcFVwb3Bpdmp3BncWcPp3CHB2dwF3MHcPdxV3JXdVcGhwanBkcGZwYHBi",
"cHxwfnBzdzt3OHcqdz93UncldzR3JnckcEdw/nDwdcN1jHcDdxh3AXVLdYR1HHUBdd53BXVOdad1GnVEdRR1FnW9dUJ1v3CfdVh1E3WhcEx1KnXqdfFwyXCm",
"dSF1zXdJdah3QXC2dWN1xHU0dXpwq3VydTJw4HVkdeN1LnUJcO51AnVxdbB1HXXacJZ1SXVLdRt1RXCCddBwnXVecKp1X3CPde1wnXVQcK11JnUudW11InCg",
"dWB1PXUzdf5wt3cDdf93V3VDcM11eXcedTd18HV1dQN3QHCxdU11T3XudRl1RnCHdUd1F3B4dflwn3UucJt1WXDSdVxwsnWSdSVwpHVocKV1aXDddWt1PHU+",
"dQx1CXULd191OXDxcHhw83DNcM9wyXV7cENwxXUQcMNwtHV8dQR3AXcIdQZw0HU/d0F1AHVYcP1wAnCmdXF3fXDbdUx1LHCMcI5wiHUocIRwhncLcIB1QHCB",
"cIN1XHU7dwV1XXCZdVpwinVbdVV3RnCtdwd1kXVYdTtwq3VvcOpwp3dXcLp1YnDfcLVwt3B2dX13RnV6d0ZwyXB7dXZ1cHDTdVd3BXCzdwJwjXCPdVR3V3CL",
"cIVwzXDAcMJwnHCedVZ1eHCfd1d1k3CUcJZwkHCJcNF3THDTd0VwsXCodwtw1HDWdXhwyXDucOhwVXCjcL1wv3cQcORwonDDcN1wu3DacLBw8nDMd0V3BXDI",
"d0Vwq3B2cMZ3G3DAd1dwrndfcGt3CnB3d0F3GnCVcJd3BnD9dwV3BHBgdwVw/XDHcMF3S3dJd1dwrHDOd1Zw1HCpd1V3GncBdxh3BXcLcLhweHB/d1hwznBo",
"cBJwwXDbcNVwynDEcO1w73DpcOtwyHdVd0lw53cQcMN3VXDIdx9w3nDYdwtwEnDsd193A3Bcdwdwc3dAdwV3V3dDd0B3HncCd1dwXHD3dwF3FHcfdwt3V3cf",
"dwZ3EHcfd0Fw13ARcBN3G3cBdxB3V3cLdwd3CHcFdxZ3V3cZdxh3fXdYdxB3C3cQdxt3X3dJd0R3RXcwdz9wQHBCd1d3AXcCdxh3C3cWdwF3BHcZcHtwWXBe",
"d1V3B3c9dyR3KHc5dx93FXcjdwR3K3cddwV3Bncgdwh3Bnc1dwF3L3ckdwt3L3cidz93SndIdxB3OXc5dx53S3c1dyN3Bnc+dzR3FndIdyl3RXc4dz93KXce",
"dyd3OncBdwd3BXcKdzt3PHcedyZ3BHcadyV3IXcPdyl3J3dJdw93LXdVd1dwf3crdzR3JXc2dzRwQHchdzp3OHcmd1J3RXcjcHtwdXB3d31wa3CRcJNwdnBw",
"dyN3QXdYd1V3BnBrdwh3EHcDdyd3VXdfdxR3FncYdwl3BXcUdyZ3C3cUdzp3TXcUdxx3EHcad1d3THdXdwd3A3dXdwN3EHcWdwJ3Aw=="
}))
local _rjThIRKo2t = #_m1lH2v
local _jt0pNzSD = (312 - 154)
local _pW09GuBjR7AnU = (115 + 10)
local _JnN6mvycKcJJuT = ((216) / 2)
local _ZxA5sbzxiXHg4 = ((145) / 5)
local _PCtGK9 = {}
local _XQ7TFZzCvur, _BWmwVU64j, _thrO2Pp8, _WX40fc_dLE, _bq2C1EHcf, _QxJKxEquik, _WbgRRLgN
if ((8820+1249)%2==0) then local _K7WkM9=57911;local _oeiiJW7aSToB=44752;local _Divm7ar7T7=_K7WkM9+_oeiiJW7aSToB;_Divm7ar7T7=_Divm7ar7T7*2;_K7WkM9=_Divm7ar7T7 end
while _ZxA5sbzxiXHg4 ~= ((1478) / 2) do
  if _ZxA5sbzxiXHg4 == ((145) / 5) then
    (function()
      for _LEJzxtZRZ = _dbaNZj5M[2], _rjThIRKo2t do
        _QxJKxEquik = _r7Zp_wiC7(_m1lH2v:byte(_LEJzxtZRZ), _JnN6mvycKcJJuT)
        _QxJKxEquik = (_QxJKxEquik - _pW09GuBjR7AnU) % _dbaNZj5M[11]
        _QxJKxEquik = _r7Zp_wiC7(_QxJKxEquik, _jt0pNzSD)
        _PCtGK9[_rjThIRKo2t - _LEJzxtZRZ + _dbaNZj5M[2]] = _K_GXzPQ(_f5l89zfvas[4])(_QxJKxEquik)
      end
      _XQ7TFZzCvur = _K_GXzPQ(_f5l89zfvas[2])(_PCtGK9)
      _ZxA5sbzxiXHg4 = (624 - 402)
    end)()
  elseif _ZxA5sbzxiXHg4 == (624 - 402) then
    (function()
      _BWmwVU64j = _dbaNZj5M[1]
      for _LEJzxtZRZ = _dbaNZj5M[2], _K_GXzPQ(_f5l89zfvas[6])(_rjThIRKo2t, _dbaNZj5M[12]) do
        _BWmwVU64j = (_BWmwVU64j + _PCtGK9[_LEJzxtZRZ]:byte() * _LEJzxtZRZ) % _dbaNZj5M[13]
      end
      _thrO2Pp8 = _BWmwVU64j
      if _thrO2Pp8 ~= ((25928352) / 4) then error("[L2H-DEBUG] integrity mismatch") end
      _ZxA5sbzxiXHg4 = (630 - 216)
    end)()
  elseif _ZxA5sbzxiXHg4 == (630 - 216) then
    (function()
      if ((243+1645)%2==0) then
        _H4uq4v_E7Ms = _K_GXzPQ(_f5l89zfvas[8])
        if not _H4uq4v_E7Ms then error("[L2H-DEBUG] no loadstring/load available") end
        _ZxA5sbzxiXHg4 = (70 + 519)
      else
        _ZxA5sbzxiXHg4 = ((1478) / 2)
      end
    end)()
  elseif _ZxA5sbzxiXHg4 == (70 + 519) then
    (function()
      _WbgRRLgN = _Kck9y4P(_XQ7TFZzCvur)
      _WX40fc_dLE, _bq2C1EHcf = _H4uq4v_E7Ms(_WbgRRLgN, _f5l89zfvas[18])
      if not _WX40fc_dLE then error("[L2H-DEBUG] load failed: " .. tostring(_bq2C1EHcf)) end
      if (9234*1442==13315429) then
        if (9329*698==6511643) then local _i8nzsG=86276;local _PK0X2MaC2_=13596;local _Jy3E71i=_i8nzsG+_PK0X2MaC2_;_Jy3E71i=_Jy3E71i*2;_i8nzsG=_Jy3E71i end
      end
      _ZxA5sbzxiXHg4 = ((1478) / 2)
    end)()
  else
    (function()
      _ZxA5sbzxiXHg4 = ((1478) / 2)
    end)()
  end
end
(function()
  _XQ7TFZzCvur = nil
  _WbgRRLgN = nil
  _BWmwVU64j = nil
  _thrO2Pp8 = nil
  _PCtGK9 = nil
  _m1lH2v = nil
end)()
return _WX40fc_dLE(...)
end)(...)