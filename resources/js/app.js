// -------------------
// Bootstrap
// -------------------
import './bootstrap';

// -------------------
// Alpine Setup
// -------------------
import Alpine from 'alpinejs';

window.Alpine = Alpine;

// =======================================================
// GLOBAL MENU REGISTRY (fixes accordion + active state)
// =======================================================
window.__menuRegistry = {
    activeKey: null,
    menus: {}
};

// =======================================================
// LAYOUT STATE (Sidebar only – no theme)
// =======================================================
window.layout = function () {
    return {

        // -------------------
        // Sidebar State
        // -------------------
        collapsed: false,

        // -------------------
        // INIT
        // -------------------
        init() {

            // Restore sidebar state from localStorage
            const sidebar = localStorage.getItem('sidebar_collapsed');
            if (sidebar !== null) {
                this.collapsed = sidebar === 'true';
            }

            // Always ensure dark mode is disabled
            document.documentElement.classList.remove('dark');
        },

        // -------------------
        // SIDEBAR TOGGLE
        // -------------------
        toggleSidebar() {
            this.collapsed = !this.collapsed;
            localStorage.setItem('sidebar_collapsed', this.collapsed);
        }
    };
};

// =======================================================
// MENU STATE MANAGER
// =======================================================
window.menuState = function (key, routeMatch = false) {
    return {

        // -------------------
        // STATE
        // -------------------
        open: false,
        hover: false,
        key: key,

        // -------------------
        // INIT
        // -------------------
        init() {

            // register menu
            window.__menuRegistry.menus[key] = this;

            // restore state
            const saved = localStorage.getItem('menu_' + key);

            if (saved !== null) {
                this.open = saved === 'true';
            }

            // AUTO OPEN if route matches
            if (routeMatch) {
                this.open = true;
                window.__menuRegistry.activeKey = key;
            }
        },

        // -------------------
        // CHECK ACTIVE STATE
        // -------------------
        isActive() {
            return window.__menuRegistry.activeKey === key;
        },

        // -------------------
        // TOGGLE (ACCORDION FIX)
        // -------------------
        toggle() {

            const willOpen = !this.open;

            // close all other menus
            Object.keys(window.__menuRegistry.menus).forEach(menuKey => {
                const menu = window.__menuRegistry.menus[menuKey];
                if (menuKey !== key && menu) {
                    menu.open = false;
                }
            });

            this.open = willOpen;

            if (willOpen) {
                window.__menuRegistry.activeKey = key;
            } else if (window.__menuRegistry.activeKey === key) {
                window.__menuRegistry.activeKey = null;
            }

            localStorage.setItem('menu_' + key, this.open);
        }
    };
};

// =======================================================
// CART STORE — single reactive source of truth for the badge
// =======================================================
document.addEventListener('alpine:init', () => {
    Alpine.store('cart', { count: 0 });
});

// =======================================================
// CART ADD — intercept all add-to-cart form submissions
// =======================================================
document.addEventListener('submit', function (e) {
    const form = e.target;
    if (!form.action || !form.action.includes('/cart/add')) return;

    e.preventDefault();

    const btn          = form.querySelector('[type="submit"]');
    const originalHtml = btn ? btn.innerHTML : null;

    if (btn) {
        btn.disabled  = true;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i> Adding...';
    }

    fetch(form.action, {
        method : 'POST',
        body   : new FormData(form),
        headers: {
            'X-Requested-With': 'XMLHttpRequest',
            'Accept'          : 'application/json',
        },
    })
        .then(r => r.json())
        .then(data => {
            if (data.success) {
                Alpine.store('cart').count = data.count;
            }
        })
        .catch(() => {})
        .finally(() => {
            if (btn) {
                btn.disabled  = false;
                btn.innerHTML = originalHtml;
            }
        });
});

// =======================================================
// PRODUCT CARD CART CONTROLS
// Handles the add button and quantity stepper rendered by the shared
// product card partial. Uses the cart add and set-quantity endpoints and
// keeps the Alpine state on each card in sync.
// =======================================================
(function () {
    const csrf = () => {
        const el = document.querySelector('meta[name="csrf-token"]');
        return el ? el.content : '';
    };

    // Read/write the Alpine state bound to a card wrapper
    const cardState = (wrap) => {
        const root = wrap.closest('[x-data]');
        return root && root._x_dataStack ? root._x_dataStack[0] : null;
    };

    const post = (url, body) =>
        fetch(url, {
            method: 'POST',
            headers: {
                'X-Requested-With': 'XMLHttpRequest',
                'X-CSRF-TOKEN': csrf(),
                'Accept': 'application/json',
            },
            body,
        }).then((r) => r.json());

    const syncCount = (data) => {
        if (data && typeof data.count !== 'undefined' && window.Alpine) {
            Alpine.store('cart').count = data.count;
        }
    };

    document.addEventListener('click', function (e) {
        const wrap = e.target.closest('.js-card-cart');
        if (!wrap) return;

        const addBtn = e.target.closest('.js-cart-add');
        const incBtn = e.target.closest('.js-cart-inc');
        const decBtn = e.target.closest('.js-cart-dec');
        if (!addBtn && !incBtn && !decBtn) return;

        e.preventDefault();

        const productId = wrap.dataset.productId;
        const addUrl = wrap.dataset.addUrl;
        const setUrl = wrap.dataset.setUrl;
        const state = cardState(wrap);
        if (!state) return;

        // Add to cart: quantity 1, then switch to stepper
        if (addBtn) {
            const fd = new FormData();
            fd.append('product_id', productId);
            fd.append('quantity', '1');
            addBtn.disabled = true;
            post(addUrl, fd)
                .then((data) => {
                    if (data && data.success) {
                        state.qty = 1;
                        state.inCart = true;
                        syncCount(data);
                    }
                })
                .finally(() => {
                    addBtn.disabled = false;
                });
            return;
        }

        // Increment
        if (incBtn) {
            const next = (parseInt(state.qty, 10) || 1) + 1;
            const fd = new FormData();
            fd.append('product_id', productId);
            fd.append('quantity', String(next));
            post(setUrl, fd).then((data) => {
                if (data && data.success) {
                    state.qty = next;
                    syncCount(data);
                }
            });
            return;
        }

        // Decrement (floor at 1; removal happens on the cart page)
        if (decBtn) {
            const current = parseInt(state.qty, 10) || 1;
            if (current <= 1) return;
            const next = current - 1;
            const fd = new FormData();
            fd.append('product_id', productId);
            fd.append('quantity', String(next));
            post(setUrl, fd).then((data) => {
                if (data && data.success) {
                    state.qty = next;
                    syncCount(data);
                }
            });
        }
    });
})();

// =======================================================
// START ALPINE
// =======================================================
Alpine.start();