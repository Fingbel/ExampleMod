(function () {
  'use strict';

  function ready(fn) {
    if (document.readyState !== 'loading') fn();
    else document.addEventListener('DOMContentLoaded', fn);
  }

  ready(function () {
    // Filtre de la navigation latérale
    var filter = document.getElementById('nav-filter');
    if (filter) {
      filter.addEventListener('input', function () {
        var q = filter.value.trim().toLowerCase();
        document.querySelectorAll('.site-nav .nav-group').forEach(function (group) {
          var visible = 0;
          group.querySelectorAll('.nav-link').forEach(function (link) {
            var match = !q || link.textContent.toLowerCase().indexOf(q) !== -1;
            link.parentElement.hidden = !match;
            if (match) visible++;
          });
          group.hidden = visible === 0;
        });
      });
    }

    // Menu mobile
    var toggle = document.querySelector('.nav-toggle');
    if (toggle) {
      toggle.addEventListener('click', function () {
        var open = document.body.classList.toggle('nav-open');
        toggle.setAttribute('aria-expanded', open ? 'true' : 'false');
      });
    }

    var content = document.querySelector('.content');
    if (!content) return;

    // Sommaire de la page (h2 et h3) + surlignage au défilement
    var toc = document.getElementById('toc');
    var tocAside = document.querySelector('.page-toc');
    var headings = content.querySelectorAll('article h2, article h3');

    if (toc && tocAside) {
      if (headings.length === 0) {
        tocAside.hidden = true;
      } else {
        var list = document.createElement('ul');
        headings.forEach(function (heading, index) {
          if (!heading.id) heading.id = 'section-' + index;
          var li = document.createElement('li');
          li.className = heading.tagName === 'H3' ? 'toc-h3' : 'toc-h2';
          var a = document.createElement('a');
          a.href = '#' + heading.id;
          a.textContent = heading.textContent;
          li.appendChild(a);
          list.appendChild(li);
        });
        toc.appendChild(list);

        if ('IntersectionObserver' in window) {
          var links = Array.prototype.slice.call(toc.querySelectorAll('a'));
          var byId = {};
          links.forEach(function (link) {
            var id = link.getAttribute('href').slice(1);
            var el = document.getElementById(id);
            if (el) byId[id] = link;
          });
          var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
              if (!entry.isIntersecting) return;
              links.forEach(function (l) { l.classList.remove('active'); });
              var link = byId[entry.target.id];
              if (link) link.classList.add('active');
            });
          }, { rootMargin: '-10% 0px -80% 0px', threshold: 0 });
          headings.forEach(function (h) {
            if (byId[h.id]) observer.observe(h);
          });
        }
      }
    }

    // Bouton « Copier » sur les blocs de code
    content.querySelectorAll('pre').forEach(function (pre) {
      var code = pre.querySelector('code');
      var btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'copy-button';
      btn.textContent = 'Copier';
      btn.addEventListener('click', function () {
        var text = code ? code.innerText : pre.innerText;
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(text).then(function () {
            btn.textContent = 'Copié !';
            setTimeout(function () { btn.textContent = 'Copier'; }, 1500);
          });
        }
      });
      pre.classList.add('has-copy');
      pre.appendChild(btn);
    });
  });
})();
