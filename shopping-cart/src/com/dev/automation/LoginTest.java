package com.dev.automation;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import io.github.bonigarcia.wdm.WebDriverManager;

public class LoginTest {
    public static void main(String[] args) {

        // Step 1: Setup ChromeDriver automatically
        WebDriverManager.chromedriver().setup();

        // Step 2: Open Chrome browser
        WebDriver driver = new ChromeDriver();

        // Step 3: Maximize browser
        driver.manage().window().maximize();

        // Step 4: Open your E-Shop login page
        driver.get("http://localhost:8089/shopping-cart/login.jsp");

        // Step 5: Enter username
        WebElement username = driver.findElement(By.name("username"));
        username.sendKeys("dev@gmail.com");

        // Step 6: Enter password
        WebElement password = driver.findElement(By.name("password"));
        password.sendKeys("dev");

        // Step 7: Select user type
        WebElement usertype = driver.findElement(By.name("usertype"));
        usertype.sendKeys("admin");

        // Step 8: Click login button
        WebElement loginBtn = driver.findElement(By.xpath("//button[text()='Login']"));
        loginBtn.click();

        // Step 9: Optional: wait 5 seconds to see result
        try { Thread.sleep(5000); } catch (InterruptedException e) { e.printStackTrace(); }

        // Step 10: Close browser
        driver.quit();
    }
}
