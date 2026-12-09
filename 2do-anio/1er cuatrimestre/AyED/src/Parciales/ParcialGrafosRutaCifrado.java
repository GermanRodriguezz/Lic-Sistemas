package Parciales;

import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafosRutaCifrado {
	public List<String> rutaConCifrado(Graph<String> red, String origen, String destino){
		List<String> camino = new LinkedList<String>();
		
		if (red != null && !red.isEmpty()) {
			
			Vertex<String> or = red.search(origen);
			Vertex<String> des = red.search(destino);
			
			if (or != null && des != null) {
				boolean [] marca = new boolean [red.getSize()];
				resolver(red,marca,or,des,camino,true);
			}
			
		}
		return camino;	
	}
	
	private boolean resolver(Graph<String> red, boolean [] marca, Vertex<String> origen, Vertex<String> destino,List<String> camino,boolean modo) {
		marca[origen.getPosition()] = true;
		camino.add(origen.getData());
		
		if (origen.getData().equals(destino.getData())) {
			return true;
		}
		
		for (Edge<String> arista : red.getEdges(origen)) {
			
			boolean modoEsperado = (arista.getWeight() % 2 == 0);
			Vertex<String> prox = arista.getTarget();
			if (!marca[prox.getPosition()] && modo == modoEsperado) {
				resolver(red,marca,prox,destino,camino,!modo);
					return true;
			}
		}
		
		marca[origen.getPosition()]=false;
		camino.remove(camino.size()-1);
		return false;
		
	}
}
