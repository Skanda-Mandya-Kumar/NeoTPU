library ieee;
use ieee.std_logic_1164.all;
entity neotpu_external is
 generic (BASE : std_logic_vector(31 downto 0) := x"F0000000"; N : integer := 4);
 port (clk_i,rstn_i : in std_logic;
 wb_adr_i,wb_dat_i : in std_logic_vector(31 downto 0);
 wb_sel_i : in std_logic_vector(3 downto 0);
 wb_cyc_i,wb_stb_i,wb_we_i : in std_logic;
 wb_dat_o : out std_logic_vector(31 downto 0);
 wb_ack_o,wb_err_o : out std_logic);
end;
architecture rtl of neotpu_external is
 component neotpu_bridge is
 generic (BASE : std_logic_vector(31 downto 0); N : integer);
 port(clk,rst : in std_logic; addr,wdata : in std_logic_vector(31 downto 0);
 sel : in std_logic_vector(3 downto 0); cyc,stb,we : in std_logic;
 rdata : out std_logic_vector(31 downto 0); ack,err : out std_logic);
 end component;
 signal reset_pipe : std_logic_vector(1 downto 0);
begin
 process(clk_i,rstn_i) begin
 if rstn_i='0' then reset_pipe <= "11";
 elsif rising_edge(clk_i) then reset_pipe <= reset_pipe(0)&'0'; end if;
 end process;
 u: neotpu_bridge generic map(BASE=>BASE,N=>N)
 port map(clk=>clk_i,rst=>reset_pipe(1),addr=>wb_adr_i,wdata=>wb_dat_i,
 sel=>wb_sel_i,cyc=>wb_cyc_i,stb=>wb_stb_i,we=>wb_we_i,rdata=>wb_dat_o,ack=>wb_ack_o,err=>wb_err_o);
end;
