%% =================================================
% HEXAPOD – SINGLE LEG MOTION TEST (LEG3)
% Motion applied ONLY to LEG3
% =================================================

clear all; clc;

%% Time
T = 2.0;                 % motion period
t = linspace(0, T, 1000)';
Z = ones(size(t));

%% ====== Calibrated neutral angles ======
coxa_ref  = 0.0;
femur_ref = 2.6;
tibia_ref = 4.2;

LEG2_COXA_OFFSET  = pi;
LEG5_FEMUR_OFFSET = 5.74;

%% ====== Motion amplitudes ======
A_coxa  = 0.25;   % swing
A_femur = 0.35;   % lift
A_tibia = 0.45;   % knee bend

%% ====== Swing phase ======
swing = t < T/2;

coxa_m  = zeros(size(t));
femur_m = zeros(size(t));
tibia_m = zeros(size(t));

coxa_m(swing)  = -A_coxa  * sin(pi*t(swing)/(T/2));
femur_m(swing) = -A_femur * sin(pi*t(swing)/(T/2));
tibia_m(swing) =  A_tibia * sin(pi*t(swing)/(T/2));

%% ===============================
% LEG 1 – STATIC
% ===============================
LEG1_coxa  = [t coxa_ref*Z];
LEG1_femur = [t femur_ref*Z];
LEG1_tibia = [t tibia_ref*Z];

%% ===============================
% LEG 2 – STATIC (calibrated)
% ===============================
LEG2_coxa  = [t (coxa_ref+LEG2_COXA_OFFSET)*Z];
LEG2_femur = [t femur_ref*Z];
LEG2_tibia = [t tibia_ref*Z];

%% ===============================
% LEG 3 – MOVING LEG
% ===============================
LEG3_coxa  = [t coxa_ref  + coxa_m];
LEG3_femur = [t femur_ref + femur_m];
LEG3_tibia = [t tibia_ref + tibia_m];

%% ===============================
% LEG 4 – STATIC
% ===============================
LEG4_coxa  = [t coxa_ref*Z];
LEG4_femur = [t femur_ref*Z];
LEG4_tibia = [t tibia_ref*Z];

%% ===============================
% LEG 5 – STATIC (calibrated)
% ===============================
LEG5_coxa  = [t coxa_ref*Z];
LEG5_femur = [t LEG5_FEMUR_OFFSET*Z];
LEG5_tibia = [t tibia_ref*Z];

%% ===============================
% LEG 6 – STATIC
% ===============================
LEG6_coxa  = [t coxa_ref*Z];
LEG6_femur = [t femur_ref*Z];
LEG6_tibia = [t tibia_ref*Z];

disp('LEG3 single-leg motion loaded');
