<?php
namespace App\Helpers;

class MenuHelper
{
    public static function render(array $items): string
    {
        $html = '<ul class="menu">';

        foreach ($items as $menu) {
            // Cek apakah menu utama memiliki url '#' (artinya ini dropdown parent)
            if ($menu['url'] === '#') {
                $html .= '<li class="dropdown">';
                $html .= '<a href="#">' . $menu['title'] . '</a>';
                $html .= '<ul>';

                // Loop children level 1
                if (isset($menu['children']) && is_array($menu['children'])) {
                    foreach ($menu['children'] as $child) {
                        // Cek apakah child ini punya children lagi (level 2)
                        $hasGrandChildren = isset($child['children']) && 
                                            $child['children'] !== null && 
                                            is_array($child['children']) && 
                                            count($child['children']) > 0;

                        if ($hasGrandChildren) {
                            // Render child dengan submenu (level 2)
                            $html .= '<li>';
                            $html .= '<a href="' . ($child['url'] ?: '#') . '">' . $child['title'] . '</a>';
                            $html .= '<ul>';
                            foreach ($child['children'] as $grandchild) {
                                $html .= '<li><a href="' . ($grandchild['url'] ?: '#') . '">' . $grandchild['title'] . '</a></li>';
                            }
                            $html .= '</ul>';
                            $html .= '</li>';
                        } else {
                            // Render child biasa (tanpa submenu)
                            $html .= '<li><a href="' . ($child['url'] ?: '#') . '">' . $child['title'] . '</a></li>';
                        }
                    }
                }

                $html .= '</ul>';
                $html .= '</li>';
            } else {
                // Menu biasa (tanpa dropdown)
                $html .= '<li>';
                $html .= '<a href="' . $menu['url'] . '">' . $menu['title'] . '</a>';
                $html .= '</li>';
            }
        }

        $html .= '</ul>';

        return $html;
    }
}