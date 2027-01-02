from pathlib import Path
import hashlib
b=Path('../seven/wide.cpp').read_bytes()
assert hashlib.sha256(b).hexdigest()=='983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472'
s=b.decode().replace('num_threads(2)','num_threads(6)').replace('if(argc==3&&(guard||step==std::stoi(argv[2]))){','if(argc==3){std::sort(curr.begin(),curr.end());').replace('std::rename("wide.tmp","wide.bin")','std::rename("wide.tmp",("L"+std::to_string(step)).c_str())')
print(s)
