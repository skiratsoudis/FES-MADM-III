# FES-MADM III Decision Studio | RStudio Window Edition
# Scientific framework: Dr Sideris Kiratsoudis
# Department of Physics, Democritus University of Thrace
# One self-contained R source file: mathematical engine, dashboard, plots and exports.
# Excel input: one scenario per computation. All primary results are calculated from inputs.
# Required packages: shiny, DT, readxl, openxlsx, base64enc, ggplot2, zip.

fes_check_dependencies <- function() {
  pkgs <- c("shiny","DT","readxl","openxlsx","base64enc","ggplot2","zip")
  missing <- pkgs[!vapply(pkgs,requireNamespace,logical(1),quietly=TRUE)]
  if(length(missing))stop("Install R packages: ",paste(missing,collapse=", "),
    ". Example: install.packages(c(",paste(sprintf("'%s'",missing),collapse=", "),"))")
  invisible(TRUE)
}

fes_entropy <- function(p) {
  if (any(!is.finite(p)) || any(p < -1e-12)) stop('Invalid entropy input.')
  p <- p[p > 0]; -sum(p * log2(p))
}

fes_box_check <- function(lower, upper, tolerance=1e-10) {
  if (length(lower)!=length(upper) || !length(lower) ||
      any(!is.finite(c(lower,upper))) || any(lower < -tolerance) ||
      any(upper > 1+tolerance) || any(upper < lower-tolerance) ||
      sum(lower)>1+tolerance || sum(upper)<1-tolerance)
    stop('Bounds do not define a nonempty probability box/simplex.')
  invisible(TRUE)
}

fes_project <- function(target, lower, upper) {
  fes_box_check(lower,upper)
  if (length(target)!=length(lower) || any(!is.finite(target))) stop('Invalid projection target.')
  if (max(abs(upper-lower))<1e-15) return(lower)
  lo <- min(target-upper)-1; hi <- max(target-lower)+1
  for (it in seq_len(100)) {
    mid <- (lo+hi)/2; p <- pmin(pmax(target-mid,lower),upper)
    if (sum(p)>1) lo<-mid else hi<-mid
  }
  p <- pmin(pmax(target-(lo+hi)/2,lower),upper); residual<-1-sum(p)
  if (abs(residual)>1e-12) {
    slack<-if(residual>0)upper-p else p-lower
    for (i in order(-slack)) {
      delta<-min(abs(residual),slack[i]);p[i]<-p[i]+sign(residual)*delta
      residual<-1-sum(p);if(abs(residual)<1e-13)break
    }
  }
  if (abs(sum(p)-1)>1e-9 || any(p<lower-1e-10) || any(p>upper+1e-10)) stop('Projection residual exceeds tolerance.')
  p
}

fes_linear_extreme <- function(coefficients, lower, upper, maximize=FALSE) {
  fes_box_check(lower,upper);p<-lower;residual<-1-sum(p)
  if(length(coefficients)!=length(p)||any(!is.finite(coefficients)))stop('Invalid linear objective.')
  for(i in order(if(maximize)-coefficients else coefficients)) {
    delta<-min(residual,upper[i]-p[i]);p[i]<-p[i]+delta;residual<-residual-delta
    if(residual<1e-14)break
  }
  if(abs(sum(p)-1)>1e-9)stop('Linear optimization residual exceeds tolerance.')
  p
}

fes_normalized_box <- function(lower,upper) {
  if(length(lower)!=length(upper)||any(!is.finite(c(lower,upper)))||
     any(lower<0)||any(upper<lower)||sum(upper)<=0) stop('Invalid nonnegative normalization box.')
  dl<-lower+sum(upper)-upper;du<-upper+sum(lower)-lower
  l<-ifelse(dl>0,lower/dl,0);u<-ifelse(du>0,upper/du,0)
  # For an identically zero component both bounds remain zero. A possible
  # zero total is excluded from normalized realizations; simplex feasibility
  # is checked rather than repaired or silently rescaled.
  fes_box_check(l,u);list(lower=l,upper=u)
}

fes_entropy_certificate <- function(lower,upper) {
  if(max(abs(upper-lower))<1e-15){h<-fes_entropy(lower);return(list(lower=h,candidate=h,upper=h,candidate_vector=lower,maximizer=lower,gap=0))}
  f<-function(x)ifelse(x>0,-x*log2(pmax(x,1e-300)),0)
  slopes<-rep(0,length(lower));active<-upper-lower>1e-15
  slopes[active]<-(f(upper[active])-f(lower[active]))/(upper[active]-lower[active])
  chord_vertex<-fes_linear_extreme(slopes,lower,upper)
  lower_bound<-max(0,sum(f(lower)+slopes*(chord_vertex-lower)))
  greedy_vertex<-fes_linear_extreme(upper,lower,upper,TRUE)
  a<-fes_entropy(chord_vertex);b<-fes_entropy(greedy_vertex)
  candidate<-if(a<=b)chord_vertex else greedy_vertex
  maximizer<-fes_project(rep(0,length(lower)),lower,upper)
  list(lower=lower_bound,candidate=fes_entropy(candidate),upper=fes_entropy(maximizer),
       candidate_vector=candidate,maximizer=maximizer,
       gap=max(0,fes_entropy(candidate)-lower_bound))
}

fes_frozen_anchors <- function(scenarios,radius_multiplier=2,padding=.1) {
  if(!length(scenarios)||radius_multiplier<0||padding<=0)stop('Invalid anchor construction.')
  low<-Reduce(pmin,lapply(scenarios,function(x)apply(x$center-radius_multiplier*x$radius,1,min)))
  high<-Reduce(pmax,lapply(scenarios,function(x)apply(x$center+radius_multiplier*x$radius,1,max)))
  width<-high-low;flat<-width<=0;width[flat]<-1
  list(lower=low-padding*width,upper=high+padding*width)
}

fes_normalize <- function(center,radius,orientation,alpha,anchors,mode='linear',margin=.01,relative=FALSE) {
  m<-nrow(center);n<-ncol(center);L<-center-(1-alpha)*radius;U<-center+(1-alpha)*radius
  cost<-if(is.logical(orientation))orientation else tolower(orientation)=='cost'
  if(length(cost)!=m)stop('One criterion orientation is required per row.')
  lo<-hi<-matrix(0,m,n,dimnames=dimnames(center));shift<-numeric(m)
  for(j in seq_len(m)) {
    if(mode=='linear') {
      A<-anchors$lower[j];B<-anchors$upper[j]
      if(!is.finite(A)||!is.finite(B)||B<=A)stop('Every fixed lower anchor must be below its upper anchor.')
      if(any(L[j,]<A-1e-8)||any(U[j,]>B+1e-8))stop('Input support is outside the fixed anchors; adjust the declared domain.')
      if(cost[j]){lo[j,]<-(B-U[j,])/(B-A);hi[j,]<-(B-L[j,])/(B-A)}
      else {lo[j,]<-(L[j,]-A)/(B-A);hi[j,]<-(U[j,]-A)/(B-A)}
    } else if(mode %in% c('ratio','vector')) {
      if(!is.finite(margin)||margin<=0)stop('The positive ratio margin must exceed zero.')
      s<-max(0,-min(L[j,]))+if(relative)margin*diff(range(center[j,])) else margin
      # The absolute margin is used when a criterion has zero center range.
      if(relative && diff(range(center[j,]))==0)s<-max(0,-min(L[j,]))+margin
      shift[j]<-s;l<-L[j,]+s;u<-U[j,]+s
      if(any(l<=0))stop('Ratio supports must be positive.')
      if(mode=='vector') {
        eps<-if(relative)margin*diff(range(center[j,])) else margin
        if(eps<=0)eps<-margin
        if(cost[j]){lo[j,]<-max(u)-u+eps;hi[j,]<-max(u)-l+eps}
        else {lo[j,]<-l;hi[j,]<-u}
        scale<-sqrt(sum(((lo[j,]+hi[j,])/2)^2));lo[j,]<-lo[j,]/scale;hi[j,]<-hi[j,]/scale
      } else if(cost[j]){lo[j,]<-min(l)/u;hi[j,]<-min(l)/l}
      else {lo[j,]<-l/max(u);hi[j,]<-u/max(u)}
    } else stop('Use linear, ratio or vector normalization. Unknown normalization mode.')
    if(sum(lo[j,])<=0)stop('A criterion has no positive lower utility mass.')
  }
  list(raw_lower=L,raw_upper=U,lower=lo,upper=hi,shift=shift)
}

fes_rank <- function(scores) as.integer(rank(-scores,ties.method='min'))

fes_rank_similarity <- function(reference_scores,test_scores) {
  if(length(reference_scores)!=length(test_scores)||length(reference_scores)<2)stop('Rank vectors must share at least two alternatives.')
  x<-rank(-reference_scores,ties.method='average');y<-rank(-test_scores,ties.method='average');n<-length(x)
  ws<-1-sum(2^(-x)*abs(x-y)/pmax(abs(1-x),abs(n-x)))
  c(Spearman=suppressWarnings(cor(reference_scores,test_scores,method='spearman')),
    Kendall=suppressWarnings(cor(reference_scores,test_scores,method='kendall')),WS=ws)
}

fes_evaluate <- function(center,radius,subjective,subjective_radius,orientation,alpha=.6,anchors,
                         normalization='linear',margin=.01,relative=FALSE,
                         representative='midpoint',fusion='product',operational_weights=FALSE) {
  center<-as.matrix(center);radius<-as.matrix(radius);m<-nrow(center);n<-ncol(center)
  if(m<1||n<2||!identical(dim(center),dim(radius))||length(subjective)!=m||
     length(subjective_radius)!=m||length(orientation)!=m||
     any(!is.finite(c(center,radius,subjective,subjective_radius)))||any(radius<0)||
     any(subjective<0)||any(subjective_radius<0)||!is.finite(alpha)||alpha<0||alpha>1||
     any(subjective-(1-alpha)*subjective_radius<0)||sum(subjective)<=0)stop('Invalid model input dimensions, domains or nondegeneracy conditions.')
  if(!is.logical(orientation)&&any(!tolower(orientation)%in%c('cost','benefit')))stop('Orientations must be cost or benefit.')
  if(is.null(rownames(center)))rownames(center)<-paste0('X',seq_len(m))
  if(is.null(colnames(center)))colnames(center)<-sprintf('S%02d',seq_len(n))
  if(anyDuplicated(rownames(center))||anyDuplicated(colnames(center)))stop('Criterion and alternative identifiers must be unique.')
  z<-fes_normalize(center,radius,orientation,alpha,anchors,normalization,margin,relative)
  pl<-pu<-P<-matrix(0,m,n,dimnames=dimnames(center));ec<-matrix(0,m,3);logn<-log2(n)
  for(j in seq_len(m)) {
    b<-fes_normalized_box(z$lower[j,],z$upper[j,]);pl[j,]<-b$lower;pu[j,]<-b$upper
    cert<-fes_entropy_certificate(b$lower,b$upper);ec[j,]<-c(cert$lower,cert$candidate,cert$upper)/logn
    target<-switch(representative,midpoint=(b$lower+b$upper)/2,maxentropy=rep(0,n),central=((z$lower[j,]+z$upper[j,])/2)/sum((z$lower[j,]+z$upper[j,])/2),stop('Unknown representative.'))
    P[j,]<-fes_project(target,b$lower,b$upper)
  }
  dl<-pmax(0,1-ec[,3]);du<-pmax(0,1-ec[,1]);a<-subjective-(1-alpha)*subjective_radius;b<-subjective+(1-alpha)*subjective_radius
  if(max(du)<1e-14)stop('The entire objective profile is noninformative.')
  wbsub<-fes_normalized_box(a,b);wbobj<-fes_normalized_box(dl,du);wb<-fes_normalized_box(a*dl,b*du)
  if(fusion=='product') {
    target<-switch(representative,midpoint=(wb$lower+wb$upper)/2,maxentropy=rep(0,m),central={q<-subjective*(1-apply(P,1,fes_entropy)/logn);q/sum(q)})
    W<-fes_project(target,wb$lower,wb$upper)
  } else if(fusion=='additive') {
    obj<-(dl+du)/2;W<-.5*(subjective/sum(subjective)+obj/sum(obj))
  } else if(fusion=='subjective')W<-subjective/sum(subjective) else stop('Unknown weight fusion.')
  hop<-apply(P,1,fes_entropy)/logn
  if(operational_weights && fusion=='product'){q<-subjective*pmax(0,1-hop);if(sum(q)<=0)stop('Operational objective profile has no contrast.');W<-q/sum(q)}
  score<-as.numeric(W%*%P);names(score)<-colnames(center)
  HY<-fes_entropy(score);HX<-fes_entropy(W);HC<-sum(W*hop)*logn;I<-HY-HC
  J<-P*W;HJ<-fes_entropy(as.vector(J));ADI<-1-HY/logn;CES<-1-HC/logn;NMI<-if(HY>0)I/HY else NA_real_
  low<-high<-numeric(n)
  if(max(abs(pu-pl))<1e-15 && max(abs(wb$upper-wb$lower))<1e-15 && fusion=='product'&&!operational_weights) {
    low<-high<-score
  } else if(fusion=='product'&&!operational_weights) {
    for(i in seq_len(n)){low[i]<-sum(fes_linear_extreme(pl[,i],wb$lower,wb$upper)*pl[,i]);high[i]<-sum(fes_linear_extreme(pu[,i],wb$lower,wb$upper,TRUE)*pu[,i])}
  } else {low<-as.numeric(W%*%pl);high<-as.numeric(W%*%pu)}
  ranklow<-rankhigh<-integer(n)
  for(i in seq_len(n)){others<-seq_len(n)!=i;ranklow[i]<-1+sum(low[others]>high[i]);rankhigh[i]<-n-sum(high[others]<low[i])}
  if(max(abs(rowSums(P)-1))>1e-9||abs(sum(W)-1)>1e-9||abs(sum(score)-1)>1e-9)stop('Probability normalization failed.')
  list(alpha=alpha,center=center,radius=radius,normalized=z,pl=pl,pu=pu,P=P,entropy=ec,
       entropy_gap=pmax(0,ec[,2]-ec[,1]),diversification_lower=dl,diversification_upper=du,
       subjective_lower=wbsub$lower,subjective_upper=wbsub$upper,objective_lower=wbobj$lower,objective_upper=wbobj$upper,
       wl=wb$lower,wu=wb$upper,W=W,scores=score,ranks=fes_rank(score),hop=hop,ICI=W*(1-hop),
       score_lower=low,score_upper=high,rank_lower=ranklow,rank_upper=rankhigh,
       H_X=HX,H_Y=HY,H_joint=HJ,H_Y_given_X=HC,H_X_given_Y=HJ-HY,mutual_information=I,
       ADI=ADI,CES=CES,NMI=NMI,normalization=normalization,representative=representative,fusion=fusion)
}

fes_topsis <- function(utilities,weights) {
  a<-utilities*rep(weights,each=nrow(utilities));best<-apply(a,2,max);worst<-apply(a,2,min)
  dp<-sqrt(rowSums(sweep(a,2,best,'-')^2));dn<-sqrt(rowSums(sweep(a,2,worst,'-')^2))
  if(any(dp+dn==0))stop('TOPSIS has zero separation.');dn/(dp+dn)
}

fes_fuzzy_vikor <- function(lower,center,upper,weights,v=.5) {
  m<-nrow(center);n<-ncol(center);t<-array(c(lower,center,upper),dim=c(m,n,3))
  best<-apply(t,c(1,3),max);worst<-apply(t,c(1,3),min);span<-best[,3]-worst[,1]
  dif<-array(0,c(m,n,3))
  for(j in seq_len(m))if(span[j]>0)for(h in 1:3)dif[j,,h]<-(best[j,h]-t[j,,4-h])/span[j]
  for(j in seq_len(m))dif[j,,]<-dif[j,,]*weights[j]
  S<-apply(dif,c(2,3),sum);RR<-apply(dif,c(2,3),max)
  relative<-function(x){star<-apply(x,2,min);den<-max(x[,3])-star[1];if(den>0)sweep(x,2,rev(star),'-')/den else x*0}
  Q<-v*relative(S)+(1-v)*relative(RR);list(S=S,R=RR,Q=Q,crisp=(Q[,1]+2*Q[,2]+Q[,3])/4)
}

fes_benchmarks <- function(x,anchors,alpha=.6) {
  evaluate<-function(alpha)fes_evaluate(x$center,x$radius,x$subjective,x$subjective_radius,x$orientation,alpha,anchors)
  alpha_label<-sub('^0\\.','.',format(alpha,digits=15,trim=TRUE,scientific=FALSE,decimal.mark='.'))
  primary<-evaluate(alpha);crisp<-evaluate(1);V<-t(crisp$normalized$lower);w<-x$subjective/sum(x$subjective)
  obj<-1-apply(crisp$P,1,fes_entropy)/log2(nrow(V));we<-obj/sum(obj)
  conflict<-apply(V,2,sd)*rowSums(1-cor(V));wc<-conflict/sum(conflict)
  ans<-list('Crisp ES-MADM II core'=crisp$scores,'Entropy TOPSIS'=fes_topsis(V,we),'CRITIC TOPSIS'=fes_topsis(V,wc),'Subjective TOPSIS'=fes_topsis(V,w),'Matched integrated TOPSIS'=fes_topsis(V,primary$W))
  l<-primary$normalized$lower;u<-primary$normalized$upper;mid<-(l+u)/2
  tp<-array(c(t(l),t(mid),t(u)),dim=c(nrow(V),ncol(V),3));positive<-negative<-matrix(0,nrow(V),ncol(V))
  for(i in seq_len(nrow(V)))for(j in seq_len(ncol(V))) {
    positive[i,j]<-sqrt(mean((w[j]*tp[i,j,]-w[j])^2));negative[i,j]<-sqrt(mean((w[j]*tp[i,j,])^2))
  }
  ans[[paste0('Fuzzy TOPSIS alpha ',alpha_label)]]<-rowSums(negative)/(rowSums(positive)+rowSums(negative))
  aa<-sweep(sweep(V,2,apply(V,2,max),function(v,b)b-v),2,apply(V,2,function(v)diff(range(v))),'/')*rep(w,each=nrow(V))
  SS<-rowSums(aa);RR<-apply(aa,1,max);Q<-.5*(SS-min(SS))/diff(range(SS))+.5*(RR-min(RR))/diff(range(RR))
  ans[['VIKOR v .5']]<--Q;fv<-fes_fuzzy_vikor(l,mid,u,w);ans[[paste0('Fuzzy VIKOR alpha ',alpha_label)]]<--fv$crisp
  # Constant comparator scores carry no supplier-ranking information.
  constant <- vapply(ans,function(v)diff(range(v))<=1e-12,logical(1))
  for(name in names(ans)[constant])ans[[name]][] <- mean(ans[[name]])
  summary<-do.call(rbind,lapply(names(ans),function(name){
    v<-ans[[name]]
    sim<-if(constant[[name]])c(Spearman=NA_real_,Kendall=NA_real_,WS=NA_real_)else fes_rank_similarity(primary$scores,v)
    data.frame(method=name,winner=if(constant[[name]])NA_character_ else colnames(x$center)[which.max(v)],
      Spearman=sim[1],Kendall=sim[2],WS=sim[3],row.names=NULL)
  }))
  list(values=ans,summary=summary,fuzzy_vikor=fv)
}

fes_tables <- function(result,scenario='User') {
  r<-result;m<-nrow(r$P);n<-ncol(r$P);crit<-rownames(r$P);ids<-colnames(r$P)
  ix<-expand.grid(supplier_index=seq_len(n),criterion_index=seq_len(m));j<-ix$criterion_index;i<-ix$supplier_index
  get<-function(z)z[cbind(j,i)]
  normalized<-data.frame(scenario=scenario,alpha=r$alpha,criterion=crit[j],supplier=ids[i],center=get(r$center),radius=get(r$radius),raw_lower=get(r$normalized$raw_lower),raw_upper=get(r$normalized$raw_upper),utility_lower=get(r$normalized$lower),utility_upper=get(r$normalized$upper))
  probabilities<-data.frame(scenario=scenario,alpha=r$alpha,criterion=crit[j],supplier=ids[i],lower=get(r$pl),upper=get(r$pu),representative=get(r$P),score_contribution=r$W[j]*get(r$P))
  criteria<-data.frame(scenario=scenario,alpha=r$alpha,criterion=crit,h_lower_certificate=r$entropy[,1],h_min_candidate=r$entropy[,2],h_upper=r$entropy[,3],certificate_gap=r$entropy_gap,diversification_lower=r$diversification_lower,diversification_upper=r$diversification_upper,w_subjective_lower=r$subjective_lower,w_subjective_upper=r$subjective_upper,w_objective_lower=r$objective_lower,w_objective_upper=r$objective_upper,w_integrated_lower=r$wl,w_integrated_upper=r$wu,w=r$W,h_operational=r$hop,entropy_operational_bits=r$hop*log2(n),ICI=r$ICI,max_probability=apply(r$P,1,max),max_supplier=ids[max.col(r$P,ties.method='first')])
  scores<-data.frame(scenario=scenario,alpha=r$alpha,supplier=ids,score=r$scores,rank=r$ranks,score_lower=r$score_lower,score_upper=r$score_upper,rank_lower=r$rank_lower,rank_upper=r$rank_upper,row.names=NULL)
  diagnostics<-data.frame(scenario=scenario,alpha=r$alpha,H_X=r$H_X,H_Y=r$H_Y,H_joint=r$H_joint,H_Y_given_X=r$H_Y_given_X,H_X_given_Y=r$H_X_given_Y,mutual_information=r$mutual_information,ADI=r$ADI,CES=r$CES,NMI=r$NMI,ICI_sum=sum(r$ICI))
  list(normalized=normalized,probabilities=probabilities,criteria=criteria,scores=scores,diagnostics=diagnostics)
}

# Application interface and workflow
fes_read_input <- function(path) {
  tabs <- readxl::excel_sheets(path)
  essential <- c('Criteria','Centers','Radii','Preferences')
  if (!all(essential %in% tabs)) stop('The workbook needs: ', paste(essential, collapse=', '))
  criteria <- as.data.frame(readxl::read_excel(path, sheet='Criteria', .name_repair='minimal'))
  expected <- c('Criterion','Type','Subjective_Center','Subjective_Radius','Anchor_Lower','Anchor_Upper')
  if (!identical(names(criteria),expected)) stop('The Criteria worksheet headings differ from the template.')
  if (anyDuplicated(criteria$Criterion)) stop('Criterion identifiers must be unique.')
  labels <- as.character(criteria$Criterion)
  mat <- function(tab) {
    z <- as.data.frame(readxl::read_excel(path, sheet=tab, .name_repair='minimal'))
    if (ncol(z)<3L || !identical(names(z)[1],'Criterion') || !identical(as.character(z[[1]]),labels))
      stop('Criterion labels or columns are inconsistent in ',tab)
    m <- as.matrix(z[,-1,drop=FALSE]); storage.mode(m)<-'double'; rownames(m)<-labels
    if(any(!is.finite(m)))stop('Missing or non-numeric entries in ',tab)
    m
  }
  center <- mat('Centers');radius <- mat('Radii')
  if (!identical(dimnames(center),dimnames(radius))) stop('Centers and Radii must have identical supplier and criterion identifiers.')
  if(any(radius<0)) stop('Radii must be nonnegative.')
  orientation <- tolower(trimws(as.character(criteria$Type)))
  if(any(!orientation %in% c('cost','benefit')))stop('Type must be cost or benefit.')
  subjective <- as.numeric(criteria$Subjective_Center)
  subj_r <- as.numeric(criteria$Subjective_Radius)
  anchors <- list(lower=as.numeric(criteria$Anchor_Lower),upper=as.numeric(criteria$Anchor_Upper))
  if(any(!is.finite(c(subjective,subj_r,anchors$lower,anchors$upper))) ||
     any(subjective<0) || any(subj_r<0) || any(subjective-subj_r<0) ||
     sum(subjective)<=0 || any(anchors$lower>=anchors$upper))stop('Invalid criterion settings.')
  if(any(sweep(center-radius,1,anchors$lower,'<')) ||
     any(sweep(center+radius,1,anchors$upper,'>')))
       stop('The fixed anchors must cover all full-support intervals (alpha = 0).')
  p <- as.data.frame(readxl::read_excel(path,sheet='Preferences',.name_repair='minimal'))
  if(!identical(names(p),c('Profile',labels))) stop('Preferences headings must match the criterion names.')
  profiles <- lapply(seq_len(nrow(p)),function(i)as.numeric(unlist(p[i,-1,drop=FALSE],use.names=FALSE)))
  names(profiles) <- as.character(p$Profile)
  if(anyDuplicated(names(profiles)) || any(vapply(profiles,function(v)any(!is.finite(v))||any(v<0)||sum(v)<=0,logical(1))))
    stop('Invalid alternative preference profile.')
  settings <- list()
  if('Settings'%in%tabs){
    ss<-as.data.frame(readxl::read_excel(path,sheet='Settings',.name_repair='minimal'))
    if(all(c('Parameter','Value')%in%names(ss))){
      settings <- as.list(as.character(ss$Value))
      names(settings)<-as.character(ss$Parameter)
    }
  }
  scenario <- if('Readme'%in%tabs) {
     rr<-as.data.frame(readxl::read_excel(path,sheet='Readme',col_names=FALSE))
     hit<-which(as.character(rr[[1]])=='Scenario')
     if(length(hit))as.character(rr[[2]][hit[1]])else tools::file_path_sans_ext(basename(path))
  } else tools::file_path_sans_ext(basename(path))
  list(x=list(center=center,radius=radius,orientation=orientation,
              subjective=subjective,subjective_radius=subj_r,scenario=scenario),
       anchors=anchors,profiles=profiles,settings=settings,has_simulation='Simulation'%in%tabs)
}

fes_get_uniforms <- function(path, count, ncriterion, nsupplier, random_seed) {
  ninputs <- ncriterion*nsupplier+ncriterion
  if('Simulation'%in%readxl::excel_sheets(path)) {
    z <- as.data.frame(readxl::read_excel(path,sheet='Simulation',.name_repair='minimal',col_types=c('numeric','text')))
    if(!all(c('Chunk','Uniform sample data (encoded)')%in%names(z)))stop('The Simulation worksheet is incomplete.')
    key <- paste(z[['Uniform sample data (encoded)']],collapse='')
    raw <- base64enc::base64decode(key)
    expanded <- memDecompress(raw,type='gzip')
    con <- rawConnection(expanded,'rb');on.exit(close(con),add=TRUE)
    val <- readBin(con,what='double',n=1000L*410L,size=8,endian='little')
    if (ncriterion==10L && nsupplier==40L && length(val)==1000L*410L) {
      u<-matrix(val,nrow=1000L,ncol=410L,byrow=TRUE)
      if(any(!is.finite(u)) || any(u<0) || any(u>=1))stop('Simulation inputs must be finite uniforms in [0,1).')
      if(count<=nrow(u))return(u[seq_len(count),,drop=FALSE])
    }
  }
  set.seed(as.integer(random_seed))
  matrix(stats::runif(count*ninputs),nrow=count,ncol=ninputs)
}

fes_wilson <- function(p,n) {
  z <- stats::qnorm(.975);den<-1+z^2/n
  mid<-(p+z^2/(2*n))/den;half<-z*sqrt(p*(1-p)/n+z^2/(4*n^2))/den
  cbind(lower=pmax(0,mid-half),upper=pmin(1,mid+half))
}

fes_suite <- function(x, anchors, profiles, settings=list(), alpha=.6, number_draws=1000L,
                      seed=4602026L, workbook=NULL, progress=NULL, uniforms=NULL) {
  tick<-function(text){if(is.function(progress))progress(text)}
  evaluate<-function(y=x,a=alpha,...) fes_evaluate(y$center,y$radius,y$subjective,
            y$subjective_radius,y$orientation,a,anchors,...)
  reference<-evaluate()
  tab<-fes_tables(reference,x$scenario)
  tick('Membership levels')
  levels <- if(!is.null(settings$Alpha_grid))
    as.numeric(strsplit(settings$Alpha_grid,',',fixed=TRUE)[[1]]) else c(0,.2,.4,.6,.8,1)
  if(any(!is.finite(levels))||any(levels<0|levels>1)||!length(levels))stop('Invalid alpha grid in Settings.')
  grid <- lapply(levels,function(a)fes_tables(evaluate(a=a),x$scenario))
  datasets<-list(
    Scores=tab$scores[order(tab$scores$rank),],
    Criteria=tab$criteria,
    Diagnostics=tab$diagnostics,
    Utilities=tab$normalized,
    Probabilities=tab$probabilities,
    Alpha_Scores=do.call(rbind,lapply(grid,function(a)a$scores)),
    Alpha_Criteria=do.call(rbind,lapply(grid,function(a)a$criteria)),
    Alpha_Diagnostics=do.call(rbind,lapply(grid,function(a)a$diagnostics))
  )
  tick('Benchmark methods')
  b<-fes_benchmarks(x,anchors,alpha)
  datasets$Benchmarks<-b$summary
  datasets$Benchmark_Scores<-do.call(rbind,lapply(names(b$values),function(nm){
    v<-b$values[[nm]]
    data.frame(method=nm,supplier=colnames(x$center),value=as.numeric(v),rank=fes_rank(v))
  }))
  # Pairwise contributions can be selected in the workbook for any two alternatives.
  id <- colnames(x$center)
  first <- if(!is.null(settings$Comparison_first))settings$Comparison_first else id[1]
  second <- if(!is.null(settings$Comparison_second))settings$Comparison_second else id[2]
  if(all(c(first,second)%in%id) && first!=second){
    j1<-match(first,id);j2<-match(second,id)
    datasets$Pair_Contributions <- data.frame(first=first,second=second,
       criterion=rownames(x$center),weight=reference$W,
       probability_first=reference$P[,j1],probability_second=reference$P[,j2],
       signed_contribution=reference$W*(reference$P[,j1]-reference$P[,j2]))
  }
  tick('Alternative specifications')
  summary_variant<-function(name,r){
    s<-fes_rank_similarity(reference$scores,r$scores)
    top<-order(-r$scores)
    data.frame(specification=name,leader=names(r$scores)[top[1]],
      runner_up=names(r$scores)[top[2]],lead_score=r$scores[top[1]],
      gap=r$scores[top[1]]-r$scores[top[2]],CES=r$CES,ADI=r$ADI,NMI=r$NMI,
      Spearman=unname(s['Spearman']),Kendall=unname(s['Kendall']),WS=unname(s['WS']))
  }
  variants<-list();v_scores<-list()
  add_variant<-function(label,r) {
    variants[[length(variants)+1L]]<<-summary_variant(label,r)
    v_scores[[length(v_scores)+1L]]<<-data.frame(specification=label,supplier=names(r$scores),
         score=as.numeric(r$scores),rank=r$ranks)
  }
  for(nm in names(profiles)) {
    y<-x;y$subjective<-profiles[[nm]]
    pref_factor<-if(!is.null(settings$Importance_radius_factor))as.numeric(settings$Importance_radius_factor)else .25
    y$subjective_radius<-pref_factor*y$subjective
    add_variant(paste0('Preference: ',nm),evaluate(y))
  }
  for(f in c(0,.5,1.5,2)){
    y<-x;y$radius<-x$radius*f
    add_variant(paste0('Performance radius x',f),evaluate(y))
  }
  for(rep in c('maxentropy','central'))add_variant(paste0('Representative: ',rep),evaluate(representative=rep))
  for(method in c('additive','subjective'))add_variant(paste0('Fusion: ',method),evaluate(fusion=method))
  add_variant('Operational diversification weights',evaluate(operational_weights=TRUE))
  add_variant('Oriented-vector normalization',evaluate(normalization='vector',margin=.01))
  datasets$Variants<-do.call(rbind,variants)
  datasets$Variant_Scores<-do.call(rbind,v_scores)
  tick('Normalization')
  ns<-np<-list()
  for(rel in c(FALSE,TRUE))for(margin in if(rel)c(.001,.01,.1)else c(.01,.1,1,5,10)) {
    name<-paste('Ratio',if(rel)'relative'else'absolute',margin)
    r<-evaluate(normalization='ratio',margin=margin,relative=rel)
    ns[[length(ns)+1L]]<-data.frame(margin=margin,relative=rel,summary_variant(name,r))
    np[[length(np)+1L]]<-data.frame(specification=name,criterion=rownames(x$center),
      margin=margin,relative=rel,shift=r$normalized$shift,
      weight=r$W,max_probability=apply(r$P,1,max),
      max_supplier=colnames(x$center)[max.col(r$P,ties.method='first')])
  }
  datasets$Normalization<-do.call(rbind,ns)
  datasets$Normalization_Criteria<-do.call(rbind,np)
  tick('Performance sensitivity')
  perturb<-list()
  focal<-if(!is.null(settings$Perturbation_candidates))
      trimws(strsplit(settings$Perturbation_candidates,',',fixed=TRUE)[[1]]) else colnames(x$center)
  if(any(!focal%in%colnames(x$center)))stop('Perturbation candidates must exist in the input matrix.')
  perturb_step<-if(!is.null(settings$Perturbation_step))as.numeric(settings$Perturbation_step)else .05
  if(!is.finite(perturb_step)||perturb_step<0)stop('Invalid perturbation step.')
  for(supplier in focal)for(j in seq_len(nrow(x$center)))for(direction in c(-1,1)) {
    y<-x; ix<-which(colnames(x$center)==supplier)
    y$center[j,ix]<-y$center[j,ix]+direction*perturb_step*(anchors$upper[j]-anchors$lower[j])
    r<-evaluate(y)
    perturb[[length(perturb)+1L]]<-data.frame(supplier=supplier,criterion=rownames(x$center)[j],
      direction=direction,summary_variant(paste(supplier,rownames(x$center)[j],direction),r))
  }
  datasets$Performance_Sensitivity<-if(length(perturb))do.call(rbind,perturb)else data.frame()
  tick('Supplier-set sensitivity')
  reversal<-list();rev_scores<-list()
  for(i in seq_len(ncol(x$center))) {
    y<-x;y$center<-x$center[,-i,drop=FALSE];y$radius<-x$radius[,-i,drop=FALSE]
    r<-evaluate(y);sim<-fes_rank_similarity(reference$scores[-i],r$scores)
    key<-paste0('Remove ',colnames(x$center)[i])
    reversal[[length(reversal)+1L]]<-data.frame(change=key,leader=names(r$scores)[which.max(r$scores)],
       Spearman=unname(sim['Spearman']),Kendall=unname(sim['Kendall']),WS=unname(sim['WS']))
    rev_scores[[length(rev_scores)+1L]]<-data.frame(change=key,supplier=names(r$scores),score=as.numeric(r$scores),rank=r$ranks)
  }
  bad<-ifelse(x$orientation=='cost',anchors$upper-.001*(anchors$upper-anchors$lower),
                    anchors$lower+.001*(anchors$upper-anchors$lower))
  y<-x; new_id<-paste0('S',sprintf('%02d',ncol(x$center)+1L))
  y$center<-cbind(x$center,bad);y$radius<-cbind(x$radius,rep(0,nrow(x$center)))
  colnames(y$center)[ncol(y$center)]<-new_id;colnames(y$radius)[ncol(y$radius)]<-new_id
  r<-evaluate(y);sim<-fes_rank_similarity(reference$scores,r$scores[seq_len(ncol(x$center))])
  reversal[[length(reversal)+1L]]<-data.frame(change=paste0('Add dominated ',new_id),
    leader=names(r$scores)[which.max(r$scores)],Spearman=unname(sim['Spearman']),
    Kendall=unname(sim['Kendall']),WS=unname(sim['WS']))
  rev_scores[[length(rev_scores)+1L]]<-data.frame(change=paste0('Add dominated ',new_id),
    supplier=names(r$scores),score=as.numeric(r$scores),rank=r$ranks)
  datasets$Supplier_Set<-do.call(rbind,reversal)
  datasets$Supplier_Set_Scores<-do.call(rbind,rev_scores)
  tick('Correlation and uncertainty')
  xcor<-t(x$center);indices<-expand.grid(criterion1=colnames(xcor),criterion2=colnames(xcor),stringsAsFactors=FALSE)
  datasets$Correlations<-data.frame(indices,pearson=as.vector(stats::cor(xcor,method='pearson')),
                                 spearman=as.vector(stats::cor(xcor,method='spearman')))
  bounds<-tab$scores;nc<-nrow(bounds)
  certified<-sum(outer(bounds$score_lower,bounds$score_upper,`>`))
  # Each strictly separated unordered pair appears exactly once in the directed comparison matrix.
  datasets$Interval_Summary<-data.frame(alpha=alpha,alternatives=nc,pairs=nc*(nc-1)/2,
                                     certified_pairs=certified)
  tick('Simulation')
  nr<-nrow(x$center);nc<-ncol(x$center)
  uu<-if(is.null(uniforms))fes_get_uniforms(workbook,as.integer(number_draws),nr,nc,seed)else uniforms
  if(!is.matrix(uu)||nrow(uu)<number_draws||ncol(uu)!=nr*nc+nr||
     any(!is.finite(uu))||any(uu<0)||any(uu>=1))stop("Invalid retained simulation inputs.")
  all_score<-matrix(NA_real_,number_draws,nc,dimnames=list(NULL,colnames(x$center)))
  all_rank<-matrix(NA_integer_,number_draws,nc,dimnames=list(NULL,colnames(x$center)))
  for(t in seq_len(number_draws)){
    z<-uu[t,];span<-1-alpha
    cval<-x$center-span*x$radius+2*span*x$radius*matrix(z[seq_len(nr*nc)],nr,nc,byrow=TRUE)
    sval<-x$subjective-span*x$subjective_radius+2*span*x$subjective_radius*z[nr*nc+seq_len(nr)]
    sampled<-fes_evaluate(cval,x$radius*0,sval,x$subjective_radius*0,
                           x$orientation,1,anchors)
    all_score[t,]<-sampled$scores;all_rank[t,]<-sampled$ranks
    if(t%%200L==0L && is.function(progress))progress(paste('Simulation:',t,'/',number_draws))
  }
  p<-colMeans(all_rank==1)
  cinterval<-fes_wilson(p,number_draws)
  datasets$Rank_Acceptability<-data.frame(supplier=colnames(x$center),
       first_rank_frequency=p,mean_rank=colMeans(all_rank),sd_rank=apply(all_rank,2,stats::sd),
       wilson_lower=cinterval[,1],wilson_upper=cinterval[,2],draws=number_draws)
  datasets$Rank_Distribution<-do.call(rbind,lapply(seq_len(nc),function(i){
     data.frame(supplier=colnames(x$center)[i],rank=seq_len(nc),
          frequency=vapply(seq_len(nc),function(z)mean(all_rank[,i]==z),numeric(1)))
  }))
  datasets$Simulation_Scores<-data.frame(draw=seq_len(number_draws),all_score,check.names=FALSE)
  datasets$Simulation_Ranks<-data.frame(draw=seq_len(number_draws),all_rank,check.names=FALSE)
  tick('Done')
  list(primary=reference,data=datasets,alpha_grid=grid,benchmarks=b,
       simulation_ranks=all_rank,simulation_scores=all_score)
}

fes_write_output<-function(file,study,case,alpha,n_draws) {
  wb<-openxlsx::createWorkbook()
  meta<-data.frame(Parameter=c('Framework','Scenario','Membership level','Alternatives','Criteria','Draws',
       'Data type','Score bounds'),Value=c('FES-MADM III',case$x$scenario,alpha,ncol(case$x$center),
       nrow(case$x$center),n_draws,'Synthetic illustrative profiles','Conservative outer enclosures'))
  contents<-c(list(Overview=meta),study$data)
  h<-openxlsx::createStyle(fontColour='#FFFFFF',fgFill='#123B54',textDecoration='bold',wrapText=TRUE)
  num<-openxlsx::createStyle(numFmt='0.0000000000')
  for(nm in names(contents)) {
    z<-contents[[nm]]
    if(!nrow(z))next
    name<-substr(nm,1,31)
    openxlsx::addWorksheet(wb,name,gridLines=FALSE)
    openxlsx::writeData(wb,name,z,headerStyle=h,withFilter=TRUE)
    openxlsx::freezePane(wb,name,firstRow=TRUE,firstCol=TRUE)
    openxlsx::setColWidths(wb,name,cols=seq_len(ncol(z)),widths=16)
    nc<-which(vapply(z,is.numeric,logical(1)))
    if(length(nc))openxlsx::addStyle(wb,name,num,rows=seq_len(nrow(z))+1L,cols=nc,gridExpand=TRUE,stack=TRUE)
    openxlsx::setRowHeights(wb,name,rows=1,heights=28)
  }
  openxlsx::saveWorkbook(wb,file,overwrite=TRUE)
  invisible(file)
}


# Complete source-data export: all values are read from the loaded workbook.
fes_export_desktop <- function(path, study, case, alpha, draws) {
  fes_write_output(path, study, case, alpha, draws)
  wb <- openxlsx::loadWorkbook(path)
  x <- case$x; cr <- rownames(x$center); suppliers <- colnames(x$center)
  centers <- data.frame(Criterion=cr, x$center, check.names=FALSE)
  radii <- data.frame(Criterion=cr, x$radius, check.names=FALSE)
  settings <- data.frame(Criterion=cr, Orientation=x$orientation,
    Subjective_center=x$subjective, Subjective_radius=x$subjective_radius,
    Anchor_lower=case$anchors$lower, Anchor_upper=case$anchors$upper)
  preferences <- data.frame(Profile=names(case$profiles),
     do.call(rbind, case$profiles), check.names=FALSE, row.names=NULL)
  input_sheets <- list(Input_Centers=centers, Input_Radii=radii,
                       Input_Criteria=settings, Input_Preferences=preferences)
  if (length(case$settings)) input_sheets$Input_Options <- data.frame(
     Parameter=names(case$settings), Value=unlist(case$settings,use.names=FALSE),
     row.names=NULL)
  dark <- openxlsx::createStyle(fontColour="#FFFFFF",fgFill="#153A52",
                                 textDecoration="bold")
  for (nm in names(input_sheets)) {
    frame <- input_sheets[[nm]]
    openxlsx::addWorksheet(wb,nm,gridLines=FALSE)
    openxlsx::writeData(wb,nm,frame,headerStyle=dark,withFilter=TRUE)
    openxlsx::freezePane(wb,nm,firstRow=TRUE,firstCol=TRUE)
    openxlsx::setColWidths(wb,nm,cols=seq_len(ncol(frame)),widths=17)
  }
  openxlsx::saveWorkbook(wb,path,overwrite=TRUE)
  invisible(path)
}


# -----------------------------------------------------------------------------
# VISUAL ANALYTICS
# -----------------------------------------------------------------------------

fes_plot_palette <- function(dark=FALSE) {
  if(dark) list(bg="#111C29",panel="#172535",ink="#E6F0F6",muted="#A9BECD",
                blue="#80B9DC",teal="#57CEC1",gold="#F2C17B",red="#F09E9B",
                grid="#314256",low="#1C3A54")
  else list(bg="#FFFFFF",panel="#FFFFFF",ink="#18334A",muted="#63788A",
            blue="#347CA5",teal="#1A9D95",gold="#D79749",red="#C66C6C",
            grid="#E4ECF2",low="#D7E8F1")
}

fes_plot_theme <- function(dark=FALSE) {
  c <- fes_plot_palette(dark)
  ggplot2::theme_minimal(base_size=13,base_family="sans") +
    ggplot2::theme(
      plot.background=ggplot2::element_rect(fill=c$bg,colour=NA),
      panel.background=ggplot2::element_rect(fill=c$bg,colour=NA),
      text=ggplot2::element_text(colour=c$ink),
      plot.title=ggplot2::element_text(face="bold",size=17,colour=c$ink,margin=ggplot2::margin(b=9)),
      plot.subtitle=ggplot2::element_text(size=10.5,colour=c$muted,margin=ggplot2::margin(b=15)),
      plot.caption=ggplot2::element_text(size=9,colour=c$muted,margin=ggplot2::margin(t=14)),
      axis.text=ggplot2::element_text(colour=c$ink,size=10),
      axis.title=ggplot2::element_text(colour=c$muted,size=11),
      panel.grid.major=ggplot2::element_line(colour=c$grid,linewidth=.35),
      panel.grid.minor=ggplot2::element_blank(),
      legend.position="bottom", legend.title=ggplot2::element_text(colour=c$muted),
      legend.text=ggplot2::element_text(colour=c$ink),
      plot.margin=ggplot2::margin(18,25,19,21))
}

fes_chart_options <- c(
  "Supplier ranking"="ranking", "Score intervals"="scorebounds",
  "Integrated weights"="weights", "Criteria importance"="ici",
  "Entropy certificates"="entropy", "Probability heatmap"="probheat",
  "Pearson correlation"="pearson", "Spearman correlation"="spearman",
  "Membership sensitivity"="alpha", "Benchmark agreement"="bench",
  "Preference and modelling sensitivity"="variants", "Normalization sensitivity"="norm",
  "Rank acceptability"="mc", "Rank distribution"="rankheat",
  "Criterion contributions"="contrib", "Supplier-set sensitivity"="reversal"
)

fes_build_plot <- function(study,kind="ranking",dark=FALSE,full=FALSE) {
  d <- study$data; cc <- fes_plot_palette(dark); th <- fes_plot_theme(dark)
  top <- function(z,metric,limit=15L,decreasing=TRUE) {
    z <- z[order(z[[metric]],decreasing=decreasing),,drop=FALSE]
    if(!full)z <- utils::head(z,limit)
    z
  }
  if(kind=="ranking"){
    z <- top(d$Scores,"score",16L)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=stats::reorder(supplier,score),y=score)) +
      ggplot2::geom_col(fill=cc$blue,width=.7) + ggplot2::coord_flip() +
      ggplot2::labs(title="Supplier ranking",subtitle="Representative scores · higher is better",x=NULL,y="Score") +
      ggplot2::scale_y_continuous(expand=ggplot2::expansion(mult=c(0,.07)))
  } else if(kind=="scorebounds"){
    z <- top(d$Scores,"score",15L)
    z$supplier <- factor(z$supplier,levels=rev(z$supplier))
    p <- ggplot2::ggplot(z,ggplot2::aes(y=supplier)) +
      ggplot2::geom_segment(ggplot2::aes(x=score_lower,xend=score_upper,yend=supplier),
           linewidth=2.5,colour=cc$blue,alpha=.45,lineend="round")+
      ggplot2::geom_point(ggplot2::aes(x=score),colour=cc$teal,size=3)+
      ggplot2::labs(title="Representative scores and outer bounds",subtitle="Dots: representative estimates · lines: conservative outer enclosures",x="Score",y=NULL)
  } else if(kind %in% c("weights","ici")){
    z <- d$Criteria
    field <- if(kind=="weights")"w" else "ICI"
    title <- if(kind=="weights")"Integrated criterion weights" else "Integrated Criteria Importance"
    z <- z[order(z[[field]]),,drop=FALSE];z$criterion<-factor(z$criterion,levels=z$criterion)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=criterion,y=.data[[field]])) +
      ggplot2::geom_col(fill=if(kind=="weights")cc$blue else cc$teal,width=.65)+
      ggplot2::coord_flip()+ggplot2::labs(title=title,subtitle="Primary scenario specification",x=NULL,y=field)+
      ggplot2::scale_y_continuous(expand=ggplot2::expansion(mult=c(0,.12)))
  } else if(kind=="entropy"){
    z <- d$Criteria;z<-z[order(z$h_upper),];z$criterion<-factor(z$criterion,levels=z$criterion)
    p <- ggplot2::ggplot(z,ggplot2::aes(y=criterion))+
      ggplot2::geom_segment(ggplot2::aes(x=h_lower_certificate,xend=h_upper,yend=criterion),
                linewidth=2.8,colour=cc$blue,alpha=.5)+
      ggplot2::geom_point(ggplot2::aes(x=h_min_candidate),size=2.8,colour=cc$gold)+
      ggplot2::labs(title="Normalized Shannon entropy enclosures",subtitle="Segments: lower certificate to exact maximum · dots: feasible candidate",x="Normalized entropy",y=NULL)
  } else if(kind=="probheat"){
    z <- d$Probabilities;ids<-as.character(d$Scores$supplier[order(d$Scores$rank)])
    if(!full)ids <- utils::head(ids,20)
    z <- z[z$supplier%in%ids,,drop=FALSE];z$supplier<-factor(z$supplier,levels=rev(ids))
    p <- ggplot2::ggplot(z,ggplot2::aes(x=criterion,y=supplier,fill=representative))+
      ggplot2::geom_tile(colour=cc$bg,linewidth=.55)+
      ggplot2::scale_fill_gradient(low=cc$low,high=cc$teal,name="P(Y | X)")+
      ggplot2::labs(title="Conditional-probability matrix",subtitle=if(full)"All evaluated alternatives" else "Leading 20 alternatives · full matrix available in Excel",x="Criterion",y="Alternative")
  } else if(kind%in%c("pearson","spearman")){
    z <- d$Correlations;metric <- kind
    p <- ggplot2::ggplot(z,ggplot2::aes(x=criterion1,y=criterion2,fill=.data[[metric]]))+
      ggplot2::geom_tile(colour=cc$bg,linewidth=1)+
      ggplot2::scale_fill_gradient2(low=cc$blue,mid=cc$bg,high=cc$teal,midpoint=0,
                                   limits=c(-1,1),name="Correlation")+
      ggplot2::coord_equal()+
      ggplot2::labs(title=paste0(toupper(substr(metric,1,1)),substring(metric,2)," correlation"),subtitle="Performance-centre correlation matrix",x=NULL,y=NULL)+
      ggplot2::theme(axis.text.x=ggplot2::element_text(angle=45,hjust=1))
  } else if(kind=="alpha"){
    z <- d$Alpha_Scores;ids<-head(as.character(d$Scores$supplier[order(d$Scores$rank)]),5)
    z <- z[z$supplier%in%ids,,drop=FALSE]
    p <- ggplot2::ggplot(z,ggplot2::aes(x=alpha,y=score,colour=supplier,group=supplier))+
      ggplot2::geom_line(linewidth=1.15)+ggplot2::geom_point(size=2.5)+
      ggplot2::scale_colour_manual(values=c(cc$blue,cc$teal,cc$gold,cc$red,cc$muted))+
      ggplot2::labs(title="Membership-level sensitivity",subtitle="Five highest-ranked profiles under the selected α",x="Membership level α",y="Representative score",colour="Supplier")
  } else if(kind=="bench"){
    z <- d$Benchmarks;z<-z[order(z$Spearman),];z$method<-factor(z$method,levels=z$method)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=method,y=Spearman))+
      ggplot2::geom_col(fill=cc$blue,width=.7)+ggplot2::coord_flip()+
      ggplot2::labs(title="Agreement with FES-MADM III",subtitle="Rank-order concordance across the compared methods",x=NULL,y="Spearman's ρ")
  } else if(kind=="variants"){
    z <- d$Variants;z<-z[order(z$Spearman),];z$specification<-factor(z$specification,levels=z$specification)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=specification,y=Spearman))+
      ggplot2::geom_col(fill=cc$teal,width=.65)+ggplot2::coord_flip()+
      ggplot2::labs(title="Preference and modelling sensitivity",subtitle="Spearman agreement with the reference ranking",x=NULL,y="Spearman's ρ")
  } else if(kind=="norm"){
    z <- d$Normalization;z<-z[order(z$Spearman),];z$specification<-factor(z$specification,levels=z$specification)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=specification,y=Spearman))+
      ggplot2::geom_col(fill=cc$gold,width=.65)+ggplot2::coord_flip()+
      ggplot2::labs(title="Normalization sensitivity",subtitle="Rank agreement under alternative normalization rules",x=NULL,y="Spearman's ρ")
  } else if(kind=="mc"){
    z <- top(d$Rank_Acceptability,"first_rank_frequency",12L)
    z$supplier<-factor(z$supplier,levels=rev(z$supplier))
    p <- ggplot2::ggplot(z,ggplot2::aes(y=supplier))+
      ggplot2::geom_segment(ggplot2::aes(x=wilson_lower,xend=wilson_upper,yend=supplier),
             colour=cc$blue,linewidth=2.7,alpha=.65)+
      ggplot2::geom_point(ggplot2::aes(x=first_rank_frequency),colour=cc$teal,size=3.2)+
      ggplot2::scale_x_continuous(limits=c(0,1),labels=function(x)paste0(round(x*100),"%"))+
      ggplot2::labs(title="Conditional first-rank acceptability",subtitle="Point frequency and 95% Wilson intervals under the selected sampling law",x="First-rank frequency",y=NULL)
  } else if(kind=="rankheat"){
    z <- d$Rank_Distribution;ids <- head(as.character(d$Scores$supplier[order(d$Scores$rank)]),15)
    z <- z[z$supplier%in%ids & z$rank<=20,,drop=FALSE];z$supplier<-factor(z$supplier,levels=rev(ids))
    p <- ggplot2::ggplot(z,ggplot2::aes(x=rank,y=supplier,fill=frequency))+
      ggplot2::geom_tile(colour=cc$bg,linewidth=.5)+
      ggplot2::scale_fill_gradient(low=cc$low,high=cc$teal,name="Frequency")+
      ggplot2::scale_x_continuous(breaks=seq(1,20,by=2))+
      ggplot2::labs(title="Simulation rank distribution",subtitle="Top 15 profiles · ranks 1–20",x="Rank",y=NULL)
  } else if(kind=="contrib"){
    z <- d$Pair_Contributions
    if(is.null(z))stop("The workbook's focal supplier comparison is unavailable.")
    z <- z[order(z$signed_contribution),];z$criterion<-factor(z$criterion,levels=z$criterion)
    p <- ggplot2::ggplot(z,ggplot2::aes(x=criterion,y=signed_contribution,fill=signed_contribution>0))+
      ggplot2::geom_col(width=.66,show.legend=FALSE)+ggplot2::coord_flip()+
      ggplot2::scale_fill_manual(values=c(cc$red,cc$teal))+
      ggplot2::labs(title="Criterion-level score contributions",subtitle=paste(unique(z$first),"minus",unique(z$second)),x=NULL,y="Signed score contribution")
  } else if(kind=="reversal"){
    z <- d$Supplier_Set;z<-z[order(z$Kendall),,drop=FALSE]
    if(!full)z <- head(z,20)
    z$change <- factor(z$change,levels=rev(z$change))
    p <- ggplot2::ggplot(z,ggplot2::aes(y=change,x=Kendall))+
      ggplot2::geom_segment(ggplot2::aes(x=0,xend=Kendall,yend=change),colour=cc$grid,linewidth=2)+
      ggplot2::geom_point(colour=cc$blue,size=2.9)+
      ggplot2::labs(title="Supplier-set dependence",subtitle="Kendall agreement after changing the alternative set",x="Kendall's τ",y=NULL)
  } else stop("Unknown visual: ",kind)
  p + th + ggplot2::theme(panel.grid.major.y=ggplot2::element_blank())
}

fes_export_plot <- function(study,kind,path,dark=FALSE,full=TRUE) {
  is_heat <- kind%in%c("probheat","pearson","spearman","rankheat")
  is_long <- kind%in%c("variants","norm","reversal","bench")
  width <- if(is_long)15 else 13.2
  height <- if(kind=="probheat" && full)13 else if(is_long)10.5 else if(is_heat)9 else 8.1
  ggplot2::ggsave(path,plot=fes_build_plot(study,kind,dark,full),width=width,height=height,
                  dpi=320,units="in",limitsize=FALSE,bg=if(dark)"#111C29" else "#FFFFFF")
  invisible(path)
}

# -----------------------------------------------------------------------------
# WINDOWS DASHBOARD THEME
# -----------------------------------------------------------------------------

fes_styles <- r"---(
:root {
 --page:#f2f6fa; --surface:#ffffff; --surface2:#f6f9fc; --navy:#153b57;
 --ink:#18364d; --muted:#647c8d; --edge:#dfebf3; --shadow:0 14px 38px rgba(31,57,78,.065);
 --teal:#178e88; --blue:#2d7fa6; --chip:#e8f3f5; --table-alt:#f8fbfd;
}
html[data-theme=dark] {
 --page:#0c1520; --surface:#172332; --surface2:#1e2d3e; --navy:#dbeaf3;
 --ink:#e8f2f7; --muted:#a8bfcc; --edge:#34465a; --shadow:0 14px 40px rgba(0,0,0,.16);
 --teal:#67d4c4; --blue:#75b8df; --chip:#233f4e; --table-alt:#1b2b3b;
}
html,body{min-height:100%;margin:0; background:var(--page)!important; color:var(--ink);
 font-family:Segoe UI,Inter,Arial,sans-serif; font-size:14px; transition:background .2s,color .2s;}
.container-fluid{padding:0!important;} .fes-wrap{max-width:1670px;padding:30px 29px 48px;margin:auto;}
.fes-head{background:var(--surface);border:1px solid var(--edge);box-shadow:var(--shadow);
 border-radius:22px;padding:27px 31px;display:flex;align-items:center;justify-content:space-between;gap:22px;}
.fes-title{font-size:32px;font-weight:800;letter-spacing:-.7px;line-height:1.2;color:var(--navy);margin:4px 0 7px;}
.fes-eyebrow{font-size:11px;font-weight:800;letter-spacing:2.4px;color:var(--teal);text-transform:uppercase;}
.fes-subtitle{font-size:13px;color:var(--muted);margin:0 0 13px;max-width:820px;line-height:1.5;}
.fes-credit{font-size:11px;color:var(--ink);font-weight:650;}
.fes-head-right{display:flex;flex-direction:column;gap:13px;align-items:flex-end;min-width:210px;}
.fes-mode.btn{background:var(--surface2);border:1px solid var(--edge);border-radius:12px;
 color:var(--ink);font-weight:700;padding:9px 15px;box-shadow:none;}
.fes-mode.btn:hover{background:var(--chip);color:var(--ink);}
.fes-id{display:inline-flex;align-items:center;background:var(--chip);border:1px solid var(--edge);
 color:var(--teal);border-radius:30px;padding:7px 12px;font-size:11px;font-weight:700;}
.fes-kpis{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:15px;margin:20px 0;}
.fes-kpi{border:1px solid var(--edge);border-radius:17px;padding:19px 20px;background:var(--surface);box-shadow:var(--shadow);min-width:0;}
.fes-kpi-line{display:flex;justify-content:space-between;align-items:center;gap:10px;}
.fes-kpi-label{font-weight:750;color:var(--muted);font-size:11px;letter-spacing:.2px;}
.fes-kpi-icon{width:33px;height:33px;border-radius:11px;display:inline-flex;align-items:center;justify-content:center;
 background:var(--chip);color:var(--blue);font-size:18px;font-weight:800;}
.fes-kpi-num{font-weight:800;color:var(--navy);font-size:29px;letter-spacing:-.6px;margin-top:12px;line-height:1.3;}
.fes-kpi-foot{font-size:11px;color:var(--muted);margin-top:4px;line-height:1.45;}
.fes-layout{display:grid;grid-template-columns:290px minmax(0,1fr);gap:19px;align-items:start;}
.fes-side,.fes-main,.fes-card{background:var(--surface);border:1px solid var(--edge);border-radius:19px;box-shadow:var(--shadow);}
.fes-side{padding:22px 20px;position:sticky;top:15px;}
.fes-side-head{font-size:15px;font-weight:800;color:var(--navy);margin:0 0 4px;}
.fes-side-sub{font-size:11px;color:var(--muted);line-height:1.65;margin-bottom:19px;}
.fes-side hr{border-top:1px solid var(--edge);margin:20px 0;}
.fes-side .control-label{color:var(--ink);font-weight:750;font-size:12px;margin:0 0 7px;}
.fes-side .form-control,.fes-side input[type=number]{height:37px;border-radius:10px;
 background:var(--surface2);color:var(--ink);border:1px solid var(--edge);box-shadow:none;}
.fes-side .form-group{margin-bottom:17px;} .fes-side input[type=range]{accent-color:var(--teal);}
.fes-side .irs--shiny .irs-bar,.fes-side .irs--shiny .irs-single{background:var(--teal);border-color:var(--teal);}
.fes-side .irs--shiny .irs-handle{background:var(--surface);border:2px solid var(--teal);}
.fes-main{min-height:620px;padding:22px 23px 26px;min-width:0;}
.fes-main .nav-tabs{display:flex;flex-wrap:wrap;gap:4px;border-bottom:1px solid var(--edge);padding-bottom:10px;margin-bottom:22px;}
.fes-main .nav-tabs>li>a{margin:0!important;padding:11px 14px;background:transparent;
 font-size:12px;font-weight:750;color:var(--muted);border:1px solid transparent;border-radius:11px;}
.fes-main .nav-tabs>li>a:hover{background:var(--surface2);border-color:var(--edge);color:var(--ink);}
.fes-main .nav-tabs>li.active>a,.fes-main .nav-tabs>li.active>a:hover{
 background:var(--chip)!important;border:1px solid var(--edge)!important;color:var(--navy)!important;}
.fes-main .tab-content{padding:0 2px;min-width:0;}
.fes-card{border-radius:16px;padding:19px 20px;margin-bottom:18px;box-shadow:none;min-width:0;}
.fes-section{font-size:19px;font-weight:800;color:var(--navy);margin:1px 0 5px;letter-spacing:-.15px;}
.fes-muted{font-size:12px;color:var(--muted);line-height:1.7;margin-bottom:14px;}
.fes-flex{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:16px;}
.fes-plot-box{background:var(--surface);border:1px solid var(--edge);border-radius:15px;padding:10px;overflow:hidden;}
.fes-chart-head{font-size:13px;font-weight:800;color:var(--navy);margin:2px 0 11px 3px;}
.fes-action.btn{background:linear-gradient(120deg,#246f91,#278e8b)!important;border:0!important;
 color:white!important;border-radius:11px;padding:12px 15px;font-weight:800;letter-spacing:.15px;width:100%;}
.fes-action.btn:hover{filter:brightness(1.08);}
.fes-export.btn{background:var(--surface2)!important;border:1px solid var(--edge)!important;
 color:var(--ink)!important;border-radius:9px;padding:10px 12px;font-weight:700;}
.fes-export.btn:hover{background:var(--chip)!important;}
.fes-export-group{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
.fes-export-group .btn{white-space:normal;line-height:1.25;}
.fes-info{background:var(--chip);border:1px solid var(--edge);border-left:3px solid var(--teal);border-radius:12px;
 padding:14px 16px;margin:0 0 18px;color:var(--ink);font-size:12px;line-height:1.7;}
.fes-blank{padding:85px 16px 105px;text-align:center;color:var(--muted);}
.fes-blank-icon{width:69px;height:69px;background:var(--chip);border-radius:20px;margin:0 auto 20px;
 font-size:32px;color:var(--teal);display:flex;justify-content:center;align-items:center;}
.fes-blank-title{font-weight:800;font-size:20px;color:var(--navy);margin-bottom:9px;}
.fes-status{font-size:11px;color:var(--muted);line-height:1.6;word-break:break-word;margin-top:12px;}
.fes-metric-split{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px;margin:13px 0;}
.fes-small-box{background:var(--surface2);border:1px solid var(--edge);border-radius:12px;padding:13px 15px;}
.fes-small-number{font-size:20px;color:var(--navy);font-weight:800;margin-top:6px;}
.fes-small-label{font-size:11px;color:var(--muted);}
.fes-data{max-width:100%;overflow:hidden;}
.fes-data .dataTables_wrapper{max-width:100%;overflow:visible;color:var(--ink);font-size:12px;}
.fes-data .dataTables_scrollBody{border:1px solid var(--edge)!important;border-radius:0 0 11px 11px;}
.fes-data .dataTables_scrollHead{border:1px solid var(--edge);border-radius:11px 11px 0 0;}
.fes-data .dataTables_wrapper table.dataTable{width:100%!important;border-collapse:collapse!important;color:var(--ink);}
.fes-data table.dataTable thead th{background:var(--surface2);color:var(--ink);
 font-weight:800;border-bottom:1px solid var(--edge)!important;white-space:nowrap;padding:11px 10px;}
.fes-data table.dataTable tbody td{white-space:nowrap;color:var(--ink);padding:9px 10px;border-bottom:1px solid var(--edge);background:var(--surface);}
.fes-data table.dataTable.stripe tbody tr.odd td{background:var(--table-alt);}
.fes-data .dataTables_wrapper .dataTables_filter input,.fes-data select{
 border:1px solid var(--edge);background:var(--surface2);color:var(--ink);border-radius:8px;padding:7px;}
.fes-data .dataTables_wrapper .dataTables_info,.fes-data .dataTables_wrapper .dataTables_paginate,
.fes-data .dataTables_wrapper .dataTables_length,.fes-data .dataTables_wrapper .dataTables_filter{
 color:var(--muted)!important;font-size:11px;margin:7px 0;}
.fes-data .dataTables_wrapper .dataTables_paginate .paginate_button{color:var(--ink)!important;}
.fes-data .dataTables_wrapper .dataTables_paginate .paginate_button.current{
 border:1px solid var(--edge)!important;background:var(--chip)!important;color:var(--ink)!important;}
.fes-data .dataTables_wrapper .dataTables_paginate .paginate_button:hover{
 background:var(--chip)!important;border:1px solid var(--edge)!important;color:var(--ink)!important;}
.fes-main .selectize-input,.fes-main select,.fes-main .form-control{
 background:var(--surface2);border:1px solid var(--edge);color:var(--ink);border-radius:10px;}
.fes-main .control-label{font-size:12px;font-weight:750;color:var(--ink);}
.fes-plot-box .shiny-plot-output{max-width:100%;}
.fes-strong{font-weight:800;color:var(--navy);}
@media(max-width:1150px){.fes-kpis{grid-template-columns:repeat(2,minmax(0,1fr));}
 .fes-layout{grid-template-columns:260px minmax(0,1fr)}.fes-flex{grid-template-columns:1fr;}}
@media(max-width:820px){.fes-wrap{padding:12px}.fes-layout{display:block}.fes-side{position:static;margin-bottom:14px}
 .fes-head{padding:20px;display:block}.fes-head-right{margin-top:13px;align-items:flex-start}.fes-main{padding:15px}
 .fes-title{font-size:27px}.fes-kpis{grid-template-columns:repeat(2,minmax(0,1fr));gap:9px}}
)---"

fes_js <- r"---(
Shiny.addCustomMessageHandler('fes-theme',function(mode){
 document.documentElement.setAttribute('data-theme',mode);
});
)---"

fes_kpi <- function(label,value,detail,glyph="◈") {
  shiny::div(class="fes-kpi",
    shiny::div(class="fes-kpi-line",shiny::span(class="fes-kpi-label",label),shiny::span(class="fes-kpi-icon",glyph)),
    shiny::div(class="fes-kpi-num",value),shiny::div(class="fes-kpi-foot",detail))
}

fes_blank <- function(){
 shiny::div(class="fes-blank",shiny::div(class="fes-blank-icon","▥"),
    shiny::div(class="fes-blank-title","Ready for a decision study"),
    shiny::p("Choose a scenario workbook, set the membership level and select Compute."),
    shiny::p("The ranking, diagnostics, benchmarks, simulation, charts and Excel exports will appear here."))
}

fes_data_table <- function(z){
 if(is.null(z)||!NROW(z))return(DT::datatable(data.frame(Information="No results for this selection"),options=list(dom='t')))
 z <- as.data.frame(z,check.names=FALSE)
 num <- which(vapply(z,is.numeric,logical(1)))
 # Display precision is intentionally limited to improve the visual layout;
 # numeric Excel and CSV outputs retain the underlying values.
 if(length(num))for(j in num)z[[j]] <- round(z[[j]],8)
 DT::datatable(z,rownames=FALSE,class="stripe hover compact",escape=TRUE,selection="none",
  options=list(scrollX=TRUE,scrollY="395px",scrollCollapse=TRUE,deferRender=TRUE,
               autoWidth=TRUE,pageLength=12,lengthMenu=c(10,12,25,50),
               dom='lftip',language=list(search='Filter: ')))
}

fes_plot_card <- function(id,title,height="470px"){
 shiny::div(class="fes-plot-box",shiny::div(class="fes-chart-head",title),
            shiny::plotOutput(id,height=height,width="100%"))
}

# Supplementary numerical experiments use the same mathematical engine as the
# interactive application. Retained design draws are explicit numerical inputs.
fes_supp_read_csv <- function(path) {
  con <- if(grepl("\\.gz$",path))gzfile(path,"rt")else file(path,"rt")
  on.exit(close(con),add=TRUE)
  utils::read.csv(con,stringsAsFactors=FALSE,check.names=FALSE)
}

fes_supp_write_csv <- function(x,path) {
  dir.create(dirname(path),recursive=TRUE,showWarnings=FALSE)
  z <- x
  for(j in seq_along(z))if(is.numeric(z[[j]]))
    z[[j]] <- vapply(z[[j]],function(v)if(is.na(v))NA_character_ else sprintf("%.17g",v),character(1))
  utils::write.csv(z,path,row.names=FALSE,na="",fileEncoding="UTF-8")
}

fes_supp_bind <- function(rows) {
  columns <- unique(unlist(lapply(rows,names),use.names=FALSE))
  do.call(rbind,lapply(rows,function(r){
    r <- as.data.frame(r,stringsAsFactors=FALSE,check.names=FALSE)
    for(name in setdiff(columns,names(r)))r[[name]]<-NA
    r[,columns,drop=FALSE]
  }))
}

fes_supp_case <- function(directory,scenario) {
  read <- function(suffix)fes_supp_read_csv(file.path(directory,paste0(scenario,"_",suffix,".csv")))
  c <- read("center");r <- read("radius");k <- read("criteria")
  if(!identical(c$Criterion,k$Criterion)||!identical(r$Criterion,k$Criterion)||
     !identical(names(c),names(r)))stop("Inconsistent supplementary criterion or supplier identifiers.")
  C <- as.matrix(c[,-1,drop=FALSE]);R <- as.matrix(r[,-1,drop=FALSE])
  rownames(C)<-rownames(R)<-k$Criterion
  list(center=C,radius=R,subjective=k$Subjective_Center,subjective_radius=k$Subjective_Radius,
       orientation=k$Type,scenario=scenario,
       anchors=list(lower=k$Anchor_Lower,upper=k$Anchor_Upper))
}

fes_supp_evaluate <- function(x,alpha=.6,normalization="linear",margin=.01,relative=FALSE) {
  fes_evaluate(x$center,x$radius,x$subjective,x$subjective_radius,
      x$orientation,alpha,x$anchors,normalization,margin,relative)
}

fes_supp_top <- function(x,r) {
  ix <- order(-r$scores,seq_along(r$scores))
  list(leader=colnames(x$center)[ix[1]],runner_up=colnames(x$center)[ix[2]],
       gap=unname(r$scores[ix[1]]-r$scores[ix[2]]))
}

fes_supp_workbook <- function(sheets,path) {
  if(!requireNamespace("openxlsx",quietly=TRUE))stop("Excel export requires the application dependency openxlsx.")
  dir.create(dirname(path),recursive=TRUE,showWarnings=FALSE)
  wb <- openxlsx::createWorkbook()
  header <- openxlsx::createStyle(textDecoration="bold",fgFill="#F2F2F2",wrapText=TRUE)
  for(name in names(sheets)) {
    openxlsx::addWorksheet(wb,name,gridLines=FALSE)
    openxlsx::writeData(wb,name,sheets[[name]],colNames=name!="Readme",rowNames=FALSE)
    openxlsx::addStyle(wb,name,header,rows=1,cols=seq_len(ncol(sheets[[name]])),gridExpand=TRUE)
    openxlsx::setColWidths(wb,name,cols=seq_len(ncol(sheets[[name]])),widths=20)
    if(nrow(sheets[[name]])>12)openxlsx::freezePane(wb,name,firstActiveRow=2,firstActiveCol=2)
  }
  openxlsx::saveWorkbook(wb,path,overwrite=TRUE)
}

fes_supp_case_sheets <- function(x) {
  matrix_frame <- function(A)data.frame(Criterion=rownames(A),A,check.names=FALSE,row.names=NULL)
  prefs <- as.data.frame(as.list(x$subjective),check.names=FALSE);names(prefs)<-rownames(x$center)
  list(Readme=data.frame(Field=c("FES-MADM III","Scenario","Data"),
         Value=c("Synthetic stress input",x$scenario,"Methodological benchmark; synthetic observations")),
       Criteria=data.frame(Criterion=rownames(x$center),Type=x$orientation,
         Subjective_Center=x$subjective,Subjective_Radius=x$subjective_radius,
         Anchor_Lower=x$anchors$lower,Anchor_Upper=x$anchors$upper),
       Centers=matrix_frame(x$center),Radii=matrix_frame(x$radius),
       Preferences=data.frame(Profile="reference",prefs,check.names=FALSE),
       Settings=data.frame(Parameter=c("Comparison_first","Comparison_second","Alpha_grid"),
         Value=c("S21","S32","0,0.2,0.4,0.6,0.8,1")))
}

fes_supp_reconstruct <- function(cases,output) {
  b<-cases[[1]];C<-b$center;R<-b$radius
  q<-(cases[[2]]$center[6,]-C[6,]-4)/6
  stopifnot(all(q>=-1e-12),all(q<=1+1e-12))
  rules<-list(
    S1=rbind(c(1,.10,.20,100),c(2,.20,.15,NA),c(3,-.10,-.05,NA),c(5,-.08,-.06,NA),
      c(7,.08,.10,980),c(8,.06,.12,980),c(9,-.08,-.06,NA),c(10,.35,.15,NA)),
    S2=rbind(c(2,.05,0,NA),c(3,-.15,-.05,NA),c(9,-.12,-.05,NA),c(10,.45,.10,NA)),
    S3=rbind(c(4,-.20,-.05,NA),c(7,.20,.12,1000),c(8,.18,.12,1000),c(9,-.15,-.06,NA),c(10,.25,.15,NA)),
    S4=rbind(c(3,-.08,-.04,NA),c(5,-.15,-.07,NA),c(7,.10,.10,1000),c(10,.20,.10,NA)))
  factors<-c(S1=1.45,S2=1.55,S3=1.5,S4=1.35)
  additive<-list(S1=c(4,6),S2=c(6,8),S4=c(3,7));formulas<-checks<-list()
  for(s in names(rules)) {
    cc<-C;rr<-R
    for(k in seq_len(nrow(rules[[s]]))) {
      rule<-rules[[s]][k,];j<-rule[1];v<-C[j,]*(1+rule[2]+rule[3]*q)
      if(!is.na(rule[4]))v<-pmin(v,rule[4])
      cc[j,]<-v;rr[j,]<-R[j,]*factors[s]
      f<-sprintf("c * (1 + (%g) + (%g) * q)",rule[2],rule[3])
      if(!is.na(rule[4]))f<-paste0(f,sprintf(", capped at %g",rule[4]))
      formulas[[length(formulas)+1]]<-list(scenario=s,criterion=rownames(C)[j],formula=f)
    }
    if(s%in%names(additive)) {
      a<-additive[[s]];cc[6,]<-C[6,]+a[1]+a[2]*q;rr[6,]<-R[6,]*factors[s]
      formulas[[length(formulas)+1]]<-list(scenario=s,criterion="X6",formula=sprintf("c + %g + %g * q",a[1],a[2]))
    }
    if(s=="S4") {
      cc[1,]<-C[1,]+.18*(C[1,]-median(C[1,]));rr[1,]<-R[1,]*factors[s]
      formulas[[length(formulas)+1]]<-list(scenario=s,criterion="X1",formula="c + 0.18 * (c - median_S0_X1)")
    }
    target<-cases[[match(s,vapply(cases,`[[`,character(1),"scenario"))]]
    ec<-max(abs(cc-target$center));er<-max(abs(rr-target$radius))
    stopifnot(ec<1e-10,er<1e-10)
    checks[[length(checks)+1]]<-list(scenario=s,max_center_error=ec,max_radius_error=er)
    for(name in c("Centers","Radii")) {
      A<-if(name=="Centers")cc else rr
      fes_supp_write_csv(data.frame(Criterion=rownames(A),A,check.names=FALSE,row.names=NULL),
        file.path(output,"reconstructed_originals",paste0(s,"_",name,".csv")))
    }
  }
  full<-fes_supp_bind(checks)
  list(Recovered_Severity=data.frame(supplier=colnames(C),q=unname(q)),
       Recovered_Centre_Formula=fes_supp_bind(formulas))
}

fes_supp_worked_example <- function(input,output) {
  d<-fes_supp_read_csv(input)
  C<-cbind(A=d$A_center,B=d$B_center,C=d$C_center)
  R<-cbind(A=d$A_radius,B=d$B_radius,C=d$C_radius)
  rownames(C)<-rownames(R)<-d$Criterion
  r<-fes_evaluate(C,R,d$Subjective_Center,d$Subjective_Radius,d$Type,d$Alpha[1],
      list(lower=d$Anchor_Lower,upper=d$Anchor_Upper))
  tables<-fes_tables(r,"Three-supplier worked example")
  z<-tables$normalized;p<-tables$probabilities;k<-tables$criteria
  tables$Table_S20a<-data.frame(Criterion=match(z$criterion,d$Criterion),Alternative=z$supplier,
    Raw_lower=z$raw_lower,Raw_upper=z$raw_upper,Utility_lower=z$utility_lower,Utility_upper=z$utility_upper,
    Probability_lower=p$lower,Probability_upper=p$upper,p_star=p$representative)
  tables$Table_S20b<-data.frame(Criterion=seq_len(nrow(d)),SBJ_lower=k$w_subjective_lower,
    SBJ_upper=k$w_subjective_upper,OBJ_lower=k$w_objective_lower,OBJ_upper=k$w_objective_upper,
    INT_lower=k$w_integrated_lower,INT_upper=k$w_integrated_upper,INT_star=k$w,
    h_operational=k$h_operational,ICI=k$ICI)
  extrema<-lapply(seq_len(nrow(C)),function(j) {
    l<-r$pl[j,];u<-r$pu[j,];n<-length(l);values<-numeric()
    for(k in seq_len(n)) {
      others<-setdiff(seq_len(n),k)
      patterns<-expand.grid(rep(list(c(FALSE,TRUE)),length(others)))
      for(h in seq_len(nrow(patterns))) {
        p<-l;p[others]<-ifelse(as.logical(patterns[h,]),u[others],l[others]);p[k]<-1-sum(p[others])
        if(p[k]>=l[k]-1e-12&&p[k]<=u[k]+1e-12)values<-c(values,fes_entropy(p)/log2(n))
      }
    }
    if(!length(values))stop("The worked-example simplex has no enumerated vertex.")
    data.frame(criterion=rownames(C)[j],lower_certificate=r$entropy[j,1],
      exact_minimum=min(values),feasible_candidate=r$entropy[j,2],exact_maximum=r$entropy[j,3])
  })
  tables$Entropy_Extrema<-do.call(rbind,extrema)
  for(name in names(tables))fes_supp_write_csv(tables[[name]],file.path(output,paste0(name,".csv")))
  invisible(tables)
}

fes_run_supplementary <- function(root=".",output=file.path(root,"supplementary/results"),export_excel=FALSE) {
  input<-file.path(root,"supplementary/data")
  if(!dir.exists(input))stop("Supply the extracted repository root containing supplementary/data.")
  if(export_excel&&!requireNamespace("openxlsx",quietly=TRUE))stop("Install openxlsx before requesting Excel export.")
  cases<-lapply(paste0("S",0:4),function(s)fes_supp_case(input,s))
  frames<-list();save<-function(name,rows) {
    d<-if(is.data.frame(rows))rows else fes_supp_bind(rows)
    frames[[name]]<<-d;fes_supp_write_csv(d,file.path(output,paste0(name,".csv")));d
  }
  rho<-function(a,b)suppressWarnings(cor(a,b,method="spearman"))
  top<-fes_supp_top;ev<-fes_supp_evaluate
  baseline<-pair<-weights<-norm<-refs<-list()
  for(x in cases) {
    message("Computing original scenario ",x$scenario)
    r<-ev(x);refs[[x$scenario]]<-r;i<-21;j<-32
    baseline[[length(baseline)+1]]<-c(list(scenario=x$scenario),top(x,r),
      list(S21_rank_lower=r$rank_lower[i],S21_rank_upper=r$rank_upper[i],
        S32_rank_lower=r$rank_lower[j],S32_rank_upper=r$rank_upper[j]))
    for(k in seq_len(nrow(x$center))) {
      delta<-r$W[k]*(r$P[k,i]-r$P[k,j])
      pair[[length(pair)+1]]<-list(scenario=x$scenario,criterion=rownames(x$center)[k],
        subjective=x$subjective[k],weight=r$W[k],p_S21=r$P[k,i],p_S32=r$P[k,j],
        contribution=delta,share_of_net_gap=unname(delta/(r$scores[i]-r$scores[j])))
      weights[[length(weights)+1]]<-list(scenario=x$scenario,criterion=rownames(x$center)[k],
        declared_importance=x$subjective[k],integrated_weight=r$W[k],weight_ratio=r$W[k]/x$subjective[k],
        diversification_lower=r$diversification_lower[k],diversification_upper=r$diversification_upper[k],
        integrated_lower=r$wl[k],integrated_upper=r$wu[k])
    }
    for(relative in c(FALSE,TRUE))for(margin in if(relative)c(.001,.01,.1)else c(.01,.1,1,5,10)) {
      z<-ev(x,normalization="ratio",margin=margin,relative=relative)
      norm[[length(norm)+1]]<-c(list(scenario=x$scenario,margin=margin,relative=relative),top(x,z),list(Spearman=rho(r$scores,z$scores)))
    }
  }
  save("Baseline_Summary",baseline);save("S21_S32_Decomposition",pair)
  save("Weight_Amplification",weights);save("Shifted_Ratio",norm)
  anchor_rows<-list()
  for(mult in c(1,1.5,2))for(pad in c(.01,.05,.1)) {
    anchors<-fes_frozen_anchors(cases,mult,pad)
    for(x in cases) {
      y<-x;y$anchors<-anchors;r<-ev(y)
      anchor_rows[[length(anchor_rows)+1]]<-c(list(scenario=x$scenario,radius_multiplier=mult,
        padding=pad,reference=mult==2&&pad==.1),top(y,r),list(Spearman=rho(refs[[x$scenario]]$scores,r$scores),S21_minus_S32=unname(r$scores[21]-r$scores[32])))
    }
  }
  save("Anchor_Sensitivity",anchor_rows)
  s0<-cases[[1]];base<-refs$S0;ids<-colnames(s0$center);criteria<-rownames(s0$center)
  scenario_rules<-cell_rules<-list()
  for(x in cases[-1]) {
    dc<-x$center-s0$center;dr<-x$radius/s0$radius
    for(j in seq_along(criteria)) {
      if(max(abs(dc[j,]))>1e-10||max(abs(dr[j,]-1))>1e-10)
        scenario_rules[[length(scenario_rules)+1]]<-list(scenario=x$scenario,criterion=criteria[j],
          min_radius_ratio=min(dr[j,]),max_radius_ratio=max(dr[j,]),centre_delta_min=min(dc[j,]),
          centre_delta_max=max(dc[j,]),signed_delta_baseline_rho=if(diff(range(dc[j,]))>1e-12)rho(dc[j,],base$scores)else NA_real_)
      for(i in seq_along(ids))cell_rules[[length(cell_rules)+1]]<-list(scenario=x$scenario,criterion=criteria[j],supplier=ids[i],centre_delta=dc[j,i],radius_ratio=dr[j,i])
    }
    D<-dc[apply(abs(dc),1,max)>1e-10,,drop=FALSE];singular<-svd(D,nu=0,nv=0)$d
    severity<-colMeans(D<-sweep(abs(D),1,apply(abs(D),1,max)+1e-300,"/"))
    scenario_rules[[length(scenario_rules)+1]]<-list(scenario=x$scenario,criterion="ALL_CHANGED",
      first_singular_energy=singular[1]^2/sum(singular^2),severity_baseline_rho=rho(severity,base$scores))
  }
  save("Recovered_Scenario_Structure",scenario_rules);save("Original_Scenario_Deltas",cell_rules)
  reconstruction<-fes_supp_reconstruct(cases,output)
  for(name in names(reconstruction))save(name,reconstruction[[name]])
  save("Severity_Association",list(list(severity_definition="Recovered common supplier factor q",
    Spearman=rho(reconstruction$Recovered_Severity$q,base$scores))))
  reference_weights<-fes_supp_read_csv(file.path(input,"Original_Reference_Weights.csv.gz"))
  null_rows<-correlation_rows<-list()
  weight_result<-function(x,r,W,field) {
    if(nrow(W)!=1000||!identical(W$draw,seq_len(1000)))stop("Reference draws are incomplete or out of order.")
    M<-as.matrix(W[,criteria,drop=FALSE])
    if(any(!is.finite(M))||any(M<0)||max(abs(rowSums(M)-1))>1e-12)stop("Invalid reference weights.")
    values<-M%*%r$P
    out<-data.frame(id=x$scenario,draw=W$draw,
      Spearman=apply(values,1,function(v)rho(r$scores,v)),leader=ids[max.col(values,ties.method="first")])
    names(out)[1]<-field;out
  }
  for(x in cases) {
    r<-refs[[x$scenario]];v<-(r$normalized$lower+r$normalized$upper)/2
    for(j in 1:9)for(k in (j+1):10)correlation_rows[[length(correlation_rows)+1]]<-list(
      scenario=x$scenario,criterion1=criteria[j],criterion2=criteria[k],pearson=cor(v[j,],v[k,]),spearman=rho(v[j,],v[k,]))
    null_rows[[length(null_rows)+1]]<-weight_result(x,r,reference_weights[reference_weights$scenario==x$scenario,],"scenario")
  }
  save("Oriented_Correlations",correlation_rows);save("Random_Weight_Null",do.call(rbind,null_rows))
  message("Computing 100 independently assigned disruption cases")
  design<-fes_supp_read_csv(file.path(input,"Independent_Design.csv.gz"))
  width<-s0$anchors$upper-s0$anchors$lower
  reference_stress<-s0;reference_stress$anchors<-list(
    lower=s0$anchors$lower-.10*width-.8*apply(s0$radius,1,max),
    upper=s0$anchors$upper+.10*width+.8*apply(s0$radius,1,max))
  ref_stress<-ev(reference_stress);stress<-stress_inputs<-list();new_sheets<-list()
  get_matrix<-function(d,name) {
    key<-paste(d$criterion,d$supplier,sep=":")
    expected<-as.vector(t(outer(criteria,ids,paste,sep=":")))
    if(length(key)!=400||anyDuplicated(key)||!setequal(key,expected))stop("Incomplete design matrix.")
    matrix(d[[name]][match(expected,key)],nrow=10,byrow=TRUE,dimnames=dimnames(s0$center))
  }
  matrix_frame<-function(A)data.frame(Criterion=rownames(A),A,check.names=FALSE,row.names=NULL)
  for(t in 1:100) {
    s<-sprintf("U%03d",t);d<-design[design$scenario==s,]
    sev<-get_matrix(d,"severity");rm<-get_matrix(d,"radius_factor")
    stopifnot(all(sev>=0&sev<=1),all(rm>=1&rm<=1.8))
    y<-reference_stress;y$scenario<-s
    y$center<-s0$center+ifelse(s0$orientation=="cost",1,-1)*.10*width*sev;y$radius<-s0$radius*rm
    r<-ev(y);stress[[t]]<-c(list(scenario=s),top(y,r),list(severity_baseline_rho=rho(colMeans(sev),base$scores),Spearman=rho(ref_stress$scores,r$scores)))
    if(t<=4) {
      stress_inputs[[t]]<-y
      for(name in c("Centers","Radii","Severity","RadiusFactors")) {
        A<-switch(name,Centers=y$center,Radii=y$radius,Severity=sev,RadiusFactors=rm)
        new_sheets[[paste0(s,"_",name)]]<-matrix_frame(A)
      }
      if(export_excel)fes_supp_workbook(fes_supp_case_sheets(y),file.path(output,"App_Compatible_Inputs",paste0(s,"_INPUT.xlsx")))
    }
  }
  save("Independent_Shocks",stress)
  save("Independent_Shock_Reference",list(c(list(scenario="S0_expanded_prospective_domain"),top(reference_stress,ref_stress))))
  message("Computing 20 conflicting-criterion cases and 20,000 reference-weight comparisons")
  design<-fes_supp_read_csv(file.path(input,"Conflicting_Design.csv.gz"))
  reference_weights<-fes_supp_read_csv(file.path(input,"Conflicting_Reference_Weights.csv.gz"))
  conflict_rows<-conflict_cor<-conflict_null<-conflict_scores<-list()
  for(t in 1:20) {
    s<-sprintf("C%02d",t);d<-design[design$scenario==s,];y<-s0;y$scenario<-s
    y$center<-get_matrix(d,"center");y$radius<-get_matrix(d,"radius")
    y$anchors<-list(lower=rep(0,10),upper=rep(1,10));r<-ev(y);crisp<-ev(y,alpha=1)
    conflict_scores[[t]]<-data.frame(case=s,supplier=ids,interval_score=unname(r$scores),interval_rank=r$ranks,
      crisp_score=unname(crisp$scores),crisp_rank=crisp$ranks,score_lower=r$score_lower,score_upper=r$score_upper,
      rank_lower=r$rank_lower,rank_upper=r$rank_upper)
    comparators<-fes_benchmarks(y,y$anchors)$values
    for(method in names(comparators)) {
      ss<-comparators[[method]]
      # Complementary criterion pairs can produce constant TOPSIS closeness.
      # Machine-precision perturbations do not define a meaningful ranking.
      constant<-diff(range(ss))<=1e-12
      conflict_rows[[length(conflict_rows)+1]]<-list(case=s,method=method,
        leader=if(constant)NA_character_ else ids[which.max(ss)],
        reference_leader=ids[which.max(r$scores)],
        Spearman=if(constant)NA_real_ else rho(r$scores,ss),
        Kendall=if(constant)NA_real_ else cor(r$scores,ss,method="kendall"))
    }
    V<-y$center;cost<-y$orientation=="cost";V[cost,]<-1-V[cost,]
    for(j in 1:9)for(k in (j+1):10)conflict_cor[[length(conflict_cor)+1]]<-list(case=s,criterion1=criteria[j],criterion2=criteria[k],pearson=cor(V[j,],V[k,]))
    conflict_null[[t]]<-weight_result(y,r,reference_weights[reference_weights$scenario==s,],"case")
    new_sheets[[paste0(s,"_center")]]<-matrix_frame(y$center)
    new_sheets[[paste0(s,"_radius")]]<-matrix_frame(y$radius)
    if(export_excel)fes_supp_workbook(fes_supp_case_sheets(y),file.path(output,"App_Compatible_Inputs",paste0(s,"_INPUT.xlsx")))
  }
  save("Conflict_Benchmarks",conflict_rows);save("Conflict_Correlations",conflict_cor)
  save("Conflict_Random_Weights",do.call(rbind,conflict_null));save("Conflict_Scores",do.call(rbind,conflict_scores))
  decision<-list()
  for(x in cases) {
    r<-refs[[x$scenario]];i<-which.max(r$scores);accept<-r$score_lower[i]>max(r$score_upper[-i])
    decision[[length(decision)+1]]<-list(scenario=x$scenario,point_action=paste("Select",ids[i]),
      interval_action=if(accept)paste("Select",ids[i])else "Defer irreversible award; obtain additional evidence",
      winner_lower=r$score_lower[i],largest_rival_upper=max(r$score_upper[-i]),S32_upper=r$score_upper[32],certified=accept)
  }
  save("Decision_Rule_Example",decision)
  witness<-fes_supp_read_csv(file.path(input,"S2_Feasible_Reversal_Inputs.csv"))
  preferences<-fes_supp_read_csv(file.path(input,"S2_Feasible_Reversal_Preferences.csv"))
  x<-cases[[3]];y<-x;y$center<-get_matrix(witness,"realized_center");y$radius<-x$radius*0
  y$subjective<-preferences$importance[match(criteria,preferences$criterion)];y$subjective_radius<-rep(0,10)
  stopifnot(all(y$center>=x$center-.4*x$radius-1e-12),all(y$center<=x$center+.4*x$radius+1e-12),
    all(y$subjective>=x$subjective-.4*x$subjective_radius-1e-12),all(y$subjective<=x$subjective+.4*x$subjective_radius+1e-12))
  rr<-ev(y,alpha=1);stopifnot(ids[which.max(rr$scores)]=="S32")
  save("S2_Feasible_Reversal_Inputs",witness);save("S2_Feasible_Reversal_Preferences",preferences)
  save("S2_Feasible_Reversal_Scores",data.frame(draw=witness$draw[1],supplier=ids,score=unname(rr$scores),rank=rr$ranks))
  save("Crisp_Interval_Decision",list(c(list(specification="Crisp core alpha 1"),top(x,ev(x,alpha=1))),
    c(list(specification="Interval representative alpha .4"),top(x,ev(x,alpha=.4)))))
  fes_supp_worked_example(file.path(input,"Worked_Example_INPUT.csv"),file.path(output,"Worked_Example"))
  if(export_excel) {
    new_sheets$Shock_Anchors<-data.frame(Criterion=criteria,Anchor_Lower=reference_stress$anchors$lower,Anchor_Upper=reference_stress$anchors$upper)
    new_sheets$Conflict_Anchors<-data.frame(Criterion=criteria,Anchor_Lower=0,Anchor_Upper=1)
    fes_supp_workbook(new_sheets,file.path(output,"New_Inputs.xlsx"))
    sheets<-frames;names(sheets)<-substr(names(sheets),1,31)
    fes_supp_workbook(sheets,file.path(output,"R2_Analysis.xlsx"))
  }
  counts<-function(x)paste(names(table(x)),as.integer(table(x)),sep="=",collapse="; ")
  summary<-c("FES-MADM III supplementary results",
    paste("Shifted-ratio leaders:",counts(frames$Shifted_Ratio$leader)),
    paste("Independent-disruption leaders:",counts(frames$Independent_Shocks$leader)),
    paste("Original random-weight draws:",nrow(frames$Random_Weight_Null)),
    paste("Conflicting-case random-weight draws:",nrow(frames$Conflict_Random_Weights)))
  writeLines(summary,file.path(output,"summary.txt"))
  message(paste(summary,collapse="\n"),"\nResults: ",normalizePath(output,winslash="/"))
  invisible(frames)
}

# Recompute every original scenario using the retained numerical input records.
fes_run_original <- function(root=".",output=file.path(root,"results/reproduced"),export_excel=FALSE) {
  input<-file.path(root,"supplementary/data")
  if(export_excel&&!requireNamespace("openxlsx",quietly=TRUE))stop("Excel export requires openxlsx.")
  summaries<-list()
  for(s in paste0("S",0:4)) {
    message("Original numerical study: ",s)
    x<-fes_supp_case(input,s)
    p<-fes_supp_read_csv(file.path(input,paste0(s,"_profiles.csv")))
    if(!identical(names(p)[-1],rownames(x$center)))stop("Invalid preference-profile ordering.")
    profiles<-lapply(seq_len(nrow(p)),function(i)as.numeric(unlist(p[i,-1,drop=FALSE],use.names=FALSE)))
    names(profiles)<-as.character(p[[1]])
    d<-fes_supp_read_csv(file.path(input,paste0(s,"_settings.csv")))
    settings<-as.list(as.character(d$Value));names(settings)<-as.character(d$Parameter)
    con<-gzfile(file.path(input,paste0(s,"_uniforms.bin.gz")),"rb")
    values<-tryCatch(readBin(con,what="double",n=1000L*410L,size=8,endian="little"),finally=close(con))
    if(length(values)!=1000L*410L)stop("The retained original simulation is incomplete.")
    uniforms<-matrix(values,nrow=1000L,ncol=410L,byrow=TRUE)
    study<-fes_suite(x,x$anchors,profiles,settings,alpha=.6,number_draws=1000L,
      uniforms=uniforms,progress=function(text)message("  ",text))
    case_output<-file.path(output,s)
    for(name in names(study$data))fes_supp_write_csv(study$data[[name]],file.path(case_output,paste0(name,".csv")))
    if(export_excel)fes_write_output(file.path(case_output,paste0("FESMADMIII_",s,"_Results.xlsx")),
      study,list(x=x),alpha=.6,n_draws=1000L)
    summaries[[s]]<-data.frame(scenario=s,leader=names(study$primary$scores)[which.max(study$primary$scores)],
      score=max(study$primary$scores),draws=1000L)
  }
  fes_supp_write_csv(do.call(rbind,summaries),file.path(output,"Scenario_Summary.csv"))
  message("Completed original S0-S4 study. Results: ",normalizePath(output,winslash="/"))
  invisible(summaries)
}

# Batch mode does not construct the interactive interface or require its packages.
.fes_args <- commandArgs(trailingOnly=TRUE)
if(!interactive()&&"--original"%in%.fes_args) {
  .fes_at<-match("--original",.fes_args)
  .fes_root<-if(length(.fes_args)>.fes_at&&!startsWith(.fes_args[.fes_at+1],"--")) .fes_args[.fes_at+1] else "."
  .fes_out<-if("--output"%in%.fes_args).fes_args[match("--output",.fes_args)+1]else file.path(.fes_root,"results/reproduced")
  fes_run_original(.fes_root,.fes_out,export_excel="--excel"%in%.fes_args)
  quit(save="no",status=0L)
}
if(!interactive()&&"--supplementary"%in%.fes_args) {
  .fes_at<-match("--supplementary",.fes_args)
  .fes_root<-if(length(.fes_args)>.fes_at&&!startsWith(.fes_args[.fes_at+1],"--")) .fes_args[.fes_at+1] else "."
  .fes_out<-if("--output"%in%.fes_args).fes_args[match("--output",.fes_args)+1]else file.path(.fes_root,"supplementary/results")
  fes_run_supplementary(.fes_root,.fes_out,export_excel="--excel"%in%.fes_args)
  quit(save="no",status=0L)
}


if (!isTRUE(getOption("fes.application.library_only", FALSE))) {
fes_application_ui <- shiny::fluidPage(
 shiny::tags$head(shiny::tags$meta(name="viewport",content="width=device-width, initial-scale=1"),
     shiny::tags$style(shiny::HTML(fes_styles)),shiny::tags$script(shiny::HTML(fes_js))),
 shiny::div(class="fes-wrap",
  shiny::div(class="fes-head",
    shiny::div(shiny::div(class="fes-eyebrow","MULTICRITERIA DECISION ANALYTICS"),
      shiny::h1(class="fes-title","FES-MADM III Decision Studio"),
      shiny::p(class="fes-subtitle","Fuzzy entropy–synergy modelling, comparative ranking and uncertainty-aware decision analysis."),
      shiny::div(class="fes-credit","Creator · Dr Sideris Kiratsoudis  |  Democritus University of Thrace")),
    shiny::div(class="fes-head-right",
      shiny::actionButton("toggle_theme","☾  Dark mode",class="fes-mode"),
      shiny::span(class="fes-id","RESEARCH DECISION STUDIO"))),
  shiny::uiOutput("summary_cards"),
  shiny::div(class="fes-layout",
   shiny::div(class="fes-side",
    shiny::div(class="fes-side-head","Study controls"),
    shiny::div(class="fes-side-sub","One workbook · one scenario. Every computation uses the supplied inputs."),
    shiny::fileInput("workbook","Input Excel workbook",accept=c(".xlsx"),buttonLabel="Choose Excel"),
    shiny::sliderInput("alpha","Membership level (α)",min=0,max=1,value=.6,step=.05),
    shiny::numericInput("draws","Simulation draws",value=1000,min=100,max=10000,step=100),
    shiny::numericInput("seed","Random seed (fallback)",value=4602026,min=1,max=2147483646),
    shiny::actionButton("compute","Compute",class="fes-action"),
    shiny::div(class="fes-status",shiny::textOutput("app_status",inline=TRUE)),
    shiny::tags$hr(),
    shiny::div(class="fes-side-head","Export results"),
    shiny::div(class="fes-side-sub","Full numerical precision is retained in the Excel exports."),
    shiny::div(class="fes-export-group",
      shiny::downloadButton("download_excel","Excel results",class="fes-export"),
      shiny::downloadButton("download_csv","Ranking CSV",class="fes-export"),
      shiny::downloadButton("download_png","Chart PNG",class="fes-export"),
      shiny::downloadButton("download_charts","All charts ZIP",class="fes-export")),
    shiny::tags$hr(),
    shiny::div(class="fes-side-sub","Uncertainty intervals and Monte Carlo frequencies describe the declared mathematical assumptions, not empirical supplier success probabilities.")),
   shiny::div(class="fes-main",
    shiny::tabsetPanel(id="workspace",type="tabs",
      shiny::tabPanel("Overview",shiny::uiOutput("overview_content")),
      shiny::tabPanel("Ranking",
        shiny::h2(class="fes-section","Alternative ranking"),
        shiny::p(class="fes-muted","Representative ranking alongside the corresponding conservative score and rank bounds."),
        shiny::div(class="fes-flex",fes_plot_card("ranking_chart","Leading supplier profiles"),fes_plot_card("bounds_chart","Deterministic score enclosures")),
        shiny::div(class="fes-card",shiny::div(class="fes-chart-head","Complete ranking"),shiny::div(class="fes-data",DT::DTOutput("ranking_table")))),
      shiny::tabPanel("Criteria",
        shiny::h2(class="fes-section","Criterion-level analysis"),
        shiny::p(class="fes-muted","Integrated weights, operational criterion contrast and entropy certificates."),
        shiny::div(class="fes-flex",fes_plot_card("weights_chart","Integrated weights"),fes_plot_card("ici_chart","Criteria importance")),
        shiny::div(class="fes-card",shiny::div(class="fes-chart-head","Criterion data"),shiny::div(class="fes-data",DT::DTOutput("criteria_table")))),
      shiny::tabPanel("Information",
        shiny::h2(class="fes-section","Information diagnostics"),
        shiny::p(class="fes-muted","Shannon entropy and model-derived information quantities, with no independence claim for NMI."),
        shiny::uiOutput("information_summary"),
        shiny::div(class="fes-flex",fes_plot_card("entropy_chart","Entropy intervals"),fes_plot_card("correlation_chart","Correlation structure")),
        shiny::div(class="fes-card",shiny::div(class="fes-chart-head","Information quantities"),shiny::div(class="fes-data",DT::DTOutput("information_table")))),
      shiny::tabPanel("Benchmarks",
        shiny::h2(class="fes-section","Method comparisons"),
        shiny::p(class="fes-muted","Matched crisp core, TOPSIS and VIKOR specifications."),
        fes_plot_card("benchmark_chart","Rank agreement","510px"),
        shiny::div(class="fes-card",shiny::div(class="fes-data",DT::DTOutput("benchmark_table")))),
      shiny::tabPanel("Sensitivity",
        shiny::h2(class="fes-section","Sensitivity and robustness"),
        shiny::p(class="fes-muted","Changes in membership level, preference structure, normalization and the alternative set."),
        shiny::div(class="fes-flex",fes_plot_card("alpha_chart","Membership sensitivity"),fes_plot_card("variant_chart","Specification dependence")),
        shiny::div(class="fes-card",shiny::selectInput("sensitivity_sheet","Detailed sensitivity results",
            choices=c("Alternative specifications"="Variants","Normalization"="Normalization",
                      "Performance perturbations"="Performance_Sensitivity","Supplier-set changes"="Supplier_Set"),width="420px"),
            shiny::div(class="fes-data",DT::DTOutput("sensitivity_table")))),
      shiny::tabPanel("Simulation",
        shiny::h2(class="fes-section","Conditional rank acceptability"),
        shiny::p(class="fes-muted","Sampling-based rank frequencies and Wilson intervals are separate from deterministic score enclosures."),
        shiny::div(class="fes-flex",fes_plot_card("mc_chart","First-rank frequency"),fes_plot_card("rankheat_chart","Simulated rank distribution")),
        shiny::div(class="fes-card",shiny::div(class="fes-data",DT::DTOutput("simulation_table")))),
      shiny::tabPanel("Visualizations",
        shiny::h2(class="fes-section","Visual analytics"),
        shiny::p(class="fes-muted","Choose a visualization. All charts can be exported in publication-quality PNG."),
        shiny::selectInput("chart_select","Visualization",choices=fes_chart_options,selected="ranking",width="420px"),
        fes_plot_card("selected_chart","Selected analysis","630px")),
      shiny::tabPanel("Calculations",
        shiny::h2(class="fes-section","Complete computational outputs"),
        shiny::p(class="fes-muted","Full intermediate quantities and analysis outputs; every table can be inspected and exported in the master Excel."),
        shiny::selectInput("data_select","Result dataset",choices="Scores",width="420px"),
        shiny::div(class="fes-card",shiny::div(class="fes-data",DT::DTOutput("data_table")))),
      shiny::tabPanel("Input data",
        shiny::h2(class="fes-section","Input specification"),
        shiny::p(class="fes-muted","The uploaded workbook defines one case, including performance centres, uncertainty radii, anchors and preferences."),
        shiny::selectInput("input_select","Workbook dataset",choices=c("Performance centres"="Centers","Fuzzy radii"="Radii","Criterion settings"="Criteria","Preference profiles"="Preferences"),width="420px"),
        shiny::div(class="fes-card",shiny::div(class="fes-data",DT::DTOutput("input_table"))))
    )
   )
  )
 )
)

fes_application_server <- function(input,output,session){
  rv <- shiny::reactiveValues(study=NULL,case=NULL,file=NULL,dark=FALSE,
                             status="No input loaded.",error=NULL)
  shiny::observeEvent(input$toggle_theme,{
    rv$dark <- !isTRUE(rv$dark)
    session$sendCustomMessage("fes-theme",if(rv$dark)"dark" else "light")
    shiny::updateActionButton(session,"toggle_theme",label=if(rv$dark)"☀  Light mode" else "☾  Dark mode")
  })
  shiny::observeEvent(input$workbook,{
    rv$study <- NULL;rv$case <- NULL;rv$error <- NULL
    rv$status <- paste("Selected",input$workbook$name,"· select Compute")
  })
  shiny::observeEvent(input$compute,{
    shiny::req(input$workbook)
    rv$status <- "Computing…";rv$error <- NULL;rv$study <- NULL
    tryCatch({
      case <- fes_read_input(input$workbook$datapath)
      draws <- as.integer(input$draws); seed <- as.integer(input$seed)
      if(!is.finite(draws)||draws<100L||draws>10000L)stop("Use between 100 and 10,000 draws.")
      if(!is.finite(seed)||seed<1L)stop("Enter a positive random seed.")
      result <- shiny::withProgress(message="FES-MADM III computation",value=0,{
        fes_suite(case$x,case$anchors,case$profiles,case$settings,
             alpha=input$alpha,number_draws=draws,seed=seed,
             workbook=input$workbook$datapath,
             progress=function(message){shiny::setProgress(detail=message)})
      })
      rv$study <- result;rv$case <- case;rv$file <- input$workbook$datapath
      rv$status <- paste("Completed ·",case$x$scenario,"· α =",format(input$alpha,nsmall=2),
                         "·",format(draws,big.mark=","),"draws")
      shiny::updateSelectInput(session,"data_select",choices=names(result$data),selected="Scores")
      shiny::showNotification("Computation completed.",type="message",duration=4)
    },error=function(e){
      rv$error <- conditionMessage(e)
      rv$status <- paste("Calculation error:",rv$error)
      shiny::showNotification(rv$error,type="error",duration=NULL)
    })
  })
  output$app_status <- shiny::renderText(rv$status)
  output$summary_cards <- shiny::renderUI({
    st <- rv$study
    if(is.null(st)) return(shiny::div(class="fes-kpis",
      fes_kpi("ALTERNATIVES","—","Waiting for scenario input","≡"),
      fes_kpi("CRITERIA","—","Declared decision dimensions","✣"),
      fes_kpi("LEADING PROFILE","—","Representative first place","♛"),
      fes_kpi("LEADING SCORE","—","Calculated under selected α","◉")))
    z <- st$data$Scores; z <- z[order(z$rank,-z$score),,drop=FALSE]
    shiny::div(class="fes-kpis",
      fes_kpi("ALTERNATIVES",nrow(z),"Profiles in the current decision set","≡"),
      fes_kpi("CRITERIA",nrow(st$data$Criteria),"Objective and subjective integration","✣"),
      fes_kpi("LEADING PROFILE",as.character(z$supplier[1]),"First under the selected specification","♛"),
      fes_kpi("LEADING SCORE",sprintf("%.6f",z$score[1]),"Representative weighted score","◉"))
  })
  output$overview_content <- shiny::renderUI({
    st <- rv$study
    if(is.null(st))return(fes_blank())
    z <- st$data$Scores[order(st$data$Scores$rank,-st$data$Scores$score),,drop=FALSE]
    diag <- st$data$Diagnostics;rr <- st$data$Interval_Summary
    gap <- z$score[1]-z$score[2]
    shiny::tagList(
      shiny::h2(class="fes-section",paste("Scenario overview ·",rv$case$x$scenario)),
      shiny::p(class="fes-muted","Reference computation and analytical interpretation for the selected workbook."),
      shiny::div(class="fes-info",shiny::span(class="fes-strong",paste0(z$supplier[1]," ranks first")),
        paste0(" with score ",sprintf("%.6f",z$score[1]),
          ", followed by ",z$supplier[2]," (",sprintf("%.6f",z$score[2]),"). ",
          "The representative score gap is ",sprintf("%.6f",gap),". ",
          "Rank certification requires separate inspection of score bounds.")),
      shiny::div(class="fes-metric-split",
         shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","Membership level"),
                shiny::div(class="fes-small-number",sprintf("%.2f",st$primary$alpha))),
         shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","Mutual information (bits)"),
                shiny::div(class="fes-small-number",sprintf("%.5f",diag$mutual_information[1]))),
         shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","Certified pairwise orderings"),
                shiny::div(class="fes-small-number",paste(rr$certified_pairs[1],"/",rr$pairs[1])))),
      shiny::div(class="fes-flex",fes_plot_card("overview_rank_plot","Leading supplier scores"),
                fes_plot_card("overview_bounds_plot","Score intervals of the leaders")),
      shiny::div(class="fes-card",shiny::div(class="fes-chart-head","Top ten suppliers"),
        shiny::div(class="fes-data",DT::DTOutput("overview_table"))))
  })
  render_dt <- function(id,frame) output[[id]] <- DT::renderDT({
     shiny::req(rv$study);fes_data_table(frame(rv$study))
  },server=TRUE)
  render_dt("ranking_table",function(s) s$data$Scores[order(s$data$Scores$rank),])
  render_dt("overview_table",function(s) head(s$data$Scores[order(s$data$Scores$rank),],10))
  render_dt("criteria_table",function(s) s$data$Criteria)
  render_dt("information_table",function(s) s$data$Diagnostics)
  render_dt("benchmark_table",function(s) s$data$Benchmarks)
  render_dt("simulation_table",function(s) s$data$Rank_Acceptability[order(-s$data$Rank_Acceptability$first_rank_frequency),])
  output$sensitivity_table <- DT::renderDT({shiny::req(rv$study)
     fes_data_table(rv$study$data[[input$sensitivity_sheet]])},server=TRUE)
  output$data_table <- DT::renderDT({shiny::req(rv$study);fes_data_table(rv$study$data[[input$data_select]])},server=TRUE)
  output$input_table <- DT::renderDT({
    shiny::req(rv$case);c <- rv$case;x <- c$x
    z <- switch(input$input_select,
      Centers=data.frame(Criterion=rownames(x$center),x$center,check.names=FALSE),
      Radii=data.frame(Criterion=rownames(x$radius),x$radius,check.names=FALSE),
      Criteria=data.frame(Criterion=rownames(x$center),Orientation=x$orientation,
          Subjective_Center=x$subjective,Subjective_Radius=x$subjective_radius,
          Anchor_Lower=c$anchors$lower,Anchor_Upper=c$anchors$upper),
      Preferences=data.frame(Profile=names(c$profiles),do.call(rbind,c$profiles),check.names=FALSE),
      data.frame())
    fes_data_table(z)
  },server=TRUE)
  output$information_summary <- shiny::renderUI({
    shiny::req(rv$study);d<-rv$study$data$Diagnostics
    shiny::div(class="fes-metric-split",
      shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","CES"),shiny::div(class="fes-small-number",sprintf("%.6f",d$CES))),
      shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","ADI"),shiny::div(class="fes-small-number",sprintf("%.6f",d$ADI))),
      shiny::div(class="fes-small-box",shiny::div(class="fes-small-label","NMI (derived)"),shiny::div(class="fes-small-number",sprintf("%.6f",d$NMI))))
  })
  chart_map <- list(overview_rank_plot="ranking",overview_bounds_plot="scorebounds",
    ranking_chart="ranking",bounds_chart="scorebounds",weights_chart="weights",ici_chart="ici",
    entropy_chart="entropy",correlation_chart="pearson",benchmark_chart="bench",
    alpha_chart="alpha",variant_chart="variants",mc_chart="mc",rankheat_chart="rankheat")
  for(id in names(chart_map))local({key<-id;which_chart<-chart_map[[id]]
    output[[key]] <- shiny::renderPlot({shiny::req(rv$study)
      print(fes_build_plot(rv$study,which_chart,rv$dark,FALSE))},res=105)
  })
  output$selected_chart <- shiny::renderPlot({shiny::req(rv$study,input$chart_select)
    print(fes_build_plot(rv$study,input$chart_select,rv$dark,FALSE))},res=110)
  output$download_excel <- shiny::downloadHandler(
    filename=function(){shiny::req(rv$case);paste0("FESMADMIII_",gsub("[^A-Za-z0-9]","_",rv$case$x$scenario),"_Results.xlsx")},
    content=function(file){shiny::req(rv$study,rv$case)
      fes_export_desktop(file,rv$study,rv$case,rv$study$primary$alpha,
                         nrow(rv$study$simulation_ranks))})
  output$download_csv <- shiny::downloadHandler(
    filename=function(){shiny::req(rv$case);paste0("FESMADMIII_",gsub("[^A-Za-z0-9]","_",rv$case$x$scenario),"_Ranking.csv")},
    content=function(file){shiny::req(rv$study)
      utils::write.csv(rv$study$data$Scores[order(rv$study$data$Scores$rank),],
                       file,row.names=FALSE,fileEncoding="UTF-8")})
  output$download_png <- shiny::downloadHandler(
    filename=function(){paste0("FESMADMIII_",input$chart_select,".png")},
    contentType="image/png",content=function(file){shiny::req(rv$study)
      fes_export_plot(rv$study,input$chart_select,file,rv$dark,TRUE)})
  output$download_charts <- shiny::downloadHandler(
    filename=function(){shiny::req(rv$case);paste0("FESMADMIII_",gsub("[^A-Za-z0-9]","_",rv$case$x$scenario),"_Charts.zip")},
    contentType="application/zip",content=function(file){shiny::req(rv$study)
      tmp <- tempfile(pattern="fes_charts_");dir.create(tmp,recursive=TRUE)
      on.exit(unlink(tmp,recursive=TRUE),add=TRUE)
      ids <- unname(fes_chart_options)
      paths <- file.path(tmp,paste0(sprintf("%02d",seq_along(ids)),"_",ids,".png"))
      for(k in seq_along(ids))fes_export_plot(rv$study,ids[k],paths[k],rv$dark,TRUE)
      zip::zipr(file,files=basename(paths),root=tmp,include_directories=FALSE)
    })
}

# Start the app in an ordinary RStudio Shiny window, as when choosing
# "Run in Window" from RStudio's Run App menu. No Edge launcher, Electron,
# Tcl/Tk or separate browser tab is required.
# Source this complete .R file from an interactive RStudio session.
fes_launch_window <- function(url) {
  is_rstudio <- identical(Sys.getenv("RSTUDIO"), "1") ||
    (requireNamespace("rstudioapi", quietly=TRUE) && rstudioapi::isAvailable())
  if (!is_rstudio) {
    stop("Please start this application from RStudio. The requested separate Shiny window is an RStudio feature.")
  }
  # RStudio's built-in Run-in-Window callback (used by the IDE itself).
  # On older or customized installations fall back to its built-in Viewer,
  # never to an external web browser.
  cb <- tryCatch(get(".rs.invokeShinyWindowViewer", mode="function", inherits=TRUE),
                 error=function(e) NULL)
  if (is.function(cb)) return(cb(url))
  if (requireNamespace("rstudioapi", quietly=TRUE) &&
      rstudioapi::hasFun("viewer")) {
    message("RStudio window callback unavailable; opening in the RStudio Viewer instead. ",
            "You may choose Run in Window from RStudio if supported.")
    return(rstudioapi::viewer(url))
  }
  stop("RStudio's Shiny window integration is unavailable. Please update RStudio.")
}

fes_check_dependencies()
# The script launches by sourcing it in RStudio. The host/port remain local.
shiny::runApp(
  shiny::shinyApp(ui=fes_application_ui, server=fes_application_server),
  host="127.0.0.1", port=NULL,
  launch.browser=fes_launch_window, quiet=TRUE
)

}
