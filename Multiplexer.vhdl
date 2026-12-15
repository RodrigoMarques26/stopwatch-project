-- Libraries used in this module

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity Multiplexador is

    port
    (
        varredura : in std_logic;

        dezena_minuto : in std_logic_vector(3 downto 0);
        dezena_segundo : in std_logic_vector(3 downto 0);

        unidade_minuto : in std_logic_vector(3 downto 0);
        unidade_segundo : in std_logic_vector(3 downto 0);

        dig7seg : out std_logic_vector(1 downto 0);

        digito_bcd : out std_logic_vector(3 downto 0)

    );

end Multiplexador;


architecture behaviorOfTest of Multiplexador is

    -- Signal responsible for selecting one of the four displays

    signal seletor : std_logic_vector(1 downto 0) := "00";


begin

    -- Display selection counter
    -- Advance to the next display on each falling edge of the scan signal

    process(varredura)

    begin

        if falling_edge(varredura) then

            case seletor is

                when "00" => seletor <= "01";

                when "01" => seletor <= "10";

                when "10" => seletor <= "11";

                when "11" => seletor <= "00";

                when others => seletor <= "00";

            end case;

        end if;

    end process;


    -- Output indicating which physical display is currently selected

    dig7seg <= seletor;


    -- Select the BCD digit corresponding to the active display

    with seletor select

        digito_bcd <=

            dezena_minuto when "00",

            dezena_segundo when "01",

            unidade_minuto when "10",

            unidade_segundo when "11",

            "0000" when others;


end behaviorOfTest;