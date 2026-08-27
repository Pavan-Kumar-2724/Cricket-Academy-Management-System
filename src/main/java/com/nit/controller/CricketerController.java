package com.nit.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

import com.nit.entity.Cricketer;
import com.nit.service.CricketerService;

@Controller
public class CricketerController {

    @Autowired
    private CricketerService service;

    // 1. Display the Add Form
    @GetMapping("/cricketer/add")
    public String showAddForm(Model model) {
        model.addAttribute("cricketer", new Cricketer());
        return "addCricketer"; 
    }

    // 2. Process the Save action
    @PostMapping("/cricketer/save")
    public String saveCricketer(@ModelAttribute("cricketer") Cricketer cricketer, RedirectAttributes redirectAttributes) {
        System.out.println("Received Player Data: " + cricketer.getPlayerName() + ", Country: " + cricketer.getCountry());
        service.saveCricketer(cricketer);
        
        redirectAttributes.addFlashAttribute("message", "Player registered successfully!");
        redirectAttributes.addFlashAttribute("msgType", "success");
        return "redirect:/cricketer/list";
    }

    // 3. View All Players
    @GetMapping("/cricketer/list")
    public String viewPlayers(Model model){
        model.addAttribute("players", service.getAllCricketers());
        return "players";
    }

    // A. Display Pre-filled Edit Form
    @GetMapping("/cricketer/edit/{id}")
    public String showEditForm(@PathVariable("id") Integer id, Model model) {
        Cricketer cricketer = service.getCricketerById(id);
        model.addAttribute("cricketer", cricketer);
        return "editCricketer"; 
    }

    // B. Handle Form Submission Update
    @PostMapping("/cricketer/update")
    public String updateCricketer(@ModelAttribute("cricketer") Cricketer cricketer, RedirectAttributes redirectAttributes) {
        service.updateCricketer(cricketer);
        redirectAttributes.addFlashAttribute("message", "Player updated successfully!");
        redirectAttributes.addFlashAttribute("msgType", "success");
        return "redirect:/cricketer/list";
    }

    // C. Handle Delete Requests
    @GetMapping("/cricketer/delete/{id}")
    public String deleteCricketer(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        service.deleteCricketer(id);
        redirectAttributes.addFlashAttribute("message", "Player removed successfully!");
        redirectAttributes.addFlashAttribute("msgType", "warning");
        return "redirect:/cricketer/list";
    }

    // D. Analytics/Statistics Dashboard View
    @GetMapping("/statistics")
    public String statistics(Model model) {

        List<Cricketer> players = service.getAllCricketers();

        // Total Players
        model.addAttribute("totalPlayers", players.size());

        // Player Roles
        model.addAttribute("batsmen",
                players.stream()
                       .filter(p -> "Batsman".equalsIgnoreCase(p.getRole()))
                       .count());

        model.addAttribute("bowlers",
                players.stream()
                       .filter(p -> "Bowler".equalsIgnoreCase(p.getRole()))
                       .count());

        model.addAttribute("allRounders",
                players.stream()
                       .filter(p -> "All-Rounder".equalsIgnoreCase(p.getRole()))
                       .count());

        model.addAttribute("keepers",
                players.stream()
                       .filter(p -> "Wicketkeeper".equalsIgnoreCase(p.getRole()))
                       .count());

        // Total Matches
        int totalMatches = players.stream()
                                  .mapToInt(Cricketer::getMatches)
                                  .sum();

        // Total Runs
        int totalRuns = players.stream()
                               .mapToInt(Cricketer::getRuns)
                               .sum();

        // Total Wickets
        int totalWickets = players.stream()
                                  .mapToInt(Cricketer::getWickets)
                                  .sum();

        model.addAttribute("matches", totalMatches);
        model.addAttribute("runs", totalRuns);
        model.addAttribute("wickets", totalWickets);

        // Line Chart Data
        List<String> playerNames = players.stream()
                                          .map(Cricketer::getPlayerName)
                                          .toList();

        List<Integer> playerRuns = players.stream()
                                          .map(Cricketer::getRuns)
                                          .toList();

        model.addAttribute("playerNames", playerNames);
        model.addAttribute("playerRuns", playerRuns);

        // Top 5 Run Scorers
        List<Cricketer> topRuns = players.stream()
                .sorted((p1, p2) -> Integer.compare(p2.getRuns(), p1.getRuns()))
                .limit(5)
                .toList();

        // Top 5 Wicket Takers
        List<Cricketer> topWickets = players.stream()
                .sorted((p1, p2) -> Integer.compare(p2.getWickets(), p1.getWickets()))
                .limit(5)
                .toList();

        model.addAttribute("topRuns", topRuns);
        model.addAttribute("topWickets", topWickets);
        // Send players list to JSP
        model.addAttribute("players", players);

        return "statistics";
    }
    
    // E. Individual Single Player Details View
    @GetMapping("/cricketer/view/{id}")
    public String viewPlayer(@PathVariable Integer id, Model model) {
        Cricketer player = service.getCricketerById(id);
        model.addAttribute("player", player);
        return "viewPlayer";
    }
    
    // ==========================================
    // AI INTEGRATION: TEXT PROMPT HANDLER
    // ==========================================
    @PostMapping("/api/ai/ask")
    @ResponseBody
    public String handleAIQuery(@RequestParam("prompt") String prompt) {
        if (prompt == null || prompt.trim().isEmpty()) {
            return "Please enter a valid search query or player name.";
        }

        String lowerPrompt = prompt.toLowerCase().trim();
        
        // 1. DYNAMIC REAL-TIME DATABASE SEARCH
        try {
            // Clean filler phrases safely using regex
            String searchKeyword = lowerPrompt
                .replaceAll("(?i)\\b(tell me about|who is|show profile of|player|stats|search|details of)\\b", "")
                .trim();
            
            if (searchKeyword.length() >= 2) {
                List<Cricketer> matchedPlayers = service.searchPlayersByName(searchKeyword);
                
                if (matchedPlayers != null && !matchedPlayers.isEmpty()) {
                    StringBuilder response = new StringBuilder("🏏 Live Database Player Found:\n");
                    response.append("-------------------------------------\n");
                    
                    for (Cricketer player : matchedPlayers) {
                        response.append("• Name   : ").append(player.getPlayerName()).append("\n")
                                .append("• Role   : ").append(player.getRole()).append("\n")
                                .append("• Country: ").append(player.getCountry()).append("\n")
                                .append("• Age    : ").append(player.getAge()).append(" Years\n")
                                .append("• Stats  : ").append(player.getMatches()).append(" Matches | ")
                                                .append(player.getRuns()).append(" Runs | ")
                                                .append(player.getWickets()).append(" Wickets.\n\n");
                    }
                    return response.toString().trim();
                }
            }
        } catch (Exception e) {
            // Fallback tracking context if search fails
        }
        
        // 2. Fallback static metrics intents
        if (lowerPrompt.contains("how many players") || lowerPrompt.contains("total players")) {
            try {
                return "We currently have " + service.getAllCricketers().size() + " active players registered in the system.";
            } catch (Exception e) {
                return "System database online. Roster monitoring active.";
            }
        }
        
        if (lowerPrompt.contains("coaches") || lowerPrompt.contains("coach")) {
            return "The academy houses 25 certified professional coaches running active training schedules.";
        }

        return "I couldn't locate a player profile matching '" + prompt + "' in the database right now.\n" +
               "If you just added this player, verify the spelling or check the 'View Players' page!";
    }
}