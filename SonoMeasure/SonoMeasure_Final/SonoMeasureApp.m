function SonoMeasureApp
%SONOMEASUREAPP  Modern Clinical Ultrasound Suite — Redesigned UI

S = struct('I',[],'mode','fetal','scale',0.18,'result',[]);

% ===== New modern palette (deep navy + soft cyan) =====
bg      = [0.04 0.06 0.10];
sidebar = [0.07 0.10 0.16];
card    = [0.10 0.14 0.20];
lineC   = [0.16 0.22 0.30];
cyan    = [0.25 0.85 0.90];
blue    = [0.30 0.55 0.95];
mint    = [0.30 0.80 0.65];
txt     = [0.95 0.96 0.98];
dim     = [0.50 0.58 0.68];
orange  = [0.95 0.55 0.25];

fig = uifigure('Name','SonoMeasure','Position',[30 20 1440 900],'Color',bg);

% ===== Root layout: top bar + body =====
root = uigridlayout(fig,[2 1]);
root.RowHeight = {56,'1x'};
root.Padding = [0 0 0 0];
root.RowSpacing = 0;

% ----- TOP BAR -----
top = uipanel(root,'BackgroundColor',sidebar,'BorderType','none');
tg = uigridlayout(top,[1 6]);
tg.ColumnWidth = {180,100,100,16,'1x',120};
tg.Padding = [18 10 18 10];
tg.ColumnSpacing = 10;

uilabel(tg,'Text','SonoMeasure','FontSize',18,'FontWeight','bold',...
    'FontColor',cyan,'HorizontalAlignment','left');

bModeF = uibutton(tg,'Text','Fetal','BackgroundColor',cyan,'FontColor',bg,...
    'FontWeight','bold','ButtonPushedFcn',@(~,~)setMode('fetal'));
bModeC = uibutton(tg,'Text','Cardiac','BackgroundColor',card,'FontColor',txt,...
    'ButtonPushedFcn',@(~,~)setMode('cardiac'));

uilabel(tg,'Text',''); % spacer

st = uilabel(tg,'Text','Ready — load an image to begin','FontColor',dim,'FontSize',12);

uibutton(tg,'Text','Reset','BackgroundColor',[0.35 0.20 0.22],'FontColor',txt,...
    'ButtonPushedFcn',@onReset);

% ----- BODY: 3 columns -----
body = uigridlayout(root,[1 3]);
body.ColumnWidth = {280,'1x',300};
body.Padding = [14 14 14 14];
body.ColumnSpacing = 14;

% ===== LEFT COLUMN — Controls =====
left = uipanel(body,'BackgroundColor',sidebar,'BorderType','none');
lg = uigridlayout(left,[14 1]);
lg.RowHeight = {22,40,40,12,22,36,36,36,36,12,22,42,36,36};
lg.Padding = [16 16 16 16];
lg.RowSpacing = 6;

uilabel(lg,'Text','IMAGE','FontSize',10,'FontWeight','bold','FontColor',dim);
uibutton(lg,'Text','Load Ultrasound Image','BackgroundColor',blue,'FontColor','w',...
    'FontWeight','bold','FontSize',12,'ButtonPushedFcn',@onLoad);
uibutton(lg,'Text','Load Sample Image','BackgroundColor',mint,'FontColor',bg,...
    'FontWeight','bold','FontSize',12,'ButtonPushedFcn',@onSample);

uilabel(lg,'Text','BIOMETRY (mm)','FontSize',10,'FontWeight','bold','FontColor',dim);
e1 = uieditfield(lg,'numeric','Value',0,'BackgroundColor',card,'FontColor',txt,...
    'FontSize',14,'HorizontalAlignment','center');
e2 = uieditfield(lg,'numeric','Value',0,'BackgroundColor',card,'FontColor',txt,...
    'FontSize',14,'HorizontalAlignment','center');
e3 = uieditfield(lg,'numeric','Value',0,'BackgroundColor',card,'FontColor',txt,...
    'FontSize',14,'HorizontalAlignment','center');
e4 = uieditfield(lg,'numeric','Value',0,'BackgroundColor',card,'FontColor',txt,...
    'FontSize',14,'HorizontalAlignment','center');
% placeholders via tooltip-like labels above would need extra rows; keep simple

uilabel(lg,'Text','TOOLS','FontSize',10,'FontWeight','bold','FontColor',dim);
uibutton(lg,'Text','▶  Run Analysis','BackgroundColor',cyan,'FontColor',bg,...
    'FontSize',14,'FontWeight','bold','ButtonPushedFcn',@onCalc);
uibutton(lg,'Text','Caliper Measurement','BackgroundColor',card,'FontColor',txt,...
    'ButtonPushedFcn',@onCaliper);
uibutton(lg,'Text','Export Report','BackgroundColor',[0.40 0.32 0.55],'FontColor','w',...
    'FontWeight','bold','ButtonPushedFcn',@onReport);

% ===== CENTER — Image =====
center = uipanel(body,'BackgroundColor',sidebar,'BorderType','none');
cg = uigridlayout(center,[1 1]);
cg.Padding = [8 8 8 8];
ax = uiaxes(cg);
ax.Color = [0.03 0.04 0.07];
ax.XColor = lineC; ax.YColor = lineC;
title(ax,'Ultrasound workspace','Color',dim,'FontSize',12);
axis(ax,'image'); axis(ax,'off');

% ===== RIGHT — Results cards =====
right = uipanel(body,'BackgroundColor',sidebar,'BorderType','none');
rg = uigridlayout(right,[6 1]);
rg.RowHeight = {22,70,70,70,'1x',0};
rg.Padding = [14 14 14 14];
rg.RowSpacing = 10;

uilabel(rg,'Text','RESULTS','FontSize',10,'FontWeight','bold','FontColor',dim);

% Metric cards
c1 = uipanel(rg,'BackgroundColor',card,'BorderType','none');
c1g = uigridlayout(c1,[2 1]); c1g.Padding=[12 8 12 8]; c1g.RowSpacing=2;
l1a = uilabel(c1g,'Text','Primary Metric','FontSize',10,'FontColor',dim);
l1b = uilabel(c1g,'Text','—','FontSize',20,'FontWeight','bold','FontColor',cyan);

c2 = uipanel(rg,'BackgroundColor',card,'BorderType','none');
c2g = uigridlayout(c2,[2 1]); c2g.Padding=[12 8 12 8]; c2g.RowSpacing=2;
l2a = uilabel(c2g,'Text','Secondary','FontSize',10,'FontColor',dim);
l2b = uilabel(c2g,'Text','—','FontSize',20,'FontWeight','bold','FontColor',mint);

c3 = uipanel(rg,'BackgroundColor',card,'BorderType','none');
c3g = uigridlayout(c3,[2 1]); c3g.Padding=[12 8 12 8]; c3g.RowSpacing=2;
l3a = uilabel(c3g,'Text','Ratio / Extra','FontSize',10,'FontColor',dim);
l3b = uilabel(c3g,'Text','—','FontSize',18,'FontWeight','bold','FontColor',orange);

% Notes area
notesP = uipanel(rg,'BackgroundColor',card,'BorderType','none');
ng = uigridlayout(notesP,[2 1]); ng.RowHeight={18,'1x'}; ng.Padding=[12 10 12 10];
uilabel(ng,'Text','INTERPRETATION','FontSize',10,'FontWeight','bold','FontColor',dim);
tNotes = uitextarea(ng,'Value',{'Run analysis to see clinical notes.'},...
    'Editable','off','FontSize',12,'BackgroundColor',card,'FontColor',txt,...
    'Frame','off');

% ========== CALLBACKS ==========
    function setMode(m)
        S.mode = m;
        if strcmp(m,'fetal')
            bModeF.BackgroundColor=cyan; bModeF.FontColor=bg;
            bModeC.BackgroundColor=card; bModeC.FontColor=txt;
            l1a.Text='EFW (Hadlock)'; l2a.Text='GA from BPD'; l3a.Text='HC / AC Ratio';
        else
            bModeC.BackgroundColor=cyan; bModeC.FontColor=bg;
            bModeF.BackgroundColor=card; bModeF.FontColor=txt;
            l1a.Text='Ejection Fraction'; l2a.Text='Fractional Shortening'; l3a.Text='Stroke Volume';
        end
        st.Text = ['Mode: ' upper(m)];
    end

    function onLoad(~,~)
        [f,p]=uigetfile({'*.jpg;*.png;*.tif;*.bmp','Images'});
        if isequal(f,0), return; end
        I=imread(fullfile(p,f));
        if size(I,3)==3, I=rgb2gray(I); end
        S.I=I; show(); st.Text=['Loaded  ·  ' f];
    end

    function onSample(~,~)
        root=fileparts(mfilename('fullpath'));
        files=[dir(fullfile(root,'*.jpg')); dir(fullfile(root,'samples','*.jpg'))];
        if isempty(files)
            [idx,tf]=listdlg('ListString',{'Fetal Phantom','Cardiac Phantom'},...
                'SelectionMode','single','ListSize',[220 70]);
            if ~tf, return; end
            if idx==1
                [I,info]=synth('fetal'); setMode('fetal');
                e1.Value=info.BPD; e2.Value=info.HC; e3.Value=info.AC; e4.Value=info.FL;
            else
                [I,info]=synth('cardiac'); setMode('cardiac');
                e1.Value=info.LVIDd; e2.Value=info.LVIDs; e3.Value=info.IVS; e4.Value=info.LVPW;
            end
            S.I=I; show(); title(ax,info.label,'Color',dim); st.Text=['Sample  ·  ' info.label];
            return;
        end
        names={files.name};
        [idx,tf]=listdlg('PromptString','Choose sample:','SelectionMode','single',...
            'ListString',names,'ListSize',[280 120]);
        if ~tf, return; end
        I=imread(fullfile(files(idx).folder,files(idx).name));
        if size(I,3)==3, I=rgb2gray(I); end
        S.I=I; show();
        nm=lower(files(idx).name);
        if contains(nm,'fetal')||contains(nm,'pregn')
            setMode('fetal'); e1.Value=46; e2.Value=168; e3.Value=152; e4.Value=33;
        else
            setMode('cardiac'); e1.Value=49; e2.Value=31; e3.Value=10; e4.Value=10;
        end
        title(ax,files(idx).name,'Color',dim);
        st.Text=['Sample  ·  ' files(idx).name];
    end

    function show()
        if isempty(S.I), return; end
        imshow(S.I,'Parent',ax); axis(ax,'image'); colormap(ax,gray);
    end

    function onCalc(~,~)
        v=[e1.Value e2.Value e3.Value e4.Value];
        if strcmp(S.mode,'fetal')
            r=calcFetal(v(1),v(2),v(3),v(4)); S.result=r;
            l1b.Text=sprintf('%d g',r.EFW);
            l2b.Text=sprintf('%.1f w',r.GA);
            l3b.Text=sprintf('%.2f',r.HC_AC);
            tNotes.Value=r.notes;
        else
            r=calcCardiac(v(1),v(2),v(3),v(4)); S.result=r;
            l1b.Text=sprintf('%.0f %%',r.EF);
            l2b.Text=sprintf('%.0f %%',r.FS);
            l3b.Text=sprintf('%.0f ml',r.SV);
            tNotes.Value=r.notes;
        end
        st.Text='Analysis complete';
    end

    function onCaliper(~,~)
        if isempty(S.I), uialert(fig,'Load an image first','No Image'); return; end
        st.Text='Caliper: click two points...'; show();
        try
            [x,y]=ginput(2);
            hold(ax,'on');
            plot(ax,x,y,'-o','Color',cyan,'LineWidth',2.2,'MarkerSize',8,'MarkerFaceColor',cyan);
            d=hypot(diff(x),diff(y))*S.scale;
            text(ax,mean(x),mean(y)-14,sprintf('%.1f mm',d),'Color',cyan,...
                'FontSize',13,'FontWeight','bold','HorizontalAlignment','center');
            hold(ax,'off');
            st.Text=sprintf('Caliper  ·  %.1f mm',d);
        catch
            st.Text='Caliper cancelled';
        end
    end

    function onReport(~,~)
        if isempty(S.result), uialert(fig,'Run analysis first','No Data'); return; end
        r=S.result;
        if strcmp(S.mode,'fetal')
            t=sprintf(['SONOMEASURE CLINICAL REPORT\nFetal Biometry\n%s\n\n'...
                'BPD: %.1f mm\nHC: %.1f mm\nAC: %.1f mm\nFL: %.1f mm\n'...
                'HC/AC: %.2f\nEFW (Hadlock): %d g\nGA estimate: %.1f weeks\n\n'...
                'Educational use only. Not a medical device.\n'],...
                datestr(now),r.BPD,r.HC,r.AC,r.FL,r.HC_AC,r.EFW,r.GA);
        else
            t=sprintf(['SONOMEASURE CLINICAL REPORT\nCardiac Measurements\n%s\n\n'...
                'LVIDd: %.1f mm\nLVIDs: %.1f mm\nIVS: %.1f mm\nLVPW: %.1f mm\n'...
                'FS: %.1f%%\nEF: %.1f%%\nEDV: %.1f ml\nSV: %.1f ml\n\n'...
                'Educational use only. Not a medical device.\n'],...
                datestr(now),r.LVIDd,r.LVIDs,r.IVS,r.LVPW,r.FS,r.EF,r.EDV,r.SV);
        end
        d=uifigure('Name','Report','Position',[300 120 460 500],'Color',bg);
        uitextarea(d,'Value',strsplit(t,newline),'Position',[16 50 428 430],...
            'FontName','Consolas','FontSize',12,'BackgroundColor',card,'FontColor',txt,'Editable','off');
        uibutton(d,'Text','Save Report','Position',[16 12 130 28],'BackgroundColor',cyan,...
            'FontColor',bg,'FontWeight','bold','ButtonPushedFcn',@(~,~)saveR(t));
    end

    function saveR(t)
        [f,p]=uiputfile('SonoMeasure_Report.txt'); if isequal(f,0),return; end
        fid=fopen(fullfile(p,f),'w'); fprintf(fid,'%s',t); fclose(fid);
        st.Text=['Saved  ·  ' f];
    end

    function onReset(~,~)
        S.I=[]; S.result=[];
        e1.Value=0;e2.Value=0;e3.Value=0;e4.Value=0;
        cla(ax); title(ax,'Ultrasound workspace','Color',dim);
        l1b.Text='—'; l2b.Text='—'; l3b.Text='—';
        tNotes.Value={'Run analysis to see clinical notes.'};
        st.Text='Reset complete';
    end

% default mode labels
setMode('fetal');
end

function r=calcFetal(bpd,hc,ac,fl)
    r.BPD=bpd;r.HC=hc;r.AC=ac;r.FL=fl;
    B=bpd/10;H=hc/10;A=ac/10;F=fl/10;
    logW=1.3596-0.00386*A*F+0.0064*H+0.00061*B*A+0.0424*A+0.174*F;
    r.EFW=round(10^logW); r.HC_AC=hc/max(ac,eps); r.GA=0.095*bpd+4.5;
    r.notes={'Hadlock 4-parameter EFW (educational estimate).',...
             'Correlate with clinical gestational age and local growth charts.'};
    if r.HC_AC>1.2, r.notes{end+1}='HC/AC elevated — consider asymmetric growth pattern.'; end
end

function r=calcCardiac(ld,ls,ivs,pw)
    r.LVIDd=ld;r.LVIDs=ls;r.IVS=ivs;r.LVPW=pw;
    r.FS=(ld-ls)/max(ld,eps)*100;
    Dd=ld/10;Ds=ls/10; EDV=7*Dd^3/(2.4+Dd); ESV=7*Ds^3/(2.4+Ds);
    r.EDV=EDV;r.ESV=ESV;r.SV=EDV-ESV; r.EF=(EDV-ESV)/max(EDV,eps)*100;
    r.RWT=(ivs+pw)/max(ld,eps);
    r.notes={'Ejection fraction by Teichholz formula.'};
    if r.EF>=55, r.notes{end+1}='EF within normal range (≥55%).';
    elseif r.EF>=45, r.notes{end+1}='EF mildly reduced (45–54%).';
    else, r.notes{end+1}='EF reduced — clinical correlation recommended.'; end
end

function [I,info]=synth(type)
    H=480;W=640; [x,y]=meshgrid(1:W,1:H);
    I=0.22+0.12*randn(H,W); I=imgaussfilt(I,1.1);
    if strcmp(type,'fetal')
        head=((x-280)/90).^2+((y-220)/75).^2<1; I(head)=I(head)*0.4+0.55;
        info=struct('BPD',46,'HC',168,'AC',152,'FL',33,'label','Fetal Phantom');
    else
        cav=((x-320)/70).^2+((y-240)/90).^2<1;
        wall=((x-320)/95).^2+((y-240)/115).^2<1 & ~cav;
        I(cav)=I(cav)*0.3+0.15; I(wall)=I(wall)*0.5+0.65;
        info=struct('LVIDd',49,'LVIDs',31,'IVS',10,'LVPW',10,'label','Cardiac Phantom');
    end
    th=atan2(y-H,x-W/2); rr=sqrt((x-W/2).^2+(y-H).^2);
    I(~(abs(th)<0.75 & rr<H*0.95))=0;
    I=im2uint8(max(0,min(1,I)));
end
