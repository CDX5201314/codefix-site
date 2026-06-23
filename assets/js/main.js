// Contact form handler
document.getElementById('contactForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    const btn = this.querySelector('button[type="submit"]');
    const originalText = btn.innerHTML;
    btn.innerHTML = currentLang === 'zh-CN' ? '⏳ 发送中...' : '⏳ Sending...';
    btn.disabled = true;

    const name = document.getElementById('name').value;
    const email = document.getElementById('email').value;
    const service = document.getElementById('service').value;
    const desc = document.getElementById('description').value;

    const serviceLabels = {
        'bug': 'Bug 修复 / Bug Fix',
        'feature': '功能开发 / Feature Dev',
        'refactor': '代码重构 / Refactoring',
        'perf': '性能优化 / Performance',
        'project': '整包项目 / Full Project',
        'other': '其他 / Other'
    };

    // Build data for both Formspree and mailto
    const formData = {
        name,
        email,
        service: serviceLabels[service] || service,
        description: desc,
        lang: currentLang,
        source: 'CodeFix'
    };

    // Try Formspree first
    try {
        const response = await fetch('https://formspree.io/f/REPLACE_WITH_YOUR_FORM_ID', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
            body: JSON.stringify(formData)
        });
        if (response.ok) {
            showToast(currentLang === 'zh-CN'
                ? '✅ 发送成功！我会在1小时内联系你'
                : '✅ Sent! I will reply within 1 hour');
            this.reset();
            btn.innerHTML = originalText;
            btn.disabled = false;
            return;
        }
    } catch(e) {
        // Formspree failed, try mailto fallback
    }

    // Mailto fallback
    const subject = encodeURIComponent(`[CodeFix 咨询] ${name} - ${serviceLabels[service] || service}`);
    const body = encodeURIComponent(
        `姓名/Name: ${name}\n` +
        `联系方式/Contact: ${email}\n` +
        `服务类型/Service: ${serviceLabels[service] || service}\n` +
        `需求描述/Description:\n${desc}\n\n---\n发送自 CodeFix`
    );
    window.location.href = `mailto:2165722671@qq.com?subject=${subject}&body=${body}`;
    showToast(currentLang === 'zh-CN'
        ? '📧 邮件客户端已打开，发送即可'
        : '📧 Email client opened for you');
    btn.innerHTML = originalText;
    btn.disabled = false;
});

function showToast(msg) {
    const existing = document.querySelector('.toast');
    if (existing) existing.remove();
    const toast = document.createElement('div');
    toast.className = 'toast';
    toast.textContent = msg;
    Object.assign(toast.style, {
        position: 'fixed', bottom: '24px', left: '50%', transform: 'translateX(-50%)',
        background: '#1a1a28', color: '#e8e8f0', padding: '16px 24px',
        borderRadius: '12px', border: '1px solid rgba(255,255,255,0.1)',
        fontSize: '15px', zIndex: '9999', boxShadow: '0 8px 32px rgba(0,0,0,0.5)',
        opacity: '0', transition: 'opacity 0.3s'
    });
    document.body.appendChild(toast);
    requestAnimationFrame(() => toast.style.opacity = '1');
    setTimeout(() => {
        toast.style.opacity = '0';
        setTimeout(() => toast.remove(), 300);
    }, 4000);
}

// Close mobile menu on link click
document.querySelectorAll('.nav-links a').forEach(a => {
    a.addEventListener('click', () => {
        document.getElementById('navLinks').classList.remove('show');
    });
});

// Scroll reveal animation
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
        }
    });
}, { threshold: 0.1 });

document.querySelectorAll('.service-card, .pricing-card, .portfolio-card').forEach(el => {
    el.style.opacity = '0';
    el.style.transform = 'translateY(30px)';
    el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
    observer.observe(el);
});

console.log('%c CodeFix 🚀 ', 'background:#6c5ce7;color:#fff;font-size:20px;font-weight:bold;padding:8px 16px;border-radius:8px;');
console.log('%c 代码有问题？找我就对了 ', 'color:#a29bfe;font-size:14px;');
