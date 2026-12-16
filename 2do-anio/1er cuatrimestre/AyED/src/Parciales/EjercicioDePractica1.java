package Parciales;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

import tp5.grafos.src.tp5.ejercicio1.Edge;
import tp5.grafos.src.tp5.ejercicio1.Graph;
import tp5.grafos.src.tp5.ejercicio1.Vertex;

public class EjercicioDePractica1 {
	public class nodo{
		private String nombreRefugio;
		private int cantMetros;//
		
		public nodo() {
			
		}
		
		public void setCantMetros(int cant) {
			this.cantMetros = cant;
		}
		
		public void setNombre(String nom) {
			this.nombreRefugio = nom;
		}
		
		public String getNombreRefugio() {
			return this.nombreRefugio;
		}
		
		public int getCantMetros() {
			return this.cantMetros;
		}
		
	}
	
	public class Resultado{
		private List<String> lista;
		private int cantTotal;
		
		public Resultado() {
			this.lista = new LinkedList<String>();
			this.cantTotal = 0;
		}
		
		public void setLista(List<String> l) {
			this.lista = l;
		}
		
		public void setTotal(int tot) {
			this.cantTotal = tot;
		}
		
		public int getCantTotal() {
			return this.cantTotal;
		}
		
		public List<String> getLista(){
			return this.lista;
		}
		
	}
	
	private Vertex<nodo> buscar(Graph<nodo> mapa, String nombre){
		Vertex<nodo> buscado = null;
		Iterator<Vertex<nodo>> it = mapa.getVertices().iterator();
		while (it.hasNext() & buscado == null) {
			Vertex<nodo> actual = it.next();
			if (actual.getData().getNombreRefugio().equals(nombre)) {
				buscado = actual;
			}
		}
		return buscado;
	}
	
	private void dfs(Graph<nodo> mapa, boolean [] marca, Vertex<nodo> origen, Vertex<nodo> destino, int maxHoras,int maxAltitud,List<String> actual, int horasActuales,Resultado dato) {
		marca[origen.getPosition()]= true;
		actual.add(origen.getData().getNombreRefugio());
		if (origen.equals(destino)) {
		
			if (dato.getLista().size() < actual.size()) {
				dato.setLista(new LinkedList<String>(actual));
				dato.setTotal(horasActuales);
			}
			else {
				if (dato.getLista().size() == actual.size() && dato.getCantTotal() > horasActuales) {
					dato.setLista(actual);
					dato.setTotal(horasActuales);
				}
			}
		}
		else {
			for (Edge<nodo> arista : mapa.getEdges(origen)) {
				Vertex<nodo> vertice = arista.getTarget();
				if (!marca[vertice.getPosition()] && vertice.getData().getCantMetros() <= maxAltitud && horasActuales <= maxHoras) {
					dfs(mapa,marca,vertice,destino,maxHoras,maxAltitud,actual,horasActuales+arista.getWeight(),dato);
				}
			}
		}
		marca[origen.getPosition()]=false;
		actual.remove(actual.size()-1);
	}
	
	public Resultado mejorRecorrido(Graph<nodo> mapa, String origen, String destino, int maxHoras, int maxAltitud){
		List<String> mejor = new LinkedList<String>();
		Resultado dato = new Resultado();
		if (mapa != null && !mapa.isEmpty()) {
			
			Vertex<nodo> or = buscar(mapa,origen);
			Vertex<nodo> des = buscar(mapa,destino);
			
			if (or != null && des != null) {
				boolean [] marca = new boolean [mapa.getSize()];
				dfs(mapa,marca,or,des,maxHoras,maxAltitud,mejor,0,dato);
				
			}
			
		}
		return dato;
	}
	
	
}
