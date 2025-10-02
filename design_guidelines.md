# Design Guidelines: MoodTracker Sentiment Analytics Dashboard

## Design Approach

**Selected Approach:** Design System - Material Design for Enterprise Data Applications

**Justification:** This is a utility-focused, information-dense analytics dashboard requiring professional credibility, data clarity, and sustained usability. Material Design's emphasis on clear hierarchy, structured layouts, and proven patterns for data-heavy interfaces makes it ideal for financial sector analytics tools.

**Key Design Principles:**
1. **Data First:** Every design decision prioritizes data readability and insight extraction
2. **Professional Trust:** Visual language conveys reliability and expertise appropriate for financial analytics
3. **Cognitive Efficiency:** Reduce mental load through consistent patterns and clear information architecture
4. **Scalable Complexity:** Support both high-level overviews and detailed drill-downs

## Core Design Elements

### A. Color Palette

**Light Mode:**
- **Primary:** 220 90% 45% (Deep Professional Blue - trust, stability)
- **Secondary:** 220 15% 25% (Charcoal - text, headings)
- **Success:** 142 70% 45% (Positive sentiment indicator)
- **Warning:** 38 90% 55% (Neutral/mixed sentiment)
- **Danger:** 0 70% 50% (Negative sentiment indicator)
- **Background:** 0 0% 98% (Soft white)
- **Surface:** 0 0% 100% (Pure white cards)
- **Border:** 220 15% 90% (Subtle separation)

**Dark Mode:**
- **Primary:** 220 85% 60% (Brighter blue for visibility)
- **Secondary:** 220 10% 85% (Light gray text)
- **Success:** 142 65% 55% (Adjusted for dark backgrounds)
- **Warning:** 38 85% 60%
- **Danger:** 0 65% 60%
- **Background:** 220 20% 10% (Deep navy-black)
- **Surface:** 220 15% 14% (Elevated cards)
- **Border:** 220 15% 20% (Subtle dark borders)

### B. Typography

**Font Families:**
- **Primary:** Inter (via Google Fonts) - excellent readability for data and UI
- **Monospace:** JetBrains Mono - for numerical data, metrics, timestamps

**Type Scale:**
- **Display:** 2.5rem/3rem, font-weight: 700 (Dashboard titles)
- **H1:** 2rem/2.5rem, font-weight: 600 (Page headers)
- **H2:** 1.5rem/2rem, font-weight: 600 (Section headers)
- **H3:** 1.25rem/1.75rem, font-weight: 600 (Card titles)
- **Body:** 0.875rem/1.5rem, font-weight: 400 (Primary content)
- **Small:** 0.75rem/1.25rem, font-weight: 400 (Metadata, captions)
- **Metric:** 1.75rem/2rem, font-weight: 700, monospace (Key numbers)

### C. Layout System

**Spacing Primitives:** Use Tailwind units of 2, 4, 6, 8, 12, 16
- **Micro spacing:** p-2, gap-2 (tight component spacing)
- **Component spacing:** p-4, p-6, gap-4 (cards, buttons)
- **Section spacing:** py-8, py-12, px-8 (page sections)
- **Page margins:** px-6, px-8, px-16 (responsive container padding)

**Grid System:**
- Dashboard layout: 12-column grid with 4-column sidebar (lg+)
- Card layouts: 2-3 columns on desktop, stack on mobile
- Chart containers: Full-width within cards with 4-6 unit padding

### D. Component Library

**Navigation:**
- **Sidebar:** Fixed left navigation (280px) with collapsible sections, icon+label items
- **Top Bar:** Breadcrumbs, date range selector, user profile dropdown
- **Active States:** Subtle background (primary at 10% opacity), left border accent

**Data Display:**
- **Metric Cards:** Large number (monospace), trend indicator (+/-), sparkline mini-chart, comparative subtitle
- **Data Tables:** Sticky headers, alternating row backgrounds (subtle), sortable columns, pagination
- **Charts:** Recharts with custom tooltips, consistent color mapping (green=positive, red=negative, yellow=neutral), responsive sizing
- **Filters:** Multi-select dropdowns, date range pickers, clear/reset options

**Forms & Inputs:**
- **Text Inputs:** Border-based (not filled), focus ring in primary color
- **Date Pickers:** Calendar dropdown with range selection
- **Selects:** Searchable dropdowns for product/category selection
- Maintain consistent dark mode styling with proper contrast

**Overlays:**
- **Modals:** Centered, max-width 600px, backdrop blur
- **Tooltips:** Small, contextual, appear on hover for chart data points
- **Alerts:** Toast notifications (top-right) for actions/errors

### E. Data Visualization

**Chart Types:**
- **Line Charts:** Sentiment trends over time (dual-axis for volume + sentiment)
- **Bar Charts:** Product comparison, review volume distribution
- **Donut Charts:** Sentiment breakdown (positive/neutral/negative percentages)
- **Area Charts:** Cumulative sentiment trends

**Chart Styling:**
- Grid lines: Subtle (border color at 50% opacity)
- Axes: Clear labels, monospace numbers
- Legend: Horizontal below charts, interactive (click to hide/show series)
- Colors: Consistent mapping across all visualizations

## Images

**No hero images required** - This is a data dashboard, not a marketing site. Focus on:
- Empty state illustrations (simple line art when no data)
- Product category icons (consistent style, 24x24px)
- User avatars (circular, 40x40px)

## Layout Strategy

**Dashboard Overview Page:**
- Top: 4 metric summary cards (grid-cols-4)
- Middle: 2-column layout (sentiment trends chart + product breakdown chart)
- Bottom: Recent reviews table with sentiment indicators

**Product Detail Page:**
- Header: Product info + metrics row
- Charts section: Full-width sentiment timeline
- Reviews section: Paginated table with filters

**Responsive Breakpoints:**
- Mobile: Single column, stacked cards, simplified charts
- Tablet: 2-column grids, side-by-side charts
- Desktop: Full 12-column grid, multi-column layouts