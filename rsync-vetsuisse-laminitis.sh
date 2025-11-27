folder='VETSUISSE/Laminitis'
options="--verbose --recursive --times --update --omit-dir-times --prune-empty-dirs --include="*/""
echo "2214 --> archive"
rsync $options --exclude="*.png" --exclude="*.dcm" ~/2214/"$folder"/ ~/research_storage_uct/Archiv_Tape/"$folder"/
#echo "2214 --> Elkes Drive"
#rsync $options  ~/2214/"$folder"/ ~/research-storage-SOMEWHERE/SOMEWHERE/
echo "2214 (everything but projections) -> anaklin25 FastSSD"
rsync $options --exclude="*.dcm" --exclude="*.?if"  ~/2214/"$folder"/ /media/habi/Fast_SSD/"$folder"/
echo "2214 (everything but projections) -> anamyct05 FastSSD"
rsync $options --exclude="*.dcm" --exclude="*.?if"  ~/2214/"$folder"/ /media/habi/Fast_SSD/"$folder"/
echo "Archive (logfiles) --> repository subfolder"
rsync $options --include="*.?og" --include="*.?nc"  --exclude="*" ~/research_storage_uct/Archiv_Tape/"$folder"/ ~/P/Documents/"$folder"/logfiles/
echo "FastSSD anaklin04 <-> anamyct05"
rsync $options --no-times ~/anaklin04-f/"$folder"/ /media/habi/Fast_SSD/"$folder"/
rsync $options --no-times /media/habi/Fast_SSD/"$folder"/ ~/anaklin04-f/"$folder"/