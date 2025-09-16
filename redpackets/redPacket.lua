local _M = {}
local min_value = 0.1

function _M.generate_red_packets_ret(num, value)
    local list = {}
    local calc_num = num
    local calc_value = value
    -- 随机红包
    for i = 1, num - 1 do
        -- 确保剩余金额足够给剩下的人每人至少0.1元
        local calc_max_value = calc_value - (min_value * (calc_num - 1))
        local rand_value = math.random(math.floor(min_value * 100), math.floor(calc_max_value * 100)) / 100
        list[#list + 1] = rand_value
        calc_num = calc_num - 1
        calc_value = calc_value - rand_value
    end

    -- 最后一个红包
    list[#list + 1] = calc_value
    return list
end

function _M.run_generate_red_packests(num, value)
    if num <= 0 then
        print("人数最少要有一个!")
        return
    end

    if value < min_value then
        print("金额不足!")
        return
    end

    local ret = _M.generate_red_packets_ret(num, value)
    local total_value = 0
    for i, v in ipairs(ret) do
        print("i:", i, "money:", v)
        total_value = total_value + v
    end

    print("分配的红包总金额为:", total_value)
end

-- test 
local person_num = 10
local money_value = 20
_M.run_generate_red_packests(person_num, money_value)
