package Parciales;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafosEstadiosLusail2022 {
	public class Estadio{
		private String nEstadio;
		private String nCiudad;
		
		public Estadio() {
			
		}
		
		public String getNombreEstadio() {
			return this.nEstadio;
		}
		
		public String getNombreCiudad() {
			return this.nCiudad;
		}
	}
	
	public Vertex<Estadio> buscar(Graph<Estadio> mapa, String estadio){
		Vertex<Estadio> buscado= null;
		Iterator<Vertex<Estadio>> it = mapa.getVertices().iterator();
		while (it.hasNext() && buscado == null) {
			
			Vertex<Estadio> act = it.next();
			if (act.getData().getNombreEstadio().equals(estadio)) {
				buscado = act;
			}
		}
		return buscado;
	}
	
	public void recorrer(Graph<Estadio> mapa, boolean [] marca, Vertex<Estadio> origen, List<String> maximo,List<String> actual,int kilometros) {
		marca[origen.getPosition()]=true;
		actual.add(origen.getData().getNombreEstadio());
		
		if (actual.size() > maximo.size()) {
			maximo.clear();
			maximo.addAll(actual);
		}
		
		for (Edge<Estadio> arista : mapa.getEdges(origen)) {
			Vertex<Estadio> ver = arista.getTarget();
			int kmRestantes = kilometros - arista.getWeight();
			if (!marca[ver.getPosition()] && kmRestantes >= 0) {
				recorrer(mapa,marca,ver,maximo,actual,kmRestantes);
			}
		}
		
		marca[origen.getPosition()]=false;
		actual.remove(actual.size()-1);
		
	}
	
	public List<String> estadios (Graph<Estadio> mapaEstadios, String estadioOrigen,int cantKM){
		List<String> camino = new LinkedList<String>();
		
		if (mapaEstadios != null && !mapaEstadios.isEmpty() && cantKM >= 0) {
			Vertex<Estadio> origen = buscar(mapaEstadios,estadioOrigen);
			if (origen != null) {
				boolean [] marca = new boolean [mapaEstadios.getSize()];
				recorrer(mapaEstadios, marca, origen, camino,new LinkedList<String>(),cantKM);
			}
		}
		return camino;
	}
}
