<?php

/* -------------------
   Sitemap controller. Builds a single sitemap.xml covering every
   static page, property category, location, agent profile, property
   listing and blog post, so search engines and answer engines can
   discover the full site.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use App\Models\Core\Page;
use App\Models\Core\Property;
use App\Models\Core\PropertyCategory;
use App\Models\Core\Town;
use App\Models\Frontend\Blog;
use Illuminate\Http\Response;

class SitemapController extends Controller
{
    public function index(): Response
    {
        $urls = collect();

        $static = [
            ['loc' => route('frontend.home'), 'priority' => '1.0'],
            ['loc' => route('frontend.properties'), 'priority' => '0.9'],
            ['loc' => route('frontend.property-categories'), 'priority' => '0.8'],
            ['loc' => route('frontend.locations'), 'priority' => '0.8'],
            ['loc' => route('frontend.agents'), 'priority' => '0.6'],
            ['loc' => route('frontend.about'), 'priority' => '0.6'],
            ['loc' => route('frontend.contact'), 'priority' => '0.5'],
            ['loc' => route('frontend.faq'), 'priority' => '0.5'],
            ['loc' => route('frontend.blog'), 'priority' => '0.6'],
            ['loc' => route('frontend.mortgage-calculator'), 'priority' => '0.4'],
        ];
        $urls = $urls->concat($static);

        foreach (PropertyCategory::activeOrdered()->get() as $category) {
            $urls->push(['loc' => route('frontend.property-categories.show', $category->slug), 'priority' => '0.7']);
        }

        foreach (Town::all() as $town) {
            $urls->push(['loc' => route('frontend.locations.show', $town->slug), 'priority' => '0.7']);
        }

        foreach (AgentProfile::active()->get() as $agent) {
            $urls->push(['loc' => route('frontend.agents.show', $agent->slug), 'priority' => '0.5']);
        }

        foreach (Property::active()->select('slug', 'updated_at')->get() as $property) {
            $urls->push([
                'loc'     => route('frontend.properties.show', $property->slug),
                'lastmod' => $property->updated_at?->toAtomString(),
                'priority' => '0.8',
            ]);
        }

        foreach (Page::active()->get() as $page) {
            $urls->push(['loc' => route('frontend.pages.show', $page->slug), 'priority' => '0.4']);
        }

        foreach (Blog::published()->select('slug', 'updated_at')->get() as $post) {
            $urls->push([
                'loc'     => route('frontend.blog.show', $post->slug),
                'lastmod' => $post->updated_at?->toAtomString(),
                'priority' => '0.5',
            ]);
        }

        $xml = view('frontend.sitemap', compact('urls'))->render();

        return response($xml, 200)->header('Content-Type', 'text/xml');
    }
}
