(function () {
    if (window.Prism && Prism.languages.swift) {
        Prism.languages.insertBefore('swift', 'keyword', {
            'label': /^[a-zA-Z_]\w*:(?=\s)/m
        });
    }
})();
