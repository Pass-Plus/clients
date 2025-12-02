import { svgIcon } from "../icon-service";

const PasswordManagerLogo = svgIcon`
<svg width="442" height="141" viewBox="0 0 442 141" xmlns="http://www.w3.org/2000/svg">
  <!-- Background -->
  <rect width="442" height="141" rx="8" fill="var(--theme-bg-color)"/>

  <!-- Giant @ Icon -->
  <text x="0" y="95"
        fill="var(--theme-text-color-primary)"
        font-family="system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
        font-size="95"
        font-weight="700">
    @
  </text>

  <!-- Main title: PassPlus -->
  <text x="96" y="73"
        fill="var(--theme-text-color-primary)"
        font-family="system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
        font-size="40"
        font-weight="600">
    PassPlus
  </text>

  <!-- Subtitle: Password Manager -->
  <text x="96" y="105"
        fill="var(--theme-text-color-secondary)"
        font-family="system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
        font-size="22"
        font-weight="400">
    Password Manager
  </text>
</svg>
`;

export default PasswordManagerLogo;
