package com.FSD2project.Project.controller;

import com.FSD2project.Project.model.Bank;
import com.FSD2project.Project.repository.BankRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class BankController {

    private final BankRepository bankRepository;

    public BankController(BankRepository bankRepository) {
        this.bankRepository = bankRepository;
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/banks";
    }

    @GetMapping("/banks")
    public String showForm(Model model, @RequestParam(value = "editId", required = false) Integer editId) {
        Bank editAccount = null;
        if (editId != null) {
            editAccount = bankRepository.findById(editId).orElse(null);
            if (editAccount == null) {
                model.addAttribute("Message", "Account not found for ID: " + editId);
            }
        }
        model.addAttribute("editAccount", editAccount);
        return "bank";
    }

    @GetMapping("/banks/list")
    public String showAccounts(Model model) {
        model.addAttribute("accounts", bankRepository.findAllByOrderByIdAsc());
        return "accounts";
    }

    @PostMapping("/banks/create")
    public String createAccount(@RequestParam String accountNumber,
                                @RequestParam String holderName,
                                @RequestParam String accountType,
                                @RequestParam(defaultValue = "0.0") double balance,
                                RedirectAttributes redirectAttributes) {
        try {
            Bank account = new Bank();
            account.setAccountNumber(accountNumber);
            account.setHolderName(holderName);
            account.setAccountType(accountType);
            account.setBalance(balance);
            bankRepository.save(account);
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("Message", "Insert Error: " + e.getMessage());
        }
        return "redirect:/banks/list";
    }

    @PostMapping("/banks/update")
    public String updateAccount(@RequestParam int id,
                                @RequestParam String accountNumber,
                                @RequestParam String holderName,
                                @RequestParam String accountType,
                                @RequestParam double balance,
                                RedirectAttributes redirectAttributes) {
        try {
            Bank account = bankRepository.findById(id)
                    .orElseThrow(() -> new IllegalArgumentException("Invalid account ID: " + id));
            account.setAccountNumber(accountNumber);
            account.setHolderName(holderName);
            account.setAccountType(accountType);
            account.setBalance(balance);
            bankRepository.save(account);
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("Message", "Update Error: " + e.getMessage());
        }
        return "redirect:/banks/list";
    }

    @PostMapping("/banks/delete/{id}")
    public String deleteAccount(@PathVariable int id, RedirectAttributes redirectAttributes) {
        try {
            bankRepository.deleteById(id);
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("Message", "Delete Error: " + e.getMessage());
        }
        return "redirect:/banks/list";
    }
}