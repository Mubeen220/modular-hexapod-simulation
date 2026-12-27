%% =================================================
% HEXAPOD – FORWARD WALKING TRIPOD GAIT
% =================================================

clear all; clc;

%% Timing
Tgait = 2.0;          % gait period
tEnd  = 10;
t = linspace(0, tEnd, 4000)';
Z = ones(size(t));

%% Neutral joint angles
coxa_ref  = 0.0;
femur_ref = 2.6;
tibia_ref = 4.2;

LEG2_COXA_OFFSET  = pi;
LEG5_FEMUR_OFFSET = 5.74;

%% Step parameters
step = 0.20;          % forward/back sweep
lift_femur = 0.35;
lift_tibia = 0.45;

%% Phase definitions
phaseA = mod(t, Tgait);
phaseB = mod(t + Tgait/2, Tgait);

swingA = phaseA < Tgait/2;
swingB = phaseB < Tgait/2;

%% Normalized swing
sA = zeros(size(t));
sB = zeros(size(t));

sA(swingA) = sin(pi * phaseA(swingA) / (Tgait/2));
sB(swingB) = sin(pi * phaseB(swingB) / (Tgait/2));

%% ===============================
% COXA TRAJECTORY (KEY PART)
% ===============================
% Swing → forward
% Stance → backward
% Cosine sweeps join at both phase changes, so the angle never jumps
coxaA = -step * cos(2*pi*phaseA/Tgait);
coxaB = -step * cos(2*pi*phaseB/Tgait);

%% ===============================
% LEG LIFT
% ===============================
femurA = -lift_femur * sA;
tibiaA =  lift_tibia * sA;

femurB = -lift_femur * sB;
tibiaB =  lift_tibia * sB;

%% ===============================
% Tripod A – LEG 1,3,5
% ===============================
LEG1_coxa  = [t coxa_ref + coxaA];
LEG1_femur = [t femur_ref + femurA];
LEG1_tibia = [t tibia_ref + tibiaA];

LEG3_coxa  = [t coxa_ref + coxaA];
LEG3_femur = [t femur_ref + femurA];
LEG3_tibia = [t tibia_ref + tibiaA];

LEG5_coxa  = [t coxa_ref + coxaA];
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

disp('Forward walking tripod gait loaded');
