library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity contador is
    port
    (
        -- Input ports
        clock_50 : in std_logic;
        pulso_1seg : in std_logic;

        modo_ajuste : in std_logic;

        botao_segundo : in std_logic;
        botao_minuto : in std_logic;

        -- Output ports: stopwatch digits in BCD format
        dezena_minuto : out std_logic_vector(3 downto 0);
        unidade_minuto : out std_logic_vector(3 downto 0);

        dezena_segundo : out std_logic_vector(3 downto 0);
        unidade_segundo : out std_logic_vector(3 downto 0)
    );

end contador;


architecture comportamento of contador is

    -- Internal signals used to store each stopwatch digit
    signal MD : integer := 0;
    signal MU : integer := 0;
    signal SD : integer := 0;
    signal SU : integer := 0;

    -- Previous states used to detect signal transitions
    signal pulso_anterior : std_logic := '0';
    signal BS_anterior : std_logic := '0';
    signal BM_anterior : std_logic := '0';

begin

    process(clock_50)

    begin

        if rising_edge(clock_50) then

            -- Increment seconds manually or automatically
            -- Manual mode: detect a new press of the seconds button
            -- Automatic mode: detect the falling edge of the 1-second pulse

            if ((modo_ajuste = '1') and (botao_segundo = '1') and (BS_anterior = '0'))

                or

                ((modo_ajuste = '0') and (pulso_1seg = '0') and (pulso_anterior = '1')) then


                -- Seconds units digit

                if SU < 9 then

                    SU <= SU + 1;

                else

                    SU <= 0;


                    -- Seconds tens digit

                    if SD < 5 then

                        SD <= SD + 1;

                    else

                        SD <= 0;


                        -- Minutes units digit

                        if MU < 9 then

                            MU <= MU + 1;

                        else

                            MU <= 0;


                            -- Minutes tens digit

                            if MD < 5 then

                                MD <= MD + 1;

                            else

                                MD <= 0;

                            end if;

                        end if;

                    end if;

                end if;


            -- Manually increment minutes when adjustment mode is enabled
            elsif (modo_ajuste = '1') and
                  (botao_minuto = '1') and
                  (BM_anterior = '0') then


                -- Minutes units digit

                if MU < 9 then

                    MU <= MU + 1;

                else

                    MU <= 0;


                    -- Minutes tens digit

                    if MD < 5 then

                        MD <= MD + 1;

                    else

                        MD <= 0;

                    end if;

                end if;

            end if;


            -- Update previous states for the next clock cycle

            pulso_anterior <= pulso_1seg;

            BS_anterior <= botao_segundo;

            BM_anterior <= botao_minuto;

        end if;

    end process;


    -- Convert integer values into 4-bit BCD-compatible vectors

    dezena_minuto <= std_logic_vector(to_unsigned(MD,4));

    unidade_minuto <= std_logic_vector(to_unsigned(MU,4));

    dezena_segundo <= std_logic_vector(to_unsigned(SD,4));

    unidade_segundo <= std_logic_vector(to_unsigned(SU,4));


end comportamento;