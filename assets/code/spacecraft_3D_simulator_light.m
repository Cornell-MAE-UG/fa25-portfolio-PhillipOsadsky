function spacecraft_3D_simulator_light
% Standalone nonlinear spacecraft sensitivity explorer.
% Save as spacecraft_3D_simulator_light.m and run spacecraft_3D_simulator_light.
f=figure('Name','Spacecraft Parameter Sensitivity and 3D Motion','NumberTitle','off','Position',[60 60 1250 760],'Color',[.96 .96 .96]);
names={'J1 (kg m^2)','J2 (kg m^2)','J3 (kg m^2)','Spin (rad/s)','kp (1/s)','ki (1/s^2)','kd','Initial Error (rad/s)','Disturbance (N m)'};
def=[300 500 600 1 1.6 .64 .5 .01 1]; lo=[100 100 100 .1 0 .01 0 0 0]; hi=[1000 1000 1000 3 4 3 3 .1 10];
h=gobjects(9,1); labels=h; busy=false; playing=false; idx=1; t=(0:.04:25)'; Y=cell(1,3); E=Y; U=Y; transforms=gobjects(1,3); cursors=gobjects(1,2);
for j=1:9
 sliderY=.94-(j-1)*.078;
 uicontrol(f,'Style','text','Units','normalized','Position',[.015 sliderY .18 .03],'String',names{j},'HorizontalAlignment','left');
 h(j)=uicontrol(f,'Style','slider','Units','normalized','Position',[.015 sliderY-.033 .15 .028],'Min',lo(j),'Max',hi(j),'Value',def(j),'Callback',@update);
 labels(j)=uicontrol(f,'Style','text','Units','normalized','Position',[.17 sliderY-.033 .065 .03]);
end
uicontrol(f,'Style','pushbutton','Units','normalized','Position',[.015 .23 .105 .04],'String','Maximum axis','Callback',@(~,~)preset([300 500 600]));
uicontrol(f,'Style','pushbutton','Units','normalized','Position',[.125 .23 .11 .04],'String','Intermediate axis','Callback',@(~,~)preset([300 600 500]));
mode=uicontrol(f,'Style','popupmenu','Units','normalized','Position',[.015 .18 .22 .04],'String',{'Initial Error only','Disturbance at 5 s','Both'},'Callback',@update);
uicontrol(f,'Style','pushbutton','Units','normalized','Position',[.015 .13 .105 .04],'String','Reset all','Callback',@resetAll);
play=uicontrol(f,'Style','pushbutton','Units','normalized','Position',[.125 .13 .11 .04],'String','Play','Callback',@togglePlay);
scrub=uicontrol(f,'Style','slider','Units','normalized','Position',[.015 .08 .22 .03],'Min',1,'Max',numel(t),'Value',1,'Callback',@seek);
clock=uicontrol(f,'Style','text','Units','normalized','Position',[.015 .04 .22 .03]);
status=uicontrol(f,'Style','text','Units','normalized','Position',[.26 .005 .73 .10],'HorizontalAlignment','left','FontSize',10);
cols=[0 .35 .72; .85 .32 .05; .58 .40 0]; titles={'Open Loop','PI','PID'}; ax=gobjects(1,3);
for modelIdx=1:3
 ax(modelIdx)=axes('Parent',f,'Position',[.26+(modelIdx-1)*.245 .55 .23 .39]); hold(ax(modelIdx),'on'); grid(ax(modelIdx),'on'); axis(ax(modelIdx),'equal'); axis(ax(modelIdx),[-3 3 -3 3 -3 3]); axis(ax(modelIdx),'manual'); view(ax(modelIdx),35,25); xlabel(ax(modelIdx),'X'); ylabel(ax(modelIdx),'Y'); zlabel(ax(modelIdx),'Z'); title(ax(modelIdx),titles{modelIdx});
 transforms(modelIdx)=hgtransform('Parent',ax(modelIdx));
 cuboid(transforms(modelIdx),[0 0 0],[1.15 .85 1.4],[.78 .66 .35]);
 for side=[-1 1]
  cuboid(transforms(modelIdx),[side*.85 0 0],[.65 .13 .13],[.65 .65 .65]);
  cuboid(transforms(modelIdx),[side*1.65 0 0],[1.35 .12 .75],[.12 .32 .68]);
  for xx=[-0.4 0 .4], line('Parent',transforms(modelIdx),'XData',side*1.65+[xx xx],'YData',[-.065 -.065],'ZData',[-.375 .375],'Color',[.7 .85 1]); end
 end
 line('Parent',transforms(modelIdx),'XData',[0 0],'YData',[0 0],'ZData',[0 2.1],'Color',[0 .65 .2],'LineWidth',3);
 line(ax(modelIdx),[0 0],[0 0],[0 2.6],'Color',[.3 .3 .3],'LineStyle','--');
end
axE=axes('Parent',f,'Position',[.29 .18 .31 .29]); axU=axes('Parent',f,'Position',[.67 .18 .30 .29]);
% Analysis window: created before the first simulation callback.
fAnalysis=figure('Name','Live Poles and Controller Performance','NumberTitle','off','Position',[100 100 900 650],'Color',[.96 .96 .96]);
axP=axes('Parent',fAnalysis,'Position',[.12 .49 .80 .43]);
perfTable=uitable('Parent',fAnalysis,'Units','normalized','Position',[.04 .06 .92 .34], ...
 'ColumnName',{'Metric','Open Loop','PI','PID'},'ColumnWidth',{220 155 155 155},'RowName',[]);
annotation(fAnalysis,'textbox',[.04 .005 .92 .05],'String','Settling: within 2% of peak post-event error through end of simulation; Inf = not settled.','EdgeColor','none','FontSize',9,'Color',[.10 .10 .10]);
set(f,'CloseRequestFcn',@closeSimulator);
% Explicit light styling, independent of MATLAB desktop theme.
set(findall(f,'Type','uicontrol'),'ForegroundColor',[.10 .10 .10],'BackgroundColor',[.94 .94 .94]);
set(perfTable,'ForegroundColor',[.10 .10 .10],'BackgroundColor',[1 1 1;.94 .96 .98]);
styleAxes([ax axE axU axP]);
update();
 function closeSimulator(~,~)
  playing=false;
  if isgraphics(fAnalysis), delete(fAnalysis); end
  if isgraphics(f), delete(f); end
 end
 function preset(J)
  for i=1:3, set(h(i),'Value',J(i)); end; update();
 end
 function resetAll(~,~)
  for i=1:9, set(h(i),'Value',def(i)); end; set(mode,'Value',1); update();
 end
 function update(varargin)
  if busy, return; end
  playing=false; set(play,'String','Play'); busy=true;
  try
  p=arrayfun(@(g)get(g,'Value'),h); for i=1:9, set(labels(i),'String',sprintf('%.3g',p(i))); end
  J=p(1:3); J=J(:); wref=[0;0;p(4)]; kp=p(5); ki=p(6); kd=p(7); v=p(9)*ones(3,1); x0=[p(8);0;p(8)];
  m=get(mode,'Value'); if m==1, v=zeros(3,1); elseif m==2, x0=zeros(3,1); end
  A=[0 (J(2)-J(3))/J(1)*p(4) 0;(J(3)-J(1))/J(2)*p(4) 0 0;0 0 0];
  opts=odeset('RelTol',1e-7,'AbsTol',1e-9); msg=cell(1,3); poleData=cell(1,3); performance=cell(7,3);
  for simIdx=1:3
   P=kp*(simIdx>1); Q=ki*(simIdx>1); D=kd*(simIdx==3); init=[wref+x0;zeros(3,1);1;0;0;0];
   % Split at disturbance onset so the integrator handles the discontinuity.
   t1=t(t<=5); t2=t(t>=5);
   [~,y1]=ode45(@(~,y)rhs(y,J,wref,P,Q,D,zeros(3,1)),t1,init,opts);
   [~,y2]=ode45(@(~,y)rhs(y,J,wref,P,Q,D,v),t2,y1(end,:)',opts);
   Y{simIdx}=[y1;y2(2:end,:)]; E{simIdx}=sqrt(sum((Y{simIdx}(:,1:3)-wref').^2,2)); U{simIdx}=zeros(size(t));
   for n=1:numel(t)
    y=Y{simIdx}(n,:)'; vv=v*(t(n)>=5); dy=rhs(y,J,wref,P,Q,D,vv); torque=J.*(P*(wref-y(1:3))+Q*y(4:6)-D*dy(1:3)); U{simIdx}(n)=norm(torque);
   end
   if simIdx==1, poles=eig(A); else, poles=eig([(A-P*eye(3))/(1+D),Q*eye(3)/(1+D);-eye(3),zeros(3)]); end
   r=max(real(poles)); if r>1e-8, st='Unstable'; elseif r< -1e-8, st='Asymptotically Stable'; elseif simIdx==1 && abs(A(1,2)*A(2,1))<1e-12 && norm(A)>1e-8, st='Unstable (degenerate)'; else, st='Non-Asymptotic'; end
   msg{simIdx}=sprintf('%s: %s | Final error %.3g rad/s | Peak torque %.3g Nm',titles{simIdx},st,E{simIdx}(end),max(U{simIdx}));
   poleData{simIdx}=poles(:);
   startIdx=1;
   if m~=1, startIdx=find(t>=5,1); end
   err=E{simIdx}(startIdx:end);
   tol=max(.02*max(err),1e-8);
   lastOutside=find(err>tol,1,'last');
   if isempty(lastOutside), settling=0;
   elseif lastOutside==numel(err), settling=Inf;
   else, settling=t(startIdx+lastOutside)-t(startIdx); end
   if r>1e-8 || strcmp(st,'unstable (degenerate)'), settling=Inf; end
   performance(:,simIdx)={st;settling;max(E{simIdx});E{simIdx}(end);max(U{simIdx});sqrt(trapz(t,U{simIdx}.^2)/(t(end)-t(1)));r};
  end
  cla(axE); cla(axU); hold(axE,'on'); hold(axU,'on'); grid(axE,'on'); grid(axU,'on');
  for simIdx=1:3, semilogy(axE,t,max(E{simIdx},1e-10),'Color',cols(simIdx,:),'LineWidth',1.5); plot(axU,t,U{simIdx},'Color',cols(simIdx,:),'LineWidth',1.5); end
  set(axE,'YScale','log'); title(axE,'Angular Velocity Error Norm'); ylabel(axE,'rad/s'); xlabel(axE,'Time (s)'); title(axU,'Control Torque Norm'); ylabel(axU,'N m'); xlabel(axU,'Time (s)'); legend(axE,titles,'Location','best'); legend(axU,titles,'Location','best');
  aa=[axE axU]; for i=1:2, yl=ylim(aa(i)); cursors(i)=line(aa(i),[0 0],yl,'Color',[.4 .4 .4],'LineStyle','--','HandleVisibility','off'); end
  if isgraphics(axP)
   cla(axP); hold(axP,'on'); grid(axP,'on'); box(axP,'on');
   markers={'x','o','s'};
   for poleIdx=1:3
    pp=poleData{poleIdx};
    plot(axP,real(pp),imag(pp),'LineStyle','none','Marker',markers{poleIdx}, ...
     'MarkerSize',9,'LineWidth',1.7,'Color',cols(poleIdx,:),'DisplayName',titles{poleIdx});
   end
   allPoles=vertcat(poleData{:});
   rl=1.2*max([.5;abs(real(allPoles))]); il=1.2*max([.5;abs(imag(allPoles))]);
   xlim(axP,[-rl rl]); ylim(axP,[-il il]);
   line(axP,[0 0],[-il il],'Color',[.15 .15 .15],'LineWidth',1.5,'LineStyle','--','HandleVisibility','off');
   line(axP,[-rl rl],[0 0],'Color',[.5 .5 .5],'LineStyle',':','HandleVisibility','off');
   xlabel(axP,'Real Part (1/s)'); ylabel(axP,'Imaginary Part (rad/s)');
   title(axP,'Local Angular-Velocity Poles'); legend(axP,'Location','best');
   set(axP,'XDir','normal','YDir','normal','XAxisLocation','bottom','YAxisLocation','left');
   xlabel(axP,'Real Part (1/s)'); ylabel(axP,'Imaginary Part (rad/s)');
  end
  if isgraphics(perfTable)
   metricNames={'Local Stability';'Settling time (s)';'Peak error (rad/s)';'Final error (rad/s)';'Peak torque (N m)';'RMS torque (N m)';'Maximum real pole (1/s)'};
   set(perfTable,'Data',[metricNames performance]);
  end
  styleAxes([ax axE axU]);
  if isgraphics(axP), styleAxes(axP); end
  set(findall(f,'Type','legend'),'TextColor',[.10 .10 .10],'Color',[1 1 1],'EdgeColor',[.5 .5 .5]);
  if isgraphics(fAnalysis), set(findall(fAnalysis,'Type','legend'),'TextColor',[.10 .10 .10],'Color',[1 1 1],'EdgeColor',[.5 .5 .5]); end
  warningText=''; if 2*max(J)>sum(J), warningText='WARNING: Inertia Triangle Inequality Violated. '; end
  set(status,'String',sprintf('%sLocal Linear Stability; Nonlinear Motion Shown.\n%s\n%s\n%s',warningText,msg{:})); idx=1; render();
  catch ME
   busy=false;
   rethrow(ME);
  end
  busy=false;
 end
 function seek(~,~), if busy, return; end; idx=round(get(scrub,'Value')); render(); end
 function togglePlay(~,~)
  if busy, return; end
  if playing, playing=false; set(play,'String','Play'); return; end
  if idx>=numel(t), idx=1; end
  playing=true; set(play,'String','Pause');
  while playing && isgraphics(f) && idx<numel(t)
   tic; render(); drawnow; if ~playing || ~isgraphics(f), break; end; idx=idx+1; pause(max(0,.04-toc));
  end
  playing=false; if isgraphics(f), set(play,'String','Play'); render(); end
 end
 function render
  if isempty(Y{1}), return; end
  for renderIdx=1:3
   q=Y{renderIdx}(idx,7:10)'; q=q/norm(q); s=q(1); u=q(2:4); S=[0 -u(3) u(2);u(3) 0 -u(1);-u(2) u(1) 0]; R=eye(3)+2*s*S+2*S*S;
   set(transforms(renderIdx),'Matrix',[R zeros(3,1);0 0 0 1]);
  end
  set(scrub,'Value',idx); set(clock,'String',sprintf('Time: %.2f / %.0f s',t(idx),t(end))); for i=1:2, set(cursors(i),'XData',[t(idx) t(idx)]); end
 end
end
function styleAxes(a)
for n=1:numel(a)
 set(a(n),'Color',[1 1 1],'XColor',[.12 .12 .12],'YColor',[.12 .12 .12],'ZColor',[.12 .12 .12], ...
  'GridColor',[.35 .35 .35],'GridAlpha',.22,'FontSize',10);
 set([a(n).Title a(n).XLabel a(n).YLabel a(n).ZLabel],'Color',[.10 .10 .10]);
end
end
function dy=rhs(y,J,wref,kp,ki,kd,v)
w=y(1:3); z=y(4:6); q=y(7:10); e=wref-w;
dw=(-cross(w,J.*w)./J+v./J+kp*e+ki*z)/(1+kd);
% Scalar-first body-to-inertial quaternion: qdot = 0.5*q*[0;w].
dq=.5*[-dot(q(2:4),w);q(1)*w+cross(q(2:4),w)];
dy=[dw;e;dq];
end
function cuboid(parent,c,d,col)
V=[-1 -1 -1;1 -1 -1;1 1 -1;-1 1 -1;-1 -1 1;1 -1 1;1 1 1;-1 1 1].*(d/2)+c;
F=[1 2 3 4;5 6 7 8;1 2 6 5;2 3 7 6;3 4 8 7;4 1 5 8];
patch('Parent',parent,'Vertices',V,'Faces',F,'FaceColor',col,'EdgeColor',[.2 .25 .3]);
end
