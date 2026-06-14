library verilog;
use verilog.vl_types.all;
entity logic_forms is
    port(
        x1              : in     vl_logic;
        x2              : in     vl_logic;
        x3              : in     vl_logic;
        f_mdnf          : out    vl_logic;
        f_mknf          : out    vl_logic
    );
end logic_forms;
