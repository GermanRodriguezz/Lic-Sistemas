package Parciales;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafoCaminoCamion {
	public class Ciudad{
		private String nombre;
		private int peso;
		
		public Ciudad() {
			this.peso = Integer.MAX_VALUE;
		}
		
		public String getNombre() {
			return this.nombre;
		}
		
		public int getPeso() {
			return this.peso;
		}
	}
	
	
	private Vertex<Ciudad> buscar(Graph<Ciudad> grafo, String nombre){
		Vertex<Ciudad> buscado = null;
		
		Iterator<Vertex<Ciudad>> vertices = grafo.getVertices().iterator();
		
		while (vertices.hasNext() && buscado == null) {
			Vertex<Ciudad> actual = vertices.next();
			if (actual.getData().getNombre().equals(nombre)) {
				buscado = actual;
			}
		}
		return buscado;
		
	}
	
	private void dfs(Graph<Ciudad> grafo, Vertex<Ciudad> origen, Vertex<Ciudad> destino, boolean [] marca, List<String> camino,List<String> actual) {
		marca[origen.getPosition()]=true;
		actual.add(origen.getData().getNombre());
		
		if (origen.equals(destino)) {
			
			if (camino.isEmpty() || camino.size() > actual.size()) {
				camino.clear();
				camino.addAll(actual);
			}
		}
		else {
			
			for (Edge<Ciudad> arista : grafo.getEdges(origen)) {
				Vertex<Ciudad> prox = arista.getTarget();
				int pesoArista = arista.getWeight();
				if (!marca[prox.getPosition()] && pesoArista <= prox.getData().getPeso() && pesoArista <= origen.getData().getPeso()) {
					dfs(grafo,prox,destino,marca,camino,actual);
				}
			}
		}
		actual.remove(actual.size()-1);
		marca[origen.getPosition()]= false;
	}
	
	public List<String> caminoParaCamion(Graph<Ciudad> grafo, String origen, String destino){
		List<String> resultante = new LinkedList<String>();
		
		if (grafo != null && !grafo.isEmpty()) {
			
			Vertex<Ciudad> or = buscar(grafo,origen);
			Vertex<Ciudad> des = buscar(grafo,destino);
			
			if (or != null && des != null) {
				
				boolean [] marca = new boolean [grafo.getSize()];
				dfs(grafo,or,des,marca,resultante,new LinkedList<String>());
				
			}
			
		}
		return resultante;
	}
	
}
