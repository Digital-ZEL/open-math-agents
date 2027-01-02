from pathlib import Path
s=Path('wide.cpp').read_text().replace('num_threads(2)','num_threads(4)')
s=s.replace('if(argc==3&&(guard||step==std::stoi(argv[2]))){','''if(argc==3){
            std::sort(curr.begin(),curr.end());''').replace('if(!out || std::rename("wide.tmp","wide.bin")) return 4;', '''if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests"))return 4;
            if(step==54 && std::rename("wide.tmp","wide.bin"))return 4;''')
Path('trace.cpp').write_text(s)
