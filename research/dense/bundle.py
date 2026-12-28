from pathlib import Path as P
root=P(__file__).resolve().parent
def bundle():
 out=['import CubeIntervals','']
 for name in ['NineCore','Set9','Set6','Set5','Set4','Set3','Set2','Set1','NineTail']:
  out.append('/- '+name+' -/')
  out.extend(line for line in (root/(name+'.lean')).read_text().splitlines() if not line.startswith('import '))
 return '\n'.join(out)+'\n'
if __name__=='__main__':print(bundle(),end='')
