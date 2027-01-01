// Test the production filter against a direct search of simple paths.
#define main search_driver
#include "fast.cpp"
#undef main
bool direct(const Graph&g,int v,int t,U seen,int length){
    if(!length)return v==t;
    if(v==t)return false;
    for(int w=0;w<g.n;w++)
        if((g.A[v]&bit(w)) && !(seen&bit(w)) && direct(g,w,t,seen|bit(w),length-1))return true;
    return false;
}
long long checks=0;
void verify(const Graph &g,int x,U skip,int top){
    U targets=(bit(g.n)-1)&~skip;
    U expected=targets;
    for(int y=0;y<g.n;y++)if(targets&bit(y)){
        for(int p:{4,8,16,32})if(direct(g,x,y,skip,p-(32-top)))expected&=~bit(y);
        checks++;
    }
    g.filter(x,skip,top,targets);
    if(targets!=expected){cerr<<"filter disagreement"<<endl;exit(4);}
}
void test(const Graph&g){
    for(int x=0;x<g.n;x++){
        verify(g,x,bit(x),31);
        verify(g,x,bit(x),30);
        for(int y=0;y<g.n;y++)if(y!=x)verify(g,x,bit(x)|bit(y),30);
    }
}
int main(){
    for(int mask=0;mask<1024;mask++){
        Graph g;g.n=5;int t=0;
        for(int i=0;i<5;i++)for(int j=0;j<i;j++)
            if((mask>>(t++))&1){g.A[i]|=bit(j);g.A[j]|=bit(i);}
        test(g);
    }
    for(int n=6;n<=34;n++){
        Graph g;g.n=n;
        for(int i=1;i<n;i++){g.A[i]|=bit(i-1);g.A[i-1]|=bit(i);}
        test(g);
        g.A[n-1]|=bit(0);g.A[0]|=bit(n-1);
        test(g);
    }
    cout<<"endpoint comparisons "<<checks<<endl;
}
