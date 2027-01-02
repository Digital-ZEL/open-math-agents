from pathlib import Path
s=Path('instrument.py').read_text()
s=s.replace('int depth,int off) const','int depth,int off,int limit) const').replace('depth+off>=32','depth+off>=limit').replace('depth+1,off)','depth+1,off,limit)')
s=s.replace('||!witness(a,b,pivot<0?0:at(pivot),0,pivot<0?1:2)', '''||!((type<2&&witness(a,b,pivot<0?0:at(pivot),0,pivot<0?1:2,16))||
            (type>0&&witness(a,b,pivot<0?0:at(pivot),0,pivot<0?1:2,32)))''')
s=s.replace("print(s)",'''change('if(argc==3&&(guard||step==std::stoi(argv[2]))){','if(argc==3){std::sort(curr.begin(),curr.end());')
change('if(!out || std::rename("wide.tmp","wide.bin")) return 4;', 'if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests")) return 4;')
print(s)''')
Path('sorted.py').write_text(s)
