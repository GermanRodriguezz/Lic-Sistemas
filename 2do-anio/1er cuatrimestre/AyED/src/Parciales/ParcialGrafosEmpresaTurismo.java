package Parciales;
/*
 * 
 * Implemente en la clase Parcial, el siguiente método:
List<String> resolver (Graph<???> mapa, String ciudad, int cantDiasVacas)
Una empresa de turismo realizó un mapa formado por un conjunto de ciudades
conectadas por rutas. Para cada ciudad la empresa de turismo determinó la
cantidad de días que los turistas deben pasar en la misma para visitar todos los
sitios de interés. La empresa determina que se deben pasar esa cantidad de dias,
ni menos ni más, ya que menos implica desaprovechar la estancia porque no se
visitan todos los lugares turísticos, y más días es perder el tiempo.
Considerando que la red de ciudades se representa por un grafo, en donde las
ciudades son los nodos y las rutas las aristas que las conectan, debe implementar
un método que reciba una cantidad total de días de vacaciones que desea
tomarse y cuáles son las ciudades que debe visitar para aprovechar exactamente
todos los días. Tenga presente que el circuito (camino) comienza en la ciudad
pasada como parámetro. También considere que para una cantidad de días
pueden existir distintos caminos posibles, con lo cual debe retornar el que visite la
MAYOR cantidad de ciudades
 * 
 * */

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class ParcialGrafosEmpresaTurismo {
	public class Nodo{
		private String nombreCiudad;
		private int cantDias;
		
		
		public Nodo() {
			
		}
		
		public String getNombreCiudad() {
			return this.nombreCiudad;
		}
		
		public int getCantDias() {
			return this.cantDias;
		}
	}
	
	
	private Vertex<Nodo> buscar(Graph<Nodo> mapa, String nom){
		Vertex<Nodo> buscado = null;
		Iterator<Vertex<Nodo>> it= mapa.getVertices().iterator();
		while (it.hasNext() && buscado == null) {
			Vertex<Nodo> vertice = it.next();
			if (vertice.getData().getNombreCiudad().equals(nom)) {
				buscado = vertice;
			}
		}
		return buscado;
	}
	
	private void recorrer(Graph<Nodo> mapa, boolean [] marca, Vertex<Nodo> origen, List<String> camino,int dias,List<String> camact) {
		marca[origen.getPosition()]= true;
		camact.add(origen.getData().getNombreCiudad());
		if (dias == 0) {
			if (camact.size() > camino.size()) {
				camino.clear();
				camino.addAll(camact);
			}
		}
		else {
			for (Edge<Nodo> arista : mapa.getEdges(origen)) {
				Vertex<Nodo> prox = arista.getTarget();
				int proxdias = prox.getData().getCantDias();
				if (!marca[prox.getPosition()] && ((dias - proxdias) >= 0)) {
					recorrer(mapa,marca,prox,camino,dias-proxdias,camact);
				}
			}
		}
		marca[origen.getPosition()]=false;
		camact.remove(camact.size()-1);
	}
	
	public List<String> resolver(Graph<Nodo> mapa, String ciudad, int cantDiasVacas){
		List<String> camino = new LinkedList<String>();
		if (mapa != null && !mapa.isEmpty()) {
			
			Vertex<Nodo> origen = buscar(mapa,ciudad);
			if (origen != null) {
				int diasRestantes = cantDiasVacas - origen.getData().getCantDias();
				if (diasRestantes > 0) {
					boolean [] marca = new boolean [mapa.getSize()];
					recorrer(mapa,marca,origen,camino,diasRestantes,new LinkedList<String>());					
				}
			}
		}
		
		return camino;
	}
	
}
