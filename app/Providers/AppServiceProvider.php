<?php

/* -------------------
   AppServiceProvider. Wires the platform view location, shares site
   contact details with every public facing view, exposes the admin
   topbar badge counts, and registers the kes() Blade directive used
   to print prices in the site's single currency, Kenyan Shillings.
------------------- */

namespace App\Providers;

use App\Models\Core\Setting;
use Illuminate\Support\Facades\Blade;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * -------------------
     * Register Services
     * -------------------
     */
    public function register(): void
    {
        // -------------------
        // Set Public Path to Root
        // -------------------
        $this->app->bind('path.public', function () {
            return base_path();
        });
    }

    /**
     * -------------------
     * Bootstrap Services
     * -------------------
     */
    public function boot(): void
    {
        // -------------------
        // Add Platform Views
        // -------------------
        // This does NOT override Laravel defaults
        // It EXTENDS them safely
        //
        // Priority:
        // 1. platform/
        // 2. resources/views/
        // -------------------
        View::addLocation(base_path('platform'));

        // -------------------
        // Site contact and social details - shared with every
        // frontend and client view through the $site variable.
        // -------------------
        View::composer(['frontend.*', 'client.*'], function ($view) {
            $view->with([
                'site' => Setting::siteContact(),
            ]);
        });

        // ---------------
        // Admin topbar badge counts - new inquiries and pending visit
        // bookings, plus today's visitor count.
        // ---------------
        View::composer(['manage.partials.topbar', 'manage.partials.sidebar'], function ($view) {
            $adminId = auth()->id();

            if (!$adminId) {
                $view->with([
                    'unreadMessages'      => 0,
                    'openTickets'         => 0,
                    'unreadNotifications' => 0,
                    'recentNotifications' => collect(),
                    'todayVisitors'       => 0,
                ]);
                return;
            }

            $unreadMessages = DB::table('su_property_inquiries')
                ->where('status', 'new')
                ->count();

            $openTickets = DB::table('su_visit_bookings')
                ->where('status', 'pending')
                ->count();

            // ---------------
            // Visitor badge - count visits since admin last viewed the visitors log page
            // ---------------
            $lastViewed = DB::table('su_settings')
                ->where('setting_key', 'visitors_log_last_viewed_at')
                ->value('setting_value');

            $todayVisitors = DB::table('su_visitors_logs')
                ->when($lastViewed, fn ($q) => $q->where('visit_time', '>', $lastViewed))
                ->count();

            $view->with([
                'unreadMessages'      => $unreadMessages,
                'openTickets'         => $openTickets,
                'unreadNotifications' => 0,
                'recentNotifications' => collect(),
                'todayVisitors'       => $todayVisitors,
            ]);
        });

        // -------------------
        // @kes($amount) - print a number formatted as Kenyan Shillings
        // Usage: @kes($property->price)
        // -------------------
        Blade::directive('kes', function ($expression) {
            return "<?php echo \\App\\Models\\Core\\Setting::get('currency_symbol', 'KES') . ' ' . number_format((float)({$expression}), 0); ?>";
        });
    }
}
