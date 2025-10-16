package fun.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ViewController {
 
	@GetMapping(value = "/")
	public String getUserVerfication() {
		return "record";
	}
	
	
	@GetMapping(value = "index")
	public String index() {
		return "index";
	}
	
	@GetMapping(value = "dashboard")
	public String dashboard() {
		return "dashboard";
	}
}
