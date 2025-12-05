package com.javieratorresvergara.canciones.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.javieratorresvergara.canciones.models.Artista;
import com.javieratorresvergara.canciones.services.ServicioArtistas;


@Controller
public class ControladorArtistas {
    
    @Autowired
    private ServicioArtistas servicioArtistas;


    //LISTA DE ARTISTAS
    @GetMapping("/artistas")
    public String desplegarArtistas(Model model) {
    model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
    return "artistas.jsp";
    }



    // DETALLE ARTISTA
    @GetMapping("/artistas/detalle/{id}")
    public String desplegarDetalleArtista(@PathVariable Long idArtista, Model model) {
        Artista artista = servicioArtistas.obtenerArtistaPorId(idArtista);
        model.addAttribute("artista", artista);
        return "detalleArtista.jsp";
    }

    // FORMULARIO
    @GetMapping("/artistas/formulario/agregar")
    public String formularioAgregar(@ModelAttribute("artista") Artista artista) {
        return "agregarArtista.jsp";
    }

    // PROCESAR
    @PostMapping("/artistas/procesa/agregar")
    public String procesarAgregar(@ModelAttribute("artista") Artista artista) {
        servicioArtistas.agregarArtista(artista);
        return "redirect:/artistas";
    }
}
