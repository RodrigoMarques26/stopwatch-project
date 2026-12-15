library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity cont_1seg is
    Port (
        clk : in std_logic;             -- Input clock
        frequencia : in integer;        -- Desired output frequency
        pulso : out std_logic           -- Generated output pulse
    );
end cont_1seg;

architecture Behavioral of cont_1seg is

signal auxiliar: std_logic;

begin

    -- Clock divider based on the board's 50 MHz clock
    process(clk)

    variable count: integer range 0 to 25000000;

    begin

        if rising_edge(clk) then

            count := count + 1;

            -- Toggle the output signal when the target count is reached
            if count = (25000000/frequencia) then

                count := 0;
                auxiliar <= not auxiliar;

            end if;

        end if;

    end process;

    -- Connect the internal signal to the output port
    pulso <= auxiliar;

end Behavioral;