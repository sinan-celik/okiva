"""Create original upbeat placeholder music and effects. Requires numpy."""
import wave
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parent.parent/'assets/audio'
SR=16000

def pluck(freq,d=.3,vol=.18):
 t=np.arange(int(SR*d))/SR
 env=np.minimum(1,t/.006)*np.exp(-7*t/d)*np.minimum(1,(d-t)/.03)
 return vol*env*(np.sin(2*np.pi*freq*t)+.25*np.sin(4*np.pi*freq*t))
def save(name,data):
 with wave.open(str(ROOT/name),'wb') as w:
  w.setnchannels(1);w.setsampwidth(2);w.setframerate(SR)
  w.writeframes((np.clip(data,-.95,.95)*32767).astype('<i2').tobytes())
def music(name,notes,bass,bpm):
 beat=60/bpm;duration=32*beat;out=np.zeros(int(duration*SR))
 for i in range(32):
  start=int(i*beat*SR)
  if notes[i%len(notes)]:
   s=pluck(notes[i%len(notes)],.32,.18);end=min(len(out),start+len(s));out[start:end]+=s[:end-start]
  if i%4==0:
   s=pluck(bass[(i//4)%len(bass)],.6,.12);end=min(len(out),start+len(s));out[start:end]+=s[:end-start]
 fade=int(.1*SR);out[:fade]*=np.linspace(0,1,fade);out[-fade:]*=np.linspace(1,0,fade)
 save(name,out)
music('menu.wav',[523.25,659.25,783.99,0,880,783.99,659.25,587.33],[261.63,349.23,392,293.66],116)
music('game.wav',[392,493.88,587.33,0,659.25,587.33,493.88,440],[196,261.63,293.66,220],104)
save('move.wav',np.concatenate([pluck(784,.11,.2),pluck(1046.5,.12,.16)]))
save('blocked.wav',np.concatenate([pluck(349.23,.1,.12),pluck(329.63,.14,.12)]))
a=np.zeros(int(.92*SR))
for i,f in enumerate([523.25,659.25,783.99,1046.5]):
 s=pluck(f,.32,.22);start=int(i*.17*SR);a[start:start+len(s)]+=s
save('win.wav',a)
