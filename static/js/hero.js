const heroPhoto = document.getElementById('heroPhoto');
if (!heroPhoto) throw new Error('hero.js: not on homepage');

const PROFILE_IMAGES = [heroPhoto.src, ...JSON.parse(heroPhoto.dataset.stages)];
let currentStage = 0;

heroPhoto.addEventListener('click', () => {
  currentStage = (currentStage + 1) % PROFILE_IMAGES.length;
  heroPhoto.src = PROFILE_IMAGES[currentStage];
});
