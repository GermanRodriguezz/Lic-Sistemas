package Parciales;

import java.util.Iterator;


import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

/*
 * 
 * Implemente la clase parcial y el método ??? resolver(Grafo<???> ciudades, String origen, String
destino, int maxControles). Se quiere calcular el máximo tiempo en tránsito desde una ciudad origen
hacia una destino, teniendo en cuenta que debido a la pandemia todas las rutas existentes se
encuentran bajo el control policial en las rutas. Se busca evitar aquellas rutas entre dos ciudades con
más de una determinada cantidad de controles policiales (indicando en el argumento “maxControles”).
Además, para cada ciudad se conoce el nombre y el límite de días en el que una persona en tránsito
puede permanecer allí.
 * */

public class ParcialGrafosMaxControlesPoliciales {
	public class nodo{
		private String nombreCiudad;
		private int cant;
		
		public nodo() {	
		}
		
		public void setNombre(String n) {
			this.nombreCiudad = n;
		}
		
		public void setCant(int c) {
			this.cant=c;
		}
		
		public String getNombre() {
			return this.nombreCiudad;
		}
		
		public int getCant() {
			return this.cant;
		}
	}
	
	private Vertex<nodo> buscar(Graph<nodo> ciudades, String ciudad){
		Vertex<nodo> buscado = null;
		
		Iterator<Vertex<nodo>> it = ciudades.getVertices().iterator();
		while (it.hasNext() && buscado == null) {
			Vertex<nodo> ver = it.next();
			if (ver.getData().getNombre().equals(ciudad)) {
				buscado=ver;
			}
		}
		return buscado;
	}
	
	private int recorrer(Graph<nodo> ciudades, boolean [] marca, Vertex<nodo> origen, Vertex<nodo> destino,int limite, int cactual,int cmax) {
		cactual+= origen.getData().getCant();
		marca[origen.getPosition()]=true;
		
		if (origen.equals(destino)) {
			if (cactual > cmax) {
				cmax=cactual;
			}			
		}
		else {
			for (Edge<nodo> arista : ciudades.getEdges(origen)) {
				Vertex<nodo> prox = arista.getTarget();
				int control = arista.getWeight();
				if (!marca[prox.getPosition()] && control <= limite) {
					cmax = recorrer(ciudades,marca,prox,destino,limite,cactual,cmax);
				}
			}
		}
		marca[origen.getPosition()]=false;
		return cmax;
	}
	
	public int resolver(Graph<nodo> ciudades, String origen, String destino, int maxControles){
		int maximo = 0;
		if (ciudades != null && !ciudades.isEmpty()) {
			
			Vertex<nodo> or = buscar(ciudades,origen);
			Vertex<nodo> des = buscar(ciudades,destino);
			
			if (or != null && des != null) {
				
				boolean [] marca = new boolean [ciudades.getSize()];
				maximo = recorrer(ciudades,marca,or,des,maxControles,0,0);
			}
		}
		return maximo;
	}
		
}
