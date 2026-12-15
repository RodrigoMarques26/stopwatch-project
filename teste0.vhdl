-- MAIN MODULE

-- Libraries used in the project

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity teste0 is

    port
    (
        -- PHYSICAL INPUTS
        -- No modifications are required in this section.

        -- DE0-Nano board
        -- Input ports

        CLOCK_50 : in std_logic; -- 50 MHz clock oscillator

        KEY : in std_logic_vector(1 downto 0); -- Pushbuttons on the DE0-Nano board


        -- Output ports

        LED : out std_logic_vector(7 downto 0); -- LEDs on the DE0-Nano board


        -- UFPE/DES expansion board
        -- Input ports

        ehkey : in std_logic_vector(9 downto 0); -- Bits 0-7: switches; bits 8-9: pushbuttons


        -- Output ports

        dig7seg : out std_logic_vector(1 downto 0); -- Selects the active display

        d7seg : out std_logic_vector(8 downto 0) -- Seven-segment signals for the selected display

    );

end teste0;


architecture behaviorOfTest of teste0 is

    -- Signals connected to the debounced pushbutton outputs

    signal BS, BM: std_logic;


    -- "seg" provides the one-second time base, while "varr" controls display scanning

    signal seg, varr: std_logic;


    -- Signals storing the four stopwatch digits in BCD format

    signal dezena_minuto : std_logic_vector(3 downto 0);

    signal unidade_minuto : std_logic_vector(3 downto 0);

    signal dezena_segundo : std_logic_vector(3 downto 0);

    signal unidade_segundo : std_logic_vector(3 downto 0);


    -- Signal carrying the BCD digit selected by the multiplexer

    signal digito_selecionado : std_logic_vector(3 downto 0);


begin

    -- PUSHBUTTON DEBOUNCE FILTERS

    filtro_segundos: entity work.debounce

        port map(button => ehkey(8), clk => CLOCK_50, result => BS);


    filtro_minutos: entity work.debounce

        port map(button => ehkey(9), clk => CLOCK_50, result => BM);



    -- ONE-SECOND TIME BASE

    segundo: entity work.cont_1seg

        port map(clk => CLOCK_50, frequencia => 1, pulso => seg);



    -- DISPLAY SCANNING TIME BASE (400 Hz)

    varredura: entity work.cont_1seg

        port map(clk => CLOCK_50, frequencia => 400, pulso => varr);



    -- MAIN STOPWATCH COUNTER

    cronometro: entity work.contador

        port map
        (
            clock_50 => CLOCK_50,

            pulso_1seg => seg,

            modo_ajuste => ehkey(7),

            botao_segundo => BS,

            botao_minuto => BM,

            dezena_minuto => dezena_minuto,

            unidade_minuto => unidade_minuto,

            dezena_segundo => dezena_segundo,

            unidade_segundo => unidade_segundo
        );



    -- MULTIPLEXING OF THE FOUR DISPLAYS

    multiplexador: entity work.Multiplexador

        port map
        (
            varredura => varr,

            dezena_minuto => dezena_minuto,

            dezena_segundo => dezena_segundo,

            unidade_minuto => unidade_minuto,

            unidade_segundo => unidade_segundo,

            dig7seg => dig7seg,

            digito_bcd => digito_selecionado
        );



    -- CONVERSION FROM BCD TO SEVEN-SEGMENT DISPLAY SIGNALS

    conversor: entity work.Valores_Display

        port map
        (
            digito_bcd => digito_selecionado,

            d7seg => d7seg
        );


end behaviorOfTest;