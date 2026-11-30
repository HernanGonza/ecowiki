/// <reference types="vite/client" />

declare module 'altcha/worker?url&no-inline' {
  const url: string;
  export default url;
}
declare module 'altcha/external';
declare module 'altcha/altcha.css';
