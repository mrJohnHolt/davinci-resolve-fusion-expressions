window.onload = function () {
	// console.log('loaded')
	document.querySelectorAll(".code").forEach((item, _index) => {
		item.addEventListener("click", async (event) => {
			if (!navigator.clipboard) {
				// Clipboard API not available
				return;
			}
			try {
				await navigator.clipboard.writeText(event.target.innerText);
				console.log(event.target.innerText)
	
			} catch (err) {
				console.error("Failed to copy!", err);
			}
		});
	});
	
}
// this javascript file is used to copy the expressions on the static glossary page. for some reason it does not work on the json loaded content.
	









