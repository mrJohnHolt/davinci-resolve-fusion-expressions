const search = document.getElementById('search');
const matchList = document.getElementById('match-list');

// search expressions.json and filter it
const searchExp = async searchText => {
  const res = await fetch('data/expressions.json');
  const data = await res.json();

  // get matches to current text input ^ indicates first letter search
  let matches = data.filter(exp => {
    const regex = new RegExp(`${searchText}`, 'gi');
    return exp.example.match(regex) || exp.description.match(regex) || exp.keyword.match(regex);
      
      
      
  });
  

  if (searchText.length === 0) {
    matches = [];
    matchList.innerHTML = ''
    
  }
  outputHtml(matches);
};

// show results in HTML
const outputHtml = matches => {
  if (matches.length > 0) {
    const html = matches.map(match => `
   <div class="code card-body" >
   <h4>${match.description}</h4>
   <div><h5 class="insert" id="insert">${match.example}</h5>
   </div>
  
   <small>${match.tip}</small>

   </div>
    `).join('')

    matchList.innerHTML = html;
  }
}
search.addEventListener('input', () => searchExp(search.value));

// this javascript code is for search.html