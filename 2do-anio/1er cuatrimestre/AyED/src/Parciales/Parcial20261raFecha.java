package Parciales;

import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class Parcial20261raFecha {
	
	private static boolean resolver(Graph<String> red,Vertex<String> origen, Vertex<String> des,List<String> lista, boolean modo,boolean [] marca) {
		lista.add(origen.getData());
		marca[origen.getPosition()]=true;
		
		if (origen.equals(des)) {
			return true;
		}
		
		List<Edge<String>> adyacentes = red.getEdges(origen);
		
		for (Edge<String> ady : adyacentes) {
			boolean modoEsperado = ady.getWeight() % 2 == 0;
			if (modoEsperado == modo && !marca[ady.getTarget().getPosition()]) {
				if(resolver(red,ady.getTarget(),des,lista,!modo,marca)) {
					return true;
				}
				
		}
		}
		lista.remove(lista.size()-1);
		marca[origen.getPosition()]=false;
		return false;
		
	}
	
	public List<String> rutaConCifrado(Graph<String> red, String origen, String destino){
		
		List<String> resultado = new LinkedList<String>();
		
		if (red != null && !red.isEmpty()) {
		
			Vertex<String> or = red.search(origen);
			Vertex<String> des = red.search(destino);
			
			if (or != null && des != null) {
				
				boolean [] marca = new boolean [red.getSize()];
				resolver(red,or,des,resultado,true,marca);
				
			}
		}
		return resultado;
	}
	
}
