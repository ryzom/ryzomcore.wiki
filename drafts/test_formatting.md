---
title: Untitled Page
description: 
published: true
date: 2026-03-15T15:08:59.088Z
tags: 
editor: markdown
dateCreated: 2026-03-15T14:43:14.075Z
---

# Header
Your content here

<style>
  .wt { border-collapse: collapse; font-size: 11px; font-family: Arial, sans-serif; }
  .wt th, .wt td { border: 1px solid #999 !important; padding: 2px 4px !important; text-align: center !important; white-space: nowrap !important; background: transparent !important; border-radius: 0 !important; }
  .cat { background: #FF9900 !important; font-weight: bold !important; border: 2px solid #333 !important; }
  /* Headers nom-nuages same orange */
  .wt thead th { background: #FF9900 !important; color: #000 !important; border-radius: 0 !important; }
  /* Biome/season header overrides */
  .wt .bh { background: #e0e0e0 !important; }
  .wt .sh { background: #f0f0f0 !important; font-weight: normal !important; }
  /* Top-left empty header cell — takes up vertical space */
  .wt thead th.empty {
    background: transparent !important;
    border: 1px solid #999 !important;
  }
  /* Keep property header rows compact */
  .wt thead th.hdr,
  .wt thead th.fx-t,
  .wt thead th.fog-t {
    padding-top: 2px !important;
    padding-bottom: 2px !important;
  }
  .vert {
    writing-mode: vertical-rl !important;
    transform: rotate(180deg) !important;
    padding: 8px 2px !important;
    white-space: nowrap !important;
    font-weight: bold !important;
  }
  .vert-sm {
    writing-mode: vertical-rl !important;
    transform: rotate(180deg) !important;
    padding: 6px 2px !important;
    white-space: nowrap !important;
    font-size: 10px !important;
  }
  /* Row colors */
  .wt tr.rlc > td { background: #CCFFFF !important; }
  .wt tr.rc > td  { background: #00FFFF !important; }
  .wt tr.rlg > td { background: #C0C0C0 !important; }
  .wt tr.rg > td  { background: #999999 !important; }
  .wt tr.rdg > td { background: #808080 !important; }
  .wt tr.rly > td { background: #FFFF99 !important; }
  .wt tr.roy > td { background: #FFCC00 !important; }
  .wt tr.ro > td  { background: #FF9900 !important; }
  /* Category always orange */
  .wt tr.rlc > td.cat,
  .wt tr.rc > td.cat,
  .wt tr.rlg > td.cat,
  .wt tr.rg > td.cat,
  .wt tr.rdg > td.cat,
  .wt tr.rly > td.cat,
  .wt tr.roy > td.cat,
  .wt tr.ro > td.cat,
  .wt td.cat { background: #FF9900 !important; color: #000 !important; border: 2px solid #333 !important; }
  /* Biome X cells reset */
  .wt tr.rlc > td.x,
  .wt tr.rc > td.x,
  .wt tr.rlg > td.x,
  .wt tr.rg > td.x,
  .wt tr.rdg > td.x,
  .wt tr.rly > td.x,
  .wt tr.roy > td.x,
  .wt tr.ro > td.x,
  .wt td.x { background: transparent !important; color: #000 !important; }

  /* === BORDER RULES === */
  /* All orange header cells get dark borders by default */
  .wt thead th.hdr {
    border: 2px solid #333 !important;
  }
  /* fx group top cell: no bottom border (internal) */
  .wt thead th.fx-t {
    border: 2px solid #333 !important;
    border-bottom: none !important;
  }
  /* fx bottom-left (intempérie): no top, no right (internal) */
  .wt thead th.fx-bl {
    border: 2px solid #333 !important;
    border-top: none !important;
    border-right: none !important;
    font-weight: normal !important;
  }
  /* fx bottom-right (plus): no top, no left (internal) */
  .wt thead th.fx-br {
    border: 2px solid #333 !important;
    border-top: none !important;
    border-left: none !important;
    font-weight: normal !important;
  }
  /* fog group top cell: no bottom border (internal) */
  .wt thead th.fog-t {
    border: 2px solid #333 !important;
    border-bottom: none !important;
  }
  /* fog bottom-left (distance): no top, no right */
  .wt thead th.fog-bl {
    border: 2px solid #333 !important;
    border-top: none !important;
    border-right: none !important;
    font-weight: normal !important;
  }
  /* fog bottom-right (couleur): no top, no left */
  .wt thead th.fog-br {
    border: 2px solid #333 !important;
    border-top: none !important;
    border-left: none !important;
    font-weight: normal !important;
  }

  /* Biome 5-column group borders */
  .wt th.bl, .wt td.bl { border-left: 2px solid #333 !important; }
  .wt th.br, .wt td.br { border-right: 2px solid #333 !important; }

  /* Dark border below biome/season headers */
  .wt thead th.bh,
  .wt thead th.sh {
    border-bottom: 2px solid #333 !important;
  }

  /* Dark border across top of biome columns */
  .wt th.bt { border-top: 2px solid #333 !important; }

  /* Category group separators */
  .wt td.gs { border-top: 1.5px solid #333 !important; }
  .wt td.ge { border-bottom: 1.5px solid #333 !important; }

  /* Dark border across bottom of entire table */
  .wt tr:last-child > td {
    border-bottom: 2px solid #333 !important;
  }
</style>

<table class="wt">
  <thead>
    <tr>
      <th colspan="10" class="empty">&nbsp;<br>&nbsp;<br>&nbsp;</th>
      <th rowspan="3" class="bh bl bt"><span class="vert">zorai (jungle)</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">printemps</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">été</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">automne</span></th>
      <th rowspan="3" class="sh br bt"><span class="vert-sm">hiver</span></th>
      <th rowspan="3" class="bh bl bt"><span class="vert">matis (foret)</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">printemps</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">été</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">automne</span></th>
      <th rowspan="3" class="sh br bt"><span class="vert-sm">hiver</span></th>
      <th rowspan="3" class="bh bl bt"><span class="vert">lacustre</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">printemps</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">été</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">automne</span></th>
      <th rowspan="3" class="sh br bt"><span class="vert-sm">hiver</span></th>
      <th rowspan="3" class="bh bl bt"><span class="vert">primes racines</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">printemps</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">été</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">automne</span></th>
      <th rowspan="3" class="sh br bt"><span class="vert-sm">hiver</span></th>
      <th rowspan="3" class="bh bl bt"><span class="vert">desert</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">printemps</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">été</span></th>
      <th rowspan="3" class="sh bt"><span class="vert-sm">automne</span></th>
      <th rowspan="3" class="sh br bt"><span class="vert-sm">hiver</span></th>
    </tr>
    <tr>
      <th rowspan="2" class="empty"></th>
      <th rowspan="2" class="hdr">nom</th>
      <th rowspan="2" class="hdr">texture</th>
      <th colspan="2" class="fx-t">fx</th>
      <th colspan="2" class="fog-t">fog</th>
      <th rowspan="2" class="hdr">Vent</th>
      <th rowspan="2" class="hdr">luminosité</th>
      <th rowspan="2" class="hdr">nuages</th>
    </tr>
    <tr>
      <th class="fx-bl">intempérie</th>
      <th class="fx-br">plus</th>
      <th class="fog-bl">distance</th>
      <th class="fog-br">couleur</th>
    </tr>
  </thead>
  <tbody>
    <!-- ======================== BEAU TEMPS ======================== -->
    <tr class="rlc">
      <td class="cat gs" rowspan="4">beau temps</td>
      <td class="gs">mist</td>
      <td class="gs">1</td>
      <td class="gs">aucun</td>
      <td class="gs">aucun</td>
      <td class="gs">proche</td>
      <td class="gs">blanc</td>
      <td class="gs">aucun</td>
      <td class="gs">1</td>
      <td class="gs">aucun</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs">x</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs">x</td>
      <td class="x bl gs">X</td><td class="x gs"></td><td class="x gs">x</td><td class="x gs"></td><td class="x br gs">x</td>
      <td class="x bl gs">?</td><td class="x gs">?</td><td class="x gs">?</td><td class="x gs">?</td><td class="x br gs">?</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs">x</td>
    </tr>
    <tr class="rlc">
      <td>fair 1</td>
      <td>1</td>
      <td>aucun</td>
      <td>aucun</td>
      <td>lointain</td>
      <td>bleuté</td>
      <td>aucun</td>
      <td>1</td>
      <td>aucun</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x"></td><td class="x">x</td><td class="x br"></td>
    </tr>
    <tr class="rlc">
      <td>fair 2</td>
      <td>1</td>
      <td>aucun</td>
      <td>aucun</td>
      <td>lointain</td>
      <td>bleuté</td>
      <td>aucun</td>
      <td>1</td>
      <td>peu</td>
      <td class="x bl">X</td><td class="x"></td><td class="x">x</td><td class="x"></td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x"></td><td class="x">x</td><td class="x"></td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x"></td><td class="x br">x</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
    </tr>
    <tr class="rc">
      <td class="ge">fair 3</td>
      <td class="ge">1</td>
      <td class="ge">pollen</td>
      <td class="ge">aucun</td>
      <td class="ge">intermédiaire</td>
      <td class="ge">jaune</td>
      <td class="ge">aucun</td>
      <td class="ge">1</td>
      <td class="ge">aucun</td>
      <td class="x bl ge">X</td><td class="x ge">x</td><td class="x ge">x</td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge">X</td><td class="x ge">x</td><td class="x ge">x</td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge">X</td><td class="x ge">x</td><td class="x ge">x</td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
    </tr>
    <!-- ======================== NUAGEUX ======================== -->
    <tr class="rlg">
      <td class="cat gs" rowspan="4">nuageux</td>
      <td class="gs">clouds</td>
      <td class="gs">2</td>
      <td class="gs">aucun</td>
      <td class="gs">aucun</td>
      <td class="gs">intermédiaire</td>
      <td class="gs">gris</td>
      <td class="gs">léger</td>
      <td class="gs">0.9</td>
      <td class="gs">moyen</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs"></td><td class="x gs">x</td><td class="x br gs">x</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs"></td><td class="x gs">x</td><td class="x br gs">x</td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs"></td><td class="x gs">x</td><td class="x br gs">x</td>
      <td class="x bl gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x br gs"></td>
      <td class="x bl gs">X</td><td class="x gs">x</td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs">x</td>
    </tr>
    <tr class="rg">
      <td>rain 1</td>
      <td>2</td>
      <td>pluie bruine</td>
      <td>aucun</td>
      <td>proche</td>
      <td>gris</td>
      <td>léger</td>
      <td>0.8</td>
      <td>moyen</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
    </tr>
    <tr class="rg">
      <td>rain 2</td>
      <td>2</td>
      <td>pluie normale</td>
      <td>aucun</td>
      <td>très proche</td>
      <td>gris</td>
      <td>léger</td>
      <td>0.7</td>
      <td>moyen</td>
      <td class="x bl">X</td><td class="x"></td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x"></td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl">X</td><td class="x">x</td><td class="x"></td><td class="x">x</td><td class="x br">x</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
    </tr>
    <tr class="rdg">
      <td class="ge">snow 1</td>
      <td class="ge">2</td>
      <td class="ge">neige tranquil</td>
      <td class="ge">aucun</td>
      <td class="ge">proche</td>
      <td class="ge">gris clair</td>
      <td class="ge">léger</td>
      <td class="ge">0.7</td>
      <td class="ge">moyen</td>
      <td class="x bl ge">X</td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge">x</td>
      <td class="x bl ge">X</td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge">x</td>
      <td class="x bl ge">X</td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge">x</td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
    </tr>
    <!-- ======================== TEMPÊTE ======================== -->
    <tr class="rdg">
      <td class="cat gs" rowspan="6">tempête</td>
      <td class="gs">thunder1</td>
      <td class="gs">3</td>
      <td class="gs">pluie forte</td>
      <td class="gs">eclair</td>
      <td class="gs">très proche</td>
      <td class="gs">gris</td>
      <td class="gs">fort</td>
      <td class="gs">0.6</td>
      <td class="gs">max</td>
      <td class="x bl gs">X</td><td class="x gs"></td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs"></td>
      <td class="x bl gs">X</td><td class="x gs"></td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs"></td>
      <td class="x bl gs">X</td><td class="x gs"></td><td class="x gs">x</td><td class="x gs">x</td><td class="x br gs"></td>
      <td class="x bl gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x br gs"></td>
      <td class="x bl gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x gs"></td><td class="x br gs"></td>
    </tr>
    <tr class="rly">
      <td>sève 1</td>
      <td>3</td>
      <td>ruissellement</td>
      <td>eclair sève</td>
      <td>normale</td>
      <td>noir</td>
      <td>normale</td>
      <td>1</td>
      <td>aucun</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">?</td><td class="x">?</td><td class="x">?</td><td class="x">?</td><td class="x br">?</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
    </tr>
    <tr class="rly">
      <td>sand 1</td>
      <td>4</td>
      <td>sable</td>
      <td>aucun</td>
      <td>très proche</td>
      <td>jaune</td>
      <td>léger</td>
      <td>0.8</td>
      <td>aucun</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
    </tr>
    <tr class="roy">
      <td>sand 2</td>
      <td>4</td>
      <td>sable dense</td>
      <td>aucun</td>
      <td>très proche</td>
      <td>jaune</td>
      <td>fort</td>
      <td>0.8</td>
      <td>aucun</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">X</td><td class="x">x</td><td class="x">x</td><td class="x">x</td><td class="x br">x</td>
    </tr>
    <tr class="ro">
      <td>sand 3</td>
      <td>4</td>
      <td>sble très den</td>
      <td>aucun</td>
      <td>très proche</td>
      <td>jaune</td>
      <td>fort</td>
      <td>0.7</td>
      <td>aucun</td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl"></td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br"></td>
      <td class="x bl">X</td><td class="x"></td><td class="x"></td><td class="x"></td><td class="x br">x</td>
    </tr>
    <tr class="rdg">
      <td class="ge">snow 2</td>
      <td class="ge">3</td>
      <td class="ge">neige forte</td>
      <td class="ge">neige forte</td>
      <td class="ge">très proche</td>
      <td class="ge">gris clair</td>
      <td class="ge">fort</td>
      <td class="ge"></td>
      <td class="ge">max</td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
      <td class="x bl ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x ge"></td><td class="x br ge"></td>
    </tr>
  </tbody>
</table>

dsfdsf