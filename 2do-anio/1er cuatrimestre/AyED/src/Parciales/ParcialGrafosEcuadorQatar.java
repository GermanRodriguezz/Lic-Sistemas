package Parciales;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafosEcuadorQatar {
	
	public class Estadio {
		private String nombre;
		private String nombreCiudad;
		
		public String getnombreEst() {
			return this.nombre;
		}
		
		public String getNombreCiudad() {
			return this.nombreCiudad;
		}
	}
	
	private static Vertex<Estadio> buscar(Graph<Estadio> grafo, String origen) {
		Vertex<Estadio> buscado = null;
		Iterator<Vertex<Estadio>> it = grafo.getVertices().iterator();
		
		while(it.hasNext() && buscado == null) {
			Vertex<Estadio> actual = it.next();
			if(actual.getData().getnombreEst().equals(origen)) {
				buscado = actual;
			}
		}
		return buscado;
		
	}
	
	private static void resolver(Graph<Estadio> grafo,Vertex<Estadio> origen,List<String> lista, int kmtotales,int kmactual, boolean [] marca,LinkedList<String> caminoActual) {
		marca[origen.getPosition()] = true;
		caminoActual.add(origen.getData().getnombreEst());
		
		if (caminoActual.size() > lista.size()) {
			lista.clear();
			lista.addAll(new LinkedList<String>(caminoActual));
		}
		
		for (Edge<Estadio> arista : grafo.getEdges(origen)) {
			int peso = arista.getWeight();
			if (!marca[arista.getTarget().getPosition()] && (kmactual + peso) <= kmtotales) {
				resolver(grafo,arista.getTarget(),lista,kmtotales,kmactual+peso,marca,caminoActual);
			}
		}
		marca[origen.getPosition()] = false;
		caminoActual.remove(caminoActual.size()-1);
		
	}
	
	public static List<String> estadiosJor(Graph<Estadio> mapaEstadios, String estadioOr, int cantKM){
		List<String> resultado = new LinkedList<String>();
		
		if (mapaEstadios != null && !mapaEstadios.isEmpty()) {
			
			Vertex<Estadio> origen = buscar(mapaEstadios,estadioOr);
			if (origen != null) {
				boolean [] marca = new boolean [mapaEstadios.getSize()];
				resolver(mapaEstadios,origen,resultado,cantKM,0,marca,new LinkedList<String>());
			}
		}
		return resultado;
	}
}
