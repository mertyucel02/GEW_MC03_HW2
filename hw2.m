%% Exercise 2 – Reading complex text files with MATLAB
% Mert YUECEL

%% Blocking an error in every run
clear; 
clc;

%% Reading the related data
% Tabulating the text data as string
data = datastore("exercise_2.txt");
% Loading the tabulated data into the MATLAB Workspace
data_ex2 = readall(data);

%% Finding the column indexes of K, Ti and Splice Depth
% Determining # of indexes that is # of columns
for i = 1:width(data_ex2)
    % Determining the loop variables as string within the # of indexes
    % I must name as "title1" since under figure, there is a function of
    % "title". If I name as "title" instead of "title1", the function
    % converts a quality flag, and within figure, "title" tries to index.
    % Thus, MATLAB gives error.
    title1 = string(data_ex2{1, i});
    unit = string(data_ex2{2, i});
    % && means AND
    if title1 == "Splice Depth" && unit == "mcd"
        colDepth = i;
    elseif title1 == "K" && unit == "counts"
        colK = i;
    elseif title1 == "Ti" && unit == "counts"
        colTi = i;
    end
end

%% Extracting the data about Ki, Ti and Splice Depth as number strings from the main data of "data_ex2"
dataDepth = data_ex2(3:end, colDepth);
dataK = data_ex2(3:end, colK);
dataTi = data_ex2(3:end, colTi);

%% Convert the number strings to double precision values in order to plot the graphs
depth = str2double(dataDepth{:, 1});
K = str2double(dataK{:, 1});
Ti = str2double(dataTi{:, 1});

%% Dividing K by Ti
KoverTi = K ./ Ti;

%% Determining axis names
yL_K = string(data_ex2{1, colK} + " (" + data_ex2{2, colK} + ")");
yL_Ti = string(data_ex2{1, colTi} + " (" + data_ex2{2, colTi} + ")");
yL_KoverTi = string(data_ex2{1, colK} + "/" + data_ex2{1, colTi});
xL_Depth = string(data_ex2{1, colDepth} + " (" + data_ex2{2, colDepth} + ")");

%% Plotting the graphs
figure;

subplot(2, 2, 1);
plot(depth, K);
xlabel(xL_Depth);
ylabel(yL_K);
title("K versus Splice Depth");

subplot(2, 2, 2);
plot(depth, Ti);
xlabel(xL_Depth);
ylabel(yL_Ti);
title("Ti versus Splice Depth");

% Centralizing the third graph
subplot(2, 2, [3 4]);
plot(depth, KoverTi);
xlabel(xL_Depth);
ylabel(yL_KoverTi);
title("K/Ti versus Splice Depth");