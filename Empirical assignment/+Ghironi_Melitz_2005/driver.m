%
% Status : main Dynare file
%
% Warning : this file is generated automatically by Dynare
%           from model file (.mod)

clearvars -global
clear_persistent_variables(fileparts(which('dynare')), false)
tic0 = tic;
% Define global variables.
global M_ options_ oo_ estim_params_ bayestopt_ dataset_ dataset_info estimation_info
options_ = [];
M_.fname = 'Ghironi_Melitz_2005';
M_.dynare_version = '6.5';
oo_.dynare_version = '6.5';
options_.dynare_version = '6.5';
%
% Some global variables initialization
%
global_initialization;
M_.exo_names = cell(2,1);
M_.exo_names_tex = cell(2,1);
M_.exo_names_long = cell(2,1);
M_.exo_names(1) = {'eps_Z'};
M_.exo_names_tex(1) = {'{\varepsilon_{Z}}'};
M_.exo_names_long(1) = {'Productivity shock - home economy'};
M_.exo_names(2) = {'eps_Z_'};
M_.exo_names_tex(2) = {'{\varepsilon^{\star}_{Z}}'};
M_.exo_names_long(2) = {'Productivity shock - foreign economy'};
M_.endo_names = cell(35,1);
M_.endo_names_tex = cell(35,1);
M_.endo_names_long = cell(35,1);
M_.endo_names(1) = {'ztilded'};
M_.endo_names_tex(1) = {'{{}\tilde z_{D}}'};
M_.endo_names_long(1) = {'Average productivity level - home economy'};
M_.endo_names(2) = {'ztilded_'};
M_.endo_names_tex(2) = {'{{}\tilde z^{\star}_{D}}'};
M_.endo_names_long(2) = {'Average productivity level - foreign economy'};
M_.endo_names(3) = {'ztildex'};
M_.endo_names_tex(3) = {'{{}\tilde z_{X}}'};
M_.endo_names_long(3) = {'Average productivity level exporters - home economy'};
M_.endo_names(4) = {'ztildex_'};
M_.endo_names_tex(4) = {'{{}\tilde z^{\star}_{X}}'};
M_.endo_names_long(4) = {'Average productivity level exporters - foreign economy'};
M_.endo_names(5) = {'zx'};
M_.endo_names_tex(5) = {'{z_{X}}'};
M_.endo_names_long(5) = {'Productivity cutoff level - home economy'};
M_.endo_names(6) = {'zx_'};
M_.endo_names_tex(6) = {'{z^{\star}_{X}}'};
M_.endo_names_long(6) = {'Productivity cutoff level - foreign economy'};
M_.endo_names(7) = {'w'};
M_.endo_names_tex(7) = {'{w}'};
M_.endo_names_long(7) = {'Real wage - home economy'};
M_.endo_names(8) = {'w_'};
M_.endo_names_tex(8) = {'{w^{\star}}'};
M_.endo_names_long(8) = {'Real wage - foreign economy'};
M_.endo_names(9) = {'rhotilded'};
M_.endo_names_tex(9) = {'{{}\tilde \rho_{D}}'};
M_.endo_names_long(9) = {'Average relative prices of home producers in the home market'};
M_.endo_names(10) = {'rhotilded_'};
M_.endo_names_tex(10) = {'{{}\tilde \rho^{\star}_{D}}'};
M_.endo_names_long(10) = {'Average relative prices of foreign producers in the foreign market'};
M_.endo_names(11) = {'rhotildex'};
M_.endo_names_tex(11) = {'{{}\tilde \rho_{X}}'};
M_.endo_names_long(11) = {'Average relative prices of foreign exporters in the home market'};
M_.endo_names(12) = {'rhotildex_'};
M_.endo_names_tex(12) = {'{{}\tilde \rho^{\star}_{X}}'};
M_.endo_names_long(12) = {'Average relative prices of home exporters in the foreign market'};
M_.endo_names(13) = {'dtilde'};
M_.endo_names_tex(13) = {'{{}\tilde d}'};
M_.endo_names_long(13) = {'Average total profits of home and foreign firms - home economy'};
M_.endo_names(14) = {'dtilde_'};
M_.endo_names_tex(14) = {'{{}\tilde d^{\star}}'};
M_.endo_names_long(14) = {'Average total profits of home and foreign firms - foreign economy'};
M_.endo_names(15) = {'dtilded'};
M_.endo_names_tex(15) = {'{{}\tilde d_{D}}'};
M_.endo_names_long(15) = {'Average firm profit earned from domestic sales for all home producers'};
M_.endo_names(16) = {'dtilded_'};
M_.endo_names_tex(16) = {'{{}\tilde d^{\star}_{D}}'};
M_.endo_names_long(16) = {'Average firm profit earned from domestic sales for all foreign producers'};
M_.endo_names(17) = {'dtildex'};
M_.endo_names_tex(17) = {'{{}\tilde d_{X}}'};
M_.endo_names_long(17) = {'Average firm export profits for all home exporters'};
M_.endo_names(18) = {'dtildex_'};
M_.endo_names_tex(18) = {'{{}\tilde d^{\star}_{X}}'};
M_.endo_names_long(18) = {'Average firm export profits for all foreign exporters'};
M_.endo_names(19) = {'Ne'};
M_.endo_names_tex(19) = {'{N_{E}}'};
M_.endo_names_long(19) = {'Mass of entrants - home economy'};
M_.endo_names(20) = {'Ne_'};
M_.endo_names_tex(20) = {'{N^{\star}_{E}}'};
M_.endo_names_long(20) = {'Mass of entrants - foreign economy'};
M_.endo_names(21) = {'Nd'};
M_.endo_names_tex(21) = {'{N_{D}}'};
M_.endo_names_long(21) = {'Number of home-producing firms - home economy'};
M_.endo_names(22) = {'Nd_'};
M_.endo_names_tex(22) = {'{N^{\star}_{D}}'};
M_.endo_names_long(22) = {'Number of home-producing firms - foreign economy'};
M_.endo_names(23) = {'Nx'};
M_.endo_names_tex(23) = {'{N_{X}}'};
M_.endo_names_long(23) = {'Number of home firms exporting to foreign market'};
M_.endo_names(24) = {'Nx_'};
M_.endo_names_tex(24) = {'{N^{\star}_{X}}'};
M_.endo_names_long(24) = {'Number of foreign firms exporting to home market'};
M_.endo_names(25) = {'r'};
M_.endo_names_tex(25) = {'{r}'};
M_.endo_names_long(25) = {'Interest rate on holdings of bonds - home economy'};
M_.endo_names(26) = {'r_'};
M_.endo_names_tex(26) = {'{r^{\star}}'};
M_.endo_names_long(26) = {'Interest rate on holdings of bonds - home economy'};
M_.endo_names(27) = {'vtilde'};
M_.endo_names_tex(27) = {'{{}\tilde v}'};
M_.endo_names_long(27) = {'Present discounted value of home firms expected stream of profits'};
M_.endo_names(28) = {'vtilde_'};
M_.endo_names_tex(28) = {'{{}\tilde v^{\star}}'};
M_.endo_names_long(28) = {'Present discounted value of home firms expected stream of profits'};
M_.endo_names(29) = {'C'};
M_.endo_names_tex(29) = {'{C}'};
M_.endo_names_long(29) = {'Consumption - home economy'};
M_.endo_names(30) = {'C_'};
M_.endo_names_tex(30) = {'{C^{\star}}'};
M_.endo_names_long(30) = {'Consumption - foreign economy'};
M_.endo_names(31) = {'Z'};
M_.endo_names_tex(31) = {'{Z}'};
M_.endo_names_long(31) = {'Aggregate labor productivity - home economy'};
M_.endo_names(32) = {'Z_'};
M_.endo_names_tex(32) = {'{Z^{\star}}'};
M_.endo_names_long(32) = {'Aggregate labor productivity - foreign economy'};
M_.endo_names(33) = {'Q'};
M_.endo_names_tex(33) = {'{Q}'};
M_.endo_names_long(33) = {'Real exchange rate - welfare based'};
M_.endo_names(34) = {'Qtilde'};
M_.endo_names_tex(34) = {'{{}\tilde Q}'};
M_.endo_names_long(34) = {'Real exchange rate - empirical'};
M_.endo_names(35) = {'TOL'};
M_.endo_names_tex(35) = {'{TOL}'};
M_.endo_names_long(35) = {'Terms of labor'};
M_.endo_partitions = struct();
M_.param_names = cell(17,1);
M_.param_names_tex = cell(17,1);
M_.param_names_long = cell(17,1);
M_.param_names(1) = {'theta'};
M_.param_names_tex(1) = {'{\theta}'};
M_.param_names_long(1) = {'elasticity of subsitution across goods'};
M_.param_names(2) = {'k'};
M_.param_names_tex(2) = {'{k}'};
M_.param_names_long(2) = {'shape parameter'};
M_.param_names(3) = {'delta'};
M_.param_names_tex(3) = {'{\delta}'};
M_.param_names_long(3) = {'exogenous exit rate'};
M_.param_names(4) = {'gamma'};
M_.param_names_tex(4) = {'{\gamma}'};
M_.param_names_long(4) = {'relative risk aversion'};
M_.param_names(5) = {'betaa'};
M_.param_names_tex(5) = {'{\beta}'};
M_.param_names_long(5) = {'discount factor'};
M_.param_names(6) = {'tau'};
M_.param_names_tex(6) = {'{\tau}'};
M_.param_names_long(6) = {'iceberg cost'};
M_.param_names(7) = {'zmin'};
M_.param_names_tex(7) = {'{z_{min}}'};
M_.param_names_long(7) = {'minimum relative prod - home'};
M_.param_names(8) = {'zmin_'};
M_.param_names_tex(8) = {'{z^{\star}_{min}}'};
M_.param_names_long(8) = {'minimum relative prod - foreign'};
M_.param_names(9) = {'fe'};
M_.param_names_tex(9) = {'{f_{E}}'};
M_.param_names_long(9) = {'entry cost - home'};
M_.param_names(10) = {'fe_'};
M_.param_names_tex(10) = {'{f^{\star}_{E}}'};
M_.param_names_long(10) = {'entry cost - foreign'};
M_.param_names(11) = {'fx'};
M_.param_names_tex(11) = {'{f_{X}}'};
M_.param_names_long(11) = {'fixed cost of exporting - home'};
M_.param_names(12) = {'fx_'};
M_.param_names_tex(12) = {'{f^{\star}_{X}}'};
M_.param_names_long(12) = {'fixed cost of exporting - foreign'};
M_.param_names(13) = {'L'};
M_.param_names_tex(13) = {'{L}'};
M_.param_names_long(13) = {'Labour supply - home'};
M_.param_names(14) = {'L_'};
M_.param_names_tex(14) = {'{L^{\star}}'};
M_.param_names_long(14) = {'Labour supply - foreign'};
M_.param_names(15) = {'rhoZ'};
M_.param_names_tex(15) = {'{\rho_{Z}}'};
M_.param_names_long(15) = {'Productivity AR process parameter - home'};
M_.param_names(16) = {'rhoZ_'};
M_.param_names_tex(16) = {'{\rho^{\star}_{Z}}'};
M_.param_names_long(16) = {'Productivity AR process parameter - foreign'};
M_.param_names(17) = {'fx_share'};
M_.param_names_tex(17) = {'{FCshare}'};
M_.param_names_long(17) = {'Share of fixed cost as share of flow value of entry cost'};
M_.param_partitions = struct();
M_.exo_det_nbr = 0;
M_.exo_nbr = 2;
M_.endo_nbr = 35;
M_.param_nbr = 17;
M_.orig_endo_nbr = 35;
M_.aux_vars = [];
M_.Sigma_e = zeros(2, 2);
M_.Correlation_matrix = eye(2, 2);
M_.H = 0;
M_.Correlation_matrix_ME = 1;
M_.sigma_e_is_diagonal = true;
M_.det_shocks = [];
M_.surprise_shocks = [];
M_.learnt_shocks = [];
M_.learnt_endval = [];
M_.heteroskedastic_shocks.Qvalue_orig = [];
M_.heteroskedastic_shocks.Qscale_orig = [];
M_.matched_irfs = {};
M_.matched_irfs_weights = {};
options_.linear = false;
options_.block = false;
options_.bytecode = false;
options_.use_dll = false;
options_.ramsey_policy = false;
options_.discretionary_policy = false;
M_.eq_nbr = 35;
M_.ramsey_orig_eq_nbr = 0;
M_.ramsey_orig_endo_nbr = 0;
M_.set_auxiliary_variables = exist(['./+' M_.fname '/set_auxiliary_variables.m'], 'file') == 2;
M_.epilogue_names = {};
M_.epilogue_var_list_ = {};
M_.orig_maximum_endo_lag = 1;
M_.orig_maximum_endo_lead = 1;
M_.orig_maximum_exo_lag = 0;
M_.orig_maximum_exo_lead = 0;
M_.orig_maximum_exo_det_lag = 0;
M_.orig_maximum_exo_det_lead = 0;
M_.orig_maximum_lag = 1;
M_.orig_maximum_lead = 1;
M_.orig_maximum_lag_with_diffs_expanded = 1;
M_.lead_lag_incidence = [
 0 7 0;
 0 8 0;
 0 9 0;
 0 10 0;
 0 11 0;
 0 12 0;
 0 13 0;
 0 14 0;
 0 15 0;
 0 16 0;
 0 17 0;
 0 18 0;
 0 19 42;
 0 20 43;
 0 21 0;
 0 22 0;
 0 23 0;
 0 24 0;
 1 25 0;
 2 26 0;
 3 27 0;
 4 28 0;
 0 29 0;
 0 30 0;
 0 31 0;
 0 32 0;
 0 33 44;
 0 34 45;
 0 35 46;
 0 36 47;
 5 37 0;
 6 38 0;
 0 39 0;
 0 40 0;
 0 41 0;]';
M_.nstatic = 23;
M_.nfwrd   = 6;
M_.npred   = 6;
M_.nboth   = 0;
M_.nsfwrd   = 6;
M_.nspred   = 6;
M_.ndynamic   = 12;
M_.dynamic_tmp_nbr = [36; 14; 0; 0; ];
M_.equations_tags = {
  1 , 'name' , 'Price indices - home economy' ;
  2 , 'name' , 'Price indices - foreign economy' ;
  3 , 'name' , 'Average real domestic price - home economy' ;
  4 , 'name' , 'Average real domestic price - foreign economy' ;
  5 , 'name' , 'Average real export price - home economy' ;
  6 , 'name' , 'Average real export price - foreign economy' ;
  7 , 'name' , 'Average total profits of home firms' ;
  8 , 'name' , 'Average total profits of foreign firms' ;
  9 , 'name' , 'Average profits earned from domestic sales - home economy' ;
  10 , 'name' , 'Average profits earned from domestic sales - foreign economy' ;
  11 , 'name' , 'Free entry condition - home economy' ;
  12 , 'name' , 'Free entry condition - foreign economy' ;
  13 , 'name' , 'Zero-profit export cutoffs - home economy' ;
  14 , 'name' , 'Zero-profit export cutoffs - foreign economy' ;
  15 , 'name' , 'Share of exporting firms - home economy' ;
  16 , 'name' , 'Share of exporting firms - foreign economy' ;
  17 , 'name' , 'Number of firms - home economy' ;
  18 , 'name' , 'Number of firms - home economy' ;
  19 , 'name' , 'Euler equation (bonds) - home economy' ;
  20 , 'name' , 'Euler equation (bonds) - foreign economy' ;
  21 , 'name' , 'Euler equation (shares) - home economy' ;
  22 , 'name' , 'Euler equation (shares) - foreign economy' ;
  23 , 'name' , 'Aggregate accounting - home economy' ;
  24 , 'name' , 'Aggregate accounting - foreign economy' ;
  25 , 'name' , 'Real exchange rate - welfare based' ;
  26 , 'name' , 'Definition terms of labor (eq. (4))' ;
  27 , 'name' , 'Link between empirical and theoretical exchange rate measures (p. 880)' ;
  28 , 'name' , 'Aggregate productivity - home economy' ;
  29 , 'name' , 'Aggregate productivity - foreign economy' ;
  30 , 'name' , 'Relation average and cutoff productivity - home economy' ;
  31 , 'name' , 'Relation average and cutoff productivity - foreign economy' ;
  32 , 'name' , 'Average productivity - home economy' ;
  33 , 'name' , 'Average productivity - foreign economy' ;
  34 , 'name' , 'Export cut-off productivities - home economy' ;
  35 , 'name' , 'Export cut-off productivities - foreign economy' ;
};
M_.mapping.ztilded.eqidx = [3 26 30 ];
M_.mapping.ztilded_.eqidx = [4 26 31 ];
M_.mapping.ztildex.eqidx = [5 15 26 32 34 ];
M_.mapping.ztildex_.eqidx = [6 16 26 33 35 ];
M_.mapping.zx.eqidx = [34 ];
M_.mapping.zx_.eqidx = [35 ];
M_.mapping.w.eqidx = [3 5 11 13 23 32 ];
M_.mapping.w_.eqidx = [4 6 12 14 24 33 ];
M_.mapping.rhotilded.eqidx = [1 3 9 ];
M_.mapping.rhotilded_.eqidx = [2 4 10 ];
M_.mapping.rhotildex.eqidx = [2 5 25 ];
M_.mapping.rhotildex_.eqidx = [1 6 25 ];
M_.mapping.dtilde.eqidx = [7 21 23 ];
M_.mapping.dtilde_.eqidx = [8 22 24 ];
M_.mapping.dtilded.eqidx = [7 9 ];
M_.mapping.dtilded_.eqidx = [8 10 ];
M_.mapping.dtildex.eqidx = [7 13 ];
M_.mapping.dtildex_.eqidx = [8 14 ];
M_.mapping.Ne.eqidx = [17 23 ];
M_.mapping.Ne_.eqidx = [18 24 ];
M_.mapping.Nd.eqidx = [1 7 15 17 23 26 27 ];
M_.mapping.Nd_.eqidx = [2 8 16 18 24 26 27 ];
M_.mapping.Nx.eqidx = [2 7 15 25 26 27 ];
M_.mapping.Nx_.eqidx = [1 8 16 25 26 27 ];
M_.mapping.r.eqidx = [19 ];
M_.mapping.r_.eqidx = [20 ];
M_.mapping.vtilde.eqidx = [11 21 23 ];
M_.mapping.vtilde_.eqidx = [12 22 24 ];
M_.mapping.C.eqidx = [9 19 21 23 25 33 ];
M_.mapping.C_.eqidx = [10 20 22 24 25 32 ];
M_.mapping.Z.eqidx = [3 5 11 13 28 32 ];
M_.mapping.Z_.eqidx = [4 6 12 14 29 33 ];
M_.mapping.Q.eqidx = [5 6 25 27 32 33 ];
M_.mapping.Qtilde.eqidx = [26 27 ];
M_.mapping.TOL.eqidx = [26 ];
M_.mapping.eps_Z.eqidx = [28 ];
M_.mapping.eps_Z_.eqidx = [29 ];
M_.static_and_dynamic_models_differ = false;
M_.has_external_function = false;
M_.block_structure.time_recursive = false;
M_.block_structure.block(1).Simulation_Type = 1;
M_.block_structure.block(1).endo_nbr = 4;
M_.block_structure.block(1).mfs = 4;
M_.block_structure.block(1).equation = [ 28 29 30 31];
M_.block_structure.block(1).variable = [ 31 32 1 2];
M_.block_structure.block(1).is_linear = true;
M_.block_structure.block(1).NNZDerivatives = 6;
M_.block_structure.block(1).bytecode_jacob_cols_to_sparse = [1 2 5 6 7 8 ];
M_.block_structure.block(2).Simulation_Type = 8;
M_.block_structure.block(2).endo_nbr = 25;
M_.block_structure.block(2).mfs = 18;
M_.block_structure.block(2).equation = [ 5 13 14 4 3 9 10 6 11 12 15 16 25 1 2 17 18 23 24 7 8 21 22 33 32];
M_.block_structure.block(2).variable = [ 11 17 18 10 9 15 16 33 7 8 3 4 24 12 23 21 22 19 20 13 14 27 28 29 30];
M_.block_structure.block(2).is_linear = false;
M_.block_structure.block(2).NNZDerivatives = 86;
M_.block_structure.block(2).bytecode_jacob_cols_to_sparse = [9 10 11 12 0 0 0 0 0 0 0 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 49 50 51 52 53 54 ];
M_.block_structure.block(3).Simulation_Type = 1;
M_.block_structure.block(3).endo_nbr = 3;
M_.block_structure.block(3).mfs = 3;
M_.block_structure.block(3).equation = [ 34 35 27];
M_.block_structure.block(3).variable = [ 5 6 34];
M_.block_structure.block(3).is_linear = true;
M_.block_structure.block(3).NNZDerivatives = 3;
M_.block_structure.block(3).bytecode_jacob_cols_to_sparse = [4 5 6 ];
M_.block_structure.block(4).Simulation_Type = 3;
M_.block_structure.block(4).endo_nbr = 1;
M_.block_structure.block(4).mfs = 1;
M_.block_structure.block(4).equation = [ 26];
M_.block_structure.block(4).variable = [ 35];
M_.block_structure.block(4).is_linear = false;
M_.block_structure.block(4).NNZDerivatives = 1;
M_.block_structure.block(4).bytecode_jacob_cols_to_sparse = [1 ];
M_.block_structure.block(5).Simulation_Type = 3;
M_.block_structure.block(5).endo_nbr = 1;
M_.block_structure.block(5).mfs = 1;
M_.block_structure.block(5).equation = [ 20];
M_.block_structure.block(5).variable = [ 26];
M_.block_structure.block(5).is_linear = true;
M_.block_structure.block(5).NNZDerivatives = 1;
M_.block_structure.block(5).bytecode_jacob_cols_to_sparse = [1 ];
M_.block_structure.block(6).Simulation_Type = 3;
M_.block_structure.block(6).endo_nbr = 1;
M_.block_structure.block(6).mfs = 1;
M_.block_structure.block(6).equation = [ 19];
M_.block_structure.block(6).variable = [ 25];
M_.block_structure.block(6).is_linear = true;
M_.block_structure.block(6).NNZDerivatives = 1;
M_.block_structure.block(6).bytecode_jacob_cols_to_sparse = [1 ];
M_.block_structure.block(1).g1_sparse_rowval = int32([]);
M_.block_structure.block(1).g1_sparse_colval = int32([]);
M_.block_structure.block(1).g1_sparse_colptr = int32([]);
M_.block_structure.block(2).g1_sparse_rowval = int32([9 10 9 10 1 6 8 17 18 2 6 7 8 11 13 18 1 3 8 12 14 17 4 6 8 18 1 5 17 5 6 7 14 1 6 7 4 6 8 13 4 7 9 11 13 5 8 10 12 14 11 12 11 13 12 14 2 11 15 3 12 16 6 11 13 15 17 6 12 14 16 18 15 16 15 16 15 16 ]);
M_.block_structure.block(2).g1_sparse_colval = int32([9 10 11 12 19 19 19 19 19 20 20 20 20 20 20 20 21 21 21 21 21 21 22 22 22 22 23 23 23 24 24 24 24 25 25 25 26 26 26 26 27 27 27 27 27 28 28 28 28 28 29 30 31 31 32 32 33 33 33 34 34 34 35 35 35 35 35 36 36 36 36 36 49 50 51 52 53 54 ]);
M_.block_structure.block(2).g1_sparse_colptr = int32([1 1 1 1 1 1 1 1 1 2 3 4 5 5 5 5 5 5 5 10 17 23 27 30 34 37 41 46 51 52 53 55 57 60 63 68 73 73 73 73 73 73 73 73 73 73 73 73 73 74 75 76 77 78 79 ]);
M_.block_structure.block(3).g1_sparse_rowval = int32([]);
M_.block_structure.block(3).g1_sparse_colval = int32([]);
M_.block_structure.block(3).g1_sparse_colptr = int32([]);
M_.block_structure.block(4).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.block(5).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(5).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(5).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.block(6).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(6).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(6).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.variable_reordered = [ 31 32 1 2 11 17 18 10 9 15 16 33 7 8 3 4 24 12 23 21 22 19 20 13 14 27 28 29 30 5 6 34 35 26 25];
M_.block_structure.equation_reordered = [ 28 29 30 31 5 13 14 4 3 9 10 6 11 12 15 16 25 1 2 17 18 23 24 7 8 21 22 33 32 34 35 27 26 20 19];
M_.block_structure.incidence(1).lead_lag = -1;
M_.block_structure.incidence(1).sparse_IM = [
 17 19;
 17 21;
 18 20;
 18 22;
 28 31;
 29 32;
];
M_.block_structure.incidence(2).lead_lag = 0;
M_.block_structure.incidence(2).sparse_IM = [
 1 9;
 1 12;
 1 21;
 1 24;
 2 10;
 2 11;
 2 22;
 2 23;
 3 1;
 3 7;
 3 9;
 3 31;
 4 2;
 4 8;
 4 10;
 4 32;
 5 3;
 5 7;
 5 11;
 5 31;
 5 33;
 6 4;
 6 8;
 6 12;
 6 32;
 6 33;
 7 13;
 7 15;
 7 17;
 7 21;
 7 23;
 8 14;
 8 16;
 8 18;
 8 22;
 8 24;
 9 9;
 9 15;
 9 29;
 10 10;
 10 16;
 10 30;
 11 7;
 11 27;
 11 31;
 12 8;
 12 28;
 12 32;
 13 7;
 13 17;
 13 31;
 14 8;
 14 18;
 14 32;
 15 3;
 15 21;
 15 23;
 16 4;
 16 22;
 16 24;
 17 21;
 18 22;
 19 25;
 19 29;
 20 26;
 20 30;
 21 27;
 21 29;
 22 28;
 22 30;
 23 7;
 23 13;
 23 19;
 23 21;
 23 27;
 23 29;
 24 8;
 24 14;
 24 20;
 24 22;
 24 28;
 24 30;
 25 11;
 25 12;
 25 23;
 25 24;
 25 29;
 25 30;
 25 33;
 26 1;
 26 2;
 26 3;
 26 4;
 26 21;
 26 22;
 26 23;
 26 24;
 26 34;
 26 35;
 27 21;
 27 22;
 27 23;
 27 24;
 27 33;
 27 34;
 28 31;
 29 32;
 30 1;
 31 2;
 32 3;
 32 7;
 32 30;
 32 31;
 32 33;
 33 4;
 33 8;
 33 29;
 33 32;
 33 33;
 34 3;
 34 5;
 35 4;
 35 6;
];
M_.block_structure.incidence(3).lead_lag = 1;
M_.block_structure.incidence(3).sparse_IM = [
 19 29;
 20 30;
 21 13;
 21 27;
 21 29;
 22 14;
 22 28;
 22 30;
];
M_.block_structure.dyn_tmp_nbr = 34;
M_.state_var = [31 32 21 22 19 20 ];
M_.maximum_lag = 1;
M_.maximum_lead = 1;
M_.maximum_endo_lag = 1;
M_.maximum_endo_lead = 1;
oo_.steady_state = zeros(35, 1);
M_.maximum_exo_lag = 0;
M_.maximum_exo_lead = 0;
oo_.exo_steady_state = zeros(2, 1);
M_.params = NaN(17, 1);
M_.endo_trends = struct('deflator', cell(35, 1), 'log_deflator', cell(35, 1), 'growth_factor', cell(35, 1), 'log_growth_factor', cell(35, 1));
M_.NNZDerivatives = [139; -1; -1; ];
M_.dynamic_g1_sparse_rowval = int32([17 18 17 18 28 29 3 26 30 4 26 31 5 15 26 32 34 6 16 26 33 35 34 35 3 5 11 13 23 32 4 6 12 14 24 33 1 3 9 2 4 10 2 5 25 1 6 25 7 23 8 24 7 9 8 10 7 13 8 14 23 24 1 7 15 17 23 26 27 2 8 16 18 24 26 27 2 7 15 25 26 27 1 8 16 25 26 27 19 20 11 21 23 12 22 24 9 19 21 23 25 33 10 20 22 24 25 32 3 5 11 13 28 32 4 6 12 14 29 33 5 6 25 27 32 33 26 27 26 21 22 21 22 19 21 20 22 28 29 ]);
M_.dynamic_g1_sparse_colval = int32([19 20 21 22 31 32 36 36 36 37 37 37 38 38 38 38 38 39 39 39 39 39 40 41 42 42 42 42 42 42 43 43 43 43 43 43 44 44 44 45 45 45 46 46 46 47 47 47 48 48 49 49 50 50 51 51 52 52 53 53 54 55 56 56 56 56 56 56 56 57 57 57 57 57 57 57 58 58 58 58 58 58 59 59 59 59 59 59 60 61 62 62 62 63 63 63 64 64 64 64 64 64 65 65 65 65 65 65 66 66 66 66 66 66 67 67 67 67 67 67 68 68 68 68 68 68 69 69 70 83 84 97 98 99 99 100 100 106 107 ]);
M_.dynamic_g1_sparse_colptr = int32([1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 3 4 5 5 5 5 5 5 5 5 5 6 7 7 7 7 10 13 18 23 24 25 31 37 40 43 46 49 51 53 55 57 59 61 62 63 70 77 83 89 90 91 94 97 103 109 115 121 127 129 130 130 130 130 130 130 130 130 130 130 130 130 130 131 132 132 132 132 132 132 132 132 132 132 132 132 132 133 134 136 138 138 138 138 138 138 139 140 ]);
M_.lhs = {
'1'; 
'1'; 
'rhotilded'; 
'rhotilded_'; 
'rhotildex'; 
'rhotildex_'; 
'dtilde'; 
'dtilde_'; 
'dtilded'; 
'dtilded_'; 
'vtilde'; 
'vtilde_'; 
'dtildex'; 
'dtildex_'; 
'Nx/Nd'; 
'Nx_/Nd_'; 
'Nd'; 
'Nd_'; 
'C^(-gamma)'; 
'C_^(-gamma)'; 
'vtilde'; 
'vtilde_'; 
'C'; 
'C_'; 
'Q'; 
'Qtilde'; 
'Qtilde'; 
'Z'; 
'Z_'; 
'ztilded'; 
'ztilded_'; 
'ztildex'; 
'ztildex_'; 
'zx'; 
'zx_'; 
};
M_.static_tmp_nbr = [34; 14; 0; 0; ];
M_.block_structure_stat.block(1).Simulation_Type = 3;
M_.block_structure_stat.block(1).endo_nbr = 1;
M_.block_structure_stat.block(1).mfs = 1;
M_.block_structure_stat.block(1).equation = [ 28];
M_.block_structure_stat.block(1).variable = [ 31];
M_.block_structure_stat.block(2).Simulation_Type = 3;
M_.block_structure_stat.block(2).endo_nbr = 1;
M_.block_structure_stat.block(2).mfs = 1;
M_.block_structure_stat.block(2).equation = [ 29];
M_.block_structure_stat.block(2).variable = [ 32];
M_.block_structure_stat.block(3).Simulation_Type = 1;
M_.block_structure_stat.block(3).endo_nbr = 2;
M_.block_structure_stat.block(3).mfs = 2;
M_.block_structure_stat.block(3).equation = [ 30 31];
M_.block_structure_stat.block(3).variable = [ 1 2];
M_.block_structure_stat.block(4).Simulation_Type = 6;
M_.block_structure_stat.block(4).endo_nbr = 25;
M_.block_structure_stat.block(4).mfs = 25;
M_.block_structure_stat.block(4).equation = [ 5 6 7 8 9 10 11 12 13 14 15 16 17 18 4 3 21 22 23 24 25 33 32 1 2];
M_.block_structure_stat.block(4).variable = [ 33 12 13 14 15 16 7 8 17 18 3 4 19 20 10 9 27 28 21 22 23 29 30 24 11];
M_.block_structure_stat.block(5).Simulation_Type = 1;
M_.block_structure_stat.block(5).endo_nbr = 3;
M_.block_structure_stat.block(5).mfs = 3;
M_.block_structure_stat.block(5).equation = [ 34 35 27];
M_.block_structure_stat.block(5).variable = [ 5 6 34];
M_.block_structure_stat.block(6).Simulation_Type = 3;
M_.block_structure_stat.block(6).endo_nbr = 1;
M_.block_structure_stat.block(6).mfs = 1;
M_.block_structure_stat.block(6).equation = [ 26];
M_.block_structure_stat.block(6).variable = [ 35];
M_.block_structure_stat.block(7).Simulation_Type = 3;
M_.block_structure_stat.block(7).endo_nbr = 1;
M_.block_structure_stat.block(7).mfs = 1;
M_.block_structure_stat.block(7).equation = [ 20];
M_.block_structure_stat.block(7).variable = [ 26];
M_.block_structure_stat.block(8).Simulation_Type = 3;
M_.block_structure_stat.block(8).endo_nbr = 1;
M_.block_structure_stat.block(8).mfs = 1;
M_.block_structure_stat.block(8).equation = [ 19];
M_.block_structure_stat.block(8).variable = [ 25];
M_.block_structure_stat.variable_reordered = [ 31 32 1 2 33 12 13 14 15 16 7 8 17 18 3 4 19 20 10 9 27 28 21 22 23 29 30 24 11 5 6 34 35 26 25];
M_.block_structure_stat.equation_reordered = [ 28 29 30 31 5 6 7 8 9 10 11 12 13 14 15 16 17 18 4 3 21 22 23 24 25 33 32 1 2 34 35 27 26 20 19];
M_.block_structure_stat.incidence.sparse_IM = [
 1 9;
 1 12;
 1 21;
 1 24;
 2 10;
 2 11;
 2 22;
 2 23;
 3 1;
 3 7;
 3 9;
 3 31;
 4 2;
 4 8;
 4 10;
 4 32;
 5 3;
 5 7;
 5 11;
 5 31;
 5 33;
 6 4;
 6 8;
 6 12;
 6 32;
 6 33;
 7 13;
 7 15;
 7 17;
 7 21;
 7 23;
 8 14;
 8 16;
 8 18;
 8 22;
 8 24;
 9 9;
 9 15;
 9 29;
 10 10;
 10 16;
 10 30;
 11 7;
 11 27;
 11 31;
 12 8;
 12 28;
 12 32;
 13 7;
 13 17;
 13 31;
 14 8;
 14 18;
 14 32;
 15 3;
 15 21;
 15 23;
 16 4;
 16 22;
 16 24;
 17 19;
 17 21;
 18 20;
 18 22;
 19 25;
 19 29;
 20 26;
 20 30;
 21 13;
 21 27;
 22 14;
 22 28;
 23 7;
 23 13;
 23 19;
 23 21;
 23 27;
 23 29;
 24 8;
 24 14;
 24 20;
 24 22;
 24 28;
 24 30;
 25 11;
 25 12;
 25 23;
 25 24;
 25 29;
 25 30;
 25 33;
 26 1;
 26 2;
 26 3;
 26 4;
 26 21;
 26 22;
 26 23;
 26 24;
 26 34;
 26 35;
 27 21;
 27 22;
 27 23;
 27 24;
 27 33;
 27 34;
 28 31;
 29 32;
 30 1;
 31 2;
 32 3;
 32 7;
 32 30;
 32 31;
 32 33;
 33 4;
 33 8;
 33 29;
 33 32;
 33 33;
 34 3;
 34 5;
 35 4;
 35 6;
];
M_.block_structure_stat.tmp_nbr = 29;
M_.block_structure_stat.block(1).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(3).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(4).g1_sparse_rowval = int32([1 2 21 22 23 2 21 24 3 17 19 4 18 20 3 5 4 6 1 7 9 16 19 23 2 8 10 15 20 22 3 9 4 10 1 11 23 2 12 22 13 19 14 20 6 15 25 5 16 24 7 17 19 8 18 20 3 11 13 19 24 4 12 14 20 25 3 11 21 25 5 19 21 22 6 20 21 23 4 12 21 24 1 21 25 ]);
M_.block_structure_stat.block(4).g1_sparse_colval = int32([1 1 1 1 1 2 2 2 3 3 3 4 4 4 5 5 6 6 7 7 7 7 7 7 8 8 8 8 8 8 9 9 10 10 11 11 11 12 12 12 13 13 14 14 15 15 15 16 16 16 17 17 17 18 18 18 19 19 19 19 19 20 20 20 20 20 21 21 21 21 22 22 22 22 23 23 23 23 24 24 24 24 25 25 25 ]);
M_.block_structure_stat.block(4).g1_sparse_colptr = int32([1 6 9 12 15 17 19 25 31 33 35 38 41 43 45 48 51 54 57 62 67 71 75 79 83 86 ]);
M_.block_structure_stat.block(5).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(6).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(6).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(6).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(7).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(7).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(7).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(8).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(8).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(8).g1_sparse_colptr = int32([1 2 ]);
M_.static_g1_sparse_rowval = int32([3 26 30 4 26 31 5 15 26 32 34 6 16 26 33 35 34 35 3 5 11 13 23 32 4 6 12 14 24 33 1 3 9 2 4 10 2 5 25 1 6 25 7 21 23 8 22 24 7 9 8 10 7 13 8 14 17 23 18 24 1 7 15 17 23 26 27 2 8 16 18 24 26 27 2 7 15 25 26 27 1 8 16 25 26 27 19 20 11 21 23 12 22 24 9 19 23 25 33 10 20 24 25 32 3 5 11 13 28 32 4 6 12 14 29 33 5 6 25 27 32 33 26 27 26 ]);
M_.static_g1_sparse_colval = int32([1 1 1 2 2 2 3 3 3 3 3 4 4 4 4 4 5 6 7 7 7 7 7 7 8 8 8 8 8 8 9 9 9 10 10 10 11 11 11 12 12 12 13 13 13 14 14 14 15 15 16 16 17 17 18 18 19 19 20 20 21 21 21 21 21 21 21 22 22 22 22 22 22 22 23 23 23 23 23 23 24 24 24 24 24 24 25 26 27 27 27 28 28 28 29 29 29 29 29 30 30 30 30 30 31 31 31 31 31 31 32 32 32 32 32 32 33 33 33 33 33 33 34 34 35 ]);
M_.static_g1_sparse_colptr = int32([1 4 7 12 17 18 19 25 31 34 37 40 43 46 49 51 53 55 57 59 61 68 75 81 87 88 89 92 95 100 105 111 117 123 125 126 ]);
M_.params(5) = 0.99;
betaa = M_.params(5);
M_.params(4) = 2.0;
gamma = M_.params(4);
M_.params(3) = 0.025;
delta = M_.params(3);
M_.params(1) = 3.8;
theta = M_.params(1);
M_.params(2) = 3.4;
k = M_.params(2);
M_.params(6) = 1.3;
tau = M_.params(6);
M_.params(7) = 1.0;
zmin = M_.params(7);
M_.params(8) = 1.0;
zmin_ = M_.params(8);
M_.params(9) = 1.0;
fe = M_.params(9);
M_.params(10) = 1.0;
fe_ = M_.params(10);
M_.params(13) = 1.0;
L = M_.params(13);
M_.params(14) = 1.0;
L_ = M_.params(14);
M_.params(15) = 0.9;
rhoZ = M_.params(15);
M_.params(16) = 0.9;
rhoZ_ = M_.params(16);
M_.params(17) = 0.235;
fx_share = M_.params(17);
%
% SHOCKS instructions
%
M_.exo_det_length = 0;
M_.Sigma_e(1, 1) = 0.0001;
steady;
oo_.dr.eigval = check(M_,options_,oo_);
options_.hp_filter = 1600;
options_.irf = 100;
options_.loglinear = true;
options_.nograph = true;
options_.order = 1;
var_list_ = {'C';'C_';'Ne';'Nd';'zx';'Nx';'Ne_';'Nd_';'zx_';'Nx_';'TOL';'Qtilde';'Q';'Z'};
[info, oo_, options_, M_] = stoch_simul(M_, options_, oo_, var_list_);
figure('Name','Replication of Figure III');
Horizon = (1:length(oo_.irfs.C_eps_Z)+1)/4;
zeroline = (zeros(length(oo_.irfs.C_eps_Z)+1,1))';
subplot(4,4,1)
plot(Horizon,[0 , (oo_.irfs.C_eps_Z)*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('C','Fontsize',12);
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([0 0.5])
subplot(4,4,2)
plot(Horizon,[0 , (oo_.irfs.C__eps_Z)*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('C*','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.05]);
subplot(4,4,3)
plot(Horizon,[0 , (oo_.irfs.Ne_eps_Z)*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Ne','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.25 4]);
subplot(4,4,4)
plot(Horizon,[0 , oo_.irfs.Nd_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Nd','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.55]); 
subplot(4,4,5)
plot(Horizon,[0 , oo_.irfs.zx_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('z_{x}','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.17]);
subplot(4,4,6)
plot(Horizon,[0 , oo_.irfs.Nx_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Nx','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.1 0.2]);
subplot(4,4,7)
plot(Horizon,[0 , oo_.irfs.Ne__eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Ne*','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.05]);
subplot(4,4,8)
plot(Horizon,[0 , oo_.irfs.Nd__eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Nd*','Fontsize',12)    
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.05]); 
subplot(4,4,9)
plot(Horizon,[0 , oo_.irfs.zx__eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('z_{x}*','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.05]);
subplot(4,4,10)
plot(Horizon,[0 , oo_.irfs.Nx__eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Nx*','Fontsize',12)        
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([0 0.15]);
subplot(4,4,11)
plot(Horizon,[0 , oo_.irfs.TOL_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('TOL','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.12 0.07]);
subplot(4,4,12)
plot(Horizon,[0 , oo_.irfs.Qtilde_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Q~','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.12 0.05]);
subplot(4,4,13)
plot(Horizon,[0 , oo_.irfs.Q_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Q','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([-0.05 0.055]);
subplot(4,4,14)
plot(Horizon,[0 , oo_.irfs.Z_eps_Z*100],'Color','r','LineWidth',2.5,'LineStyle','-'); hold on
plot(Horizon,zeroline,'Color','k','LineWidth',1.0);
title('Z','Fontsize',12)
ylabel('% deviation from SS', 'FontSize', 8)
xlim([0 max(Horizon)])
ylim([0 1]);


oo_.time = toc(tic0);
disp(['Total computing time : ' dynsec2hms(oo_.time) ]);
if ~exist([M_.dname filesep 'Output'],'dir')
    mkdir(M_.dname,'Output');
end
save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'oo_', 'M_', 'options_');
if exist('estim_params_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'estim_params_', '-append');
end
if exist('bayestopt_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'bayestopt_', '-append');
end
if exist('dataset_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'dataset_', '-append');
end
if exist('estimation_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'estimation_info', '-append');
end
if exist('dataset_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'dataset_info', '-append');
end
if exist('oo_recursive_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'oo_recursive_', '-append');
end
if exist('options_mom_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Ghironi_Melitz_2005_results.mat'], 'options_mom_', '-append');
end
if ~isempty(lastwarn)
  disp('Note: warning(s) encountered in MATLAB/Octave code')
end
