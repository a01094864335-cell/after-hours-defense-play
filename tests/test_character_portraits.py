"""Characters keep the same visual identity when moving between real game screens."""
import unittest
import test_usability as ui


class CharacterPortraitTests(unittest.TestCase):
    setUpClass = classmethod(ui.UsabilityTests.setUpClass.__func__)
    tearDownClass = classmethod(ui.UsabilityTests.tearDownClass.__func__)
    open = ui.UsabilityTests.open

    def open_with_sprite_provenance(self, w, h):
        """Track atlas provenance before Motion creates any derived-canvas caches.

        Source URLs remain the assertion target, not merely Motion.draw calls.
        Actual opaque output is checked separately by test_staff_outline_masks.
        """
        context = self.browser.new_context(viewport={'width': w, 'height': h})
        self.addCleanup(context.close)
        context.add_init_script("""(() => {
          const sources = new WeakMap();
          const original = CanvasRenderingContext2D.prototype.drawImage;
          window.__battleSpriteSources = [];
          CanvasRenderingContext2D.prototype.drawImage = function(image, ...args) {
            const result = original.call(this, image, ...args);
            const incoming = image.src ? new Set([image.src.split('?')[0]]) : sources.get(image);
            if (incoming) {
              let destination = sources.get(this.canvas);
              if (!destination) sources.set(this.canvas, destination = new Set());
              for (const source of incoming) {
                destination.add(source);
                if (this.canvas.id === 'battle-paint') window.__battleSpriteSources.push(source);
              }
            }
            return result;
          };
        })();""")
        page = context.new_page()
        page.goto(f'http://127.0.0.1:{self.server.server_port}/', wait_until='networkidle')
        page.wait_for_function('GameSession.canWrite()')
        return page

    def seed(self, page):
        page.evaluate('''()=>{meta.tutorialComplete=true;meta.staff=kinds.map(k=>k.file);
          meta.owned=Object.keys(mercCatalog);restartTo('lobby');renderMeta()}''')

    def test_every_staff_keeps_identity_between_party_roster_and_training(self):
        page = self.open(390, 844)
        self.seed(page)
        for offset in range(0, 17, 5):
            page.evaluate('''offset=>{const all=kinds.map(k=>k.file);meta.deck=Array.from({length:5},(_,i)=>all[(offset+i)%all.length]);renderMeta()}''', offset)
            expected = page.locator('#asset-lobby-host .a-member img').evaluate_all('(xs)=>xs.map(x=>x.src)')
            self.assertEqual(len(expected), 5)
            self.assertTrue(all('/character-portraits/' in path for path in expected))
            page.locator('#asset-lobby-host [data-proxy="#roster-open"]').click()
            actual = page.locator('#asset-roster-host #r-team img').evaluate_all('(xs)=>xs.map(x=>x.src)')
            self.assertEqual(actual, expected)
            page.locator('#asset-roster-host .r-close').click()
        # Individual faces now belong to the roster/dossier; group training no
        # longer presents the retired per-character effect list.
        page.locator('#asset-lobby-host [data-proxy="#roster-open"]').click()
        actual = page.locator('#asset-roster-host .r-card img').evaluate_all('(xs)=>xs.map(x=>({id:x.dataset.characterId,src:new URL(x.src).pathname}))')
        expected = page.evaluate('kinds.map(k=>({id:k.file,src:new URL(staffRecords.find(r=>r.id===k.file).image,document.baseURI).pathname}))')
        self.assertEqual(len(actual),17)
        self.assertEqual({x['id']:x['src'] for x in actual},{x['id']:x['src'] for x in expected})
        page.locator('#asset-roster-host .r-close').click()
        page.locator('#asset-lobby-host [data-proxy="#training-entry"]').click()
        self.assertEqual(page.locator('#asset-training-host #effects summary img').count(),0)
        self.assertTrue(page.locator('#asset-training-host .ss-training-effects').is_hidden())
        page.locator('#asset-training-host .back').click()
        page.evaluate("document.querySelector('#roster-open').click()")
        for row in expected:
            page.evaluate('id=>showStaffRecord(id)',row['id'])
            self.assertEqual(page.locator('#roster-detail .dossier-hero img').evaluate('e=>new URL(e.src).pathname'),row['src'])
            self.assertEqual(page.locator('#roster-detail .dossier-hero canvas').count(),0)

    def test_all_support_choices_use_the_same_face_in_lobby_and_training(self):
        page = self.open(320, 568)
        self.seed(page)
        for key in page.evaluate('Object.keys(mercCatalog)'):
            page.evaluate('key=>{meta.equipped=key;renderMeta()}', key)
            path = page.locator('#asset-lobby-host #a-support-art img').get_attribute('src')
            self.assertTrue(path.split('?')[0].endswith('/merc-' + key + '.webp'))
        expected = page.evaluate('Object.keys(mercCatalog).map(id=>staffRecords.find(r=>r.id==="merc-"+id).image)')
        page.locator('#asset-lobby-host [data-proxy="#roster-open"]').click()
        page.locator('#asset-roster-host [data-group="merc"]').click()
        actual = page.locator('#asset-roster-host .r-card img').evaluate_all('(xs)=>xs.map(x=>new URL(x.src).pathname)')
        canonical = page.evaluate('xs=>xs.map(x=>new URL(x,document.baseURI).pathname)',expected)
        self.assertEqual(len(actual),7)
        self.assertEqual(actual,canonical)
        page.locator('#asset-roster-host .r-close').click()
        page.locator('#asset-lobby-host [data-proxy="#training-entry"]').click()
        page.locator('#asset-training-host [data-group="merc"]').click()
        self.assertEqual(page.locator('#asset-training-host #effects summary img').count(),0)
        self.assertTrue(page.locator('#asset-training-host .ss-training-effects').is_hidden())
        page.locator('#asset-training-host .back').click()
        page.evaluate("revealRecruit('merc-ward',false);HiringStories.close()")
        self.assertEqual(page.locator('#recruit-dialog .recruit-reveal img').get_attribute('src'), expected[0])

    def test_battle_uses_matching_bodies_and_portraits_without_changing_cell_coordinates(self):
        page = self.open_with_sprite_provenance(390, 844)
        self.seed(page)
        result = page.evaluate('''async()=>{
          const before=JSON.stringify(cells),unit={type:3,pip:5,cool:1,attack:0,arrival:0,income:5,skillCD:12};
          await Promise.all(CharacterPortraits.ids.map(id=>{const img=CharacterPortraits.image(id);return img.decode()}));
          await Promise.all(CharacterMotion.ids.map(id=>Motion.preload(id).decode()));
          await Promise.all([3,4].map(type=>Motion.preload(BattleImpact.formKey({type,pip:5})).decode()));
          reset();tutorialMode=false;setScreen('battle');board[7]=unit;board[8]={...unit,type:4};selected=7;playing=true;paused=false;sync();
          await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)));
          const drawn=window.__battleSpriteSources;drawn.length=0;draw();
          return {sameCells:JSON.stringify(cells)===before,gobi:drawn.some(x=>x.endsWith('/rank5/gobi.webp')),jjit:drawn.some(x=>x.endsWith('/rank5/electric-technician.webp')),selected:document.querySelector('#battle-selected-portrait').getAttribute('src'),staffCount:board.filter(Boolean).length};
        }''')
        self.assertTrue(result['sameCells'])
        self.assertTrue(result['gobi'])
        self.assertTrue(result['jjit'])
        self.assertTrue(result['selected'].endswith('/character-portraits/gobi.webp'))
        self.assertEqual(result['staffCount'], 2)

    def test_staff_and_enemies_render_matching_full_bodies(self):
        page = self.open_with_sprite_provenance(390, 844)
        self.seed(page)
        result = page.evaluate('''async()=>{
          reset();tutorialMode=false;setScreen('battle');playing=true;paused=true;wave=8;
          await Promise.all([...kinds.map(k=>k.file),'novice-adventurer'].map(id=>Motion.preload(id).decode()));
          const before=JSON.stringify(cells),drawn=window.__battleSpriteSources;drawn.length=0;
          for(let type=0;type<kinds.length;type++){board=Array(15).fill(null);board[7]={type,pip:4,cool:1,skillCD:0};selected=7;draw()}spawn('normal');draw();
          return {sameCells:before===JSON.stringify(cells),staff:kinds.map(k=>({id:k.file,body:drawn.some(src=>src.endsWith('/character-motion/'+k.file+'.webp'))})),heads:drawn.filter(src=>src.includes('/character-portraits/')),enemy:drawn.some(src=>src.endsWith('/combat-comic/novice-adventurer.webp'))};
        }''')
        self.assertTrue(result['sameCells'])
        self.assertEqual(len(result['staff']), 17)
        self.assertTrue(all(row['body'] for row in result['staff']), result['staff'])
        self.assertEqual(result['heads'], [])
        self.assertTrue(result['enemy'])

    def test_inventory_consumables_keep_accessible_names_and_toggle_actions(self):
        page = self.open(320, 568)
        self.seed(page)
        page.evaluate('''()=>{reset();tutorialMode=false;setScreen('battle');playing=true;paused=false;wave=3;meta.items.grade=2;meta.items.kind=2;meta.items.king=1;board[0]={type:0,pip:1,cool:0};sync()}''')
        page.locator('#fullbody-items').click()
        self.assertTrue(page.evaluate('paused'))
        for key in ['grade', 'kind', 'king']:
            button = page.locator('#item-' + key)
            self.assertTrue(button.get_attribute('aria-label'))
            box = button.bounding_box()
            self.assertGreaterEqual(box['width'], 44)
            self.assertGreaterEqual(box['height'], 44)
            label = button.locator('span').bounding_box()
            self.assertGreater(label['width'], 1)
            self.assertGreater(label['height'], 1)
        before = page.evaluate("itemCount('grade')")
        page.locator('#item-grade').click()
        self.assertEqual(page.evaluate('itemMode'), 'grade')
        self.assertTrue(page.locator('#item-hint').is_visible())
        self.assertFalse(page.locator('#fullbody-inventory').is_visible())
        self.assertFalse(page.evaluate('paused'))
        page.locator('#fullbody-items').click()
        page.locator('#item-grade').click()
        self.assertIsNone(page.evaluate('itemMode'))
        self.assertEqual(page.evaluate("itemCount('grade')"), before)
