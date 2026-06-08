% Read the Excel file into a table
T = readtable('data.xlsx');

% Create monthly timestamps from year and month
dates = datetime(T.year, T.month, 1);

% Combine the four data columns into a matrix, separate the
y = [T.logcpi, T.logip, T.gs1, T.ebp];
proxy = T.ff4_tc;

% Optional: variable names
varnames = {'IP (log)','CPI (log)','One-year rate','Excess Bond Premium'};
proxynames = {'FF4'};

% Plot data
hdl = figure;
for i = 1:5
    subplot(5,1,i);
    if i == 5
        plot(dates, proxy, 'LineWidth', 1.2);
        title(proxynames{1});
    else
        plot(dates, y(:,i), 'LineWidth', 1.2);
        title(varnames{i});
    end

    xlabel('Date');
    grid on;

    % Improve date formatting
    xlim([dates(1) dates(end)]);
end

% Export as PDF
exportgraphics(hdl,'data.pdf','ContentType','vector');

% Close figure
close(hdl);


%% Estimate the VAR


%% Identify the Cholesky-ordered VAR


%% Sign restricted VAR


%% Proxy VAR