// Strict RUP-only binary LRAT replayer for the generated DIMACS instances.
#include <string>
#include <fstream>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;
void require(bool ok){if(!ok) throw runtime_error("invalid proof or input");}
int main(int argc,char**argv){
 require(argc==2);
 string stem=argv[1],p,cnf;
 ifstream in(stem+".cnf"),proof(stem+".lrat",ios::binary);
 int n,m;require(bool(in>>p>>cnf>>n>>m)&&p=="p"&&cnf=="cnf");
 vector<vector<int>> db(1);
 vector<int> val(n+1);
 for(int i=0;i<m;i++){
  db.emplace_back();
  int x;
  while(true){require(bool(in>>x));if(!x)break;require(abs(x)<=n);db.back().push_back(x);}
 }
 string extra;require(!(in>>extra));
 auto readnum=[&](){
  unsigned z=0;
  for(int s=0;;s+=7){
   int b=proof.get();require(b>=0&&s<=28&&(s<28||b<16));
   z|=unsigned(b&127)<<s;
   if(b<128)break;
  }
  return (z&1)?-int(z>>1):int(z>>1);
 };
 vector<int> touched;
 int count=0;
 while(true){
  int op=proof.get();
  if(op=='d'){while(readnum()!=0){}continue;} // Retaining proven clauses is sound.
  require(op=='a');
  int id=readnum();require(id==int(db.size()));
  vector<int> clause;
  auto setlit=[&](int x){
   require(abs(x)<=n&&x!=0);
   int &a=val[abs(x)];
   require(!a||a==x);a=x;touched.push_back(abs(x));
  };
  while(int x=readnum()){clause.push_back(x);setlit(-x);}
  bool conflict=false;
  while(int h=readnum()){
   require(h>0&&h<id);
   if(conflict)continue;
   int unit=0;
   for(int x:db[h]){
    int a=val[abs(x)];
    if(a==-x)continue;
    require(!a&&(!unit||unit==x));unit=x;
   }
   if(!unit)conflict=true;else setlit(unit);
  }
  require(conflict);count++;
  if(clause.empty()){cout<<stem<<" verified empty clause after "<<count<<" additions\n";return 0;}
  db.push_back(move(clause));
  for(int i:touched)val[i]=0;
  touched.clear();
 }
}
