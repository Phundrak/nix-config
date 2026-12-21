// -*- mode: typescript; -*-
import { defineConfig, type HeadConfig } from 'vitepress';
import appHead from './head.ts';
import { sidebar } from './sidebar.ts';
import { nav } from './nav.ts';

export default defineConfig({
  title: "P’undrak’s Dotfiles",
  cleanUrls: true,
  description: 'P’undrak’s Linux configuration',
  head: appHead as HeadConfig[],
  srcDir: './modules',
  themeConfig: {
    sidebar,
    nav,
    outline: {
      level: 'deep'
    },
    search: {
      provider: 'local'
    },
  },
  markdown: {
    image: {
      lazyLoading: true
    },
    linkify: true,
    typographer: true,
    headers: {
      level: [1, 2, 3, 4, 5]
    }
  },
})
