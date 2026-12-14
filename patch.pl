use strict; use warnings;
my $path = shift @ARGV or die "usage: perl patch.pl index.html\n";
open(my $in, '<:raw', $path) or die "cannot open $path\n";
local $/; my $src = <$in>; close $in;
die "already patched\n" if index($src, 'SRS_PATCH_V1') >= 0;
open(my $bk, '>:raw', "$path.bak") or die "cannot write backup\n"; print $bk $src; close $bk;

sub rep {
  my ($old, $new) = @_;
  my $i = index($src, $old);
  die "pattern not found:\n" . substr($old, 0, 80) . "\n" if $i < 0;
  die "pattern not unique:\n" . substr($old, 0, 80) . "\n" if index($src, $old, $i + 1) >= 0;
  substr($src, $i, length($old)) = $new;
}

rep(q~  Object.keys(S.srs||{}).forEach(lid=>{
    const r=S.srs[lid];
    if(r&&r.lastReviewed&&win.has(r.lastReviewed)&&I.byId[lid]&&!ids.includes(lid)){
      ids.push(lid);
    }
  });
  return ids.map(~, q~  /* SRS_PATCH_V1: no lastReviewed loop */
  return ids.map(~);

rep(q~    .filter(l=>l.srs.due&&l.srs.due<=date)
    .sort((a,b)=>{
      if(a.srs.due!==b.srs.due) return a.srs.due<b.srs.due?-1:1;~, q~    .filter(l=>!l.srs.due||l.srs.due<=date)
    .sort((a,b)=>{
      const da=a.srs.due||'9999-12-31',db=b.srs.due||'9999-12-31';
      if(da!==db) return da<db?-1:1;~);

rep(q~  if(picked.length<quota){
    const remPool=allCompleted.filter(l=>!pickedIds.has(l.id));
    const extra=quickBatch(remPool,S.ptr,quota-picked.length);
    extra.forEach(item=>{
      if(picked.length<quota&&!pickedIds.has(item.id)){
        picked.push(Object.assign({},item,{srs:S.srs[item.id]||defaultSrs(null,state.settings.baseEase)}));
        pickedIds.add(item.id);
      }
    });
  }
  return picked;~, q~  return picked;~);

rep(q~  const next=computeNextSrs(prevSrs,rating,t);
  state.srs[lessonId]=next;~, q~  let next;
  if(prevSrs && prevSrs.due && prevSrs.due>t && rating!=='hard'){
    next=Object.assign({},prevSrs,{lastReviewed:t});
  }else{
    next=computeNextSrs(prevSrs,rating,t);
  }
  state.srs[lessonId]=next;~);

open(my $out, '>:raw', $path) or die "cannot write $path\n"; print $out $src; close $out;
print "patched OK, backup: $path.bak\n";
