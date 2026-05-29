let http = new XMLHttpRequest();
http.open('get', 'data/expressions.json', true);
http.send();
http.onload = function(){
   if(this.readyState == 4 && this.status == 200){
      let expressions = JSON.parse(this.responseText);
      let output = "";
      for(let item of expressions){
          output += `
         
            <article class="glossary">
            <h3 class="glossary-desc">${item.description}</h3>
            <div class="bg-code">
            <button class="insert-btn" id="insert-btn">
            <code class="code" id="code">${item.example}</code>
            </button>
            </div>
         `;
      }
      document.querySelector(".expressions").innerHTML = output;
   }
}
