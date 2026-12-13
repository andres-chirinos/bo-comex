---
type: Policy
title: "Términos de Uso, Compromiso y Marco Legal (INE)"
description: "Marco normativo, condiciones de uso y cláusula de atribución obligatoria para las bases de datos de comercio exterior del INE."
status: stable
tags:
  - gobernanza
  - marco-legal
  - ine
  - licencia
  - "TLP:CLEAR"
sources:
  - id: ine-comex-portal
    resource: "http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx"
    title: "Portal de Bases de Datos de Comercio Exterior del INE"
    author: "org:ine-bolivia"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Términos de Uso y Marco Legal (INE)"
      en: "Terms of Use and Legal Framework (INE)"
    alt_label:
      es:
        - "Marco Legal de Comercio Exterior de Bolivia"
        - "Cláusula de Atribución Obligatoria INE"
      en:
        - "Bolivia Foreign Trade Legal Framework"
        - "INE Mandatory Attribution Clause"
  relations:
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
---

# Términos de Uso, Compromiso y Marco Legal (INE)

## Portal Fuente Oficial

- **URL de Origen:** [http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx](http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx)[^ine-comex-portal]
- **Institución Emisora:** Instituto Nacional de Estadística (INE), Estado Plurinacional de Bolivia.
- **Servicio:** Sistema de Consulta de Comercio Exterior y Bases de Datos en Formato de Texto.

---

## 1. Antecedentes Normativos

El Instituto Nacional de Estadística, en atención a las facultades otorgadas por el **Decreto Ley No. 14100** del *Sistema Nacional de Información Estadística*, tiene entre sus principales funciones recolectar, elaborar, analizar y publicar las estadísticas oficiales del país:

1. **Sistemas de Difusión (Decreto Ley 14100, Art. 8º inc. r):**
   Establece como función del INE definir y aprobar los sistemas de información de datos estadísticos y decidir el servicio de computación más adecuado a nivel regional y nacional. Bajo esta atribución, el INE determinó dos modalidades de difusión pública de Comercio Exterior: el Sistema de Consulta interactivo y las Bases de Datos descargables.
2. **Seguridad y Confidencialidad (Decreto Ley 14100, Art. 24º):**
   Dispone que todos los archivos banco de datos estadísticos generados por sistemas de computación deben contener sistemas de seguridad y protección de la información, salvaguardando el secreto estadístico y la integridad de los registros.
3. **Principio Constitucional de Transparencia (CPE, Arts. 8 y 232):**
   La Constitución Política del Estado Plurinacional consagra la transparencia como principio ético-moral y regla rectora del ejercicio de la función y administración pública.
4. **Difusión Pública Oportuna (Decreto Supremo 23318-A, Art. 5º):**
   Estipula que el desempeño transparente de la función pública involucra difundir información antes, durante y después de la ejecución de sus actos, procurando una comprensión básica por parte de la sociedad sobre la asignación, recursos y resultados oficiales.

---

## 2. Compromiso de Uso Responsable y Cláusula de Atribución

En el marco legal citado, todo usuario, investigador, analista o agente que consuma, procese o redistribuya esta base de datos asume el siguiente compromiso formal establecido por el INE:

> ### PRIMERO (Integridad de Datos)
> Hacer uso responsable de la información contenida en esta Base de Datos descargada, lo que implica entre otros aspectos **no modificar los datos originales**.

> ### SEGUNDO (Cláusula de Atribución Obligatoria)
> Mencionar en los cuadros, gráficos, modelos, reportes y estudios que se generen:
>
> > **“Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística”**
>
> *Nota de deslinde:* Los procesos, transformaciones y cálculos realizados con esta base son de exclusiva responsabilidad del autor o usuario, y no comprometen institucionalmente al INE.

> ### TERCERO (Titularidad de Derechos)
> Aceptar que la puesta a disposición de estos datos no transfiere, cede ni comparte los derechos de propiedad intelectual de la Base de Datos, los cuales permanecen bajo titularidad del Instituto Nacional de Estadística.

---

## 3. Implementación en este Repositorio OKF / ODKN

Este paquete de conocimiento cumple estrictamente con el compromiso:

- **Preservación Inmutable:** Los microdatos originales han sido transcritos sin alteración numérica a formato Apache Parquet para optimización de lectura, conservando la integridad de cada declaración aduanera en [Exportaciones](../datasets/exportaciones.md) e [Importaciones](../datasets/importaciones.md).
- **Trazabilidad Abierta:** Todo procesamiento analítico, regla de [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md) o consulta derivada explicita la cláusula de atribución y mantiene aislada la capa de datos originales respecto a los cálculos de valor agregado.

[^ine-comex-portal]: Portal de Bases de Datos de Comercio Exterior del Instituto Nacional de Estadística (INE).
