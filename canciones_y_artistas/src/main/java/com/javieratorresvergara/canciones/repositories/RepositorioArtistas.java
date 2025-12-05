package com.javieratorresvergara.canciones.repositories;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.javieratorresvergara.canciones.models.Artista;

@Repository
public interface RepositorioArtistas extends CrudRepository<Artista, Long> {
    @Override
    public Iterable<Artista> findAll();
}
