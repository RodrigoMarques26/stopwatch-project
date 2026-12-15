-- Libraries used in this module

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity Valores_Display is

    port
    (
        digito_bcd : in std_logic_vector(3 downto 0);

        d7seg : out std_logic_vector(8 downto 0)
    );

end Valores_Display;


architecture behaviorOfTest of Valores_Display is

begin

    -- Convert the BCD input into the corresponding seven-segment pattern
    -- The decimal point remains off and the colon remains on

    with digito_bcd select

        d7seg <=

            "001111111" when "0000", -- Number 0

            "000001101" when "0001", -- Number 1

            "010110111" when "0010", -- Number 2

            "010011111" when "0011", -- Number 3

            "011001101" when "0100", -- Number 4

            "011011011" when "0101", -- Number 5

            "011111011" when "0110", -- Number 6

            "000001111" when "0111", -- Number 7

            "011111111" when "1000", -- Number 8

            "011011111" when "1001", -- Number 9

            "000000000" when others; -- Invalid input: turn all display outputs off


end behaviorOfTest;