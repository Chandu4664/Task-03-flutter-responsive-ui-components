import 'package:flutter/material.dart';
import '../models/feed_item.dart';

const List<FeedItem> mockFeedItems = [
  FeedItem(
    id: 'item-1',
    title: 'Adaptive Grid Systems',
    category: 'Layout',
    summary: 'Scale seamlessly from 360dp phones to 1024dp tablets using LayoutBuilder.',
    details:
        'Using LayoutBuilder constraints instead of hard-coded screen widths lets components '
        'adapt cleanly inside split-screen mode, foldables, and tablet master-detail views.',
    rating: 4.9,
    readTime: '4 min',
    accentColor: Color(0xFF4F46E5),
    icon: Icons.grid_view_rounded,
  ),
  FeedItem(
    id: 'item-2',
    title: 'Semantic Theme Tokens',
    category: 'Theming',
    summary: 'Centralized color, spacing, and typography tokens for instant Light/Dark switching.',
    details:
        'Define surface, muted, primary, and radius tokens once so every custom component '
        'automatically maintains contrast and visual harmony across both brightness modes.',
    rating: 4.8,
    readTime: '3 min',
    accentColor: Color(0xFF0EA5E9),
    icon: Icons.palette_rounded,
  ),
  FeedItem(
    id: 'item-3',
    title: 'Tactile Micro-Interactions',
    category: 'Motion',
    summary: 'Press-scale buttons, Hero transitions, and animated toggles for responsive feedback.',
    details:
        'Short 120–320ms spring and ease-out animations communicate state changes without '
        'slowing down navigation or causing layout jank on mid-range mobile hardware.',
    rating: 4.7,
    readTime: '5 min',
    accentColor: Color(0xFF10B981),
    icon: Icons.auto_awesome_rounded,
  ),
  FeedItem(
    id: 'item-4',
    title: 'Fluid Typography Scaling',
    category: 'Layout',
    summary: 'Proportional font scaling via MediaQuery with safe min/max clamps.',
    details:
        'Clamping text scale factors ensures headings remain impactful on large screens while '
        'preventing overflow and awkward wrapping on compact 320–360dp viewports.',
    rating: 4.8,
    readTime: '3 min',
    accentColor: Color(0xFFF59E0B),
    icon: Icons.text_fields_rounded,
  ),
];
