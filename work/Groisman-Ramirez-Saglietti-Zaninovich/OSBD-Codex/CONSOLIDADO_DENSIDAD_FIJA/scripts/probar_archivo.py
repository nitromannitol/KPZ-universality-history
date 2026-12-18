"""Prueba autónoma del registro con documentos sintéticos y temporales."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from tabla import BASE,datos_publicados,interpretar,digest,copia_dictamen,copias_auxiliares,cotejar_versiones,rangos
from preparar_auditoria import preparar,congelar,documento,validar_ruta,separar_titulo

def rechazar(funcion,*args):
    try:funcion(*args)
    except ValueError:return
    raise AssertionError('Se esperaba un rechazo en '+funcion.__name__)

def probar():
    tmp=BASE.parent/'tmp'
    tmp.mkdir(exist_ok=True)
    with TemporaryDirectory(prefix='ensayo-',dir=tmp) as t:
        ed=Path(t)/'edicion';ed.mkdir()
        av=Path(t)/'origen';(av/'prueba').mkdir(parents=True)
        manifiesto=ed/'auditoria.json'
        manifiesto.write_text('{"archivos":[]}')
        tabla=('# Ejemplo\n\nEl grafo contiene 2 filas\n\nF01 → F02\n\n## Bloque\n\n'
               '| F01 | v1 | H | T | Ley | K | — | Verificado · P1 | Caso |\n'
               '| F02 | v1 | T | C | Ley | K | F01 | Condicional · P2 | Caso |\n')
        (av/'DEPENDENCIAS.md').write_text(tabla)
        (av/'DICTAMEN.md').write_text('# Revisión\nPrimer dictamen.\n')
        (av/'OBJECIONES.md').write_text('# Primera lectura\n')
        (av/'prueba'/'01.md').write_text('# Prueba\nPrimer argumento.\n')
        (av/'Prueba_KPZ.md').write_text('# Recopilación\nPrimer argumento.\n')
        antes=preparar([],av,ed)
        assert len(list(ed.iterdir()))==1 and manifiesto.read_text()=='{"archivos":[]}'
        assert [f['id'] for f in antes[0]['archivos']]==['Q0','Q1']
        congelar(*antes,base=ed)
        objeciones=copias_auxiliares(antes[2],ed)['OBJECIONES.md']
        (av/'OBJECIONES.md').write_text('# Otra lectura\n')
        assert objeciones.read_text()=='# Primera lectura\n'
        (av/'DICTAMEN.md').write_text('# Revisión\nSegundo dictamen.\n')
        (av/'prueba'/'01.md').write_text('# Prueba\nSegundo argumento.\n')
        (av/'DEPENDENCIAS.md').write_text(tabla.replace('v1','v2'))
        despues=preparar([],av,ed)
        assert [f['id'] for f in despues[0]['archivos']]==['Q0','Q1']
        assert json.loads(manifiesto.read_text())==antes[0]!=despues[0]
        assert datos_publicados(ed)[0]==antes[2]!=despues[2]
        for f in antes[0]['archivos']:
            assert documento(f,ed).read_bytes()==antes[1][f['sha256']]
        assert separar_titulo('\n## Continuación\nSegundo argumento.\n','t')==('## Continuación','Segundo argumento.\n')
        for texto in ('### Otro nivel\nTexto','\n## Vacío\n\n','Preámbulo\n# Nombre\nCuerpo.'):
            rechazar(separar_titulo,texto,'t')
        (av/'prueba'/'copia.md').write_text('\n## Segundo título\nSegundo argumento.\n')
        rechazar(preparar,[],av,ed)
        (av/'edicion').mkdir()
        listas=av/'prueba'/'04_listas.md'
        caras=av/'prueba'/'04_caras.md'
        listas.write_text('# Lista\nRuta seleccionada.\n')
        caras.write_text('# Cara\nContraste de la ruta.\n')
        (av/'edicion'/'corte.json').write_text(json.dumps({'archivos':{listas.name:digest(listas.read_bytes())}}))
        ids=['DICTAMEN.md','prueba/04_listas.md']
        assert [x['archivo'] for x in preparar([],av,ed,True)[0]['archivos']]==ids
        rechazar(preparar,ids,av,ed,True)
        rechazar(preparar,ids+['prueba/04_caras.md'],av,ed)
        rechazar(preparar,ids[::-1],av,ed)
        listas.write_text('# Lista\nVersión posterior.\n')
        rechazar(preparar,[],av,ed,True)
        rechazar(validar_ruta,'Prueba_KPZ.md')
        rechazar(validar_ruta,'prueba/../DICTAMEN.md')
        rechazar(interpretar,tabla.replace('F01 → F02','F02 → F01'))
        rechazar(interpretar,tabla.replace('Verificado','Refutado'))
        rechazar(interpretar,tabla.replace('F01 | Condicional','F03 | Condicional'))
        assert rangos(['Y01','Y02','Q13'])=='Y01–Y02, Q13'
        assert rangos(['F26','F27','F25r'])=='F26–F27, F25r'
        assert rangos(['J11r','J71','J72','J73'])=='J11r, J71–J73'
        assert rangos(['J51','J52','J51r'])=='J51–J52, J51r'
        inventario=av/'VERSIONES.tsv'
        inventario.write_text('clave\truta\tmodificación Chile\tSHA-256\nV001\tavances/a.md\t2026-12-14T00:00:00-03:00\t'+'a'*64+'\n')
        fila=['Tramo','F01','[V001 · a](../../avances/a.md) §1<br>2026-12-14 · \x60aaaaaaaaaaaa\x60']
        copia={'VERSIONES.tsv':inventario}
        assert cotejar_versiones([fila],copia)==1
        listas.write_text('# Lista\nRuta seleccionada.\n')
        rechazar(preparar,[],av,ed,True)
        with inventario.open('a') as f:
            f.write('N001\tavances/auditoria_kpz/prueba/04_listas.md\t2026-12-14T12:00:00-03:00\t'+digest(listas.read_bytes())+'\n')
        assert [x['archivo'] for x in preparar([],av,ed,True)[0]['archivos']]==ids
        # Una nota de extensión sólo entra con una versión registrada y bajo
        # su hipótesis. Verificar copias, selección, ausencia y estado de fila.
        from suplemento import exigir_coherencia,seleccionar
        (av/'lecturas').mkdir()
        nota=av/'lecturas'/'test.md'
        nota.write_text('# Adición\nTexto inicial.\n## 1. Primer caso\nNo publicar.\n## 2. Segundo caso\nTexto útil.\n')
        sup=ed/'suplemento.json'
        ficha=dict(archivo='lecturas/test.md',parte='Lectura',sumario='Bajo la condición de F02.',
                   filas=['F02'],apartados=[2],sha256=digest(nota.read_bytes()))
        sup.write_text(json.dumps([ficha]))
        rechazar(preparar,[],av,ed,True)
        with inventario.open('a') as f:
            f.write('N002\tavances/auditoria_kpz/lecturas/test.md\t2026-12-14T13:00:00-03:00\t'+ficha['sha256']+'\n')
        registro,fuentes,corte,_=preparar([],av,ed,True)
        exigir_coherencia(registro,ed,corte)
        assert fuentes[ficha['sha256']]==nota.read_bytes()
        assert seleccionar(nota.read_text(),ficha)[1]=='## 2. Segundo caso\nTexto útil.\n'
        por_titulo=dict(archivo=ficha['archivo'],epigrafes=['2. Segundo caso'])
        assert seleccionar(nota.read_text(),por_titulo)==seleccionar(nota.read_text(),ficha)
        for error in ([ficha,ficha],[dict(ficha,archivo='../test.md')],[dict(ficha,filas=['F99'])],
                      [dict(ficha,sha256='b'*64)],[dict(ficha,sumario='Afirmación incondicional.')],
                      [dict(ficha,apartados=[1,2,3])],[dict(ficha,apartados=[2,1])],[dict(ficha,apartados=[2,2])],
                      [dict(ficha,epigrafes=['2. Segundo caso'])],[dict(ficha,archivo='prueba/04_listas.md')]):
            sup.write_text(json.dumps(error))
            rechazar(preparar,[],av,ed,True)
            rechazar(exigir_coherencia,registro,ed,corte)
        for antes_,despues_ in [('V001','V002'),('a.md','b.md'),('12-14','12-15'),('aaaa','aaab')]:
            rechazar(cotejar_versiones,[[*fila[:2],fila[2].replace(antes_,despues_)]],copia)
        objeciones.write_text('Versión alterada.')
        rechazar(datos_publicados,ed)
        objeciones.write_text('# Primera lectura\n')
        assert datos_publicados(ed)[0]==antes[2]
        documento(antes[0]['archivos'][0],ed).write_text('Dato alterado.')
        rechazar(documento,antes[0]['archivos'][0],ed)
        rechazar(datos_publicados,ed)
        rechazar(copia_dictamen,antes[2],ed,b'copiado de otra version')

if __name__=='__main__':
    probar()
    print('Archivo estable al cambiar dictamen, pruebas y tabla. Controles negativos correctos.')
