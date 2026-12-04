%% =================================================
% HEXAPOD – STATIC NEUTRAL STANDING POSE (CALIBRATED)
% Based on experimental joint verification
% =================================================

clear all; clc;

%% Time vector (constant pose)
t = [0; 5];
Z = ones(size(t));

%% Nominal neutral joint angles (rad)
coxa_ref  = 0.0;
femur_ref = 2.6;
tibia_ref = 4.2;

%% Special calibrated offsets (from your test)
LEG2_COXA_OFFSET  = pi;    % 3.14 rad
LEG5_FEMUR_OFFSET = 5.74;   % rad

%% ===============================
% LEG 1 – NORMAL
% ===============================
LEG1_coxa  = [t  coxa_ref  * Z];
LEG1_femur = [t  femur_ref * Z];
LEG1_tibia = [t  tibia_ref * Z];

%% ===============================
% LEG 2 – COXA OFFSET APPLIED
% ===============================
LEG2_coxa  = [t  (coxa_ref + LEG2_COXA_OFFSET) * Z];
LEG2_femur = [t  femur_ref * Z];
LEG2_tibia = [t  tibia_ref * Z];

%% ===============================
% LEG 3 – REFERENCE (NORMAL)
% ===============================
LEG3_coxa  = [t  coxa_ref  * Z];
LEG3_femur = [t  femur_ref * Z];
LEG3_tibia = [t  tibia_ref * Z];

%% ===============================
% LEG 4 – NORMAL
% ===============================
LEG4_coxa  = [t  coxa_ref  * Z];
LEG4_femur = [t  femur_ref * Z];
LEG4_tibia = [t  tibia_ref * Z];

%% ===============================
% LEG 5 – FEMUR OFFSET APPLIED
% ===============================
LEG5_coxa  = [t  coxa_ref  * Z];
LEG5_femur = [t  LEG5_FEMUR_OFFSET * Z];
LEG5_tibia = [t  tibia_ref * Z];

%% ===============================
% LEG 6 – NORMAL
% ===============================
LEG6_coxa  = [t  coxa_ref  * Z];
LEG6_femur = [t  femur_ref * Z];
LEG6_tibia = [t  tibia_ref * Z];

disp('Static neutral pose loaded with LEG2 coxa & LEG5 femur calibration');
