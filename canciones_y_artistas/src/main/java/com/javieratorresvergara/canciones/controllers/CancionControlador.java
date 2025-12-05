package com.javieratorresvergara.canciones.controllers;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javieratorresvergara.canciones.models.Artista;
import com.javieratorresvergara.canciones.models.Cancion;
import com.javieratorresvergara.canciones.services.ServicioArtistas;
import com.javieratorresvergara.canciones.services.ServicioCanciones;

import jakarta.validation.Valid;

@Controller
public class CancionControlador {
    
    @Autowired
    private ServicioCanciones servicioCanciones;

    @Autowired
    private ServicioArtistas servicioArtistas;

    // agregar lista de artistas al modelo
    @GetMapping("/canciones/formulario/agregar")
    public String formularioAgregarCancion(@ModelAttribute("cancion") Cancion cancion, Model model) {
    model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
    return "agregarCancion.jsp";
}


    //Procesar agregar cancion
    @PostMapping("/canciones/procesa/agregar")
    public String procesarAgregarCancion(@ModelAttribute("cancion") Cancion cancion, @RequestParam("idArtista") Long idArtista) {
    Artista artista = servicioArtistas.obtenerArtistaPorId(idArtista);
    cancion.setArtista(artista);
    servicioCanciones.agregarCancion(cancion);
    return "redirect:/canciones";
}



    @GetMapping("/canciones")
    public String despStringlayCanciones(Model model) {
        model.addAttribute("listaCanciones", this.servicioCanciones.obtenerTodasLasCanciones());
        return "canciones.jsp";
    }

    @GetMapping("/canciones/detalle/{id}")
    public String desplegarDetalleCancion(@PathVariable("id") Long id, Model model) {
        model.addAttribute("cancion", this.servicioCanciones.obtenerCancionPorId(id));
        return "detalleCancion.jsp";
    }

    

    @GetMapping("/canciones/formulario/editar/{id}")
    public String formularioEditarCancion(Model model, @PathVariable("id") Long id) {
        model.addAttribute("cancion", this.servicioCanciones.obtenerCancionPorId(id));
        return "editarCancion.jsp";
    }

    @PutMapping("/canciones/procesa/editar")
    public String actualizarCancion (@Valid @ModelAttribute ("cancion") Cancion cancion,
    BindingResult result) {
        if (result.hasErrors()) {
            return "editarCancion.jsp";
        }
        this.servicioCanciones.actualizaCancion(cancion);
        return "redirect:/canciones/detalle/" + cancion.getId();
    }

    @DeleteMapping("/canciones/eliminar/{id}")
    public String eliminar (@PathVariable("id") Long id) {
        this.servicioCanciones.eliminarCancion(id);
            return "redirect:/canciones";
    }

    

}