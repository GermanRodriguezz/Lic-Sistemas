package Parciales;

import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafoMundialSub20 {
	public class Resultado{
		private List<String> camino;
		private int distanciaTotal;
		
		public Resultado() {
			
		}
		
		public void setCamino(List<String> l) {
			this.camino = l;
		}
		
		public void setDistancia(int d) {
			this.distanciaTotal = d;
		}
		
		public List<String> getCamino(){
			return this.camino;
		}
		
		public int getDistancia() {
			return this.distanciaTotal;
		}
	}
	
	private void marcar(Graph<String> grafo, List<String> lista, boolean [] marca) {
		
		for (String nombre : lista) {
			
			Vertex<String> buscado = grafo.search(nombre);
			if (buscado != null) {
				marca[buscado.getPosition()] = true;
			}
			
		}
		
	}
	
	private void recorrer(Graph<String> grafo, boolean [] marca, Vertex<String> origen, Vertex<String> destino, List<Resultado> caminos, List<String> lactual,int distact) {
		marca[origen.getPosition()]=true;
		lactual.add(origen.getData());
		
		if (origen.getData().equals(destino.getData())) {
			Resultado dato = new Resultado();
			dato.setCamino(new LinkedList<String>(lactual));
			dato.setDistancia(distact);
			caminos.add(dato);
		}
		else {
			for (Edge<String> arista : grafo.getEdges(origen)) {
				
				int dist = arista.getWeight();
				Vertex<String> prox = arista.getTarget();
				if (!marca[prox.getPosition()]) {
					recorrer(grafo,marca,prox,destino,caminos,lactual,distact+dist);
				}
				
			}
		}
		marca[origen.getPosition()]=false;
		lactual.remove(lactual.size()-1);
	}
	
	public List<Resultado> resolver(Graph<String> sitios, String origen,String destino, List<String> evitarPasarPor) {
		List<Resultado> caminos = new LinkedList<Resultado>();
		if (sitios != null && !sitios.isEmpty()) {
			
			Vertex<String> or = sitios.search(origen);
			Vertex<String> des = sitios.search(destino);
			
			if (or != null && des != null) {
				boolean [] marca = new boolean [sitios.getSize()];
				marcar(sitios,evitarPasarPor,marca);
				recorrer(sitios,marca,or,des,caminos,new LinkedList<String>(),0);
				
			}
		}
		return caminos;
	}
}
