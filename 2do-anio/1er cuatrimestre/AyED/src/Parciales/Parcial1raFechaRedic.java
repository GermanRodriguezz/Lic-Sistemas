package Parciales;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

//Una empresa de transporte modela su red logística con un grafo no dirigido. 
//Cada vértice es una Ciudad, con un nombre (por ejemplo, "Buenos Aires") y un límiteDePeso opcional (por ejemplo, 30). 
//Si una ciudad no tiene límite, no restringe la carga. 
//Cada arista es una ruta y tiene asociado el peso máximo que se puede transportar por ella.

//La carga máxima de un camino es el menor valor entre los pesos máximos de sus rutas y los límites de peso de sus ciudades que tengan límite.

//Consigna: dadas una ciudad origen y una ciudad destino, 
//diseñe un algoritmo que encuentre el camino por el que se puede transportar 
//la máxima carga posible. Debe devolver el camino y su carga máxima
public class Parcial1raFechaRedic {
	private class Resultado{
		private List<String> ciudades;
		private int pesoMax;
		
		public Resultado() {
			this.ciudades= new LinkedList<String>();
			this.pesoMax=-1;
		}
		
		public List<String> getCamino(){
			return this.ciudades;
		}
		
		public void setCamino(List<String> camino) {
			this.ciudades=camino;
		}
		
		public int getPesoMax() {
			return this.pesoMax;
		}
		
		public void setPesoMax(int p) {
			this.pesoMax=p;
		}
	}
	private class nodo{
		private String nom;
		private int peso;
		
		public nodo() {
			
		}
		public String getNombreciudad() {
			return this.nom;
		}
		public Integer getPeso() {
			return this.peso;
		}
	}
	
	
	public Vertex<nodo> buscar(Graph<nodo> grafo,String city){
		Vertex<nodo> v= null;
		Iterator<Vertex<nodo>> it = grafo.getVertices().iterator();
		while (it.hasNext() && v==null) {
			Vertex<nodo> actual= it.next();
			if (actual.getData().getNombreciudad().equals(city)) {
				v=actual;
			}
		}
		return v;
	}
	
	private void dfs(Graph<nodo> grafo, Vertex<nodo> origen,Vertex<nodo>destino,boolean [] marca, List<String>caminoact,int pesoact,Resultado max) {
		marca[origen.getPosition()]=true;
		
		if (origen.equals(destino)) {
			if (pesoact > max.getPesoMax()) {
				max.setPesoMax(pesoact);
				max.setCamino(new LinkedList<String>(caminoact));
			}
		}
		else {
			for (Edge<nodo> arista : grafo.getEdges(origen)) {
				Vertex<nodo> ver = arista.getTarget();
				if (!marca[ver.getPosition()]) {
					
					int nuevopeso= pesoact;
					
					if (arista.getWeight() < nuevopeso) {
						nuevopeso = arista.getWeight();
					}
					if (ver.getData().getPeso() != null && ver.getData().getPeso() < nuevopeso) {
						nuevopeso = ver.getData().getPeso();
					}
					if (nuevopeso > max.getPesoMax()) {
						caminoact.add(ver.getData().getNombreciudad());
						dfs(grafo, ver, destino, marca, caminoact, nuevopeso, max);
						caminoact.remove(caminoact.size()-1);
						marca[ver.getPosition()]= false;
					}
					
				}
			}
		}
		
	}
	
	public Resultado resolver(Graph<nodo> grafo, String origen, String destino) {
		
		Resultado dato = new Resultado();
		
		if (grafo != null && !grafo.isEmpty()) {
			
			
			Vertex<nodo> or = buscar(grafo, origen);
			Vertex<nodo> des = buscar(grafo, destino);
			
			if (or != null && des != null) {
				
				List<String> caminoact= new LinkedList<>();
				boolean [] marca = new boolean [grafo.getSize()];
				
				int pesoinicial= Integer.MAX_VALUE;
				if (or.getData().getPeso() != null) {
					pesoinicial=or.getData().getPeso();
					dfs(grafo,or,des,marca,caminoact,pesoinicial,dato);
				}
				
			}
			
		}
		return dato;
		
	}
	
}
