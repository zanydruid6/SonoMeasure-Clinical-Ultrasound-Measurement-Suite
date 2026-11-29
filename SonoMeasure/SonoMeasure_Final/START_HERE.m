% START_HERE.m
clc; clear; close all;
fprintf('SonoMeasure — Modern Clinical Ultrasound Suite\n\n');
root = fileparts(mfilename('fullpath'));
if isempty(root), root = pwd; end
addpath(root); addpath(genpath(root));
SonoMeasureApp;
