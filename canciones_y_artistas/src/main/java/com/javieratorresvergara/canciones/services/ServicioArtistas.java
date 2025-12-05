package com.javieratorresvergara.canciones.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.javieratorresvergara.canciones.models.Artista;
import com.javieratorresvergara.canciones.repositories.RepositorioArtistas;

@Service
public class ServicioArtistas {

    @Autowired
    private RepositorioArtistas repoArtistas;

    public List<Artista> obtenerTodosLosArtistas() {
        return (List<Artista>)repoArtistas.findAll();
    }

    public Artista obtenerArtistaPorId(Long id) {
        return repoArtistas.findById(id).orElse(null);
    }

    public Artista agregarArtista(Artista artista) {
        return repoArtistas.save(artista);
    }
}
