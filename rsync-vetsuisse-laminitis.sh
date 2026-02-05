folder='VETSUISSE/Laminitis'
options="--verbose --recursive --times --update --omit-dir-times --prune-empty-dirs --include="*/""
# echo "2214 --> archive"
# rsync $options --exclude="*.png" --exclude="*.dcm" ~/2214/"$folder"/ ~/research_storage_uct/Archiv_Tape/"$folder"/
# #echo "2214 --> Elkes Drive"
# #rsync $options  ~/2214/"$folder"/ ~/research-storage-SOMEWHERE/SOMEWHERE/
# echo "2214 (everything but projections) -> anaklin25 FastSSD"
# rsync $options --exclude="*.?if"  ~/2214/"$folder"/ ~/anaklin04-f/"$folder"/
# echo "2214 (everything but projections) -> anamyct05 FastSSD"
# rsync $options --exclude="*.?if"  ~/2214/"$folder"/ /media/habi/Fast_SSD/"$folder"/
# echo "FastSSD anaklin04 <-> anamyct05"
# rsync $options --no-times ~/anaklin04-f/"$folder"/ /media/habi/Fast_SSD/"$folder"/
# rsync $options --no-times /media/habi/Fast_SSD/"$folder"/ ~/anaklin04-f/"$folder"/
echo "Archive ilastik files and segmentation input/output, but no PNG, DICOM and zarr files"
rsync $options --exclude="*.png" --exclude="*.dcm" --exclude="*.zarr/**" ~/anaklin04-f/"$folder"/ ~/research_storage_uct/Archiv_Tape/"$folder"/
echo "Archive (logfiles) --> repository subfolder"
rsync $options --include="*.?og" --include="*.?nc"  --exclude="*" ~/research_storage_uct/Archiv_Tape/"$folder"/ ~/P/Documents/"$folder"/logfiles/