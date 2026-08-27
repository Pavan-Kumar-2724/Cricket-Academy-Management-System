//package com.nit.controller;
//
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.ModelAttribute;
//import org.springframework.web.bind.annotation.PathVariable;
//import org.springframework.web.bind.annotation.PostMapping;
//
//
//import com.nit.entity.Cricketer;
//import com.nit.service.CricketerService;
//
//@Controller
//public class CricketAcadamyController {
//	
//	@Autowired
//	private CricketerService service;
//	
//	//welcome
//     @GetMapping("/")
//     public String showWelcome() {
//    	 return "welcome";
//     }
//     
//     //open registration form
//     @GetMapping("/cricketer/register")
//     public String registerPage(Model model) {
//    	 model.addAttribute("cricketer",new Cricketer());
//    	 
//    	 return "register";
//     }
//     
//     //save cricketer
//     @PostMapping("/cricketer/save")
//     public String saveCricketer(@ModelAttribute("cricketer") Cricketer crick) {
//    	 
//    	 service.saveCricketer(crick);
//    	 return "redirect:/cricketer/all";
//     }
//     //Display Cricketers
//     @GetMapping("/cricketer/all")
//     public String getAllCricketers(Model model) {
//    	 model.addAttribute("cricketer",service.getAllCricketers());
//    	 return "cricekter";
//     }
//     
//     //edit Cricketer
//     @GetMapping("/cricketer/edit/{id}")
//     public String editCricketer(@PathVariable Integer playerId,Model model) {
//    	 model.addAttribute("cricketer",service.getCricekterById(playerId));
//    	 return "edit";
//    	 
//     }
//   @PostMapping("/cricketer/update")
//   public String updateCricketer(@ModelAttribute Cricketer crick) {
//	   service.updateCricketer(crick);
//	   return "redirect:/cricketer/all";
//	
//   }
//   
//   @PostMapping("/cricketer/delete")
//   public String deleteCricketer(@PathVariable Integer playerId) {
//	   
//	   service.deleteCricketer(playerId);
//	   return "redirect:/cricketer/all";
//	   
//   }
// 	
//
//}
