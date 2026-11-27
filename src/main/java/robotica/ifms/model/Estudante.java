package robotica.ifms.model;

import java.util.ArrayList;
import java.util.List;

public class Estudante {

	private Long id;
	private String nome;
	private String minibio;
	private String foto;
	private String email;
	private String senhaHash;
	private boolean ativo = true;
	private List<Participacao> participacoes = new ArrayList<>();

	public Estudante() {
	}

	public Estudante(Long id, String nome, String minibio, String foto) {
		this.id = id;
		this.nome = nome;
		this.minibio = minibio;
		this.foto = foto;
	}

	public Estudante(Long id, String nome, String minibio, String foto, String email, String senhaHash, boolean ativo) {
		this.id = id;
		this.nome = nome;
		this.minibio = minibio;
		this.foto = foto;
		this.email = email;
		this.senhaHash = senhaHash;
		this.ativo = ativo;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getNome() {
		return nome;
	}

	public void setNome(String nome) {
		this.nome = nome;
	}

	public String getMinibio() {
		return minibio;
	}

	public void setMinibio(String minibio) {
		this.minibio = minibio;
	}

	public String getFoto() {
		return foto;
	}

	public void setFoto(String foto) {
		this.foto = foto;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getSenhaHash() {
		return senhaHash;
	}

	public void setSenhaHash(String senhaHash) {
		this.senhaHash = senhaHash;
	}

	public boolean isAtivo() {
		return ativo;
	}

	public void setAtivo(boolean ativo) {
		this.ativo = ativo;
	}

	public List<Participacao> getParticipacoes() {
		return participacoes;
	}

	public void setParticipacoes(List<Participacao> participacoes) {
		this.participacoes = participacoes != null ? participacoes : new ArrayList<>();
	}
}
