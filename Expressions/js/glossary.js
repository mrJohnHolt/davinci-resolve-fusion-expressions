const userCardTemplate = document.querySelector('[data-user-template]');
const userCardContainer = document.querySelector('[data-user-card-container]');

fetch("data/expressions.json")
.then(res => res.json())
    .then(data => {
        data.forEach(user => {
            const glossary = userCardTemplate.content.cloneNode(true).children[0]
            const header = glossary.querySelector("[data-desc]")
            const body = glossary.querySelector("[data-code]")
            console.log(body)
            header.textContent = user.description
            body.textContent = user.example
            userCardContainer.append(glossary)
            // console.log(user)
        })
    
    })

    // this javascript loads the json data onto an html page, however the html page data can not be accessed. Looking at the html page source only the template is visible and not the data. 