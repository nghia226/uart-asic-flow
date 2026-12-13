module uart_top (clk,
    rst_n,
    rx,
    rx_valid,
    tx,
    tx_ready,
    tx_valid,
    rx_byte_count,
    rx_data,
    rx_errors,
    tx_data);
 input clk;
 input rst_n;
 input rx;
 output rx_valid;
 output tx;
 output tx_ready;
 input tx_valid;
 output [7:0] rx_byte_count;
 output [7:0] rx_data;
 output [3:0] rx_errors;
 input [7:0] tx_data;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire _138_;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_0__leaf_clk;
 wire _141_;
 wire _142_;
 wire net48;
 wire net46;
 wire _145_;
 wire clknet_0_clk;
 wire _147_;
 wire _148_;
 wire net45;
 wire net50;
 wire net47;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire net49;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _164_;
 wire _166_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _177_;
 wire _178_;
 wire _180_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire _210_;
 wire _211_;
 wire _212_;
 wire _213_;
 wire _214_;
 wire _215_;
 wire _216_;
 wire _217_;
 wire _218_;
 wire _219_;
 wire _220_;
 wire _221_;
 wire _222_;
 wire _223_;
 wire _224_;
 wire _225_;
 wire _226_;
 wire _227_;
 wire _228_;
 wire _229_;
 wire _230_;
 wire _231_;
 wire _232_;
 wire _233_;
 wire _234_;
 wire _236_;
 wire _237_;
 wire _238_;
 wire _239_;
 wire _240_;
 wire _241_;
 wire _242_;
 wire _243_;
 wire _244_;
 wire _245_;
 wire _246_;
 wire _247_;
 wire _248_;
 wire _250_;
 wire _251_;
 wire _252_;
 wire _253_;
 wire _256_;
 wire _257_;
 wire _258_;
 wire _259_;
 wire _260_;
 wire _261_;
 wire _262_;
 wire _263_;
 wire _264_;
 wire _265_;
 wire _266_;
 wire _270_;
 wire _272_;
 wire _273_;
 wire _274_;
 wire _277_;
 wire _278_;
 wire _279_;
 wire _280_;
 wire _281_;
 wire _284_;
 wire _285_;
 wire _286_;
 wire _287_;
 wire _288_;
 wire _289_;
 wire _290_;
 wire _291_;
 wire _292_;
 wire _293_;
 wire _294_;
 wire _295_;
 wire _296_;
 wire _297_;
 wire _298_;
 wire _299_;
 wire _300_;
 wire _303_;
 wire _304_;
 wire _306_;
 wire _307_;
 wire _309_;
 wire _310_;
 wire _311_;
 wire _312_;
 wire _313_;
 wire _314_;
 wire _315_;
 wire _317_;
 wire _318_;
 wire _319_;
 wire _320_;
 wire _321_;
 wire _322_;
 wire _323_;
 wire _324_;
 wire _325_;
 wire _326_;
 wire _328_;
 wire _329_;
 wire _330_;
 wire _331_;
 wire _332_;
 wire _333_;
 wire _334_;
 wire _335_;
 wire _336_;
 wire _337_;
 wire _338_;
 wire _339_;
 wire _340_;
 wire _341_;
 wire _342_;
 wire _343_;
 wire _344_;
 wire _345_;
 wire _346_;
 wire _347_;
 wire _348_;
 wire _349_;
 wire _350_;
 wire _351_;
 wire _352_;
 wire _353_;
 wire _354_;
 wire _355_;
 wire _356_;
 wire _357_;
 wire _358_;
 wire _359_;
 wire _360_;
 wire _361_;
 wire _362_;
 wire _363_;
 wire _364_;
 wire _365_;
 wire _366_;
 wire _367_;
 wire _368_;
 wire _369_;
 wire _370_;
 wire _371_;
 wire _372_;
 wire _373_;
 wire _374_;
 wire _375_;
 wire _376_;
 wire _377_;
 wire _378_;
 wire _379_;
 wire _380_;
 wire _381_;
 wire _382_;
 wire _383_;
 wire _384_;
 wire _385_;
 wire _386_;
 wire _387_;
 wire _388_;
 wire _390_;
 wire _392_;
 wire _394_;
 wire _395_;
 wire _396_;
 wire _397_;
 wire _398_;
 wire _399_;
 wire _400_;
 wire _401_;
 wire _402_;
 wire _403_;
 wire _404_;
 wire _405_;
 wire _406_;
 wire _407_;
 wire _408_;
 wire _409_;
 wire _410_;
 wire _411_;
 wire _412_;
 wire _413_;
 wire _414_;
 wire _415_;
 wire _416_;
 wire _417_;
 wire _418_;
 wire _419_;
 wire _420_;
 wire _421_;
 wire _422_;
 wire _423_;
 wire _424_;
 wire _425_;
 wire _426_;
 wire _427_;
 wire _428_;
 wire _429_;
 wire _430_;
 wire _431_;
 wire _432_;
 wire _433_;
 wire _434_;
 wire _435_;
 wire _436_;
 wire _437_;
 wire _438_;
 wire _439_;
 wire _440_;
 wire _441_;
 wire _442_;
 wire _443_;
 wire _444_;
 wire _445_;
 wire _446_;
 wire _447_;
 wire _448_;
 wire _449_;
 wire _450_;
 wire _451_;
 wire _452_;
 wire _453_;
 wire _454_;
 wire _455_;
 wire _456_;
 wire _457_;
 wire _458_;
 wire _459_;
 wire _460_;
 wire _461_;
 wire _462_;
 wire _463_;
 wire _464_;
 wire _465_;
 wire _466_;
 wire _467_;
 wire _468_;
 wire _469_;
 wire _470_;
 wire _471_;
 wire _472_;
 wire _473_;
 wire _474_;
 wire _475_;
 wire _476_;
 wire _477_;
 wire _478_;
 wire _479_;
 wire _480_;
 wire _481_;
 wire _482_;
 wire _483_;
 wire _484_;
 wire _485_;
 wire _486_;
 wire _487_;
 wire _488_;
 wire _489_;
 wire _490_;
 wire _491_;
 wire _492_;
 wire _493_;
 wire _494_;
 wire _495_;
 wire _496_;
 wire _497_;
 wire _498_;
 wire _499_;
 wire _500_;
 wire _501_;
 wire _502_;
 wire _503_;
 wire _504_;
 wire _505_;
 wire _506_;
 wire _507_;
 wire _508_;
 wire _509_;
 wire _510_;
 wire _511_;
 wire _512_;
 wire _513_;
 wire _514_;
 wire _515_;
 wire _516_;
 wire clknet_3_4__leaf_clk;
 wire net2;
 wire net3;
 wire \rx_bit[0] ;
 wire \rx_bit[1] ;
 wire \rx_bit[2] ;
 wire \rx_bit[3] ;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire \rx_cnt[0] ;
 wire \rx_cnt[10] ;
 wire \rx_cnt[11] ;
 wire \rx_cnt[12] ;
 wire \rx_cnt[13] ;
 wire \rx_cnt[14] ;
 wire \rx_cnt[15] ;
 wire \rx_cnt[1] ;
 wire \rx_cnt[2] ;
 wire \rx_cnt[3] ;
 wire \rx_cnt[4] ;
 wire \rx_cnt[5] ;
 wire \rx_cnt[6] ;
 wire \rx_cnt[7] ;
 wire \rx_cnt[8] ;
 wire \rx_cnt[9] ;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire \rx_shift[0] ;
 wire \rx_shift[1] ;
 wire \rx_shift[2] ;
 wire \rx_shift[3] ;
 wire \rx_shift[4] ;
 wire \rx_shift[5] ;
 wire \rx_shift[6] ;
 wire \rx_shift[7] ;
 wire \rx_state[0] ;
 wire \rx_state[1] ;
 wire \rx_state[2] ;
 wire \rx_state[3] ;
 wire rx_sync;
 wire rx_sync_d;
 wire net31;
 wire net32;
 wire \tx_bits_left[0] ;
 wire \tx_bits_left[1] ;
 wire \tx_bits_left[2] ;
 wire \tx_bits_left[3] ;
 wire \tx_bits_left[4] ;
 wire \tx_cnt[0] ;
 wire \tx_cnt[10] ;
 wire \tx_cnt[11] ;
 wire \tx_cnt[12] ;
 wire \tx_cnt[13] ;
 wire \tx_cnt[14] ;
 wire \tx_cnt[15] ;
 wire \tx_cnt[1] ;
 wire \tx_cnt[2] ;
 wire \tx_cnt[3] ;
 wire \tx_cnt[4] ;
 wire \tx_cnt[5] ;
 wire \tx_cnt[6] ;
 wire \tx_cnt[7] ;
 wire \tx_cnt[8] ;
 wire \tx_cnt[9] ;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire \tx_frame[0] ;
 wire \tx_frame[1] ;
 wire \tx_frame[2] ;
 wire \tx_frame[3] ;
 wire \tx_frame[4] ;
 wire \tx_frame[5] ;
 wire \tx_frame[6] ;
 wire \tx_frame[7] ;
 wire \tx_frame[8] ;
 wire \tx_frame[9] ;
 wire net33;
 wire \tx_state[1] ;
 wire net12;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;

 INV_X1 _520_ (.A(_022_),
    .ZN(_138_));
 OR2_X1 _523_ (.A1(\rx_state[2] ),
    .A2(\rx_state[1] ),
    .ZN(_141_));
 NOR2_X1 _524_ (.A1(\rx_state[3] ),
    .A2(_141_),
    .ZN(_142_));
 OR4_X4 _527_ (.A1(\rx_cnt[7] ),
    .A2(\rx_cnt[5] ),
    .A3(\rx_cnt[14] ),
    .A4(\rx_cnt[3] ),
    .ZN(_145_));
 OR2_X1 _529_ (.A1(\rx_cnt[11] ),
    .A2(\rx_cnt[10] ),
    .ZN(_147_));
 NOR4_X4 _530_ (.A1(\rx_cnt[9] ),
    .A2(\rx_cnt[15] ),
    .A3(_145_),
    .A4(_147_),
    .ZN(_148_));
 NOR2_X1 _534_ (.A1(\rx_cnt[6] ),
    .A2(\rx_cnt[2] ),
    .ZN(_152_));
 NOR4_X1 _535_ (.A1(\rx_cnt[12] ),
    .A2(\rx_cnt[13] ),
    .A3(\rx_cnt[8] ),
    .A4(\rx_cnt[4] ),
    .ZN(_153_));
 AND3_X1 _536_ (.A1(_066_),
    .A2(_152_),
    .A3(_153_),
    .ZN(_154_));
 AOI21_X1 _537_ (.A(_142_),
    .B1(_148_),
    .B2(_154_),
    .ZN(_155_));
 NAND3_X1 _538_ (.A1(_021_),
    .A2(_138_),
    .A3(_155_),
    .ZN(_156_));
 INV_X1 _539_ (.A(\rx_cnt[13] ),
    .ZN(_157_));
 AND2_X1 _541_ (.A1(_020_),
    .A2(_019_),
    .ZN(_159_));
 AOI221_X1 _542_ (.A(\rx_cnt[12] ),
    .B1(_020_),
    .B2(\rx_cnt[11] ),
    .C1(\rx_cnt[10] ),
    .C2(_159_),
    .ZN(_160_));
 NAND4_X1 _543_ (.A1(_157_),
    .A2(_022_),
    .A3(_155_),
    .A4(_160_),
    .ZN(_161_));
 AOI21_X1 _546_ (.A(\rx_cnt[9] ),
    .B1(_031_),
    .B2(\rx_cnt[8] ),
    .ZN(_164_));
 NAND2_X1 _548_ (.A1(_031_),
    .A2(_030_),
    .ZN(_166_));
 AOI21_X1 _550_ (.A(\rx_cnt[7] ),
    .B1(_029_),
    .B2(\rx_cnt[6] ),
    .ZN(_168_));
 OAI21_X1 _551_ (.A(_164_),
    .B1(_166_),
    .B2(_168_),
    .ZN(_169_));
 AND3_X1 _552_ (.A1(_018_),
    .A2(_159_),
    .A3(_169_),
    .ZN(_170_));
 AND3_X1 _554_ (.A1(_031_),
    .A2(_030_),
    .A3(_029_),
    .ZN(_172_));
 AND4_X1 _555_ (.A1(_018_),
    .A2(_028_),
    .A3(_159_),
    .A4(_172_),
    .ZN(_173_));
 AOI21_X1 _556_ (.A(\rx_cnt[5] ),
    .B1(_027_),
    .B2(\rx_cnt[4] ),
    .ZN(_174_));
 OR2_X1 _557_ (.A1(\rx_cnt[3] ),
    .A2(\rx_cnt[2] ),
    .ZN(_175_));
 INV_X1 _559_ (.A(_066_),
    .ZN(_177_));
 AOI21_X1 _560_ (.A(_175_),
    .B1(_024_),
    .B2(_177_),
    .ZN(_178_));
 AND2_X1 _562_ (.A1(_027_),
    .A2(_026_),
    .ZN(_180_));
 OAI21_X1 _564_ (.A(_180_),
    .B1(\rx_cnt[3] ),
    .B2(_025_),
    .ZN(_182_));
 OAI21_X1 _565_ (.A(_174_),
    .B1(_178_),
    .B2(_182_),
    .ZN(_183_));
 AOI21_X1 _566_ (.A(_170_),
    .B1(_173_),
    .B2(_183_),
    .ZN(_184_));
 MUX2_X1 _567_ (.A(_156_),
    .B(_161_),
    .S(_184_),
    .Z(_185_));
 INV_X1 _568_ (.A(_021_),
    .ZN(_186_));
 OR2_X1 _569_ (.A1(\rx_cnt[6] ),
    .A2(\rx_cnt[2] ),
    .ZN(_187_));
 OR4_X4 _570_ (.A1(\rx_cnt[9] ),
    .A2(\rx_cnt[15] ),
    .A3(_145_),
    .A4(_147_),
    .ZN(_188_));
 NAND2_X1 _571_ (.A1(_066_),
    .A2(_153_),
    .ZN(_189_));
 OAI33_X1 _572_ (.A1(\rx_state[2] ),
    .A2(\rx_state[1] ),
    .A3(\rx_state[3] ),
    .B1(_187_),
    .B2(_188_),
    .B3(_189_),
    .ZN(_190_));
 NOR4_X1 _574_ (.A1(_186_),
    .A2(_022_),
    .A3(net46),
    .A4(_160_),
    .ZN(_192_));
 NOR3_X1 _575_ (.A1(_157_),
    .A2(_022_),
    .A3(net46),
    .ZN(_193_));
 NOR4_X1 _576_ (.A1(_021_),
    .A2(\rx_cnt[13] ),
    .A3(_138_),
    .A4(net46),
    .ZN(_194_));
 NOR3_X2 _577_ (.A1(_192_),
    .A2(_193_),
    .A3(_194_),
    .ZN(_195_));
 NAND2_X1 _578_ (.A1(_185_),
    .A2(_195_),
    .ZN(_005_));
 INV_X1 _579_ (.A(\rx_cnt[7] ),
    .ZN(_196_));
 OAI21_X1 _580_ (.A(_164_),
    .B1(_166_),
    .B2(_196_),
    .ZN(_197_));
 NAND3_X1 _581_ (.A1(_031_),
    .A2(_030_),
    .A3(_029_),
    .ZN(_198_));
 AOI21_X1 _582_ (.A(\rx_cnt[6] ),
    .B1(\rx_cnt[5] ),
    .B2(_028_),
    .ZN(_199_));
 NAND2_X1 _583_ (.A1(_028_),
    .A2(_027_),
    .ZN(_200_));
 AOI21_X1 _584_ (.A(_198_),
    .B1(_199_),
    .B2(_200_),
    .ZN(_201_));
 AOI21_X1 _585_ (.A(\rx_cnt[4] ),
    .B1(\rx_cnt[3] ),
    .B2(_026_),
    .ZN(_202_));
 OAI211_X2 _586_ (.A(_026_),
    .B(_025_),
    .C1(\rx_cnt[2] ),
    .C2(_024_),
    .ZN(_203_));
 AOI211_X2 _587_ (.A(\rx_cnt[2] ),
    .B(\rx_cnt[1] ),
    .C1(_065_),
    .C2(\rx_cnt[0] ),
    .ZN(_204_));
 OAI211_X2 _588_ (.A(_199_),
    .B(_202_),
    .C1(_203_),
    .C2(_204_),
    .ZN(_205_));
 AOI21_X1 _589_ (.A(_197_),
    .B1(_201_),
    .B2(_205_),
    .ZN(_206_));
 NAND2_X1 _590_ (.A1(_018_),
    .A2(_159_),
    .ZN(_207_));
 OAI21_X1 _591_ (.A(_160_),
    .B1(_206_),
    .B2(_207_),
    .ZN(_208_));
 XNOR2_X1 _592_ (.A(_021_),
    .B(_208_),
    .ZN(_209_));
 NOR2_X1 _593_ (.A1(net46),
    .A2(_209_),
    .ZN(_004_));
 AND2_X1 _594_ (.A1(_020_),
    .A2(_155_),
    .ZN(_210_));
 NOR2_X1 _595_ (.A1(_020_),
    .A2(net46),
    .ZN(_211_));
 OAI22_X1 _596_ (.A1(\rx_cnt[11] ),
    .A2(_019_),
    .B1(_018_),
    .B2(_147_),
    .ZN(_212_));
 AND2_X1 _597_ (.A1(_028_),
    .A2(_172_),
    .ZN(_213_));
 AOI21_X1 _598_ (.A(_169_),
    .B1(_183_),
    .B2(_213_),
    .ZN(_214_));
 NOR2_X1 _599_ (.A1(\rx_cnt[11] ),
    .A2(\rx_cnt[10] ),
    .ZN(_215_));
 AOI21_X1 _600_ (.A(_212_),
    .B1(_214_),
    .B2(_215_),
    .ZN(_216_));
 MUX2_X1 _601_ (.A(_210_),
    .B(_211_),
    .S(_216_),
    .Z(_003_));
 AOI21_X1 _602_ (.A(\rx_cnt[10] ),
    .B1(_018_),
    .B2(_197_),
    .ZN(_217_));
 NAND2_X1 _603_ (.A1(_199_),
    .A2(_200_),
    .ZN(_218_));
 NAND2_X1 _604_ (.A1(_205_),
    .A2(_218_),
    .ZN(_219_));
 NAND2_X1 _605_ (.A1(_018_),
    .A2(_172_),
    .ZN(_220_));
 OAI21_X1 _606_ (.A(_217_),
    .B1(_219_),
    .B2(_220_),
    .ZN(_221_));
 OAI21_X1 _607_ (.A(_155_),
    .B1(_221_),
    .B2(_019_),
    .ZN(_222_));
 AOI21_X1 _608_ (.A(_222_),
    .B1(_221_),
    .B2(_019_),
    .ZN(_002_));
 XOR2_X1 _609_ (.A(_018_),
    .B(_214_),
    .Z(_223_));
 NOR2_X1 _610_ (.A1(net46),
    .A2(_223_),
    .ZN(_001_));
 AOI21_X1 _611_ (.A(\rx_cnt[8] ),
    .B1(_030_),
    .B2(\rx_cnt[7] ),
    .ZN(_224_));
 NAND2_X1 _612_ (.A1(_030_),
    .A2(_029_),
    .ZN(_225_));
 OAI21_X1 _613_ (.A(_224_),
    .B1(_219_),
    .B2(_225_),
    .ZN(_226_));
 XNOR2_X1 _614_ (.A(_031_),
    .B(_226_),
    .ZN(_227_));
 NOR2_X1 _615_ (.A1(_190_),
    .A2(_227_),
    .ZN(_015_));
 NAND2_X1 _616_ (.A1(_148_),
    .A2(_154_),
    .ZN(_228_));
 AOI21_X1 _617_ (.A(_141_),
    .B1(_228_),
    .B2(\rx_state[3] ),
    .ZN(_229_));
 AND2_X1 _618_ (.A1(_029_),
    .A2(_028_),
    .ZN(_230_));
 AOI221_X1 _619_ (.A(\rx_cnt[7] ),
    .B1(_029_),
    .B2(\rx_cnt[6] ),
    .C1(_183_),
    .C2(_230_),
    .ZN(_231_));
 XOR2_X1 _620_ (.A(_030_),
    .B(_231_),
    .Z(_232_));
 AOI21_X1 _621_ (.A(_229_),
    .B1(_232_),
    .B2(_228_),
    .ZN(_014_));
 XOR2_X1 _622_ (.A(_029_),
    .B(_219_),
    .Z(_233_));
 NAND2_X1 _623_ (.A1(_155_),
    .A2(_233_),
    .ZN(_013_));
 AND2_X1 _624_ (.A1(_148_),
    .A2(_154_),
    .ZN(_234_));
 AOI21_X1 _626_ (.A(_142_),
    .B1(_234_),
    .B2(\rx_state[3] ),
    .ZN(_236_));
 XNOR2_X1 _627_ (.A(_028_),
    .B(_183_),
    .ZN(_237_));
 OAI21_X1 _628_ (.A(_236_),
    .B1(_237_),
    .B2(_234_),
    .ZN(_012_));
 OAI21_X1 _629_ (.A(_202_),
    .B1(_203_),
    .B2(_204_),
    .ZN(_238_));
 XNOR2_X1 _630_ (.A(_027_),
    .B(_238_),
    .ZN(_239_));
 AOI21_X1 _631_ (.A(_229_),
    .B1(_239_),
    .B2(_228_),
    .ZN(_011_));
 INV_X1 _632_ (.A(\rx_cnt[2] ),
    .ZN(_240_));
 INV_X1 _633_ (.A(_024_),
    .ZN(_241_));
 OAI21_X1 _634_ (.A(_240_),
    .B1(_241_),
    .B2(_066_),
    .ZN(_242_));
 AOI21_X1 _635_ (.A(\rx_cnt[3] ),
    .B1(_242_),
    .B2(_025_),
    .ZN(_243_));
 XOR2_X1 _636_ (.A(_026_),
    .B(_243_),
    .Z(_244_));
 NAND2_X1 _637_ (.A1(_155_),
    .A2(_244_),
    .ZN(_010_));
 AOI21_X1 _638_ (.A(\rx_cnt[1] ),
    .B1(_065_),
    .B2(\rx_cnt[0] ),
    .ZN(_245_));
 OAI21_X1 _639_ (.A(_240_),
    .B1(_241_),
    .B2(_245_),
    .ZN(_246_));
 XNOR2_X1 _640_ (.A(_025_),
    .B(_246_),
    .ZN(_247_));
 OAI21_X1 _641_ (.A(_236_),
    .B1(_247_),
    .B2(_234_),
    .ZN(_009_));
 XOR2_X1 _642_ (.A(_066_),
    .B(_024_),
    .Z(_248_));
 NOR2_X1 _643_ (.A1(_190_),
    .A2(_248_),
    .ZN(_008_));
 OR2_X1 _645_ (.A1(\rx_state[2] ),
    .A2(\rx_state[3] ),
    .ZN(_250_));
 AOI21_X1 _646_ (.A(\rx_state[1] ),
    .B1(_228_),
    .B2(_250_),
    .ZN(_251_));
 AOI21_X1 _647_ (.A(_251_),
    .B1(_228_),
    .B2(_067_),
    .ZN(_007_));
 NAND2_X1 _648_ (.A1(\rx_state[2] ),
    .A2(_234_),
    .ZN(_252_));
 INV_X1 _649_ (.A(_064_),
    .ZN(_253_));
 OAI21_X1 _650_ (.A(_252_),
    .B1(net46),
    .B2(_253_),
    .ZN(_000_));
 NAND4_X1 _653_ (.A1(_036_),
    .A2(_035_),
    .A3(_037_),
    .A4(_061_),
    .ZN(_256_));
 NAND2_X1 _654_ (.A1(_036_),
    .A2(_256_),
    .ZN(_257_));
 INV_X1 _655_ (.A(\tx_bits_left[2] ),
    .ZN(_258_));
 INV_X1 _656_ (.A(_035_),
    .ZN(_259_));
 AOI21_X1 _657_ (.A(\tx_bits_left[1] ),
    .B1(_058_),
    .B2(\tx_bits_left[0] ),
    .ZN(_260_));
 OAI21_X1 _658_ (.A(_258_),
    .B1(_259_),
    .B2(_260_),
    .ZN(_261_));
 MUX2_X1 _659_ (.A(_257_),
    .B(_036_),
    .S(_261_),
    .Z(_262_));
 NAND2_X1 _660_ (.A1(\tx_state[1] ),
    .A2(_262_),
    .ZN(_263_));
 INV_X1 _661_ (.A(\tx_state[1] ),
    .ZN(_264_));
 INV_X1 _662_ (.A(net33),
    .ZN(_265_));
 NAND2_X1 _663_ (.A1(_264_),
    .A2(_265_),
    .ZN(_266_));
 NOR4_X1 _667_ (.A1(\tx_cnt[14] ),
    .A2(\tx_cnt[13] ),
    .A3(\tx_cnt[12] ),
    .A4(\tx_cnt[6] ),
    .ZN(_270_));
 NOR4_X1 _669_ (.A1(\tx_cnt[11] ),
    .A2(\tx_cnt[10] ),
    .A3(\tx_cnt[9] ),
    .A4(_040_),
    .ZN(_272_));
 NAND2_X1 _670_ (.A1(_270_),
    .A2(_272_),
    .ZN(_273_));
 INV_X1 _671_ (.A(\tx_cnt[15] ),
    .ZN(_274_));
 NOR2_X1 _674_ (.A1(\tx_cnt[3] ),
    .A2(\tx_cnt[2] ),
    .ZN(_277_));
 NOR3_X1 _675_ (.A1(_042_),
    .A2(_041_),
    .A3(_039_),
    .ZN(_278_));
 NAND4_X1 _676_ (.A1(_274_),
    .A2(_052_),
    .A3(_277_),
    .A4(_278_),
    .ZN(_279_));
 NOR2_X1 _677_ (.A1(_273_),
    .A2(_279_),
    .ZN(_280_));
 OAI221_X1 _678_ (.A(_266_),
    .B1(_280_),
    .B2(_046_),
    .C1(_043_),
    .C2(net12),
    .ZN(_281_));
 MUX2_X1 _681_ (.A(_263_),
    .B(\tx_bits_left[3] ),
    .S(net45),
    .Z(_074_));
 NAND2_X1 _682_ (.A1(\tx_state[1] ),
    .A2(_256_),
    .ZN(_284_));
 XOR2_X1 _683_ (.A(_035_),
    .B(_059_),
    .Z(_285_));
 NOR2_X1 _684_ (.A1(_284_),
    .A2(_285_),
    .ZN(_286_));
 MUX2_X1 _685_ (.A(_286_),
    .B(\tx_bits_left[2] ),
    .S(net45),
    .Z(_075_));
 NOR2_X1 _686_ (.A1(_060_),
    .A2(_284_),
    .ZN(_287_));
 MUX2_X1 _687_ (.A(_287_),
    .B(\tx_bits_left[1] ),
    .S(net45),
    .Z(_076_));
 NAND2_X1 _688_ (.A1(\tx_bits_left[0] ),
    .A2(net45),
    .ZN(_288_));
 AOI21_X1 _689_ (.A(_264_),
    .B1(_057_),
    .B2(_256_),
    .ZN(_289_));
 OAI21_X1 _690_ (.A(_288_),
    .B1(_289_),
    .B2(net45),
    .ZN(_077_));
 NOR3_X1 _691_ (.A1(_264_),
    .A2(\tx_frame[9] ),
    .A3(net45),
    .ZN(_290_));
 INV_X1 _692_ (.A(\tx_frame[8] ),
    .ZN(_291_));
 AOI21_X1 _693_ (.A(_290_),
    .B1(net45),
    .B2(_291_),
    .ZN(_078_));
 MUX2_X1 _694_ (.A(net11),
    .B(\tx_frame[8] ),
    .S(\tx_state[1] ),
    .Z(_292_));
 MUX2_X1 _695_ (.A(_292_),
    .B(\tx_frame[7] ),
    .S(net45),
    .Z(_079_));
 MUX2_X1 _696_ (.A(net10),
    .B(\tx_frame[7] ),
    .S(\tx_state[1] ),
    .Z(_293_));
 MUX2_X1 _697_ (.A(_293_),
    .B(\tx_frame[6] ),
    .S(net45),
    .Z(_080_));
 MUX2_X1 _698_ (.A(net9),
    .B(\tx_frame[6] ),
    .S(\tx_state[1] ),
    .Z(_294_));
 MUX2_X1 _699_ (.A(_294_),
    .B(\tx_frame[5] ),
    .S(net45),
    .Z(_081_));
 MUX2_X1 _700_ (.A(net8),
    .B(\tx_frame[5] ),
    .S(\tx_state[1] ),
    .Z(_295_));
 MUX2_X1 _701_ (.A(_295_),
    .B(\tx_frame[4] ),
    .S(net45),
    .Z(_082_));
 MUX2_X1 _702_ (.A(net7),
    .B(\tx_frame[4] ),
    .S(\tx_state[1] ),
    .Z(_296_));
 MUX2_X1 _703_ (.A(_296_),
    .B(\tx_frame[3] ),
    .S(net45),
    .Z(_083_));
 MUX2_X1 _704_ (.A(net6),
    .B(\tx_frame[3] ),
    .S(\tx_state[1] ),
    .Z(_297_));
 MUX2_X1 _705_ (.A(_297_),
    .B(\tx_frame[2] ),
    .S(net45),
    .Z(_084_));
 MUX2_X1 _706_ (.A(net5),
    .B(\tx_frame[2] ),
    .S(\tx_state[1] ),
    .Z(_298_));
 MUX2_X1 _707_ (.A(_298_),
    .B(\tx_frame[1] ),
    .S(net45),
    .Z(_085_));
 MUX2_X1 _708_ (.A(net4),
    .B(\tx_frame[1] ),
    .S(\tx_state[1] ),
    .Z(_299_));
 MUX2_X1 _709_ (.A(_299_),
    .B(\tx_frame[0] ),
    .S(net45),
    .Z(_086_));
 AND3_X1 _710_ (.A1(rx_sync),
    .A2(\rx_state[3] ),
    .A3(_234_),
    .ZN(_300_));
 MUX2_X1 _713_ (.A(net27),
    .B(\rx_shift[6] ),
    .S(_300_),
    .Z(_087_));
 MUX2_X1 _714_ (.A(net26),
    .B(\rx_shift[5] ),
    .S(_300_),
    .Z(_088_));
 MUX2_X1 _715_ (.A(net25),
    .B(\rx_shift[4] ),
    .S(_300_),
    .Z(_089_));
 MUX2_X1 _716_ (.A(net24),
    .B(\rx_shift[3] ),
    .S(_300_),
    .Z(_090_));
 MUX2_X1 _717_ (.A(net23),
    .B(\rx_shift[2] ),
    .S(_300_),
    .Z(_091_));
 MUX2_X1 _718_ (.A(net22),
    .B(\rx_shift[1] ),
    .S(_300_),
    .Z(_092_));
 MUX2_X1 _719_ (.A(net21),
    .B(\rx_shift[0] ),
    .S(_300_),
    .Z(_093_));
 OAI21_X1 _720_ (.A(\tx_state[1] ),
    .B1(_273_),
    .B2(_279_),
    .ZN(_303_));
 NAND2_X1 _721_ (.A1(\tx_cnt[13] ),
    .A2(\tx_cnt[12] ),
    .ZN(_304_));
 AND2_X1 _723_ (.A1(\tx_cnt[11] ),
    .A2(\tx_cnt[10] ),
    .ZN(_306_));
 NAND3_X1 _724_ (.A1(\tx_cnt[3] ),
    .A2(\tx_cnt[2] ),
    .A3(_054_),
    .ZN(_307_));
 NAND2_X1 _726_ (.A1(\tx_cnt[5] ),
    .A2(\tx_cnt[4] ),
    .ZN(_309_));
 NAND2_X1 _727_ (.A1(\tx_cnt[7] ),
    .A2(\tx_cnt[6] ),
    .ZN(_310_));
 NOR3_X1 _728_ (.A1(_307_),
    .A2(_309_),
    .A3(_310_),
    .ZN(_311_));
 NAND4_X1 _729_ (.A1(\tx_cnt[9] ),
    .A2(\tx_cnt[8] ),
    .A3(_306_),
    .A4(_311_),
    .ZN(_312_));
 NOR3_X1 _730_ (.A1(net50),
    .A2(_304_),
    .A3(_312_),
    .ZN(_313_));
 NOR2_X1 _731_ (.A1(_304_),
    .A2(_312_),
    .ZN(_314_));
 OAI21_X1 _732_ (.A(_266_),
    .B1(net50),
    .B2(_314_),
    .ZN(_315_));
 MUX2_X1 _733_ (.A(_313_),
    .B(_315_),
    .S(\tx_cnt[14] ),
    .Z(_094_));
 INV_X1 _735_ (.A(\tx_cnt[9] ),
    .ZN(_317_));
 NAND2_X1 _736_ (.A1(\tx_cnt[12] ),
    .A2(_306_),
    .ZN(_318_));
 AND3_X1 _737_ (.A1(\tx_cnt[2] ),
    .A2(\tx_cnt[1] ),
    .A3(\tx_cnt[0] ),
    .ZN(_319_));
 AND2_X1 _738_ (.A1(\tx_cnt[4] ),
    .A2(\tx_cnt[3] ),
    .ZN(_320_));
 AND3_X1 _739_ (.A1(\tx_cnt[8] ),
    .A2(\tx_cnt[7] ),
    .A3(\tx_cnt[6] ),
    .ZN(_321_));
 NAND4_X1 _740_ (.A1(\tx_cnt[5] ),
    .A2(_319_),
    .A3(_320_),
    .A4(_321_),
    .ZN(_322_));
 NOR3_X1 _741_ (.A1(_317_),
    .A2(_318_),
    .A3(_322_),
    .ZN(_323_));
 OAI21_X1 _742_ (.A(_266_),
    .B1(net50),
    .B2(_323_),
    .ZN(_324_));
 NAND2_X1 _743_ (.A1(\tx_cnt[13] ),
    .A2(_324_),
    .ZN(_325_));
 NOR2_X1 _744_ (.A1(_264_),
    .A2(_280_),
    .ZN(_326_));
 NAND2_X1 _746_ (.A1(_326_),
    .A2(_323_),
    .ZN(_328_));
 OAI21_X1 _747_ (.A(_325_),
    .B1(_328_),
    .B2(\tx_cnt[13] ),
    .ZN(_095_));
 OR3_X1 _748_ (.A1(\tx_cnt[12] ),
    .A2(net50),
    .A3(_312_),
    .ZN(_329_));
 NOR2_X1 _749_ (.A1(\tx_state[1] ),
    .A2(net33),
    .ZN(_330_));
 AOI21_X1 _750_ (.A(_330_),
    .B1(_326_),
    .B2(_312_),
    .ZN(_331_));
 INV_X1 _751_ (.A(\tx_cnt[12] ),
    .ZN(_332_));
 OAI21_X1 _752_ (.A(_329_),
    .B1(_331_),
    .B2(_332_),
    .ZN(_096_));
 INV_X1 _753_ (.A(\tx_cnt[10] ),
    .ZN(_333_));
 OR3_X1 _754_ (.A1(_333_),
    .A2(_317_),
    .A3(_322_),
    .ZN(_334_));
 OR3_X1 _755_ (.A1(\tx_cnt[11] ),
    .A2(net50),
    .A3(_334_),
    .ZN(_335_));
 AOI21_X1 _756_ (.A(_330_),
    .B1(_326_),
    .B2(_334_),
    .ZN(_336_));
 INV_X1 _757_ (.A(\tx_cnt[11] ),
    .ZN(_337_));
 OAI21_X1 _758_ (.A(_335_),
    .B1(_336_),
    .B2(_337_),
    .ZN(_097_));
 NAND3_X1 _759_ (.A1(\tx_cnt[9] ),
    .A2(\tx_cnt[8] ),
    .A3(_311_),
    .ZN(_338_));
 OR3_X1 _760_ (.A1(\tx_cnt[10] ),
    .A2(net50),
    .A3(_338_),
    .ZN(_339_));
 AOI21_X1 _761_ (.A(_330_),
    .B1(_326_),
    .B2(_338_),
    .ZN(_340_));
 OAI21_X1 _762_ (.A(_339_),
    .B1(_340_),
    .B2(_333_),
    .ZN(_098_));
 OR3_X1 _763_ (.A1(\tx_cnt[9] ),
    .A2(net50),
    .A3(_322_),
    .ZN(_341_));
 AOI21_X1 _764_ (.A(_330_),
    .B1(_326_),
    .B2(_322_),
    .ZN(_342_));
 OAI21_X1 _765_ (.A(_341_),
    .B1(_342_),
    .B2(_317_),
    .ZN(_099_));
 OAI21_X1 _766_ (.A(_266_),
    .B1(net50),
    .B2(_311_),
    .ZN(_343_));
 NAND2_X1 _767_ (.A1(\tx_cnt[8] ),
    .A2(_343_),
    .ZN(_344_));
 NAND2_X1 _768_ (.A1(_326_),
    .A2(_311_),
    .ZN(_345_));
 OAI21_X1 _769_ (.A(_344_),
    .B1(_345_),
    .B2(\tx_cnt[8] ),
    .ZN(_100_));
 AND2_X1 _770_ (.A1(_319_),
    .A2(_320_),
    .ZN(_346_));
 NAND3_X1 _771_ (.A1(\tx_cnt[6] ),
    .A2(\tx_cnt[5] ),
    .A3(_346_),
    .ZN(_347_));
 OR3_X1 _772_ (.A1(\tx_cnt[7] ),
    .A2(net50),
    .A3(_347_),
    .ZN(_348_));
 AOI21_X1 _773_ (.A(_330_),
    .B1(net49),
    .B2(_347_),
    .ZN(_349_));
 INV_X1 _774_ (.A(\tx_cnt[7] ),
    .ZN(_350_));
 OAI21_X1 _775_ (.A(_348_),
    .B1(_349_),
    .B2(_350_),
    .ZN(_101_));
 NOR2_X1 _776_ (.A1(_307_),
    .A2(_309_),
    .ZN(_351_));
 OAI21_X1 _777_ (.A(_266_),
    .B1(net50),
    .B2(_351_),
    .ZN(_352_));
 NAND2_X1 _778_ (.A1(\tx_cnt[6] ),
    .A2(_352_),
    .ZN(_353_));
 NAND2_X1 _779_ (.A1(net49),
    .A2(_351_),
    .ZN(_354_));
 OAI21_X1 _780_ (.A(_353_),
    .B1(_354_),
    .B2(\tx_cnt[6] ),
    .ZN(_102_));
 OAI21_X1 _781_ (.A(_266_),
    .B1(net50),
    .B2(_346_),
    .ZN(_355_));
 NAND2_X1 _782_ (.A1(\tx_cnt[5] ),
    .A2(_355_),
    .ZN(_356_));
 NAND2_X1 _783_ (.A1(net49),
    .A2(_346_),
    .ZN(_357_));
 OAI21_X1 _784_ (.A(_356_),
    .B1(_357_),
    .B2(\tx_cnt[5] ),
    .ZN(_103_));
 INV_X1 _785_ (.A(\tx_cnt[4] ),
    .ZN(_358_));
 AOI21_X1 _786_ (.A(_330_),
    .B1(net49),
    .B2(_307_),
    .ZN(_359_));
 OR2_X1 _787_ (.A1(\tx_cnt[4] ),
    .A2(_307_),
    .ZN(_360_));
 OAI22_X1 _788_ (.A1(_358_),
    .A2(_359_),
    .B1(_360_),
    .B2(net50),
    .ZN(_104_));
 OAI21_X1 _789_ (.A(_266_),
    .B1(_303_),
    .B2(_319_),
    .ZN(_361_));
 NAND2_X1 _790_ (.A1(\tx_cnt[3] ),
    .A2(_361_),
    .ZN(_362_));
 NAND2_X1 _791_ (.A1(net49),
    .A2(_319_),
    .ZN(_363_));
 OAI21_X1 _792_ (.A(_362_),
    .B1(_363_),
    .B2(\tx_cnt[3] ),
    .ZN(_105_));
 OAI21_X1 _793_ (.A(_266_),
    .B1(_303_),
    .B2(_054_),
    .ZN(_364_));
 NAND2_X1 _794_ (.A1(\tx_cnt[2] ),
    .A2(_364_),
    .ZN(_365_));
 NAND2_X1 _795_ (.A1(_054_),
    .A2(net49),
    .ZN(_366_));
 OAI21_X1 _796_ (.A(_365_),
    .B1(_366_),
    .B2(\tx_cnt[2] ),
    .ZN(_106_));
 NAND2_X1 _797_ (.A1(\tx_cnt[1] ),
    .A2(_330_),
    .ZN(_367_));
 OAI21_X1 _798_ (.A(_367_),
    .B1(_303_),
    .B2(_053_),
    .ZN(_107_));
 AOI22_X1 _799_ (.A1(\tx_cnt[0] ),
    .A2(_330_),
    .B1(net49),
    .B2(_034_),
    .ZN(_368_));
 INV_X1 _800_ (.A(_368_),
    .ZN(_108_));
 AND3_X1 _801_ (.A1(net17),
    .A2(net16),
    .A3(net18),
    .ZN(_369_));
 NAND4_X1 _802_ (.A1(net15),
    .A2(_062_),
    .A3(_300_),
    .A4(_369_),
    .ZN(_370_));
 XNOR2_X1 _803_ (.A(net19),
    .B(_370_),
    .ZN(_109_));
 AND3_X1 _804_ (.A1(net13),
    .A2(net15),
    .A3(net14),
    .ZN(_371_));
 NAND4_X1 _805_ (.A1(net17),
    .A2(net16),
    .A3(_300_),
    .A4(_371_),
    .ZN(_372_));
 XNOR2_X1 _806_ (.A(net18),
    .B(_372_),
    .ZN(_110_));
 NAND4_X1 _807_ (.A1(net16),
    .A2(net15),
    .A3(_062_),
    .A4(_300_),
    .ZN(_373_));
 XNOR2_X1 _808_ (.A(net17),
    .B(_373_),
    .ZN(_111_));
 NAND2_X1 _809_ (.A1(_300_),
    .A2(_371_),
    .ZN(_374_));
 XNOR2_X1 _810_ (.A(net16),
    .B(_374_),
    .ZN(_112_));
 NAND2_X1 _811_ (.A1(_062_),
    .A2(_300_),
    .ZN(_375_));
 XNOR2_X1 _812_ (.A(net15),
    .B(_375_),
    .ZN(_113_));
 MUX2_X1 _813_ (.A(net14),
    .B(_063_),
    .S(_300_),
    .Z(_114_));
 MUX2_X1 _814_ (.A(net13),
    .B(_017_),
    .S(_300_),
    .Z(_115_));
 NOR3_X4 _815_ (.A1(_187_),
    .A2(_188_),
    .A3(_189_),
    .ZN(_376_));
 INV_X1 _816_ (.A(_032_),
    .ZN(_377_));
 INV_X1 _817_ (.A(\rx_bit[3] ),
    .ZN(_378_));
 NAND3_X1 _818_ (.A1(_377_),
    .A2(_051_),
    .A3(_378_),
    .ZN(_379_));
 AOI21_X2 _819_ (.A(_045_),
    .B1(_376_),
    .B2(_379_),
    .ZN(_380_));
 AOI21_X2 _820_ (.A(_044_),
    .B1(_376_),
    .B2(_038_),
    .ZN(_381_));
 INV_X1 _821_ (.A(\rx_bit[2] ),
    .ZN(_382_));
 NAND3_X1 _822_ (.A1(\rx_state[1] ),
    .A2(_382_),
    .A3(_056_),
    .ZN(_383_));
 OR3_X1 _823_ (.A1(_380_),
    .A2(_381_),
    .A3(_383_),
    .ZN(_384_));
 NAND2_X1 _824_ (.A1(\rx_state[1] ),
    .A2(\rx_bit[2] ),
    .ZN(_385_));
 NOR2_X1 _825_ (.A1(\rx_state[2] ),
    .A2(\rx_state[1] ),
    .ZN(_386_));
 NOR3_X4 _826_ (.A1(_386_),
    .A2(_380_),
    .A3(_381_),
    .ZN(_387_));
 OAI221_X1 _827_ (.A(_384_),
    .B1(_385_),
    .B2(_056_),
    .C1(_387_),
    .C2(_382_),
    .ZN(_116_));
 AND2_X1 _828_ (.A1(\rx_state[1] ),
    .A2(_055_),
    .ZN(_388_));
 MUX2_X1 _829_ (.A(\rx_bit[1] ),
    .B(_388_),
    .S(_387_),
    .Z(_117_));
 AND2_X1 _831_ (.A1(\rx_state[1] ),
    .A2(_047_),
    .ZN(_390_));
 MUX2_X1 _832_ (.A(\rx_bit[0] ),
    .B(_390_),
    .S(_387_),
    .Z(_118_));
 INV_X1 _834_ (.A(_033_),
    .ZN(_392_));
 NOR2_X1 _836_ (.A1(_032_),
    .A2(_049_),
    .ZN(_394_));
 AND2_X1 _837_ (.A1(_032_),
    .A2(_049_),
    .ZN(_395_));
 NAND2_X1 _838_ (.A1(_048_),
    .A2(_047_),
    .ZN(_396_));
 AOI21_X1 _839_ (.A(_394_),
    .B1(_395_),
    .B2(_396_),
    .ZN(_397_));
 OR3_X1 _840_ (.A1(_033_),
    .A2(_377_),
    .A3(_396_),
    .ZN(_398_));
 INV_X1 _841_ (.A(_049_),
    .ZN(_399_));
 OAI22_X1 _842_ (.A1(_392_),
    .A2(_397_),
    .B1(_398_),
    .B2(_399_),
    .ZN(_400_));
 OAI21_X1 _843_ (.A(_400_),
    .B1(_234_),
    .B2(_045_),
    .ZN(_401_));
 NAND2_X1 _844_ (.A1(_033_),
    .A2(_395_),
    .ZN(_402_));
 NOR2_X1 _845_ (.A1(\rx_state[0] ),
    .A2(_250_),
    .ZN(_403_));
 AND2_X1 _846_ (.A1(_402_),
    .A2(_403_),
    .ZN(_404_));
 NAND2_X1 _847_ (.A1(_050_),
    .A2(_404_),
    .ZN(_405_));
 NOR3_X1 _848_ (.A1(\rx_bit[0] ),
    .A2(_401_),
    .A3(_405_),
    .ZN(_406_));
 MUX2_X1 _849_ (.A(\rx_shift[6] ),
    .B(rx_sync),
    .S(_406_),
    .Z(_119_));
 NAND3_X1 _850_ (.A1(\rx_bit[0] ),
    .A2(_050_),
    .A3(_404_),
    .ZN(_407_));
 NOR2_X1 _851_ (.A1(_401_),
    .A2(_407_),
    .ZN(_408_));
 MUX2_X1 _852_ (.A(\rx_shift[5] ),
    .B(rx_sync),
    .S(_408_),
    .Z(_120_));
 NAND3_X1 _853_ (.A1(_032_),
    .A2(_399_),
    .A3(_396_),
    .ZN(_409_));
 NAND2_X1 _854_ (.A1(_377_),
    .A2(_049_),
    .ZN(_410_));
 AOI21_X1 _855_ (.A(_392_),
    .B1(_409_),
    .B2(_410_),
    .ZN(_411_));
 NOR2_X1 _856_ (.A1(_049_),
    .A2(_398_),
    .ZN(_412_));
 OAI22_X2 _857_ (.A1(_045_),
    .A2(_376_),
    .B1(_411_),
    .B2(_412_),
    .ZN(_413_));
 INV_X1 _858_ (.A(\rx_bit[0] ),
    .ZN(_414_));
 INV_X1 _859_ (.A(_050_),
    .ZN(_415_));
 NAND3_X1 _860_ (.A1(_414_),
    .A2(_415_),
    .A3(_403_),
    .ZN(_416_));
 NOR2_X1 _861_ (.A1(_413_),
    .A2(_416_),
    .ZN(_417_));
 MUX2_X1 _862_ (.A(\rx_shift[4] ),
    .B(rx_sync),
    .S(_417_),
    .Z(_121_));
 NAND3_X1 _863_ (.A1(\rx_bit[0] ),
    .A2(_415_),
    .A3(_404_),
    .ZN(_418_));
 NOR2_X1 _864_ (.A1(_413_),
    .A2(_418_),
    .ZN(_419_));
 MUX2_X1 _865_ (.A(\rx_shift[3] ),
    .B(rx_sync),
    .S(_419_),
    .Z(_122_));
 NOR3_X2 _866_ (.A1(\rx_bit[0] ),
    .A2(_405_),
    .A3(_413_),
    .ZN(_420_));
 MUX2_X1 _867_ (.A(\rx_shift[2] ),
    .B(rx_sync),
    .S(_420_),
    .Z(_123_));
 NOR2_X1 _868_ (.A1(_407_),
    .A2(_413_),
    .ZN(_421_));
 MUX2_X1 _869_ (.A(\rx_shift[1] ),
    .B(rx_sync),
    .S(_421_),
    .Z(_124_));
 NOR3_X1 _870_ (.A1(_396_),
    .A2(_402_),
    .A3(_416_),
    .ZN(_422_));
 OAI21_X1 _871_ (.A(_422_),
    .B1(_234_),
    .B2(_045_),
    .ZN(_423_));
 MUX2_X1 _872_ (.A(rx_sync),
    .B(\rx_shift[0] ),
    .S(_423_),
    .Z(_125_));
 NAND3_X1 _873_ (.A1(\rx_bit[0] ),
    .A2(\rx_bit[2] ),
    .A3(\rx_bit[1] ),
    .ZN(_424_));
 NAND2_X1 _874_ (.A1(_378_),
    .A2(\rx_state[1] ),
    .ZN(_425_));
 OR4_X2 _875_ (.A1(_380_),
    .A2(_381_),
    .A3(_424_),
    .A4(_425_),
    .ZN(_426_));
 NAND2_X1 _876_ (.A1(\rx_bit[3] ),
    .A2(_380_),
    .ZN(_427_));
 NAND3_X1 _877_ (.A1(\rx_bit[3] ),
    .A2(\rx_state[1] ),
    .A3(_424_),
    .ZN(_428_));
 OAI21_X1 _878_ (.A(_428_),
    .B1(_141_),
    .B2(_378_),
    .ZN(_429_));
 AOI21_X1 _879_ (.A(_429_),
    .B1(_381_),
    .B2(\rx_bit[3] ),
    .ZN(_430_));
 NAND3_X1 _880_ (.A1(_426_),
    .A2(_427_),
    .A3(_430_),
    .ZN(_126_));
 INV_X1 _881_ (.A(net29),
    .ZN(_431_));
 INV_X1 _882_ (.A(rx_sync),
    .ZN(_432_));
 OAI21_X1 _883_ (.A(_431_),
    .B1(_252_),
    .B2(_432_),
    .ZN(_127_));
 NAND2_X1 _884_ (.A1(\rx_state[3] ),
    .A2(_234_),
    .ZN(_433_));
 MUX2_X1 _885_ (.A(_038_),
    .B(net30),
    .S(_433_),
    .Z(_128_));
 NOR2_X1 _886_ (.A1(_401_),
    .A2(_418_),
    .ZN(_434_));
 MUX2_X1 _887_ (.A(\rx_shift[7] ),
    .B(rx_sync),
    .S(_434_),
    .Z(_129_));
 NAND2_X1 _888_ (.A1(rx_sync),
    .A2(\rx_state[0] ),
    .ZN(_435_));
 INV_X1 _889_ (.A(_038_),
    .ZN(_436_));
 AOI21_X1 _890_ (.A(\rx_state[3] ),
    .B1(_436_),
    .B2(\rx_state[2] ),
    .ZN(_437_));
 OAI21_X1 _891_ (.A(_435_),
    .B1(_437_),
    .B2(_228_),
    .ZN(_068_));
 NOR2_X1 _892_ (.A1(_228_),
    .A2(_379_),
    .ZN(_438_));
 INV_X1 _893_ (.A(\rx_state[1] ),
    .ZN(_439_));
 OAI22_X1 _894_ (.A1(rx_sync),
    .A2(_252_),
    .B1(_438_),
    .B2(_439_),
    .ZN(_069_));
 AOI22_X1 _895_ (.A1(\rx_state[0] ),
    .A2(_038_),
    .B1(_228_),
    .B2(\rx_state[2] ),
    .ZN(_440_));
 INV_X1 _896_ (.A(_440_),
    .ZN(_070_));
 AOI22_X1 _897_ (.A1(\rx_state[3] ),
    .A2(_228_),
    .B1(_438_),
    .B2(\rx_state[1] ),
    .ZN(_441_));
 INV_X1 _898_ (.A(_441_),
    .ZN(_071_));
 INV_X1 _899_ (.A(_256_),
    .ZN(_442_));
 NAND3_X1 _900_ (.A1(\tx_state[1] ),
    .A2(_280_),
    .A3(_442_),
    .ZN(_443_));
 OAI21_X1 _901_ (.A(_443_),
    .B1(net12),
    .B2(_265_),
    .ZN(_072_));
 NAND2_X1 _902_ (.A1(net33),
    .A2(net12),
    .ZN(_444_));
 NAND3_X1 _903_ (.A1(_284_),
    .A2(_303_),
    .A3(_444_),
    .ZN(_073_));
 NAND4_X1 _904_ (.A1(net19),
    .A2(_300_),
    .A3(_369_),
    .A4(_371_),
    .ZN(_445_));
 XNOR2_X1 _905_ (.A(net20),
    .B(_445_),
    .ZN(_130_));
 AND3_X1 _906_ (.A1(rx_sync),
    .A2(\rx_state[3] ),
    .A3(_376_),
    .ZN(_016_));
 NOR2_X1 _907_ (.A1(_023_),
    .A2(net46),
    .ZN(_446_));
 AND2_X1 _908_ (.A1(_023_),
    .A2(_155_),
    .ZN(_447_));
 AOI21_X1 _909_ (.A(\rx_cnt[12] ),
    .B1(_020_),
    .B2(\rx_cnt[11] ),
    .ZN(_448_));
 OAI21_X1 _910_ (.A(_157_),
    .B1(_448_),
    .B2(_186_),
    .ZN(_449_));
 AND3_X1 _911_ (.A1(_021_),
    .A2(_022_),
    .A3(_159_),
    .ZN(_450_));
 AOI221_X1 _912_ (.A(\rx_cnt[14] ),
    .B1(_022_),
    .B2(_449_),
    .C1(_450_),
    .C2(_221_),
    .ZN(_451_));
 MUX2_X1 _913_ (.A(_446_),
    .B(_447_),
    .S(_451_),
    .Z(_006_));
 NAND2_X1 _914_ (.A1(\tx_state[1] ),
    .A2(\tx_frame[0] ),
    .ZN(_452_));
 OAI21_X1 _915_ (.A(_452_),
    .B1(net12),
    .B2(\tx_state[1] ),
    .ZN(_453_));
 OAI21_X1 _916_ (.A(_266_),
    .B1(_280_),
    .B2(_046_),
    .ZN(_454_));
 MUX2_X1 _917_ (.A(_453_),
    .B(net32),
    .S(_454_),
    .Z(_131_));
 OAI21_X1 _918_ (.A(_258_),
    .B1(_259_),
    .B2(_059_),
    .ZN(_455_));
 AOI21_X1 _919_ (.A(\tx_bits_left[3] ),
    .B1(_455_),
    .B2(_036_),
    .ZN(_456_));
 XOR2_X1 _920_ (.A(_037_),
    .B(_456_),
    .Z(_457_));
 NOR2_X1 _921_ (.A1(_284_),
    .A2(_457_),
    .ZN(_458_));
 MUX2_X1 _922_ (.A(_458_),
    .B(\tx_bits_left[4] ),
    .S(net45),
    .Z(_132_));
 AND2_X1 _923_ (.A1(\tx_frame[9] ),
    .A2(net45),
    .ZN(_133_));
 MUX2_X1 _924_ (.A(net28),
    .B(\rx_shift[7] ),
    .S(_300_),
    .Z(_134_));
 NAND3_X1 _925_ (.A1(\tx_cnt[14] ),
    .A2(\tx_cnt[13] ),
    .A3(_323_),
    .ZN(_459_));
 XNOR2_X1 _926_ (.A(_274_),
    .B(_459_),
    .ZN(_460_));
 OAI22_X1 _927_ (.A1(_274_),
    .A2(_266_),
    .B1(_303_),
    .B2(_460_),
    .ZN(_135_));
 HA_X1 _928_ (.A(_047_),
    .B(_048_),
    .CO(_049_),
    .S(_050_));
 HA_X1 _929_ (.A(\rx_bit[0] ),
    .B(\rx_bit[1] ),
    .CO(_051_),
    .S(_511_));
 HA_X1 _930_ (.A(\tx_cnt[0] ),
    .B(_512_),
    .CO(_052_),
    .S(_053_));
 HA_X1 _931_ (.A(\tx_cnt[0] ),
    .B(\tx_cnt[1] ),
    .CO(_054_),
    .S(_513_));
 HA_X1 _932_ (.A(_047_),
    .B(_048_),
    .CO(_514_),
    .S(_055_));
 HA_X1 _933_ (.A(\rx_bit[0] ),
    .B(\rx_bit[1] ),
    .CO(_056_),
    .S(_515_));
 HA_X1 _934_ (.A(_057_),
    .B(_058_),
    .CO(_059_),
    .S(_060_));
 HA_X1 _935_ (.A(\tx_bits_left[0] ),
    .B(_058_),
    .CO(_061_),
    .S(_516_));
 HA_X1 _936_ (.A(net13),
    .B(net14),
    .CO(_062_),
    .S(_063_));
 HA_X1 _937_ (.A(_064_),
    .B(_065_),
    .CO(_066_),
    .S(_067_));
 LOGIC0_X1 _939__1 (.Z(rx_errors[2]));
 LOGIC0_X1 _940__2 (.Z(rx_errors[3]));
 CLKBUF_X3 clkbuf_0_clk (.A(clk),
    .Z(clknet_0_clk));
 CLKBUF_X3 clkbuf_3_0__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_0__leaf_clk));
 CLKBUF_X3 clkbuf_3_1__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_1__leaf_clk));
 CLKBUF_X3 clkbuf_3_2__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_2__leaf_clk));
 CLKBUF_X3 clkbuf_3_3__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_3__leaf_clk));
 CLKBUF_X3 clkbuf_3_4__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_4__leaf_clk));
 CLKBUF_X3 clkbuf_3_5__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_5__leaf_clk));
 CLKBUF_X3 clkbuf_3_6__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_6__leaf_clk));
 CLKBUF_X3 clkbuf_3_7__f_clk (.A(clknet_0_clk),
    .Z(clknet_3_7__leaf_clk));
 CLKBUF_X1 clkload0 (.A(clknet_3_0__leaf_clk));
 INV_X1 clkload1 (.A(clknet_3_1__leaf_clk));
 INV_X4 clkload2 (.A(clknet_3_2__leaf_clk));
 INV_X4 clkload3 (.A(clknet_3_3__leaf_clk));
 INV_X4 clkload4 (.A(clknet_3_4__leaf_clk));
 INV_X4 clkload5 (.A(clknet_3_5__leaf_clk));
 INV_X4 clkload6 (.A(clknet_3_6__leaf_clk));
 BUF_X1 input10 (.A(tx_data[5]),
    .Z(net9));
 BUF_X1 input11 (.A(tx_data[6]),
    .Z(net10));
 BUF_X1 input12 (.A(tx_data[7]),
    .Z(net11));
 BUF_X1 input13 (.A(tx_valid),
    .Z(net12));
 BUF_X1 input3 (.A(rst_n),
    .Z(net2));
 BUF_X1 input4 (.A(rx),
    .Z(net3));
 BUF_X1 input5 (.A(tx_data[0]),
    .Z(net4));
 BUF_X1 input6 (.A(tx_data[1]),
    .Z(net5));
 BUF_X1 input7 (.A(tx_data[2]),
    .Z(net6));
 BUF_X1 input8 (.A(tx_data[3]),
    .Z(net7));
 BUF_X1 input9 (.A(tx_data[4]),
    .Z(net8));
 BUF_X2 max_cap50 (.A(_326_),
    .Z(net49));
 BUF_X2 max_cap51 (.A(_303_),
    .Z(net50));
 BUF_X1 output14 (.A(net13),
    .Z(rx_byte_count[0]));
 BUF_X1 output15 (.A(net14),
    .Z(rx_byte_count[1]));
 BUF_X1 output16 (.A(net15),
    .Z(rx_byte_count[2]));
 BUF_X1 output17 (.A(net16),
    .Z(rx_byte_count[3]));
 BUF_X1 output18 (.A(net17),
    .Z(rx_byte_count[4]));
 BUF_X1 output19 (.A(net18),
    .Z(rx_byte_count[5]));
 BUF_X1 output20 (.A(net19),
    .Z(rx_byte_count[6]));
 BUF_X1 output21 (.A(net20),
    .Z(rx_byte_count[7]));
 BUF_X1 output22 (.A(net21),
    .Z(rx_data[0]));
 BUF_X1 output23 (.A(net22),
    .Z(rx_data[1]));
 BUF_X1 output24 (.A(net23),
    .Z(rx_data[2]));
 BUF_X1 output25 (.A(net24),
    .Z(rx_data[3]));
 BUF_X1 output26 (.A(net25),
    .Z(rx_data[4]));
 BUF_X1 output27 (.A(net26),
    .Z(rx_data[5]));
 BUF_X1 output28 (.A(net27),
    .Z(rx_data[6]));
 BUF_X1 output29 (.A(net28),
    .Z(rx_data[7]));
 BUF_X1 output30 (.A(net29),
    .Z(rx_errors[0]));
 BUF_X1 output31 (.A(net30),
    .Z(rx_errors[1]));
 BUF_X1 output32 (.A(net31),
    .Z(rx_valid));
 BUF_X1 output33 (.A(net32),
    .Z(tx));
 BUF_X1 output34 (.A(net33),
    .Z(tx_ready));
 BUF_X1 place46 (.A(_281_),
    .Z(net45));
 BUF_X1 place47 (.A(_190_),
    .Z(net46));
 BUF_X1 place48 (.A(net2),
    .Z(net47));
 BUF_X2 place49 (.A(net2),
    .Z(net48));
 DFFR_X1 \rx_bit[0]$_DFFE_PN0P_  (.D(_118_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_bit[0] ),
    .QN(_047_));
 DFFR_X1 \rx_bit[1]$_DFFE_PN0P_  (.D(_117_),
    .RN(net48),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_bit[1] ),
    .QN(_048_));
 DFFR_X1 \rx_bit[2]$_DFFE_PN0P_  (.D(_116_),
    .RN(net48),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_bit[2] ),
    .QN(_032_));
 DFFR_X1 \rx_bit[3]$_DFFE_PN0P_  (.D(_126_),
    .RN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_bit[3] ),
    .QN(_033_));
 DFFR_X1 \rx_byte_count[0]$_DFFE_PN0P_  (.D(_115_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net13),
    .QN(_017_));
 DFFR_X1 \rx_byte_count[1]$_DFFE_PN0P_  (.D(_114_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net14),
    .QN(_475_));
 DFFR_X1 \rx_byte_count[2]$_DFFE_PN0P_  (.D(_113_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net15),
    .QN(_476_));
 DFFR_X1 \rx_byte_count[3]$_DFFE_PN0P_  (.D(_112_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(net16),
    .QN(_477_));
 DFFR_X1 \rx_byte_count[4]$_DFFE_PN0P_  (.D(_111_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(net17),
    .QN(_478_));
 DFFR_X1 \rx_byte_count[5]$_DFFE_PN0P_  (.D(_110_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(net18),
    .QN(_479_));
 DFFR_X1 \rx_byte_count[6]$_DFFE_PN0P_  (.D(_109_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(net19),
    .QN(_480_));
 DFFR_X1 \rx_byte_count[7]$_DFFE_PN0P_  (.D(_130_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(net20),
    .QN(_465_));
 DFFR_X1 \rx_cnt[0]$_DFF_PN0_  (.D(_000_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[0] ),
    .QN(_064_));
 DFFR_X1 \rx_cnt[10]$_DFF_PN0_  (.D(_001_),
    .RN(net2),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[10] ),
    .QN(_018_));
 DFFR_X1 \rx_cnt[11]$_DFF_PN0_  (.D(_002_),
    .RN(net2),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_cnt[11] ),
    .QN(_019_));
 DFFR_X1 \rx_cnt[12]$_DFF_PN0_  (.D(_003_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[12] ),
    .QN(_020_));
 DFFR_X1 \rx_cnt[13]$_DFF_PN0_  (.D(_004_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[13] ),
    .QN(_021_));
 DFFR_X1 \rx_cnt[14]$_DFF_PN0_  (.D(_005_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[14] ),
    .QN(_022_));
 DFFR_X1 \rx_cnt[15]$_DFF_PN0_  (.D(_006_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[15] ),
    .QN(_023_));
 DFFR_X1 \rx_cnt[1]$_DFF_PN0_  (.D(_007_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(\rx_cnt[1] ),
    .QN(_065_));
 DFFR_X1 \rx_cnt[2]$_DFF_PN0_  (.D(_008_),
    .RN(net2),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_cnt[2] ),
    .QN(_024_));
 DFFR_X1 \rx_cnt[3]$_DFF_PN0_  (.D(_009_),
    .RN(net2),
    .CK(clknet_3_3__leaf_clk),
    .Q(\rx_cnt[3] ),
    .QN(_025_));
 DFFR_X1 \rx_cnt[4]$_DFF_PN0_  (.D(_010_),
    .RN(net2),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[4] ),
    .QN(_026_));
 DFFR_X1 \rx_cnt[5]$_DFF_PN0_  (.D(_011_),
    .RN(net2),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[5] ),
    .QN(_027_));
 DFFR_X1 \rx_cnt[6]$_DFF_PN0_  (.D(_012_),
    .RN(net2),
    .CK(clknet_3_3__leaf_clk),
    .Q(\rx_cnt[6] ),
    .QN(_028_));
 DFFR_X1 \rx_cnt[7]$_DFF_PN0_  (.D(_013_),
    .RN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[7] ),
    .QN(_029_));
 DFFR_X1 \rx_cnt[8]$_DFF_PN0_  (.D(_014_),
    .RN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[8] ),
    .QN(_030_));
 DFFR_X1 \rx_cnt[9]$_DFF_PN0_  (.D(_015_),
    .RN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\rx_cnt[9] ),
    .QN(_031_));
 DFFR_X1 \rx_data[0]$_DFFE_PN0P_  (.D(_093_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net21),
    .QN(_490_));
 DFFR_X1 \rx_data[1]$_DFFE_PN0P_  (.D(_092_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net22),
    .QN(_491_));
 DFFR_X1 \rx_data[2]$_DFFE_PN0P_  (.D(_091_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net23),
    .QN(_492_));
 DFFR_X1 \rx_data[3]$_DFFE_PN0P_  (.D(_090_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net24),
    .QN(_493_));
 DFFR_X1 \rx_data[4]$_DFFE_PN0P_  (.D(_089_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net25),
    .QN(_494_));
 DFFR_X1 \rx_data[5]$_DFFE_PN0P_  (.D(_088_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net26),
    .QN(_495_));
 DFFR_X1 \rx_data[6]$_DFFE_PN0P_  (.D(_087_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net27),
    .QN(_496_));
 DFFR_X1 \rx_data[7]$_DFFE_PN0P_  (.D(_134_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net28),
    .QN(_462_));
 DFFR_X1 \rx_errors[0]$_DFFE_PN0P_  (.D(_127_),
    .RN(net2),
    .CK(clknet_3_5__leaf_clk),
    .Q(net29),
    .QN(_467_));
 DFFR_X1 \rx_errors[1]$_DFFE_PN0P_  (.D(_128_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(net30),
    .QN(_466_));
 DFFR_X1 \rx_shift[0]$_DFFE_PN0P_  (.D(_125_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[0] ),
    .QN(_468_));
 DFFR_X1 \rx_shift[1]$_DFFE_PN0P_  (.D(_124_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[1] ),
    .QN(_469_));
 DFFR_X1 \rx_shift[2]$_DFFE_PN0P_  (.D(_123_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[2] ),
    .QN(_470_));
 DFFR_X1 \rx_shift[3]$_DFFE_PN0P_  (.D(_122_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(\rx_shift[3] ),
    .QN(_471_));
 DFFR_X1 \rx_shift[4]$_DFFE_PN0P_  (.D(_121_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[4] ),
    .QN(_472_));
 DFFR_X1 \rx_shift[5]$_DFFE_PN0P_  (.D(_120_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[5] ),
    .QN(_473_));
 DFFR_X1 \rx_shift[6]$_DFFE_PN0P_  (.D(_119_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[6] ),
    .QN(_474_));
 DFFR_X1 \rx_shift[7]$_DFFE_PN0P_  (.D(_129_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(\rx_shift[7] ),
    .QN(_507_));
 DFFS_X1 \rx_state[0]$_DFF_PN1_  (.D(_068_),
    .SN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_state[0] ),
    .QN(_506_));
 DFFR_X1 \rx_state[1]$_DFF_PN0_  (.D(_069_),
    .RN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_state[1] ),
    .QN(_045_));
 DFFR_X1 \rx_state[2]$_DFF_PN0_  (.D(_070_),
    .RN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_state[2] ),
    .QN(_044_));
 DFFR_X1 \rx_state[3]$_DFF_PN0_  (.D(_071_),
    .RN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\rx_state[3] ),
    .QN(_508_));
 DFFS_X1 \rx_sync$_DFF_PN1_  (.D(rx_sync_d),
    .SN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(rx_sync),
    .QN(_038_));
 DFFS_X1 \rx_sync_d$_DFF_PN1_  (.D(net3),
    .SN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(rx_sync_d),
    .QN(_510_));
 DFFR_X1 \rx_valid$_DFF_PN0_  (.D(_016_),
    .RN(net48),
    .CK(clknet_3_7__leaf_clk),
    .Q(net31),
    .QN(_509_));
 DFFR_X1 \tx_bits_left[0]$_DFFE_PN0P_  (.D(_077_),
    .RN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_bits_left[0] ),
    .QN(_057_));
 DFFR_X1 \tx_bits_left[1]$_DFFE_PN0P_  (.D(_076_),
    .RN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_bits_left[1] ),
    .QN(_058_));
 DFFR_X1 \tx_bits_left[2]$_DFFE_PN0P_  (.D(_075_),
    .RN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_bits_left[2] ),
    .QN(_035_));
 DFFR_X1 \tx_bits_left[3]$_DFFE_PN0P_  (.D(_074_),
    .RN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_bits_left[3] ),
    .QN(_036_));
 DFFR_X1 \tx_bits_left[4]$_DFFE_PN0P_  (.D(_132_),
    .RN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_bits_left[4] ),
    .QN(_037_));
 DFFR_X1 \tx_cnt[0]$_DFFE_PN0P_  (.D(_108_),
    .RN(net2),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[0] ),
    .QN(_034_));
 DFFR_X1 \tx_cnt[10]$_DFFE_PN0P_  (.D(_098_),
    .RN(net48),
    .CK(clknet_3_3__leaf_clk),
    .Q(\tx_cnt[10] ),
    .QN(_485_));
 DFFR_X1 \tx_cnt[11]$_DFFE_PN0P_  (.D(_097_),
    .RN(net48),
    .CK(clknet_3_6__leaf_clk),
    .Q(\tx_cnt[11] ),
    .QN(_486_));
 DFFR_X1 \tx_cnt[12]$_DFFE_PN0P_  (.D(_096_),
    .RN(net2),
    .CK(clknet_3_3__leaf_clk),
    .Q(\tx_cnt[12] ),
    .QN(_487_));
 DFFR_X1 \tx_cnt[13]$_DFFE_PN0P_  (.D(_095_),
    .RN(net2),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_cnt[13] ),
    .QN(_488_));
 DFFR_X1 \tx_cnt[14]$_DFFE_PN0P_  (.D(_094_),
    .RN(net2),
    .CK(clknet_3_3__leaf_clk),
    .Q(\tx_cnt[14] ),
    .QN(_489_));
 DFFR_X1 \tx_cnt[15]$_DFFE_PN0P_  (.D(_135_),
    .RN(net2),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_cnt[15] ),
    .QN(_461_));
 DFFR_X1 \tx_cnt[1]$_DFFE_PN0P_  (.D(_107_),
    .RN(net2),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_cnt[1] ),
    .QN(_512_));
 DFFR_X1 \tx_cnt[2]$_DFFE_PN0P_  (.D(_106_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[2] ),
    .QN(_481_));
 DFFR_X1 \tx_cnt[3]$_DFFE_PN0P_  (.D(_105_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[3] ),
    .QN(_482_));
 DFFR_X1 \tx_cnt[4]$_DFFE_PN0P_  (.D(_104_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[4] ),
    .QN(_039_));
 DFFR_X1 \tx_cnt[5]$_DFFE_PN0P_  (.D(_103_),
    .RN(net2),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[5] ),
    .QN(_040_));
 DFFR_X1 \tx_cnt[6]$_DFFE_PN0P_  (.D(_102_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[6] ),
    .QN(_483_));
 DFFR_X1 \tx_cnt[7]$_DFFE_PN0P_  (.D(_101_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[7] ),
    .QN(_041_));
 DFFR_X1 \tx_cnt[8]$_DFFE_PN0P_  (.D(_100_),
    .RN(net48),
    .CK(clknet_3_2__leaf_clk),
    .Q(\tx_cnt[8] ),
    .QN(_042_));
 DFFR_X1 \tx_cnt[9]$_DFFE_PN0P_  (.D(_099_),
    .RN(net48),
    .CK(clknet_3_4__leaf_clk),
    .Q(\tx_cnt[9] ),
    .QN(_484_));
 DFFS_X1 \tx_frame[0]$_DFFE_PN1P_  (.D(_086_),
    .SN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_frame[0] ),
    .QN(_497_));
 DFFS_X1 \tx_frame[1]$_DFFE_PN1P_  (.D(_085_),
    .SN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_frame[1] ),
    .QN(_498_));
 DFFS_X1 \tx_frame[2]$_DFFE_PN1P_  (.D(_084_),
    .SN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_frame[2] ),
    .QN(_499_));
 DFFS_X1 \tx_frame[3]$_DFFE_PN1P_  (.D(_083_),
    .SN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_frame[3] ),
    .QN(_500_));
 DFFS_X1 \tx_frame[4]$_DFFE_PN1P_  (.D(_082_),
    .SN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_frame[4] ),
    .QN(_501_));
 DFFS_X1 \tx_frame[5]$_DFFE_PN1P_  (.D(_081_),
    .SN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_frame[5] ),
    .QN(_502_));
 DFFS_X1 \tx_frame[6]$_DFFE_PN1P_  (.D(_080_),
    .SN(net47),
    .CK(clknet_3_1__leaf_clk),
    .Q(\tx_frame[6] ),
    .QN(_503_));
 DFFS_X1 \tx_frame[7]$_DFFE_PN1P_  (.D(_079_),
    .SN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_frame[7] ),
    .QN(_504_));
 DFFS_X1 \tx_frame[8]$_DFFE_PN1P_  (.D(_078_),
    .SN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_frame[8] ),
    .QN(_505_));
 DFFS_X1 \tx_frame[9]$_DFFE_PN1P_  (.D(_133_),
    .SN(net47),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_frame[9] ),
    .QN(_463_));
 DFFS_X1 \tx_line$_DFFE_PN1P_  (.D(_131_),
    .SN(net2),
    .CK(clknet_3_0__leaf_clk),
    .Q(net32),
    .QN(_464_));
 DFFS_X1 \tx_state[0]$_DFF_PN1_  (.D(_072_),
    .SN(net2),
    .CK(clknet_3_0__leaf_clk),
    .Q(net33),
    .QN(_043_));
 DFFR_X1 \tx_state[1]$_DFF_PN0_  (.D(_073_),
    .RN(net2),
    .CK(clknet_3_0__leaf_clk),
    .Q(\tx_state[1] ),
    .QN(_046_));
endmodule
