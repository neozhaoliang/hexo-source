---
title: "List of 80 uniform polyhedra"
---

这里展示了全部 80 个 uniform polyhedra。它们是由一个 Python 脚本生成的，方法来自 Zvi Har'El 的文章 [Uniform Solution for Uniform Polyhedra](http://harel.org.il/zvi/docs/uniform.pdf)。你可以用鼠标旋转每个多面体。

<div style="width:100%; margin:1rem 0;">
  <iframe
    id="cftp-iframe"
    src="/demos/80-uniform-polyhedra.html"
    style="display:block; width:100%; border:0; border-radius:16px;"
  ></iframe>
</div>

<script>
  (() => {
    const iframe = document.getElementById("cftp-iframe");

    iframe.addEventListener("load", () => {
      const doc = iframe.contentDocument;

      const resize = () => {
        iframe.style.height = `${doc.body.scrollHeight}px`;
      };

      new ResizeObserver(resize).observe(doc.body);
      resize();
    });
  })();
</script>