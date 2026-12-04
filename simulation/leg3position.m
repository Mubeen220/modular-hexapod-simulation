%% ======================================
% LEG3 – SAFE single-leg walking cycle
% Coxa motion LIMITED to avoid body collision
% ======================================

clear all; clc;

T = 2.0;
N = 1000;
t = linspace(0, T, N)';

swing  = t < T/2;
stance = ~swing;

%% Joint OFFSETS (calibrated)
offset_coxa  = 0.0;
offset_femur = 2.6;
offset_tibia = 4.2;

%% ======================================
% COXA – LIMITED RANGE (IMPORTANT FIX)
% Only forward sweep, return to neutral
% ======================================
coxa = zeros(size(t));

% Forward sweep during swing
coxa(swing) = -0.18 * sin(pi*t(swing)/(T/2));

% Smooth return to neutral during stance
coxa(stance) = -0.18 * cos(pi*(t(stance)-T/2)/(T/2)) + 0.18;

%% ======================================
% FEMUR – lift
% ======================================
femur = offset_femur * ones(size(t));
femur(swing) = offset_femur - 0.35 * ...
               sin(pi*t(swing)/(T/2));

%% ======================================
% TIBIA – knee bend
% ======================================
tibia = offset_tibia * ones(size(t));
tibia(swing) = offset_tibia + 0.45 * ...
               sin(pi*t(swing)/(T/2));

%% ======================================
% Package for Simulink
% ======================================
LEG3_coxa  = [t coxa];
LEG3_femur = [t femur];
LEG3_tibia = [t tibia];

disp('LEG3 SAFE walking trajectory loaded');
