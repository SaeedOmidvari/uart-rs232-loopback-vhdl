library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RS232_Top is
    Port (
        Clock : in  STD_LOGIC;
        Rx    : in  STD_LOGIC;
        Tx    : out STD_LOGIC;
        LED0  : out STD_LOGIC
    );
end RS232_Top;

architecture Behavioral of RS232_Top is

    signal Rx_Valid           : std_logic := '0';
    signal Send_Comm          : std_logic := '0';
    signal Rx_Data            : unsigned(7 downto 0)  := (others => '0');
    signal Tx_Data_In         : unsigned(7 downto 0)  := (others => '0');
    signal LED_Delay_Counter  : unsigned(25 downto 0) := (others => '0');
    signal Tx_Busy            : std_logic := '0';

begin

    Inst_RS_232_Tx: entity work.RS_232_Tx
        port map (
            Clock      => Clock,
            Data_In    => Tx_Data_In,
            Send       => Send_Comm,
            Busy       => Tx_Busy,
            Serial_Out => Tx
        );

    Inst_RS_232_Rx: entity work.RS_232_Rx
        port map (
            Clock     => Clock,
            Data_Out  => Rx_Data,
            Valid     => Rx_Valid,
            Serial_In => Rx
        );

    -- Simple heartbeat LED (just to prove clock is running)
    LED0 <= LED_Delay_Counter(25);

    process(Clock)
    begin
        if rising_edge(Clock) then
            LED_Delay_Counter <= LED_Delay_Counter + 1;

            -- default: no send
            Send_Comm <= '0';

            -- loopback on valid RX, only if TX is idle
            if (Rx_Valid = '1') and (Tx_Busy = '0') then
                Tx_Data_In <= Rx_Data;
                Send_Comm  <= '1';
            end if;
        end if;
    end process;

end Behavioral;
