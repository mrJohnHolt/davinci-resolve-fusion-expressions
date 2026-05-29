window.onload = function () {
    console.log('loaded')
    document.querySelector('.insert-btn').onclick = function () {
            navigator.clipboard.writeText(document.querySelector("[.code").innerText)
                .then(function () {
                    console.log('okay')
                })
        }
    }
// attempt to copy json data after it was loaded. FAILED
