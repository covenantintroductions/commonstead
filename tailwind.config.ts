import type { Config } from 'tailwindcss';
const config: Config = { content: ['./app/**/*.{ts,tsx}','./components/**/*.{ts,tsx}','./lib/**/*.{ts,tsx}'], theme: { extend: { fontFamily: { serif: ['Georgia','ui-serif','serif'] }, colors: { cream:'#fbfbf6', ink:'#203227', pine:'#0f4f33', moss:'#607557', leaf:'#2f7044', soft:'#eef5e9', line:'#e5eadf' }, boxShadow: { soft:'0 18px 60px rgba(15,79,51,.08)' } } }, plugins: [] };
export default config;
