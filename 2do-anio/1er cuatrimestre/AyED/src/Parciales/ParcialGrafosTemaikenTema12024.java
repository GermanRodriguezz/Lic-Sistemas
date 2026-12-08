package Parciales;

import java.util.List;
import java.util.Iterator;
import java.util.LinkedList;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafosTemaikenTema12024 {
	private class nodo {
		private String nombreSitio;
		private int tiempo;
		
		public nodo() {
			
		}
		
		public String getName() {
			return this.nombreSitio;
		}
		
		public int getTiempo() {
			return this.tiempo;
		}
	}
	
	public Vertex<nodo> buscar(Graph<nodo> sitios,String origen){
		Vertex<nodo> buscado= null;
		
		Iterator<Vertex<nodo>> it = sitios.getVertices().iterator();
		
		while(it.hasNext() && buscado == null) {
			Vertex<nodo> ver= it.next();
			if (ver.getData().getName().equals(origen)) {
				buscado=ver;
			}
		}
		
		return buscado;
	}
	
	public int recorrer(Graph<nodo> sitios,boolean [] marca,Vertex<nodo> origen,int tiempo,int actuales,int maximos) {
		marca[origen.getPosition()]= true;
		if (actuales > maximos) {
			maximos = actuales;
		}
		
		List<Edge<nodo>> adyacentes = sitios.getEdges(origen);
		for (Edge<nodo> arista : adyacentes) {
			Vertex<nodo> prox = arista.getTarget();
			if (!marca[prox.getPosition()]) {
				int tiempoRes = tiempo - arista.getWeight() - prox.getData().getTiempo();
				
				if (tiempoRes >= 0) {
				
					maximos = recorrer(sitios,marca,prox,tiempoRes,actuales+1,maximos);
				}
			}
		}
		marca[origen.getPosition()]=false;
		return maximos;
		
	}
	
	public int resolver(Graph<nodo> sitios, int tiempo) {
		int cant=0;
		
		if (sitios != null && !sitios.isEmpty()) {
			
			Vertex<nodo> origen = buscar(sitios, "Entrada");
			
			if (origen != null) {
				boolean [] marca = new boolean [sitios.getSize()];
				tiempo-= origen.getData().getTiempo();
				if (tiempo >= 0)
					cant = recorrer(sitios,marca,origen,tiempo,1,0);
			}
			
		}
		
		return cant;
	}
}
