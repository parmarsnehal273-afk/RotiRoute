/*document.querySelectorAll(".add-btn").forEach(btn => {
    btn.onclick = () => {
        btn.classList.add("d-none");
btn.nextElementSibling.classList.remove("d-none");
}
});

document.querySelectorAll(".plus").forEach(btn => {
    btn.onclick = () => {
        let input = btn.previousElementSibling;
input.value = parseInt(input.value) + 1;
}
});

document.querySelectorAll(".minus").forEach(btn => {
    btn.onclick = () => {
        let input = btn.nextElementSibling;
if (input.value > 1) {
    input.value = parseInt(input.value) - 1;
} else {
    let box = btn.closest(".qty-box");
    box.classList.add("d-none");
    box.previousElementSibling.classList.remove("d-none");
    input.value = 1;
}
}
});*/

/* Auto date */
document.getElementById("payDate").valueAsDate = new Date();

/* Online order */
function onlineOrder(){
    alert("✅ Online Payment Order Placed Successfully!");
}

/* Captcha */
var captcha="";
function generateCaptcha() {

    captcha = Math.random().toString(36).substring(2,8).toUpperCase();
    document.getElementById("captchaText").innerText = captcha;
}
nerateCaptcha();

/* COD Order */
function codOrder(){
    let input = document.getElementById("captchaInput").value;
    if(input === captcha){
        alert("✅ Cash On Delivery Order Placed Successfully!");
        return true;
    }else{
        alert("❌ Invalid Captcha. Please try again.");
        generateCaptcha();
        return false;
    }
}





var Captcha = "";
function generateCapt() {

    Captcha = Math.random().toString(36).substring(2, 8).toUpperCase();
    document.getElementById("captchaText1").innerText = Captcha;

}
nerateCapt();

/* COD Order */
function CodOrder() {
    let input = document.getElementById("captchaInput1").value;
    if (input === Captcha) {
        alert("✅ Cash On Delivery Order Placed Successfully!");
        return true;
    } else {
        alert("❌ Invalid Captcha. Please try again.");
        generateCapt();
        return false;
    }
}










