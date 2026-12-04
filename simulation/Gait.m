%% =================================================
% HEXAPOD – FULL ALTERNATING TRIPOD GAIT (A + B)
% =================================================

clear all; clc;

%% Simulation timing
Tgait = 2.0;          % gait period (sec)
tEnd  = 10;           % simulation duration
t = linspace(0, tEnd, 4000)';
Z = ones(size(t));

%% Neutral joint angles (rad)
coxa_ref  = 0.0;
femur_ref = 2.6;
tibia_ref = 4.2;

LEG2_COXA_OFFSET  = pi;
LEG5_FEMUR_OFFSET = 5.74;

%% Motion amplitudes (safe)
A_coxa  = 0.25;   % swing forward/back
A_femur = 0.35;   % lift
A_tibia = 0.45;   % knee bend

%% ===== Phase definitions =====
phaseA = mod(t, Tgait);
phaseB = mod(t + Tgait/2, Tgait);

swingA = phaseA < Tgait/2;
swingB = phaseB < Tgait/2;

%% Smooth swing profile
sA = zeros(size(t));
sB = zeros(size(t));

sA(swingA) = sin(pi * phaseA(swingA) / (Tgait/2));
sB(swingB) = sin(pi * phaseB(swingB) / (Tgait/2));

%% Motion signals
coxaA  = -A_coxa  * sA;
femurA = -A_femur * sA;
tibiaA =  A_tibia * sA;

coxaB  = -A_coxa  * sB;
femurB = -A_femur * sB;
tibiaB =  A_tibia * sB;

%% ===============================
% Tripod A – LEG 1,3,5
% ===============================
LEG1_coxa  = [t coxa_ref  + coxaA];
LEG1_femur = [t femur_ref + femurA];
LEG1_tibia = [t tibia_ref + tibiaA];

LEG3_coxa  = [t coxa_ref  + coxaA];
LEG3_femur = [t femur_ref + femurA];
LEG3_tibia = [t tibia_ref + tibiaA];

LEG5_coxa  = [t coxa_ref  + coxaA];
LEG5_femur = [t LEG5_FEMUR_OFFSET + femurA];
LEG5_tibia = [t tibia_ref + tibiaA];

%% ===============================
% Tripod B – LEG 2,4,6
% ===============================
LEG2_coxa  = [t (coxa_ref + LEG2_COXA_OFFSET) + coxaB];
LEG2_femur = [t femur_ref + femurB];
LEG2_tibia = [t tibia_ref + tibiaB];

LEG4_coxa  = [t coxa_ref + coxaB];
LEG4_femur = [t femur_ref + femurB];
LEG4_tibia = [t tibia_ref + tibiaB];

LEG6_coxa  = [t coxa_ref + coxaB];
LEG6_femur = [t femur_ref + femurB];
LEG6_tibia = [t tibia_ref + tibiaB];

disp('Full alternating tripod gait loaded');
